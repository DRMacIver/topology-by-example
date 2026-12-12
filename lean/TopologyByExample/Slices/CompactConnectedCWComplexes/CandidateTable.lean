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
noncomputable def clauses (i : Fin 1694) : List (Literal 303) := (if i.val < 847 then (if i.val < 423 then (if i.val < 211 then (if i.val < 105 then (if i.val < 52 then (if i.val < 26 then (if i.val < 13 then (if i.val < 6 then (if i.val < 3 then (if i.val < 1 then [(⟨0, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else (if i.val < 2 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])) else (if i.val < 4 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 5 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 9 then (if i.val < 7 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 8 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 11 then (if i.val < 10 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 12 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 19 then (if i.val < 16 then (if i.val < 14 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 15 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)])) else (if i.val < 17 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 18 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 22 then (if i.val < 20 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 21 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])) else (if i.val < 24 then (if i.val < 23 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)]) else (if i.val < 25 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 39 then (if i.val < 32 then (if i.val < 29 then (if i.val < 27 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 28 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 30 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 31 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 35 then (if i.val < 33 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 34 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)])) else (if i.val < 37 then (if i.val < 36 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 38 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨9, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 45 then (if i.val < 42 then (if i.val < 40 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else (if i.val < 41 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨12, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)])) else (if i.val < 43 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 44 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 48 then (if i.val < 46 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 47 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 50 then (if i.val < 49 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)]) else (if i.val < 51 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 78 then (if i.val < 65 then (if i.val < 58 then (if i.val < 55 then (if i.val < 53 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else (if i.val < 54 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 56 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 57 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 61 then (if i.val < 59 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 60 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])) else (if i.val < 63 then (if i.val < 62 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, false)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 64 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 71 then (if i.val < 68 then (if i.val < 66 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else (if i.val < 67 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 69 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 70 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 74 then (if i.val < 72 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 73 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 76 then (if i.val < 75 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)]) else (if i.val < 77 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 91 then (if i.val < 84 then (if i.val < 81 then (if i.val < 79 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 80 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 82 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨219, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 83 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨219, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 87 then (if i.val < 85 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 86 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 89 then (if i.val < 88 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]) else (if i.val < 90 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 98 then (if i.val < 94 then (if i.val < 92 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else (if i.val < 93 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 96 then (if i.val < 95 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]) else (if i.val < 97 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 101 then (if i.val < 99 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)] else (if i.val < 100 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 103 then (if i.val < 102 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)]) else (if i.val < 104 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 158 then (if i.val < 131 then (if i.val < 118 then (if i.val < 111 then (if i.val < 108 then (if i.val < 106 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false)] else (if i.val < 107 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 109 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 110 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 114 then (if i.val < 112 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 113 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)])) else (if i.val < 116 then (if i.val < 115 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false)]) else (if i.val < 117 then [(⟨37, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 124 then (if i.val < 121 then (if i.val < 119 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 120 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 122 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else (if i.val < 123 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 127 then (if i.val < 125 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 126 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])) else (if i.val < 129 then (if i.val < 128 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 130 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 144 then (if i.val < 137 then (if i.val < 134 then (if i.val < 132 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 133 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 135 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else (if i.val < 136 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 140 then (if i.val < 138 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else (if i.val < 139 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 142 then (if i.val < 141 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)]) else (if i.val < 143 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 151 then (if i.val < 147 then (if i.val < 145 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 146 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 149 then (if i.val < 148 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 150 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 154 then (if i.val < 152 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 153 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 156 then (if i.val < 155 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]) else (if i.val < 157 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true), (⟨296, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 184 then (if i.val < 171 then (if i.val < 164 then (if i.val < 161 then (if i.val < 159 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 160 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)])) else (if i.val < 162 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 163 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 167 then (if i.val < 165 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 166 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 169 then (if i.val < 168 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 170 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 177 then (if i.val < 174 then (if i.val < 172 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 173 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 175 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 176 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 180 then (if i.val < 178 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 179 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 182 then (if i.val < 181 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)]) else (if i.val < 183 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨217, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 197 then (if i.val < 190 then (if i.val < 187 then (if i.val < 185 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 186 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)])) else (if i.val < 188 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 189 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 193 then (if i.val < 191 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 192 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 195 then (if i.val < 194 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]) else (if i.val < 196 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 204 then (if i.val < 200 then (if i.val < 198 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 199 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)])) else (if i.val < 202 then (if i.val < 201 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]) else (if i.val < 203 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 207 then (if i.val < 205 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else (if i.val < 206 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)])) else (if i.val < 209 then (if i.val < 208 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]) else (if i.val < 210 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 317 then (if i.val < 264 then (if i.val < 237 then (if i.val < 224 then (if i.val < 217 then (if i.val < 214 then (if i.val < 212 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 213 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 215 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 216 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 220 then (if i.val < 218 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 219 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 222 then (if i.val < 221 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 223 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 230 then (if i.val < 227 then (if i.val < 225 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else (if i.val < 226 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])) else (if i.val < 228 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 229 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 233 then (if i.val < 231 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 232 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 235 then (if i.val < 234 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)]) else (if i.val < 236 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 250 then (if i.val < 243 then (if i.val < 240 then (if i.val < 238 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 239 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 241 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 242 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 246 then (if i.val < 244 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 245 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false)])) else (if i.val < 248 then (if i.val < 247 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false)]) else (if i.val < 249 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 257 then (if i.val < 253 then (if i.val < 251 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 252 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 255 then (if i.val < 254 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]) else (if i.val < 256 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 260 then (if i.val < 258 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else (if i.val < 259 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 262 then (if i.val < 261 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]) else (if i.val < 263 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 290 then (if i.val < 277 then (if i.val < 270 then (if i.val < 267 then (if i.val < 265 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 266 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 268 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 269 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 273 then (if i.val < 271 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 272 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)])) else (if i.val < 275 then (if i.val < 274 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 276 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 283 then (if i.val < 280 then (if i.val < 278 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 279 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 281 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 282 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 286 then (if i.val < 284 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 285 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 288 then (if i.val < 287 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 289 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 303 then (if i.val < 296 then (if i.val < 293 then (if i.val < 291 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 292 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])) else (if i.val < 294 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else (if i.val < 295 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 299 then (if i.val < 297 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 298 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 301 then (if i.val < 300 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]) else (if i.val < 302 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 310 then (if i.val < 306 then (if i.val < 304 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 305 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)])) else (if i.val < 308 then (if i.val < 307 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)]) else (if i.val < 309 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 313 then (if i.val < 311 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 312 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 315 then (if i.val < 314 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 316 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 370 then (if i.val < 343 then (if i.val < 330 then (if i.val < 323 then (if i.val < 320 then (if i.val < 318 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, false)] else (if i.val < 319 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])) else (if i.val < 321 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 322 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 326 then (if i.val < 324 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 325 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])) else (if i.val < 328 then (if i.val < 327 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 329 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 336 then (if i.val < 333 then (if i.val < 331 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 332 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)])) else (if i.val < 334 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 335 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 339 then (if i.val < 337 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 338 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 341 then (if i.val < 340 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 342 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 356 then (if i.val < 349 then (if i.val < 346 then (if i.val < 344 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 345 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 347 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 348 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 352 then (if i.val < 350 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 351 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 354 then (if i.val < 353 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 355 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 363 then (if i.val < 359 then (if i.val < 357 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false)] else (if i.val < 358 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 361 then (if i.val < 360 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]) else (if i.val < 362 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 366 then (if i.val < 364 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 365 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 368 then (if i.val < 367 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 369 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 396 then (if i.val < 383 then (if i.val < 376 then (if i.val < 373 then (if i.val < 371 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 372 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])) else (if i.val < 374 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨217, of_decide_eq_true rfl⟩, false)] else (if i.val < 375 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 379 then (if i.val < 377 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)] else (if i.val < 378 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 381 then (if i.val < 380 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 382 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 389 then (if i.val < 386 then (if i.val < 384 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 385 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)])) else (if i.val < 387 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 388 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 392 then (if i.val < 390 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 391 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨271, of_decide_eq_true rfl⟩, true)])) else (if i.val < 394 then (if i.val < 393 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨277, of_decide_eq_true rfl⟩, true)]) else (if i.val < 395 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 409 then (if i.val < 402 then (if i.val < 399 then (if i.val < 397 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 398 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 400 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else (if i.val < 401 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 405 then (if i.val < 403 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 404 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])) else (if i.val < 407 then (if i.val < 406 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]) else (if i.val < 408 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 416 then (if i.val < 412 then (if i.val < 410 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else (if i.val < 411 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 414 then (if i.val < 413 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 415 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 419 then (if i.val < 417 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else (if i.val < 418 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)])) else (if i.val < 421 then (if i.val < 420 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]) else (if i.val < 422 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 635 then (if i.val < 529 then (if i.val < 476 then (if i.val < 449 then (if i.val < 436 then (if i.val < 429 then (if i.val < 426 then (if i.val < 424 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 425 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])) else (if i.val < 427 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 428 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 432 then (if i.val < 430 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else (if i.val < 431 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)])) else (if i.val < 434 then (if i.val < 433 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]) else (if i.val < 435 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 442 then (if i.val < 439 then (if i.val < 437 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 438 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 440 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 441 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 445 then (if i.val < 443 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 444 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 447 then (if i.val < 446 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 448 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 462 then (if i.val < 455 then (if i.val < 452 then (if i.val < 450 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)] else (if i.val < 451 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 453 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 454 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 458 then (if i.val < 456 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 457 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)])) else (if i.val < 460 then (if i.val < 459 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 461 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 469 then (if i.val < 465 then (if i.val < 463 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else (if i.val < 464 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 467 then (if i.val < 466 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)]) else (if i.val < 468 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 472 then (if i.val < 470 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 471 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨43, of_decide_eq_true rfl⟩, false)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 474 then (if i.val < 473 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 475 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 502 then (if i.val < 489 then (if i.val < 482 then (if i.val < 479 then (if i.val < 477 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 478 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true), (⟨217, of_decide_eq_true rfl⟩, false)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])) else (if i.val < 480 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 481 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 485 then (if i.val < 483 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 484 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 487 then (if i.val < 486 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]) else (if i.val < 488 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 495 then (if i.val < 492 then (if i.val < 490 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 491 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])) else (if i.val < 493 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 494 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 498 then (if i.val < 496 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)] else (if i.val < 497 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 500 then (if i.val < 499 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 501 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 515 then (if i.val < 508 then (if i.val < 505 then (if i.val < 503 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 504 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 506 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else (if i.val < 507 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 511 then (if i.val < 509 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 510 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 513 then (if i.val < 512 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 514 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 522 then (if i.val < 518 then (if i.val < 516 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 517 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 520 then (if i.val < 519 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)]) else (if i.val < 521 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 525 then (if i.val < 523 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 524 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 527 then (if i.val < 526 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 528 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 582 then (if i.val < 555 then (if i.val < 542 then (if i.val < 535 then (if i.val < 532 then (if i.val < 530 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 531 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])) else (if i.val < 533 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else (if i.val < 534 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 538 then (if i.val < 536 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 537 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)])) else (if i.val < 540 then (if i.val < 539 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)]) else (if i.val < 541 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 548 then (if i.val < 545 then (if i.val < 543 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 544 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)])) else (if i.val < 546 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else (if i.val < 547 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 551 then (if i.val < 549 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 550 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 553 then (if i.val < 552 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]) else (if i.val < 554 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 568 then (if i.val < 561 then (if i.val < 558 then (if i.val < 556 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 557 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])) else (if i.val < 559 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 560 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 564 then (if i.val < 562 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 563 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)])) else (if i.val < 566 then (if i.val < 565 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)]) else (if i.val < 567 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 575 then (if i.val < 571 then (if i.val < 569 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 570 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])) else (if i.val < 573 then (if i.val < 572 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]) else (if i.val < 574 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 578 then (if i.val < 576 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 577 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])) else (if i.val < 580 then (if i.val < 579 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)]) else (if i.val < 581 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 608 then (if i.val < 595 then (if i.val < 588 then (if i.val < 585 then (if i.val < 583 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else (if i.val < 584 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])) else (if i.val < 586 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 587 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 591 then (if i.val < 589 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 590 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 593 then (if i.val < 592 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)]) else (if i.val < 594 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 601 then (if i.val < 598 then (if i.val < 596 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 597 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 599 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 600 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 604 then (if i.val < 602 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 603 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 606 then (if i.val < 605 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]) else (if i.val < 607 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 621 then (if i.val < 614 then (if i.val < 611 then (if i.val < 609 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false)] else (if i.val < 610 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true), (⟨252, of_decide_eq_true rfl⟩, true)])) else (if i.val < 612 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 613 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 617 then (if i.val < 615 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 616 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])) else (if i.val < 619 then (if i.val < 618 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)]) else (if i.val < 620 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 628 then (if i.val < 624 then (if i.val < 622 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 623 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 626 then (if i.val < 625 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]) else (if i.val < 627 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 631 then (if i.val < 629 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 630 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])) else (if i.val < 633 then (if i.val < 632 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 634 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 741 then (if i.val < 688 then (if i.val < 661 then (if i.val < 648 then (if i.val < 641 then (if i.val < 638 then (if i.val < 636 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 637 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 639 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 640 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨276, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 644 then (if i.val < 642 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 643 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])) else (if i.val < 646 then (if i.val < 645 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 647 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 654 then (if i.val < 651 then (if i.val < 649 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 650 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)])) else (if i.val < 652 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else (if i.val < 653 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 657 then (if i.val < 655 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 656 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 659 then (if i.val < 658 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]) else (if i.val < 660 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 674 then (if i.val < 667 then (if i.val < 664 then (if i.val < 662 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 663 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 665 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 666 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 670 then (if i.val < 668 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else (if i.val < 669 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 672 then (if i.val < 671 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)]) else (if i.val < 673 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 681 then (if i.val < 677 then (if i.val < 675 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 676 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 679 then (if i.val < 678 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, false)]) else (if i.val < 680 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 684 then (if i.val < 682 then [(⟨100, of_decide_eq_true rfl⟩, true), (⟨18, of_decide_eq_true rfl⟩, true)] else (if i.val < 683 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)])) else (if i.val < 686 then (if i.val < 685 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 687 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 714 then (if i.val < 701 then (if i.val < 694 then (if i.val < 691 then (if i.val < 689 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 690 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])) else (if i.val < 692 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else (if i.val < 693 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 697 then (if i.val < 695 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 696 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])) else (if i.val < 699 then (if i.val < 698 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)]) else (if i.val < 700 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨144, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 707 then (if i.val < 704 then (if i.val < 702 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else (if i.val < 703 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])) else (if i.val < 705 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 706 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 710 then (if i.val < 708 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 709 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)])) else (if i.val < 712 then (if i.val < 711 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)]) else (if i.val < 713 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨217, of_decide_eq_true rfl⟩, false)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 727 then (if i.val < 720 then (if i.val < 717 then (if i.val < 715 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 716 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 718 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else (if i.val < 719 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 723 then (if i.val < 721 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else (if i.val < 722 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])) else (if i.val < 725 then (if i.val < 724 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]) else (if i.val < 726 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 734 then (if i.val < 730 then (if i.val < 728 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 729 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 732 then (if i.val < 731 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)]) else (if i.val < 733 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 737 then (if i.val < 735 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else (if i.val < 736 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 739 then (if i.val < 738 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 740 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 794 then (if i.val < 767 then (if i.val < 754 then (if i.val < 747 then (if i.val < 744 then (if i.val < 742 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 743 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)])) else (if i.val < 745 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else (if i.val < 746 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 750 then (if i.val < 748 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 749 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 752 then (if i.val < 751 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)]) else (if i.val < 753 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 760 then (if i.val < 757 then (if i.val < 755 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 756 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)])) else (if i.val < 758 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 759 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 763 then (if i.val < 761 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else (if i.val < 762 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)])) else (if i.val < 765 then (if i.val < 764 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨157, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]) else (if i.val < 766 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 780 then (if i.val < 773 then (if i.val < 770 then (if i.val < 768 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else (if i.val < 769 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 771 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else (if i.val < 772 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨161, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 776 then (if i.val < 774 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else (if i.val < 775 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨163, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 778 then (if i.val < 777 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨163, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)]) else (if i.val < 779 then [(⟨164, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else [(⟨164, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 787 then (if i.val < 783 then (if i.val < 781 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else (if i.val < 782 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)])) else (if i.val < 785 then (if i.val < 784 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]) else (if i.val < 786 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 790 then (if i.val < 788 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 789 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)])) else (if i.val < 792 then (if i.val < 791 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨171, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)]) else (if i.val < 793 then [(⟨172, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else [(⟨173, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 820 then (if i.val < 807 then (if i.val < 800 then (if i.val < 797 then (if i.val < 795 then [(⟨173, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)] else (if i.val < 796 then [(⟨174, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨174, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)])) else (if i.val < 798 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else (if i.val < 799 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 803 then (if i.val < 801 then [(⟨176, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 802 then [(⟨178, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨178, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])) else (if i.val < 805 then (if i.val < 804 then [(⟨178, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨178, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)]) else (if i.val < 806 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 813 then (if i.val < 810 then (if i.val < 808 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 809 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])) else (if i.val < 811 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else (if i.val < 812 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 816 then (if i.val < 814 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else (if i.val < 815 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)])) else (if i.val < 818 then (if i.val < 817 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 819 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 833 then (if i.val < 826 then (if i.val < 823 then (if i.val < 821 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 822 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)])) else (if i.val < 824 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 825 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 829 then (if i.val < 827 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 828 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 831 then (if i.val < 830 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 832 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 840 then (if i.val < 836 then (if i.val < 834 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 835 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 838 then (if i.val < 837 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 839 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 843 then (if i.val < 841 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 842 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 845 then (if i.val < 844 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false)]) else (if i.val < 846 then [(⟨283, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false)])))))))))) else (if i.val < 1270 then (if i.val < 1058 then (if i.val < 952 then (if i.val < 899 then (if i.val < 873 then (if i.val < 860 then (if i.val < 853 then (if i.val < 850 then (if i.val < 848 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 849 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])) else (if i.val < 851 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else (if i.val < 852 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 856 then (if i.val < 854 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 855 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 858 then (if i.val < 857 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)]) else (if i.val < 859 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 866 then (if i.val < 863 then (if i.val < 861 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else (if i.val < 862 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)])) else (if i.val < 864 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 865 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 869 then (if i.val < 867 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else (if i.val < 868 then [(⟨124, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 871 then (if i.val < 870 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 872 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 886 then (if i.val < 879 then (if i.val < 876 then (if i.val < 874 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 875 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 877 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 878 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨186, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 882 then (if i.val < 880 then [(⟨188, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 881 then [(⟨189, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨190, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 884 then (if i.val < 883 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨191, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)]) else (if i.val < 885 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨191, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 892 then (if i.val < 889 then (if i.val < 887 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 888 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨192, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)])) else (if i.val < 890 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 891 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨193, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 895 then (if i.val < 893 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else (if i.val < 894 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 897 then (if i.val < 896 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)]) else (if i.val < 898 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 925 then (if i.val < 912 then (if i.val < 905 then (if i.val < 902 then (if i.val < 900 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 901 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])) else (if i.val < 903 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 904 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 908 then (if i.val < 906 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else (if i.val < 907 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 910 then (if i.val < 909 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]) else (if i.val < 911 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 918 then (if i.val < 915 then (if i.val < 913 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 914 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])) else (if i.val < 916 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 917 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 921 then (if i.val < 919 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else (if i.val < 920 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 923 then (if i.val < 922 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)]) else (if i.val < 924 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 938 then (if i.val < 931 then (if i.val < 928 then (if i.val < 926 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 927 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 929 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 930 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 934 then (if i.val < 932 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 933 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)])) else (if i.val < 936 then (if i.val < 935 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]) else (if i.val < 937 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 945 then (if i.val < 941 then (if i.val < 939 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 940 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])) else (if i.val < 943 then (if i.val < 942 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)] else [(⟨202, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 944 then [(⟨202, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨202, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 948 then (if i.val < 946 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 947 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨204, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)])) else (if i.val < 950 then (if i.val < 949 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨204, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)]) else (if i.val < 951 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨204, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1005 then (if i.val < 978 then (if i.val < 965 then (if i.val < 958 then (if i.val < 955 then (if i.val < 953 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 954 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨208, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 956 then [(⟨208, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 957 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 961 then (if i.val < 959 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 960 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨211, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 963 then (if i.val < 962 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else [(⟨212, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 964 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)] else [(⟨212, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 971 then (if i.val < 968 then (if i.val < 966 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 967 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨213, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 969 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 970 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 974 then (if i.val < 972 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 973 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 976 then (if i.val < 975 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)]) else (if i.val < 977 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 991 then (if i.val < 984 then (if i.val < 981 then (if i.val < 979 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else (if i.val < 980 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)])) else (if i.val < 982 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else (if i.val < 983 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 987 then (if i.val < 985 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else (if i.val < 986 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)])) else (if i.val < 989 then (if i.val < 988 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 990 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 998 then (if i.val < 994 then (if i.val < 992 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 993 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)])) else (if i.val < 996 then (if i.val < 995 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]) else (if i.val < 997 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1001 then (if i.val < 999 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 1000 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1003 then (if i.val < 1002 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1004 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1031 then (if i.val < 1018 then (if i.val < 1011 then (if i.val < 1008 then (if i.val < 1006 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] else (if i.val < 1007 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1009 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 1010 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1014 then (if i.val < 1012 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 1013 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1016 then (if i.val < 1015 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1017 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, false)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 1024 then (if i.val < 1021 then (if i.val < 1019 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] else (if i.val < 1020 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨185, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1022 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1023 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1027 then (if i.val < 1025 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 1026 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1029 then (if i.val < 1028 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1030 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1044 then (if i.val < 1037 then (if i.val < 1034 then (if i.val < 1032 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1033 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1035 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else (if i.val < 1036 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1040 then (if i.val < 1038 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 1039 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1042 then (if i.val < 1041 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1043 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1051 then (if i.val < 1047 then (if i.val < 1045 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 1046 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1049 then (if i.val < 1048 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1050 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1054 then (if i.val < 1052 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, false)] else (if i.val < 1053 then [(⟨226, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨226, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1056 then (if i.val < 1055 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1057 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1164 then (if i.val < 1111 then (if i.val < 1084 then (if i.val < 1071 then (if i.val < 1064 then (if i.val < 1061 then (if i.val < 1059 then [(⟨228, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 1060 then [(⟨228, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1062 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 1063 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1067 then (if i.val < 1065 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 1066 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1069 then (if i.val < 1068 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1070 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1077 then (if i.val < 1074 then (if i.val < 1072 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else (if i.val < 1073 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1075 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 1076 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1080 then (if i.val < 1078 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1079 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1082 then (if i.val < 1081 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1083 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1097 then (if i.val < 1090 then (if i.val < 1087 then (if i.val < 1085 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false)] else (if i.val < 1086 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1088 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 1089 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1093 then (if i.val < 1091 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false)] else (if i.val < 1092 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1095 then (if i.val < 1094 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1096 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1104 then (if i.val < 1100 then (if i.val < 1098 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 1099 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1102 then (if i.val < 1101 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1103 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1107 then (if i.val < 1105 then [(⟨239, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 1106 then [(⟨240, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1109 then (if i.val < 1108 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1110 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1137 then (if i.val < 1124 then (if i.val < 1117 then (if i.val < 1114 then (if i.val < 1112 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1113 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1115 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else (if i.val < 1116 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1120 then (if i.val < 1118 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else (if i.val < 1119 then [(⟨256, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨256, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1122 then (if i.val < 1121 then [(⟨256, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨256, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1123 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1130 then (if i.val < 1127 then (if i.val < 1125 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 1126 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1128 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1129 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1133 then (if i.val < 1131 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 1132 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1135 then (if i.val < 1134 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1136 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1150 then (if i.val < 1143 then (if i.val < 1140 then (if i.val < 1138 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1139 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1141 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 1142 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨248, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1146 then (if i.val < 1144 then [(⟨249, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 1145 then [(⟨250, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨250, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1148 then (if i.val < 1147 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1149 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1157 then (if i.val < 1153 then (if i.val < 1151 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1152 then [(⟨252, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨253, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1155 then (if i.val < 1154 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1156 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1160 then (if i.val < 1158 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 1159 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1162 then (if i.val < 1161 then [(⟨256, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1163 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨260, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1217 then (if i.val < 1190 then (if i.val < 1177 then (if i.val < 1170 then (if i.val < 1167 then (if i.val < 1165 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else (if i.val < 1166 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨260, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1168 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else (if i.val < 1169 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨261, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1173 then (if i.val < 1171 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 1172 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1175 then (if i.val < 1174 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1176 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1183 then (if i.val < 1180 then (if i.val < 1178 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 1179 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1181 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 1182 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1186 then (if i.val < 1184 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 1185 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1188 then (if i.val < 1187 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1189 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1203 then (if i.val < 1196 then (if i.val < 1193 then (if i.val < 1191 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else (if i.val < 1192 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1194 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 1195 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1199 then (if i.val < 1197 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else (if i.val < 1198 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1201 then (if i.val < 1200 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1202 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨264, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1210 then (if i.val < 1206 then (if i.val < 1204 then [(⟨264, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1205 then [(⟨264, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1208 then (if i.val < 1207 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1209 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1213 then (if i.val < 1211 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 1212 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1215 then (if i.val < 1214 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1216 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1243 then (if i.val < 1230 then (if i.val < 1223 then (if i.val < 1220 then (if i.val < 1218 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 1219 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1221 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 1222 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1226 then (if i.val < 1224 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 1225 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1228 then (if i.val < 1227 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1229 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1236 then (if i.val < 1233 then (if i.val < 1231 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 1232 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1234 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 1235 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1239 then (if i.val < 1237 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else (if i.val < 1238 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1241 then (if i.val < 1240 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1242 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1256 then (if i.val < 1249 then (if i.val < 1246 then (if i.val < 1244 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 1245 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1247 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else (if i.val < 1248 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1252 then (if i.val < 1250 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 1251 then [(⟨274, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨274, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1254 then (if i.val < 1253 then [(⟨274, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨274, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1255 then [(⟨274, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨274, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1263 then (if i.val < 1259 then (if i.val < 1257 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 1258 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1261 then (if i.val < 1260 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1262 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1266 then (if i.val < 1264 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 1265 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1268 then (if i.val < 1267 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨276, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1269 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨276, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1482 then (if i.val < 1376 then (if i.val < 1323 then (if i.val < 1296 then (if i.val < 1283 then (if i.val < 1276 then (if i.val < 1273 then (if i.val < 1271 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1272 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1274 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 1275 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1279 then (if i.val < 1277 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 1278 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1281 then (if i.val < 1280 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1282 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1289 then (if i.val < 1286 then (if i.val < 1284 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 1285 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1287 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 1288 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1292 then (if i.val < 1290 then [(⟨280, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 1291 then [(⟨280, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else [(⟨281, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1294 then (if i.val < 1293 then [(⟨281, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1295 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨283, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1309 then (if i.val < 1302 then (if i.val < 1299 then (if i.val < 1297 then [(⟨284, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 1298 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1300 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 1301 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1305 then (if i.val < 1303 then [(⟨286, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 1304 then [(⟨287, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨287, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1307 then (if i.val < 1306 then [(⟨287, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1308 then [(⟨290, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨291, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1316 then (if i.val < 1312 then (if i.val < 1310 then [(⟨292, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1311 then [(⟨292, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1314 then (if i.val < 1313 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1315 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1319 then (if i.val < 1317 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else (if i.val < 1318 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1321 then (if i.val < 1320 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨294, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1322 then [(⟨294, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else [(⟨295, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1349 then (if i.val < 1336 then (if i.val < 1329 then (if i.val < 1326 then (if i.val < 1324 then [(⟨295, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 1325 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1327 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 1328 then [(⟨298, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1332 then (if i.val < 1330 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 1331 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1334 then (if i.val < 1333 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1335 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1342 then (if i.val < 1339 then (if i.val < 1337 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else (if i.val < 1338 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1340 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1341 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1345 then (if i.val < 1343 then [(⟨300, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 1344 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1347 then (if i.val < 1346 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1348 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1362 then (if i.val < 1355 then (if i.val < 1352 then (if i.val < 1350 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false)] else (if i.val < 1351 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1353 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else (if i.val < 1354 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1358 then (if i.val < 1356 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 1357 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1360 then (if i.val < 1359 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1361 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1369 then (if i.val < 1365 then (if i.val < 1363 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 1364 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1367 then (if i.val < 1366 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1368 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1372 then (if i.val < 1370 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 1371 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1374 then (if i.val < 1373 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1375 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1429 then (if i.val < 1402 then (if i.val < 1389 then (if i.val < 1382 then (if i.val < 1379 then (if i.val < 1377 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)] else (if i.val < 1378 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1380 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 1381 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1385 then (if i.val < 1383 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 1384 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1387 then (if i.val < 1386 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1388 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1395 then (if i.val < 1392 then (if i.val < 1390 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 1391 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1393 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 1394 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1398 then (if i.val < 1396 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 1397 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1400 then (if i.val < 1399 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1401 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1415 then (if i.val < 1408 then (if i.val < 1405 then (if i.val < 1403 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 1404 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1406 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else (if i.val < 1407 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1411 then (if i.val < 1409 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 1410 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1413 then (if i.val < 1412 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1414 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 1422 then (if i.val < 1418 then (if i.val < 1416 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 1417 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1420 then (if i.val < 1419 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1421 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1425 then (if i.val < 1423 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else (if i.val < 1424 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1427 then (if i.val < 1426 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1428 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1455 then (if i.val < 1442 then (if i.val < 1435 then (if i.val < 1432 then (if i.val < 1430 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 1431 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1433 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 1434 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1438 then (if i.val < 1436 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 1437 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1440 then (if i.val < 1439 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1441 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1448 then (if i.val < 1445 then (if i.val < 1443 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 1444 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1446 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else (if i.val < 1447 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1451 then (if i.val < 1449 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 1450 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1453 then (if i.val < 1452 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1454 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1468 then (if i.val < 1461 then (if i.val < 1458 then (if i.val < 1456 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 1457 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1459 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 1460 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1464 then (if i.val < 1462 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 1463 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1466 then (if i.val < 1465 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1467 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1475 then (if i.val < 1471 then (if i.val < 1469 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else (if i.val < 1470 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1473 then (if i.val < 1472 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1474 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1478 then (if i.val < 1476 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 1477 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1480 then (if i.val < 1479 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1481 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1588 then (if i.val < 1535 then (if i.val < 1508 then (if i.val < 1495 then (if i.val < 1488 then (if i.val < 1485 then (if i.val < 1483 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else (if i.val < 1484 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1486 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else (if i.val < 1487 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1491 then (if i.val < 1489 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)] else (if i.val < 1490 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1493 then (if i.val < 1492 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1494 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1501 then (if i.val < 1498 then (if i.val < 1496 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 1497 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1499 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else (if i.val < 1500 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1504 then (if i.val < 1502 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 1503 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1506 then (if i.val < 1505 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1507 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1521 then (if i.val < 1514 then (if i.val < 1511 then (if i.val < 1509 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else (if i.val < 1510 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1512 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 1513 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1517 then (if i.val < 1515 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else (if i.val < 1516 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1519 then (if i.val < 1518 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1520 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1528 then (if i.val < 1524 then (if i.val < 1522 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else (if i.val < 1523 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1526 then (if i.val < 1525 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1527 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1531 then (if i.val < 1529 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else (if i.val < 1530 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1533 then (if i.val < 1532 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1534 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1561 then (if i.val < 1548 then (if i.val < 1541 then (if i.val < 1538 then (if i.val < 1536 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 1537 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1539 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 1540 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1544 then (if i.val < 1542 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 1543 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1546 then (if i.val < 1545 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1547 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1554 then (if i.val < 1551 then (if i.val < 1549 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)] else (if i.val < 1550 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1552 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else (if i.val < 1553 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1557 then (if i.val < 1555 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else (if i.val < 1556 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1559 then (if i.val < 1558 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1560 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1574 then (if i.val < 1567 then (if i.val < 1564 then (if i.val < 1562 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else (if i.val < 1563 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1565 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else (if i.val < 1566 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1570 then (if i.val < 1568 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 1569 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1572 then (if i.val < 1571 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1573 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1581 then (if i.val < 1577 then (if i.val < 1575 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else (if i.val < 1576 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1579 then (if i.val < 1578 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1580 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1584 then (if i.val < 1582 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] else (if i.val < 1583 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1586 then (if i.val < 1585 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1587 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1641 then (if i.val < 1614 then (if i.val < 1601 then (if i.val < 1594 then (if i.val < 1591 then (if i.val < 1589 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else (if i.val < 1590 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1592 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else (if i.val < 1593 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1597 then (if i.val < 1595 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 1596 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1599 then (if i.val < 1598 then [(⟨222, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1600 then [(⟨150, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1607 then (if i.val < 1604 then (if i.val < 1602 then [(⟨267, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1603 then [(⟨43, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1605 then [(⟨71, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1606 then [(⟨231, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1610 then (if i.val < 1608 then [(⟨265, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1609 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨286, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1612 then (if i.val < 1611 then [(⟨216, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1613 then [(⟨184, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1627 then (if i.val < 1620 then (if i.val < 1617 then (if i.val < 1615 then [(⟨200, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1616 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1618 then [(⟨154, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1619 then [(⟨168, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨274, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1623 then (if i.val < 1621 then [(⟨276, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1622 then [(⟨299, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨149, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1625 then (if i.val < 1624 then [(⟨57, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1626 then [(⟨110, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨227, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1634 then (if i.val < 1630 then (if i.val < 1628 then [(⟨203, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1629 then [(⟨170, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1632 then (if i.val < 1631 then [(⟨196, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1633 then [(⟨134, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1637 then (if i.val < 1635 then [(⟨254, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1636 then [(⟨275, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1639 then (if i.val < 1638 then [(⟨219, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1640 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1667 then (if i.val < 1654 then (if i.val < 1647 then (if i.val < 1644 then (if i.val < 1642 then [(⟨127, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1643 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1645 then [(⟨105, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1646 then [(⟨222, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1650 then (if i.val < 1648 then [(⟨150, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1649 then [(⟨179, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1652 then (if i.val < 1651 then [(⟨43, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1653 then [(⟨71, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1660 then (if i.val < 1657 then (if i.val < 1655 then [(⟨293, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1656 then [(⟨265, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1658 then [(⟨286, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1659 then [(⟨216, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1663 then (if i.val < 1661 then [(⟨184, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1662 then [(⟨47, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1665 then (if i.val < 1664 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1666 then [(⟨154, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1680 then (if i.val < 1673 then (if i.val < 1670 then (if i.val < 1668 then [(⟨274, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1669 then [(⟨276, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1671 then [(⟨149, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1672 then [(⟨57, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1676 then (if i.val < 1674 then [(⟨110, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1675 then [(⟨227, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1678 then (if i.val < 1677 then [(⟨170, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1679 then [(⟨196, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1687 then (if i.val < 1683 then (if i.val < 1681 then [(⟨134, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1682 then [(⟨279, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1685 then (if i.val < 1684 then [(⟨275, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1686 then [(⟨219, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1690 then (if i.val < 1688 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1689 then [(⟨127, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1692 then (if i.val < 1691 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1693 then [(⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true)])))))))))))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 303 1228 1694 := (.reject ⟨1691, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 151115727451828646838272 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 303 1228 1694 := (.reject ⟨382, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 151115727451828646838272 22835963083295358096932575511191922182123945984 cert4 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 303 1228 1694 := (.reject ⟨383, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 22835963083295358096932726626919374010770784256 374144419156711147060143317175368453031918731001856 cert6 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 303 1228 1694 := (.reject ⟨384, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 374167255119794442418240249901995372405929501786112 100433627766186892221372630771322662657637687111424552206336 cert8 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 303 1228 1694 := (.reject ⟨385, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 100433628140354147341167073189562912559633059517354053992448 1606938044258990275541962092341162602522202993782792835301376 cert10 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 303 1228 1694 := (.reject ⟨386, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 1707371672399344422883129165530725515081836053300146889293824 1725436586697640946858688965569256363112777243042596638790631055949824 cert12 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 303 1228 1694 := (.reject ⟨387, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 1725436588405012619258033388452385528643502758124432692090777945243648 237142198758023568227473377297792835283496928595231875152809132048206089502588928 cert14 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 303 1228 1694 := (.reject ⟨597, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 237142198759749004815878389917050868671949314123875377910933564740296867447832576 5708990770823839524233143877797980545530986496 cert16 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 303 1228 1694 := (.reject ⟨742, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 237142198759749004815878389917050874380940084947714902144077442538277412978819072 182687704666362864775460604089535377456991567872 cert18 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 303 1228 1694 := (.reject ⟨751, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 237142198759749004815878389917051057068644751310579677604681532073654869970386944 1569275433846670190958947355801916604025588861116008628224 cert20 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 303 1228 1694 := (.reject ⟨765, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 237142198759749004815879959192484903738835710257935479521285557662515985979015168 118571099379011784113736688648896417641748464297615937576404566024103044751294464 cert22 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 303 1228 1694 := (.reject ⟨207, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 355713298138760788929616647841381321380584174555551417097690123686619030730309632 803469022129495137770981046170581301261101496891396417650688 cert24 = true := by
  decide +kernel
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 303 1228 1694 := (.reject ⟨785, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 355713298138760788930420116863510816518355155601721998398951225183510427147960320 6277101735386680763835789423207666416102355444464034512896 cert26 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 303 1228 1694 := (.reject ⟨881, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 355713298138760788930426393965246203199118991391145206065367327538954891182473216 562949953421312 cert28 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 303 1228 1694 := (.reject ⟨908, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 355713298138760788930426393965246203199118991391145206065367327539517841135894528 18889465931478580854784 cert30 = true := by
  decide +kernel
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 303 1228 1694 := (.reject ⟨352, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 355713298138760788930426393965246203199118991391145206065386217005449319716749312 9444732965739290427392 cert32 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 303 1228 1694 := (.reject ⟨909, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 355713298138760788930426393965246203199118991391145206065395661738415059007176704 383123885216472214589586756826262922132352914136498176 cert35 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 303 1228 1694 := (.reject ⟨803, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 355713298138760788930426394348370088415591205980731962852972957643099839553077248 191561942608236107294793378432474274180010523863547904 cert37 = true := by
  decide +kernel
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 303 1228 1694 := (.reject ⟨804, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 355713298138760788930426394539932031023827313275525341246761605595442229826027520 926336713898529563388567880069503262826159877325124551001286899731438627717120 cert39 = true := by
  decide +kernel
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 303 1228 1694 := (.reject ⟨910, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 356639634852659318493814962420001534286653473152850465759077266267505534863147008 50216813883093446110686315385661370014445071223845866700800 cert41 = true := by
  decide +kernel
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 303 1228 1694 := (.reject ⟨911, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 356639634852659318493865179233884627732764159468236127090406085111061247139250176 680564733841915612552976882997127020544 cert43 = true := by
  decide +kernel
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 303 1228 1694 := (.reject ⟨620, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 356639634852659318493865179233884627732764840032969968967333011860276110675673088 38685626227808871078952960 cert45 = true := by
  decide +kernel
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 303 1228 1694 := (.reject ⟨195, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 356639634852659318493865179233884627732764840032969968967333011860416848164028416 24519928653854221733733552434443632564127494088528232448 cert47 = true := by
  decide +kernel
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 303 1228 1694 := (.reject ⟨204, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 356639634852659318493865203753813281586986573766522403372279949760242803101663232 38685626227738502334775296 cert49 = true := by
  decide +kernel
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 303 1228 1694 := (.reject ⟨206, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 356639634852659318493865203753813281586986573766522403372279949760313171845840896 12259964326927110866866776217241159095177581111059415040 cert51 = true := by
  decide +kernel
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 303 1228 1694 := (.reject ⟨621, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 356639634852659318493865216013777608514097440633298620574753418710226149314658304 85070591730273301492073571791346335744 cert54 = true := by
  decide +kernel
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 303 1228 1694 := (.reject ⟨600, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 356639634852659318493865216013777608514097525703890350809369284553878007256711168 38685626229921032915910656 cert56 = true := by
  decide +kernel
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 303 1228 1694 := (.reject ⟨118, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 356639634852659318493865216013777608514097525703890350809369284553879106768338944 38685626229920483160096768 cert58 = true := by
  decide +kernel
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 303 1228 1694 := (.reject ⟨857, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 356639634852659318493865216013777608514097525703890350809369284553879656524152832 51422017416287688817342786954917203319396122030969304133926912 cert60 = true := by
  decide +kernel
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 303 1228 1694 := (.reject ⟨861, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 356639634852659318545287233430065297331440312658807554090079780354929027253796864 649037146002479683486245445435392 cert62 = true := by
  decide +kernel
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 303 1228 1694 := (.reject ⟨563, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 356639634852659318545287233430065297331440312659456591197396633808495339294949376 14474011154664524427946373126085988481658748083205109190558427920922545487872 cert64 = true := by
  decide +kernel
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 303 1228 1694 := (.reject ⟨564, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 356654108863813983069715179803191383319921971407539796267901566006496328436154368 324518592344052956703089424859136 cert66 = true := by
  decide +kernel
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 303 1228 1694 := (.reject ⟨862, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 356654108863813983069715179803191383319921971407864314821559992733279484456730624 13803492693581127574869511724554050904902217983026399340244981851881472 cert68 = true := by
  decide +kernel
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 303 1228 1694 := (.reject ⟨929, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 356654108877617475763296307378060895044476022312766532765900765843604532904329216 38723405161782890565992448 cert70 = true := by
  decide +kernel
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 303 1228 1694 := (.reject ⟨930, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 356654108877617475763296307378060895044476022312766532765938544775467490066038784 10384593755755281486980926062723072 cert72 = true := by
  decide +kernel
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 303 1228 1694 := (.reject ⟨569, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 356654108877617475763296307378060895044476022323151126483008200032528482724478976 822752278660603021077484591278675252530053559046709865078587392 cert74 = true := by
  decide +kernel
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 303 1228 1694 := (.reject ⟨572, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 356654108877617476586048586038663916121960613601826378974376132849318414398783488 5192296897220453858450429733502976 cert76 = true := by
  decide +kernel
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 303 1228 1694 := (.reject ⟨864, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 356654108877617476586048586038663916121960613607018675832910960477848910728003584 38685626230201408380993536 cert78 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 303 1228 1694 := (.reject ⟨199, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 356654108877617476586048586038663916121960613607018675832910960478130385704714240 105312291668557186697918027683670432318933781026779031187715260416 cert80 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 303 1228 1694 := (.reject ⟨209, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 356654108877617581898340254595850614039988297277450994728006361027241640015691776 52656145834278593348959013841835216159486233326504475560559771648 cert82 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 303 1228 1694 := (.reject ⟨212, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 356654108877617634554486088874443962999002139112667154175554061301797267171180544 485667223056432267729865476705879726660601709763034880312991788060955991234706407424 cert84 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 303 1228 1694 := (.reject ⟨981, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 486023877165309885364419962794754170623600711902147547467128656496027868568473305088 1645504557321206042154969182557350505021421491863499796752891904 cert86 = true := by
  decide +kernel
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 303 1228 1694 := (.reject ⟨982, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 486023877165309885366065467352075376665755681084704897972111392361661448431821914112 215679573337205118357336120696157045389097194065950809768762286276608 cert88 = true := by
  decide +kernel
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 303 1228 1694 := (.reject ⟨1070, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 486023877165310101045638804557193734001876377241750287069266772686241297260703907840 38686216525730292109934592 cert90 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 303 1228 1694 := (.reject ⟨1071, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 486023877165310101045638804557193734001876377241750287069266773276537107619409559552 22300745198530623180221344502568294910263296 cert92 = true := by
  decide +kernel
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 303 1228 1694 := (.reject ⟨700, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 486023877165310101045638804557193734001898677986948817692408308994809755980915539968 5575186299632655824069555798082023780777984 cert94 = true := by
  decide +kernel
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 303 1228 1694 := (.reject ⟨1072, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 486023877165310101045638804557193734001904253173248450348193692924377918071292035072 102844034832575377634685573909834406600106617832018674863570944 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 303 1228 1694 := (.reject ⟨1219, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 486023877165310101045741648592026309379538938747158284754755113915980016812751323136 38987857684823590697959424 cert98 = true := by
  decide +kernel
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 303 1228 1694 := (.reject ⟨396, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 486023877165310101045741648592026309379538938747158284754755416147434920470044999680 59285549689505892056868344324448208820874232148807968826887909241971455779930112 cert100 = true := by
  decide +kernel
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 303 1228 1694 := (.reject ⟨202, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 486083162714999606937798516936350757588359812979307092723543618430446971992420646912 1298074253319333137052557486587904 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 303 1228 1694 := (.reject ⟨565, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 486083162714999606937798516936350757588359812979308390797758252137354104616502951936 124330809102446660538845562036705210025114037699336929360116032908916104173066748166144 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 303 1228 1694 := (.reject ⟨1221, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 124816892265161660145783360553641560782702397512316237750913752475427228357749846835200 29642774844752946028434172162224104410437116074403984432786767735945694592106496 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 303 1228 1694 := (.reject ⟨1229, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 124816921907936504898729388987813723006806807949432312154898146576568734383511034658816 13479973333575319897333507543509815336818610896896516160485209407488 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 303 1228 1694 := (.reject ⟨1231, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 124816921907936504912209362321389042904140315492942127491716718787839020624062839783424 38685626229920070843236352 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 303 1228 1694 := (.reject ⟨1232, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 124816921907936504912209362321389042904140315492942127491716718787839020624200278736896 2787593149816327931377591014000978592530432 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 303 1228 1694 := (.reject ⟨693, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 124816921907936504912209362321389042904140318280535277308044611479803804705245466984448 11150372599265311609453485366244114157273088 cert114 = true := by
  decide +kernel
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 303 1228 1694 := (.reject ⟨694, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 124816921907936504912209362321389042904140329430907876573356182247662941029426219974656 89202980794122492604828499320513379428204544 cert116 = true := by
  decide +kernel
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 303 1228 1694 := (.reject ⟨697, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 124816921907936504912209362321389042904140418633888670695848748390536031622872243896320 44601490397061246321757062775216656416243712 cert118 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 303 1228 1694 := (.reject ⟨699, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 124816921907936504912209362321389042904140463235379067757095031461972576919595255857152 31082702275611665134711390509176302506278509424834232340029037241448698483216740253696 cert120 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 303 1228 1694 := (.reject ⟨704, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 155899624183548170046920752830565345410418972660213300097124030017795045482878591827968 38685626229920208282189824 cert122 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 303 1228 1694 := (.reject ⟨706, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 155899624183548170046920752830565345410418972660213300097124030017795045483153469734912 509258994083621521567111422102344540262867098416484062659035112377280951170754109950132224 cert124 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 303 1228 1694 := (.reject ⟨708, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 509414893707805069737158342855175105608277517389144275959132236368613119986317330015584256 497323236409786642155382248146820840100456150797347717440464015578785726932466779815936 cert126 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 303 1228 1694 := (.reject ⟨701, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 509912216944214856379313725103321926448377973539941623676572700345506279483329863391117312 38685626229919967764021248 cert128 = true := by
  decide +kernel
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 303 1228 1694 := (.reject ⟨1234, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 509912216944214856379313725103321926448377973539941623676572700345506279483329897750855680 5846006549323611672814778016491361998557134454784 cert130 = true := by
  decide +kernel
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 303 1228 1694 := (.reject ⟨773, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 509912216944214856379313725103321926448383819546490947288245515084837144615408521481027584 411376139330301510538742295639337626284369592638314899241435136 cert132 = true := by
  decide +kernel
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 303 1228 1694 := (.reject ⟨955, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 509912216944214856379313725514698065778685330085233242927583141330521111023803487318179840 14134776518227074636666380005943348126619871175043637291202769543745241088 cert134 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 303 1228 1694 := (.reject ⟨1692, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 509912216944214870514090243741772702445065336028581369547454316335472775996653097659138048 38685626231045833311125504 cert136 = true := by
  decide +kernel
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 303 1228 1694 := (.reject ⟨228, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 509912216944214870514090243741772702445065336028581369547454316335472775997778997565980672 38685626229919933404315648 cert138 = true := by
  decide +kernel
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 303 1228 1694 := (.reject ⟨49, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 509912216944214870514090243741772702445065336028581369547454316335472775997778997566013440 401734511064747568885490523085290689316176978365631613108224 cert140 = true := by
  decide +kernel
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 303 1228 1694 := (.reject ⟨52, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 509912216944214870514090243742174436956130083597466860070539606986103326746224695774838784 1276625665515300208303407104 cert142 = true := by
  decide +kernel
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 303 1228 1694 := (.reject ⟨923, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 509912216944214870514090243742174436956130083597466860070539608224043366031604970673963008 55213970774324510299478046898216203619608871816048718671220127194677248 cert144 = true := by
  decide +kernel
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 303 1228 1694 := (.reject ⟨1693, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 509912216944214870569304214516498947255608130495683063690148480001406458472905164464357376 38685626229928729497305088 cert146 = true := by
  decide +kernel
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 303 1228 1694 := (.reject ⟨129, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 509912216944214870569304214516498947255608130495683063690148480001406458472913960557379584 26328072917139296674479506920917608079762459476367197746982027264 cert148 = true := by
  decide +kernel
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 303 1228 1694 := (.reject ⟨131, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 509912216944214870569304240844571864394904804975189984607756559725180308610191774135123968 38687987413161368226889728 cert150 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 303 1228 1694 := (.reject ⟨132, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 509912216944214870569304240844571864394904804975189984607756559725182669793433208957730816 348449143727041025272121827930064052813824 cert152 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 303 1228 1694 := (.reject ⟨133, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 509912216944214870569304240844571864394904804975538433751483600711769165391443339606261760 1496577676626844588240573307387100042047608328290304 cert154 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 303 1228 1694 := (.reject ⟨134, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 509912216944214870569304240844571864396401382652165278339724173980470639203571014530269184 98079714615416886934934209737658473377829223753154822144 cert156 = true := by
  decide +kernel
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 303 1228 1694 := (.reject ⟨136, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 509912216944214870569304240844571962476115998069052213273933911600258390802874834280808448 27606985387162255149739023449108101809804435927367172450570030299480064 cert158 = true := by
  decide +kernel
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 303 1228 1694 := (.reject ⟨137, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 509912216944214870596911226231734217625855021518160315083738347488939937023524931176005632 15914343565113172548972231940698266883214596825515126958094847299266730134321001421340672 cert160 = true := by
  decide +kernel
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 303 1228 1694 := (.reject ⟨158, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 525826560509328043145883458172432484509069618343675442041833194749521040927925999193063424 162259315514839593311511414571008 cert162 = true := by
  decide +kernel
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 303 1228 1694 := (.reject ⟨168, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 525826560509328043145883458172432484509069618343675442041995454026350254291317577203351552 38685626229924331450793984 cert164 = true := by
  decide +kernel
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 303 1228 1694 := (.reject ⟨205, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 525826560509328043145883458172432484509069618343675442041995454026350254291321975249862656 38685626234423533031653376 cert166 = true := by
  decide +kernel
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 303 1228 1694 := (.reject ⟨340, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 525826560509328043145883458172432484509069618343675442041995454026350254295825574877233152 713623846352979940567828610954667501595656192 cert168 = true := by
  decide +kernel
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 303 1228 1694 := (.reject ⟨341, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 525826560509328043145883458172432484509069619057299288394975394555493239020573143068606464 12855504354071922204335696738729300858863250180182276086693888 cert170 = true := by
  decide +kernel
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 303 1228 1694 := (.reject ⟨343, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 525826560509328043145883458185287988863141541261634985133704695375670862970835485751017472 40564857892929570767827906854912 cert172 = true := by
  decide +kernel
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 303 1228 1694 := (.reject ⟨53, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683380253589504 38685626229919934478024704 cert174 = true := by
  decide +kernel
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 303 1228 1694 := (.reject ⟨62, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683381327331328 38685626229919937699250176 cert176 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 303 1228 1694 := (.reject ⟨100, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683385622298624 38685626229919933941153792 cert178 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 303 1228 1694 := (.reject ⟨99, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683386159169536 38685626229919933412671488 cert180 = true := by
  decide +kernel
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 303 1228 1694 := (.reject ⟨101, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683386167558144 39290089139727247991635968 cert182 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 303 1228 1694 := (.reject ⟨156, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260195482629221490700754911232 127314748520905380391777855525586135065716774604121015664758778123334457465128477540745216 cert184 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 303 1228 1694 := (.reject ⟨345, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874123928858315865756000798504038280131460456699244891373568 38685626229919933406380032 cert186 = true := by
  decide +kernel
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 303 1228 1694 := (.reject ⟨367, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874123928858315865756000798504038280131460456699244893470720 5070641086539147525920217104384 cert188 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 303 1228 1694 := (.reject ⟨368, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874123928858315865756000798509108882532373374305231706292224 2535339886082688722926810693632 cert190 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 303 1228 1694 := (.reject ⟨369, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874123928858315865756000798511644183732829833108225112702976 158495010654758595120492183552 cert192 = true := by
  decide +kernel
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 303 1228 1694 := (.reject ⟨370, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874123928858315865756000798511802640057858361783412200603648 11417981541647679048504973381825881024466255872 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 303 1228 1694 := (.reject ⟨371, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874123928858327283737542446190851106345613957744503262576640 766247770432944429179173513613840218039289494496083968 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 303 1228 1694 := (.reject ⟨143, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874124695106097716681971625364364681500205767114064354377728 116056878685256200585478144 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 303 1228 1694 := (.reject ⟨144, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874124695106097716681971625364364758871458222450331535572992 193428131140592467766673408 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 303 1228 1694 := (.reject ⟨372, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874124695106097716681971625364364913613963133122865897963520 862718293348820473429344482784628181556388660206924549315248932257792 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 303 1228 1694 := (.reject ⟨395, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 653141309030233423538524032004222945168535442199466599806920753535135261452518181425938432 38685626229955117776371712 cert204 = true := by
  decide +kernel
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 303 1228 1694 := (.reject ⟨188, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 653141309030233423538524032004222945168535442199466599806920753535135261452553365798027264 38685626229919950584152064 cert206 = true := by
  decide +kernel
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 303 1228 1694 := (.reject ⟨109, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 653141309030233423538524032004222945168535442199466599806920753535135261452553382977896448 7237005577332262213973186563042994240829374041602573938092328920427974885376 cert208 = true := by
  decide +kernel
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 303 1228 1694 := (.reject ⟨189, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 653141309030240660544101364266436918355098485193707429180962356070387727551553877548498944 41103477869149191753695232 cert210 = true := by
  decide +kernel
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 303 1228 1694 := (.reject ⟨208, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 653141309030240660544101364266436918355098485193707429180962356072805579190783135897911296 3213876088517980551083924184682325243730032217485519074885632 cert212 = true := by
  decide +kernel
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 303 1228 1694 := (.reject ⟨453, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 653141309030240660544101364269650794443616465744791353365644681277849985178348721568514048 38685626374035121480138752 cert214 = true := by
  decide +kernel
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 303 1228 1694 := (.reject ⟨117, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 653141309030240660544101364269650794443616465744791353365644681277849985322463909644369920 38685628535762942617976832 cert216 = true := by
  decide +kernel
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 303 1228 1694 := (.reject ⟨278, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 653141309030240660544101364269650794443616465744791353365644681277849987628306918858063872 7957171782556586274486115970349133441607298412757563479047423668976178182120536132288512 cert219 = true := by
  decide +kernel
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 303 1228 1694 := (.reject ⟨289, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 661098480812797246818587480239999927885223764157548916844692104908140539580507452866592768 38685921377825181476585472 cert221 = true := by
  decide +kernel
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 303 1228 1694 := (.reject ⟨462, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 661098480812797246818587480239999927885223764157548916844692104908140834728412632219418624 38685626265948799142723584 cert223 = true := by
  decide +kernel
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 303 1228 1694 := (.reject ⟨260, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 661098480812797246818587480239999927885223764157548916844692104908140834764441429238382592 2514565704800680551922008064 cert225 = true := by
  decide +kernel
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 303 1228 1694 := (.reject ⟨262, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 661098480812797246818587480239999927885223764157548916844692107384020913335201979036631040 6427752177035961102167848369364650448774438205051173464965120 cert227 = true := by
  decide +kernel
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 303 1228 1694 := (.reject ⟨485, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 661098480812797246818587480246427680062259725259716765214056757794109725310333150377836544 248661618204893321077691124073410420050228075398673858720232027132205978426268811526144 cert229 = true := by
  decide +kernel
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 303 1228 1694 := (.reject ⟨540, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065603072 38685626229920002123760640 cert231 = true := by
  decide +kernel
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 303 1228 1694 := (.reject ⟨39, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065604096 38685626229920002123760128 cert233 = true := by
  decide +kernel
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 303 1228 1694 := (.reject ⟨38, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065604608 38685626229920002123761664 cert235 = true := by
  decide +kernel
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 303 1228 1694 := (.reject ⟨40, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065606656 38685626229920002123763712 cert237 = true := by
  decide +kernel
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 303 1228 1694 := (.reject ⟨41, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065610752 38685626229920002123767808 cert239 = true := by
  decide +kernel
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 303 1228 1694 := (.reject ⟨541, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065618944 38685663123408149542862848 cert241 = true := by
  decide +kernel
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 303 1228 1694 := (.reject ⟨544, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556341952327564484722176 1989292945639146568621528992587283360401824603189390869761855946258264217970135625891840 cert243 = true := by
  decide +kernel
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 303 1228 1694 := (.reject ⟨545, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 663336435376641286708286700363088373842711777938304829942538845690128979940377697986854400 254629497041810760783555711051172270131433549208242031329517556207983288700337090396684288 cert245 = true := by
  decide +kernel
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 303 1228 1694 := (.reject ⟨557, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 917965932418452047491842411414260643974145327146546861272056401859426642410794786259779072 3291009114642412084309938365114701010004157357497079728820977664 cert247 = true := by
  decide +kernel
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 303 1228 1694 := (.reject ⟨687, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 917965932418452047491842414705269758616557411456485226386757411824898373677954512956997120 696898287454082011858617425940263420821504 cert249 = true := by
  decide +kernel
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 303 1228 1694 := (.reject ⟨688, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 917965932418452047491842414705269758616557411457182124674211493798071364873974774254059008 42535295865155993559151745931094786048 cert251 = true := by
  decide +kernel
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 303 1228 1694 := (.reject ⟨743, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 917965932418452047491842414705269758616557411457182167209507358915379297795800703225085440 38685626247934400633241600 cert253 = true := by
  decide +kernel
/-- The coverage subtree at node 255; `checked255` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert255 : Certificate 303 1228 1694 := (.reject ⟨805, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked255 : Certificate.checkMask projection candidates clauses 917965932418452047491842414705269758616557411457182167209507358915379297813815101734567424 39894552049534631298465792 cert255 = true := by
  decide +kernel
/-- The coverage subtree at node 257; `checked257` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert257 : Certificate 303 1228 1694 := (.reject ⟨399, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked257 : Certificate.checkMask projection candidates clauses 917965932418452047491842414705269758616557411457182167209507358916588223633429730909273600 107839786668602559178668060348078522694548616375788519844416564756480 cert257 = true := by
  decide +kernel
/-- The coverage subtree at node 259; `checked259` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert259 : Certificate 303 1228 1694 := (.reject ⟨808, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked259 : Certificate.checkMask projection candidates clauses 917965932418452047491950254491938361175736079517530245732201907494278385923354145350270464 11692013098647223345629517347356494077249584103424 cert259 = true := by
  decide +kernel
/-- The coverage subtree at node 261; `checked261` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert261 : Certificate 303 1228 1694 := (.reject ⟨777, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked261 : Certificate.checkMask projection candidates clauses 917965932418452047491950254491938361175747771530628892955547536972940116187511392810614272 748288838313422294120286673036363135983839585763328 cert261 = true := by
  decide +kernel
/-- The coverage subtree at node 263; `checked263` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert263 : Certificate 303 1228 1694 := (.reject ⟨809, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked263 : Certificate.checkMask projection candidates clauses 917965932418452047491950254491938361176496060368942315249667823607290853093575230272617984 1532495540865888858358347027188994809848659124307361792 cert263 = true := by
  decide +kernel
/-- The coverage subtree at node 265; `checked265` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert265 : Certificate 303 1228 1694 := (.reject ⟨812, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked265 : Certificate.checkMask projection candidates clauses 917965932418452047491950254491938362708991601234831173608014850757600036712314352456220160 25711008708143844408671393477458601679040874130444687488581632 cert265 = true := by
  decide +kernel
/-- The coverage subtree at node 267; `checked267` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert267 : Certificate 303 1228 1694 := (.reject ⟨814, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked267 : Certificate.checkMask projection candidates clauses 917965932418452047491950254517649371417135445643502567085473452397955284612839037821042176 220855883097298041197912187592864814478435487148137995995120777285337088 cert267 = true := by
  decide +kernel
/-- The coverage subtree at node 269; `checked269` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert269 : Certificate 303 1228 1694 := (.reject ⟨279, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked269 : Certificate.checkMask projection candidates clauses 917965932418452047712806137614947412615047633236367381563908939507407654378039812982619648 6739986666787659948666753771754907668409324791261373040278026321920 cert269 = true := by
  decide +kernel
/-- The coverage subtree at node 271; `checked271` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert271 : Certificate 303 1228 1694 := (.reject ⟨500, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked271 : Certificate.checkMask projection candidates clauses 917965932418452047712812877601614200274996299990139136471577348793513289521160088885181952 38685626806380754427183104 cert271 = true := by
  decide +kernel
/-- The coverage subtree at node 273; `checked273` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert273 : Certificate 303 1228 1694 := (.reject ⟨286, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked273 : Certificate.checkMask projection candidates clauses 917965932418452047712812877601614200274996299990139136471577348793513290097620841188605440 3978585891278293137243057985174566720803649206378781739523711853830902206020269128024064 cert273 = true := by
  decide +kernel
/-- The coverage subtree at node 275; `checked275` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert275 : Certificate 303 1228 1694 := (.reject ⟨815, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked275 : Certificate.checkMask projection candidates clauses 921944518309730340850055935586788766995799949196517918211101060608658566073721108192869888 1852673427797059126777135760139006525652319754650249063316947574046612197998592 cert275 = true := by
  decide +kernel
/-- The coverage subtree at node 277; `checked277` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert277 : Certificate 303 1228 1694 := (.reject ⟨906, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked277 : Certificate.checkMask projection candidates clauses 921944518311583014277852994713565902755938955722170237965751309633289887417847718267108864 1427247692705959881096971595679415138506506240 cert277 = true := by
  decide +kernel
/-- The coverage subtree at node 279; `checked279` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert279 : Certificate 303 1228 1694 := (.reject ⟨570, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked279 : Certificate.checkMask projection candidates clauses 921944518311583014277852994713565902755938957149417930671711190691575856867342854649855488 340282366920977149089604527433891971072 cert279 = true := by
  decide +kernel
/-- The coverage subtree at node 281; `checked281` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert281 : Certificate 303 1228 1694 := (.reject ⟨616, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked281 : Certificate.checkMask projection candidates clauses 921944518311583014277852994713565902755938957149418270954078111630039320241950286418066944 1361129467683792539479728349729196605440 cert281 = true := by
  decide +kernel
/-- The coverage subtree at node 283; `checked283` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert283 : Certificate 303 1228 1694 := (.reject ⟨707, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked283 : Certificate.checkMask projection candidates clauses 921944518311583014277852994713565902755938957149419632083545795383893173740380013490912768 57896044618658097711785492504343953926634992332820320705355021923958688579584 cert283 = true := by
  decide +kernel
/-- The coverage subtree at node 285; `checked285` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert285 : Certificate 303 1228 1694 := (.reject ⟨916, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked285 : Certificate.checkMask projection candidates clauses 921944518311640910322471652811277688248443301103346267075878615665912902532383970055732736 231584178474632390847141970017375815706539969331281166764541397935828383039488 cert285 = true := by
  decide +kernel
/-- The coverage subtree at node 287; `checked287` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert287 : Certificate 303 1228 1694 := (.reject ⟨959, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked287 : Certificate.checkMask projection candidates clauses 921944518311872494500946285202124830218460676919052807045209896793991817700399796315012608 3450873173395281893717377931138512726225554524770819507501264235659264 cert287 = true := by
  decide +kernel
/-- The coverage subtree at node 289; `checked289` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert289 : Certificate 303 1228 1694 := (.reject ⟨974, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked289 : Certificate.checkMask projection candidates clauses 921944518311872494504397158375520112112178054850191319771435451280077010977981058426912256 3064991081731777716716694054339303993467398246490963968 cert289 = true := by
  decide +kernel
/-- The coverage subtree at node 291; `checked291` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert291 : Certificate 303 1228 1694 := (.reject ⟨1035, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked291 : Certificate.checkMask projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580695378215459302794116608 38685635453292038978535424 cert291 = true := by
  decide +kernel
/-- The coverage subtree at node 293; `checked293` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert293 : Certificate 303 1228 1694 := (.reject ⟨310, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked293 : Certificate.checkMask projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580695387438831339648892416 38685644676664075833311232 cert293 = true := by
  decide +kernel
/-- The coverage subtree at node 295; `checked295` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert295 : Certificate 303 1228 1694 := (.reject ⟨311, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked295 : Certificate.checkMask projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580695405885575413358444032 441711766194596082395824375185729628956870974257590365760321552446914560 cert295 = true := by
  decide +kernel
/-- The coverage subtree at node 297; `checked297` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert297 : Certificate 303 1228 1694 := (.reject ⟨315, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked297 : Certificate.checkMask projection candidates clauses 921944518311872494946108924570116197572993511767698665445000479799600145415976963681598976 2722258935367546393333226779456269451264 cert297 = true := by
  decide +kernel
/-- The coverage subtree at node 299; `checked299` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert299 : Certificate 303 1228 1694 := (.reject ⟨316, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked299 : Certificate.checkMask projection candidates clauses 921944518311872494946108924570116197572993511767701387703935847307307852412836417827290624 883423532389192164791648750371459257913741948476495105290723102770069504 cert299 = true := by
  decide +kernel
/-- The coverage subtree at node 301; `checked301` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert301 : Certificate 303 1228 1694 := (.reject ⟨972, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked301 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600512 38685626229920002123759680 cert301 = true := by
  decide +kernel
/-- The coverage subtree at node 303; `checked303` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert303 : Certificate 303 1228 1694 := (.reject ⟨973, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked303 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600576 38685626301977596161687552 cert303 = true := by
  decide +kernel
/-- The coverage subtree at node 305; `checked305` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert305 : Certificate 303 1228 1694 := (.reject ⟨977, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked305 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528512 38685626229920002123759648 cert305 = true := by
  decide +kernel
/-- The coverage subtree at node 307; `checked307` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert307 : Certificate 303 1228 1694 := (.reject ⟨978, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked307 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528544 3533694129556768659166595001485837031654967793789923542473132404708999168 cert307 = true := by
  decide +kernel
/-- The coverage subtree at node 309; `checked309` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert309 : Certificate 303 1228 1694 := (.reject ⟨1036, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked309 : Certificate.checkMask projection candidates clauses 921944518311872499363226586516077021531237263624997677272645589496355247788909515096768096 38685700016896296961966080 cert309 = true := by
  decide +kernel
/-- The coverage subtree at node 311; `checked311` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert311 : Certificate 303 1228 1694 := (.reject ⟨1053, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked311 : Certificate.checkMask projection candidates clauses 921944518311872499363226586516077021531237263624997677272645589496355321575885809934974560 14821387422376473014217086081112052205218558037201992235736196982932882717671424 cert311 = true := by
  decide +kernel
/-- The coverage subtree at node 313; `checked313` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert313 : Certificate 303 1228 1694 := (.reject ⟨1083, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked313 : Certificate.checkMask projection candidates clauses 921944518326693886785603059530294107612349315830216235309847581693405892328898690528886368 1766847064778384329583297500742918515827483896914304584351526203416379392 cert313 = true := by
  decide +kernel
/-- The coverage subtree at node 315; `checked315` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert315 : Certificate 303 1228 1694 := (.reject ⟨1096, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked315 : Certificate.checkMask projection candidates clauses 921944518326693888552450124308678437195646816573134751137331478569024850450504891821506144 110427941548649020598956093796432407239217743593411811112520389704548352 cert315 = true := by
  decide +kernel
/-- The coverage subtree at node 317; `checked317` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert317 : Certificate 303 1228 1694 := (.reject ⟨1105, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked317 : Certificate.checkMask projection candidates clauses 921944518326693888662878065857327457794602910369567158376549222123751035333105279402294880 23945242826029513411849172337909207223962800907878400 cert317 = true := by
  decide +kernel
/-- The coverage subtree at node 319; `checked319` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert319 : Certificate 303 1228 1694 := (.reject ⟨795, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked319 : Certificate.checkMask projection candidates clauses 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413664 38685626229920002123759617 cert319 = true := by
  decide +kernel
/-- The coverage subtree at node 321; `checked321` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert321 : Certificate 303 1228 1694 := (.reject ⟨0, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked321 : Certificate.checkMask projection candidates clauses 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413665 904625697166532776746648320380374280103671755200355592184492295063945084928 cert321 = true := by
  decide +kernel
/-- The coverage subtree at node 323; `checked323` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert323 : Certificate 303 1228 1694 := (.reject ⟨1143, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked323 : Certificate.checkMask projection candidates clauses 921944518326694793288575232390104204466868533569876775460153594739881174589523140007738977 95780971304118053647396689235579950206091197260234752 cert323 = true := by
  decide +kernel
/-- The coverage subtree at node 325; `checked325` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert325 : Certificate 303 1228 1694 := (.reject ⟨1165, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked325 : Certificate.checkMask projection candidates clauses 921944518326694793288575232390104204562649504873994829107550283936775498565694335144214113 2596148467953040044185250288369664 cert325 = true := by
  decide +kernel
/-- The coverage subtree at node 327; `checked327` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert327 : Certificate 303 1228 1694 := (.reject ⟨1167, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked327 : Certificate.checkMask projection candidates clauses 921944518326694793288575232390104204562649504873994829110146432366042912379959583308824161 431359146674410236714672241392314090778194349446275389617659887747072 cert327 = true := by
  decide +kernel
/-- The coverage subtree at node 335; `checked335` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert335 : Certificate 303 1228 1694 := (.reject ⟨73, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked335 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711192448998775285328023942823738403907376692002688589545752256615350528 cert335 = true := by
  decide +kernel
/-- The coverage subtree at node 338; `checked338` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert338 : Certificate 303 1228 1694 := (.reject ⟨102, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked338 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217379024092769 7410693711189079005441891498049609446852526453542487359635771974192120828330240 cert338 = true := by
  decide +kernel
/-- The coverage subtree at node 358; `checked358` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert358 : Certificate 303 1228 1694 := (.reject ⟨456, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked358 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735603499137321732910835094584217091260800 cert358 = true := by
  decide +kernel
/-- The coverage subtree at node 367; `checked367` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert367 : Certificate 303 1228 1694 := (.reject ⟨681, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked367 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 1018580183933869569559647554719707309465838182323160519255447140517740194051842337713504640 cert367 = true := by
  decide +kernel
/-- The coverage subtree at node 369; `checked369` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert369 : Certificate 303 1228 1694 := (.reject ⟨60, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked369 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657351777 1018580183933869569559647554719707309465838182323160519255447140517740194051842337713766784 cert369 = true := by
  decide +kernel
/-- The coverage subtree at node 398; `checked398` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert398 : Certificate 303 1228 1694 := (.reject ⟨1619, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked398 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 7129695094403690219746312006650386259028372043164348465634323531318312449235070003197329792 cert398 = true := by
  decide +kernel
/-- The coverage subtree at node 400; `checked400` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert400 : Certificate 303 1228 1694 := (.reject ⟨153, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked400 : Certificate.checkMask projection candidates clauses 4996016470995666965825901338348868330732275297824145543194687662587272945098803758024670817 3055623141734718047209420629831629936925435255832475964445119382346107091764884532098056576 cert400 = true := by
  decide +kernel
/-- The coverage subtree at node 402; `checked402` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert402 : Certificate 303 1228 1694 := (.reject ⟨1667, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked402 : Certificate.checkMask projection candidates clauses 4996016470995666965825901338348868330732275297824145543277764412323830187155291699292192353 11203767047072662392283203383469142581131308830496220966906604430027075048761743415564124544 cert402 = true := by
  decide +kernel
/-- The coverage subtree at node 421; `checked421` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert421 : Certificate 303 1228 1694 := (.split ⟨115, of_decide_eq_true rfl⟩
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
(.reject ⟨503, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨413, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩)))))
(.reject ⟨393, of_decide_eq_true rfl⟩))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨458, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩))
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨539, of_decide_eq_true rfl⟩)
(.accept ⟨548, of_decide_eq_true rfl⟩)))))
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨405, of_decide_eq_true rfl⟩)
(.accept ⟨414, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨486, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩)))))
(.reject ⟨393, of_decide_eq_true rfl⟩))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨459, of_decide_eq_true rfl⟩)
(.accept ⟨468, of_decide_eq_true rfl⟩))
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨540, of_decide_eq_true rfl⟩)
(.accept ⟨549, of_decide_eq_true rfl⟩)))))
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
(.reject ⟨503, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨394, of_decide_eq_true rfl⟩)))
(.reject ⟨920, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked421 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853786 cert421 = true := by
  decide +kernel
/-- The coverage subtree at node 422; `checked422` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert422 : Certificate 303 1228 1694 := (.split ⟨277, of_decide_eq_true rfl⟩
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨391, of_decide_eq_true rfl⟩))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨391, of_decide_eq_true rfl⟩))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
(.reject ⟨503, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨897, of_decide_eq_true rfl⟩)
(.accept ⟨927, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨954, of_decide_eq_true rfl⟩)
(.accept ⟨984, of_decide_eq_true rfl⟩)))))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨898, of_decide_eq_true rfl⟩)
(.accept ⟨928, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨955, of_decide_eq_true rfl⟩)
(.accept ⟨985, of_decide_eq_true rfl⟩)))))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
(.reject ⟨503, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨394, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩)))
(.reject ⟨392, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked422 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781859 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853784 cert422 = true := by
  decide +kernel
/-- The coverage subtree at node 420; `checked420` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert420 : Certificate 303 1228 1694 := .split ⟨1, of_decide_eq_true rfl⟩ cert421 cert422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked420 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853784 cert420 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853784 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781859 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853786 ⟨1, of_decide_eq_true rfl⟩ cert421 cert422 (by decide +kernel) checked421 checked422
/-- The coverage subtree at node 423; `checked423` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert423 : Certificate 303 1228 1694 := (.split ⟨212, of_decide_eq_true rfl⟩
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨476, of_decide_eq_true rfl⟩)
(.accept ⟨557, of_decide_eq_true rfl⟩))))
(.reject ⟨394, of_decide_eq_true rfl⟩)))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨477, of_decide_eq_true rfl⟩)
(.accept ⟨558, of_decide_eq_true rfl⟩))))
(.reject ⟨394, of_decide_eq_true rfl⟩)))
(.reject ⟨503, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨963, of_decide_eq_true rfl⟩))
(.reject ⟨920, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked423 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781865 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853776 cert423 = true := by
  decide +kernel
/-- The coverage subtree at node 419; `checked419` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert419 : Certificate 303 1228 1694 := .split ⟨3, of_decide_eq_true rfl⟩ cert420 cert423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked419 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853776 cert419 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853776 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781865 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853784 ⟨3, of_decide_eq_true rfl⟩ cert420 cert423 (by decide +kernel) checked420 checked423
/-- The coverage subtree at node 424; `checked424` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert424 : Certificate 303 1228 1694 := (.reject ⟨1085, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked424 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890546154633208687584354434590289095868001 3055638683085975270701402240130991998108684640898477782261011552909272750413804248012767632 cert424 = true := by
  decide +kernel
/-- The coverage subtree at node 418; `checked418` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert418 : Certificate 303 1228 1694 := .split ⟨118, of_decide_eq_true rfl⟩ cert419 cert424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked418 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782261011552909272750413804248012767632 cert418 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782261011552909272750413804248012767632 13144160376333611310899684091986380974938148872487890546154633208687584354434590289095868001 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853776 ⟨118, of_decide_eq_true rfl⟩ cert419 cert424 (by decide +kernel) checked419 checked424
/-- The coverage subtree at node 425; `checked425` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert425 : Certificate 303 1228 1694 := (.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨360, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨361, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨366, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨321, of_decide_eq_true rfl⟩)
(.accept ⟨322, of_decide_eq_true rfl⟩))
(.reject ⟨920, of_decide_eq_true rfl⟩))
(.reject ⟨355, of_decide_eq_true rfl⟩))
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
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨503, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩)))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked425 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209746191089487097040724606561 3055638683085975270701402240130991998108684640898477782261011552904437047135345731313942928 cert425 = true := by
  decide +kernel
/-- The coverage subtree at node 417; `checked417` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert417 : Certificate 303 1228 1694 := .split ⟨82, of_decide_eq_true rfl⟩ cert418 cert425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked417 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782261011552904437047135345731313942928 cert417 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782261011552904437047135345731313942928 13144160376333611310899684091986380974938148872487890545822326209746191089487097040724606561 3055638683085975270701402240130991998108684640898477782261011552909272750413804248012767632 ⟨82, of_decide_eq_true rfl⟩ cert418 cert425 (by decide +kernel) checked418 checked425
/-- The coverage subtree at node 426; `checked426` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert426 : Certificate 303 1228 1694 := (.reject ⟨845, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked426 : Certificate.checkMask projection candidates clauses 13144175917684749116732251447681635563089402011742602962938496224240633297442920165693767265 3055623141734837464868834884435737409957431501643765365144841538405159135901064089645957520 cert426 = true := by
  decide +kernel
/-- The coverage subtree at node 416; `checked416` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert416 : Certificate 303 1228 1694 := .split ⟨283, of_decide_eq_true rfl⟩ cert417 cert426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked416 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837464868834884435737409957431501643765365144841538405159135901064089645957520 cert416 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837464868834884435737409957431501643765365144841538405159135901064089645957520 13144175917684749116732251447681635563089402011742602962938496224240633297442920165693767265 3055638683085975270701402240130991998108684640898477782261011552904437047135345731313942928 ⟨283, of_decide_eq_true rfl⟩ cert417 cert426 (by decide +kernel) checked417 checked426
/-- The coverage subtree at node 427; `checked427` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert427 : Certificate 303 1228 1694 := (.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1108, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1110, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1114, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1115, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.reject ⟨1116, of_decide_eq_true rfl⟩)
(.split ⟨295, of_decide_eq_true rfl⟩
(.reject ⟨1117, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1323, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1030, of_decide_eq_true rfl⟩)
(.accept ⟨1089, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1144, of_decide_eq_true rfl⟩)
(.accept ⟨1203, of_decide_eq_true rfl⟩)))))
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1031, of_decide_eq_true rfl⟩)
(.accept ⟨1090, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1145, of_decide_eq_true rfl⟩)
(.accept ⟨1204, of_decide_eq_true rfl⟩)))))
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
(.reject ⟨503, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1040, of_decide_eq_true rfl⟩)
(.accept ⟨1100, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1154, of_decide_eq_true rfl⟩)
(.accept ⟨1214, of_decide_eq_true rfl⟩)))))
(.reject ⟨503, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨963, of_decide_eq_true rfl⟩))))))))
(.reject ⟨1085, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked427 : Certificate.checkMask projection candidates clauses 13144160376333611317967072351099918293271338875459564609132261797243831218695063329196260961 3055623141734837457801446625322200091624241498672091301834905950902683303414639284475478416 cert427 = true := by
  decide +kernel
/-- The coverage subtree at node 415; `checked415` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert415 : Certificate 303 1228 1694 := .split ⟨242, of_decide_eq_true rfl⟩ cert416 cert427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked415 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241498672091301834905950902683303414639284475478416 cert415 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241498672091301834905950902683303414639284475478416 13144160376333611317967072351099918293271338875459564609132261797243831218695063329196260961 3055623141734837464868834884435737409957431501643765365144841538405159135901064089645957520 ⟨242, of_decide_eq_true rfl⟩ cert416 cert427 (by decide +kernel) checked416 checked427
/-- The coverage subtree at node 428; `checked428` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert428 : Certificate 303 1228 1694 := (.reject ⟨185, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked428 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208656116211826273 3055623141734837457801446625322200091624241498672091301834905950902683303414621692289434000 cert428 = true := by
  decide +kernel
/-- The coverage subtree at node 414; `checked414` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert414 : Certificate 303 1228 1694 := .split ⟨44, of_decide_eq_true rfl⟩ cert415 cert428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked414 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241498672091301834905950902683303414621692289434000 cert414 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241498672091301834905950902683303414621692289434000 13144160376333611310899684091986380974938148872487890545822326209741355386208656116211826273 3055623141734837457801446625322200091624241498672091301834905950902683303414639284475478416 ⟨44, of_decide_eq_true rfl⟩ cert415 cert428 (by decide +kernel) checked415 checked428
/-- The coverage subtree at node 429; `checked429` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert429 : Certificate 303 1228 1694 := (.reject ⟨227, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked429 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148875342385931234245971857927325107628796791275105 3055623141734837457801446625322200091624241495817595916422986188786111364515631419523940752 cert429 = true := by
  decide +kernel
/-- The coverage subtree at node 413; `checked413` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert413 : Certificate 303 1228 1694 := .split ⟨151, of_decide_eq_true rfl⟩ cert414 cert429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked413 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241495817595916422986188786111364515631419523940752 cert413 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241495817595916422986188786111364515631419523940752 13144160376333611310899684091986380974938148875342385931234245971857927325107628796791275105 3055623141734837457801446625322200091624241498672091301834905950902683303414621692289434000 ⟨151, of_decide_eq_true rfl⟩ cert414 cert429 (by decide +kernel) checked414 checked429
/-- The coverage subtree at node 430; `checked430` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert430 : Certificate 303 1228 1694 := (.reject ⟨234, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked430 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326210360325405851328661475343969 3055623141734837457801446625322200091624241495817595916422986188167141344872941282074378640 cert430 = true := by
  decide +kernel
/-- The coverage subtree at node 412; `checked412` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert412 : Certificate 303 1228 1694 := .split ⟨89, of_decide_eq_true rfl⟩ cert413 cert430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked412 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241495817595916422986188167141344872941282074378640 cert412 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241495817595916422986188167141344872941282074378640 13144160376333611310899684091986380974938148872487890545822326210360325405851328661475343969 3055623141734837457801446625322200091624241495817595916422986188786111364515631419523940752 ⟨89, of_decide_eq_true rfl⟩ cert413 cert430 (by decide +kernel) checked413 checked430
/-- The coverage subtree at node 431; `checked431` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert431 : Certificate 303 1228 1694 := (.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨242, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨256, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨920, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1110, of_decide_eq_true rfl⟩)
(.split ⟨283, of_decide_eq_true rfl⟩
(.reject ⟨1116, of_decide_eq_true rfl⟩)
(.split ⟨295, of_decide_eq_true rfl⟩
(.reject ⟨1117, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨1320, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1323, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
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
(.reject ⟨503, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨1085, of_decide_eq_true rfl⟩))
(.reject ⟨354, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨215, of_decide_eq_true rfl⟩))
(.reject ⟨214, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.accept ⟨1223, of_decide_eq_true rfl⟩)
(.reject ⟨365, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.accept ⟨1224, of_decide_eq_true rfl⟩)
(.accept ⟨1226, of_decide_eq_true rfl⟩))
(.reject ⟨503, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨963, of_decide_eq_true rfl⟩)))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked431 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386217645723280522849 3055623141734837457801446625322200091624241495817595916422986188167141344863934082819637648 cert431 = true := by
  decide +kernel
/-- The coverage subtree at node 411; `checked411` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert411 : Certificate 303 1228 1694 := .split ⟨53, of_decide_eq_true rfl⟩ cert412 cert431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked411 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241495817595916422986188167141344863934082819637648 cert411 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241495817595916422986188167141344863934082819637648 13144160376333611310899684091986380974938148872487890545822326209741355386217645723280522849 3055623141734837457801446625322200091624241495817595916422986188167141344872941282074378640 ⟨53, of_decide_eq_true rfl⟩ cert412 cert431 (by decide +kernel) checked412 checked431
/-- The coverage subtree at node 432; `checked432` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert432 : Certificate 303 1228 1694 := (.reject ⟨1147, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked432 : Certificate.checkMask projection candidates clauses 13144160376333614929402472758117487961531430393985010960509347011008981619258138771311083105 3055623141734833839298657959191093105030959974320475501735965386899515111814433835534336400 cert432 = true := by
  decide +kernel
/-- The coverage subtree at node 410; `checked410` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert410 : Certificate 303 1228 1694 := .split ⟨251, of_decide_eq_true rfl⟩ cert411 cert432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked410 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734833839298657959191093105030959974320475501735965386899515111814433835534336400 cert410 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734833839298657959191093105030959974320475501735965386899515111814433835534336400 13144160376333614929402472758117487961531430393985010960509347011008981619258138771311083105 3055623141734837457801446625322200091624241495817595916422986188167141344863934082819637648 ⟨251, of_decide_eq_true rfl⟩ cert411 cert432 (by decide +kernel) checked411 checked432
/-- The coverage subtree at node 433; `checked433` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert433 : Certificate 303 1228 1694 := (.reject ⟨1119, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked433 : Certificate.checkMask projection candidates clauses 13144160376333727102988921408181804545923157560395743815806991850305394843792646437155421793 3055623141734718047209420642995669534045951286412622231751299746335475654230425922404696464 cert433 = true := by
  decide +kernel
/-- The coverage subtree at node 409; `checked409` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert409 : Certificate 303 1228 1694 := .split ⟨256, of_decide_eq_true rfl⟩ cert410 cert433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked409 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734718047209420642995669534045951286412622231751299746335475654230425922404696464 cert409 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734718047209420642995669534045951286412622231751299746335475654230425922404696464 13144160376333727102988921408181804545923157560395743815806991850305394843792646437155421793 3055623141734833839298657959191093105030959974320475501735965386899515111814433835534336400 ⟨256, of_decide_eq_true rfl⟩ cert410 cert433 (by decide +kernel) checked410 checked433
/-- The coverage subtree at node 434; `checked434` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert434 : Certificate 303 1228 1694 := (.reject ⟨965, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked434 : Certificate.checkMask projection candidates clauses 13144160376333611310899684105150417433507797209727644006281130249603242311277277430814654049 3055623141734718047209420629831633075476302949172868771292495706473588729161787015615824272 cert434 = true := by
  decide +kernel
/-- The coverage subtree at node 408; `checked408` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert408 : Certificate 303 1228 1694 := .split ⟨213, of_decide_eq_true rfl⟩ cert409 cert434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked408 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734718047209420629831633075476302949172868771292495706473588729161787015615824272 cert408 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734718047209420629831633075476302949172868771292495706473588729161787015615824272 13144160376333611310899684105150417433507797209727644006281130249603242311277277430814654049 3055623141734718047209420642995669534045951286412622231751299746335475654230425922404696464 ⟨213, of_decide_eq_true rfl⟩ cert409 cert434 (by decide +kernel) checked409 checked434
/-- The coverage subtree at node 435; `checked435` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert435 : Certificate 303 1228 1694 := (.reject ⟨884, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked435 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986384113489016565828272463717037813574563437386360756043038305 3055623141734718047209420629831629936925435255832486853397784102640380677984064783598567824 cert435 = true := by
  decide +kernel
/-- The coverage subtree at node 407; `checked407` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert407 : Certificate 303 1228 1694 := .split ⟨191, of_decide_eq_true rfl⟩ cert408 cert435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked407 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734718047209420629831629936925435255832486853397784102640380677984064783598567824 cert407 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734718047209420629831629936925435255832486853397784102640380677984064783598567824 13144160376333611310899684091986384113489016565828272463717037813574563437386360756043038305 3055623141734718047209420629831633075476302949172868771292495706473588729161787015615824272 ⟨191, of_decide_eq_true rfl⟩ cert408 cert435 (by decide +kernel) checked408 checked435
/-- The coverage subtree at node 436; `checked436` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert436 : Certificate 303 1228 1694 := (.reject ⟨230, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked436 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386496868900177493601 3055623141734718047209420629831629936925435255832486853397784102640380677695834407446856080 cert436 = true := by
  decide +kernel
/-- The coverage subtree at node 406; `checked406` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert406 : Certificate 303 1228 1694 := .split ⟨58, of_decide_eq_true rfl⟩ cert407 cert436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked406 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734718047209420629831629936925435255832486853397784102640380677695834407446856080 cert406 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734718047209420629831629936925435255832486853397784102640380677695834407446856080 13144160376333611310899684091986380974938148872487890545822326209741355386496868900177493601 3055623141734718047209420629831629936925435255832486853397784102640380677984064783598567824 ⟨58, of_decide_eq_true rfl⟩ cert407 cert436 (by decide +kernel) checked407 checked436
/-- The coverage subtree at node 437; `checked437` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert437 : Certificate 303 1228 1694 := (.reject ⟨10, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked437 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781873 3055623141734718047209420629831629936925435255832486853397784102640380677695834407446856064 cert437 = true := by
  decide +kernel
/-- The coverage subtree at node 405; `checked405` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert405 : Certificate 303 1228 1694 := .split ⟨4, of_decide_eq_true rfl⟩ cert406 cert437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked405 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734718047209420629831629936925435255832486853397784102640380677695834407446856064 cert405 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734718047209420629831629936925435255832486853397784102640380677695834407446856064 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781873 3055623141734718047209420629831629936925435255832486853397784102640380677695834407446856080 ⟨4, of_decide_eq_true rfl⟩ cert406 cert437 (by decide +kernel) checked406 checked437
/-- The coverage subtree at node 438; `checked438` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert438 : Certificate 303 1228 1694 := (.reject ⟨92, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked438 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524059336289 3055623141734718047209420629831629936925435255832486853397784102640380677695834407413301632 cert438 = true := by
  decide +kernel
/-- The coverage subtree at node 404; `checked404` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert404 : Certificate 303 1228 1694 := .split ⟨25, of_decide_eq_true rfl⟩ cert405 cert438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked404 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734718047209420629831629936925435255832486853397784102640380677695834407413301632 cert404 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734718047209420629831629936925435255832486853397784102640380677695834407413301632 13144160376333611310899684091986380974938148872487890545822326209741355386208638524059336289 3055623141734718047209420629831629936925435255832486853397784102640380677695834407446856064 ⟨25, of_decide_eq_true rfl⟩ cert405 cert438 (by decide +kernel) checked405 checked438
/-- The coverage subtree at node 445; `checked445` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert445 : Certificate 303 1228 1694 := (.reject ⟨379, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked445 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055623141734833839298657946027053507910443946594824619758628035909131270445788524788662660 cert445 = true := by
  decide +kernel
/-- The coverage subtree at node 447; `checked447` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert447 : Certificate 303 1228 1694 := (.reject ⟨123, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked447 : Certificate.checkMask projection candidates clauses 13144160376333727102988921408181804545923157560395754704842733320336225671780084253738188385 3055623141734721665712209295962736923518716780184091764460983196612718045911280858944323972 cert447 = true := by
  decide +kernel
/-- The coverage subtree at node 450; `checked450` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert450 : Certificate 303 1228 1694 := (.reject ⟨167, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked450 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501023489633 3055623156911818767722928996389926083984176716830774779868802405124876263946970339858268548 cert450 = true := by
  decide +kernel
/-- The coverage subtree at node 453; `checked453` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert453 : Certificate 303 1228 1694 := (.reject ⟨633, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked453 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501057044065 3055623156911818767722928996389926083984176716830774779868823321359780029732095035427602820 cert453 = true := by
  decide +kernel
/-- The coverage subtree at node 455; `checked455` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert455 : Certificate 303 1228 1694 := (.reject ⟨634, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked455 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529774404013455556500008448308330081 3055623156911818767722928996389929222535044410171156697763514642783384429239393320193573252 cert455 = true := by
  decide +kernel
/-- The coverage subtree at node 457; `checked457` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert457 : Certificate 303 1228 1694 := (.split ⟨53, of_decide_eq_true rfl⟩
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨406, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨487, of_decide_eq_true rfl⟩)
(.accept ⟨496, of_decide_eq_true rfl⟩)))))
(.reject ⟨393, of_decide_eq_true rfl⟩))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨460, of_decide_eq_true rfl⟩)
(.accept ⟨469, of_decide_eq_true rfl⟩))
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨541, of_decide_eq_true rfl⟩)
(.accept ⟨550, of_decide_eq_true rfl⟩)))))
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
(.reject ⟨394, of_decide_eq_true rfl⟩)))
(.reject ⟨920, of_decide_eq_true rfl⟩))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨391, of_decide_eq_true rfl⟩))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨899, of_decide_eq_true rfl⟩)
(.accept ⟨929, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨956, of_decide_eq_true rfl⟩)
(.accept ⟨986, of_decide_eq_true rfl⟩)))))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
(.reject ⟨394, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩)))
(.reject ⟨392, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨8, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨920, of_decide_eq_true rfl⟩)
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
(.reject ⟨391, of_decide_eq_true rfl⟩))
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
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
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
(.reject ⟨963, of_decide_eq_true rfl⟩)))
(.reject ⟨394, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩)))
(.reject ⟨392, of_decide_eq_true rfl⟩)))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨559, of_decide_eq_true rfl⟩))))
(.reject ⟨394, of_decide_eq_true rfl⟩)))
(.reject ⟨963, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))
(.reject ⟨920, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))))))
(.reject ⟨1085, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨357, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨358, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨8, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨360, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨361, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨366, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.accept ⟨859, of_decide_eq_true rfl⟩)
(.reject ⟨963, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩)))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))))
(.reject ⟨9, of_decide_eq_true rfl⟩)))
(.reject ⟨6, of_decide_eq_true rfl⟩))))))
(.reject ⟨967, of_decide_eq_true rfl⟩))
(.reject ⟨845, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked457 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312914671067306775233257037424486007846663607677730680325586529 3055623156911818774790317255503463402317366719802448843178738626452652210548095893346795908 cert457 = true := by
  decide +kernel
/-- The coverage subtree at node 458; `checked458` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert458 : Certificate 303 1228 1694 := (.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1108, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1110, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1114, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1115, of_decide_eq_true rfl⟩)
(.split ⟨283, of_decide_eq_true rfl⟩
(.reject ⟨1116, of_decide_eq_true rfl⟩)
(.split ⟨295, of_decide_eq_true rfl⟩
(.reject ⟨1117, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1323, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1032, of_decide_eq_true rfl⟩)
(.accept ⟨1091, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1146, of_decide_eq_true rfl⟩)
(.accept ⟨1205, of_decide_eq_true rfl⟩)))))
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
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
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1041, of_decide_eq_true rfl⟩)
(.accept ⟨1101, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1155, of_decide_eq_true rfl⟩)
(.accept ⟨1215, of_decide_eq_true rfl⟩)))))
(.reject ⟨963, of_decide_eq_true rfl⟩)))))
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
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨1098, of_decide_eq_true rfl⟩)
(.accept ⟨1212, of_decide_eq_true rfl⟩))
(.reject ⟨963, of_decide_eq_true rfl⟩)))))
(.reject ⟨9, of_decide_eq_true rfl⟩)))
(.reject ⟨6, of_decide_eq_true rfl⟩)))
(.reject ⟨967, of_decide_eq_true rfl⟩))
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨256, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨1320, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1220, of_decide_eq_true rfl⟩)
(.accept ⟨1221, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.accept ⟨1225, of_decide_eq_true rfl⟩)))
(.reject ⟨965, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨1222, of_decide_eq_true rfl⟩)
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨6, of_decide_eq_true rfl⟩))))
(.reject ⟨963, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨1085, of_decide_eq_true rfl⟩))
(.reject ⟨359, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked458 : Certificate.checkMask projection candidates clauses 13144160376333730728559098333426451989400496778204931100734421595349139440164155485496065633 3055623156911818767722928996389926083984176716830774779868803038950176378061671088176316804 cert458 = true := by
  decide +kernel
/-- The coverage subtree at node 456; `checked456` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert456 : Certificate 303 1228 1694 := .split ⟨242, of_decide_eq_true rfl⟩ cert457 cert458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked456 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312914671067306775233257037424486007846663607677730680325586529 3055623156911818767722928996389926083984176716830774779868803038950176378061671088176316804 cert456 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333730721491710074312914671067306775233257037424486007846663607677730680325586529 3055623156911818767722928996389926083984176716830774779868803038950176378061671088176316804 13144160376333730728559098333426451989400496778204931100734421595349139440164155485496065633 3055623156911818774790317255503463402317366719802448843178738626452652210548095893346795908 ⟨242, of_decide_eq_true rfl⟩ cert457 cert458 (by decide +kernel) checked457 checked458
/-- The coverage subtree at node 454; `checked454` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert454 : Certificate 303 1228 1694 := .split ⟨191, of_decide_eq_true rfl⟩ cert455 cert456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked454 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529774404013455556500008448308330081 3055623156911818767722928996389926083984176716830774779868803038950176378061671088176316804 cert454 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333730721491710074312911532516439081892875119529774404013455556500008448308330081 3055623156911818767722928996389926083984176716830774779868803038950176378061671088176316804 13144160376333730721491710074312914671067306775233257037424486007846663607677730680325586529 3055623156911818767722928996389929222535044410171156697763514642783384429239393320193573252 ⟨191, of_decide_eq_true rfl⟩ cert455 cert456 (by decide +kernel) checked455 checked456
/-- The coverage subtree at node 452; `checked452` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert452 : Certificate 303 1228 1694 := .split ⟨104, of_decide_eq_true rfl⟩ cert453 cert454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked452 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501057044065 3055623156911818767722928996389926083984176716830774779868803038950176378061671088176316804 cert452 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501057044065 3055623156911818767722928996389926083984176716830774779868803038950176378061671088176316804 13144160376333730721491710074312911532516439081892875119529774404013455556500008448308330081 3055623156911818767722928996389926083984176716830774779868823321359780029732095035427602820 ⟨104, of_decide_eq_true rfl⟩ cert453 cert454 (by decide +kernel) checked453 checked454
/-- The coverage subtree at node 459; `checked459` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert459 : Certificate 303 1228 1694 := (.reject ⟨504, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked459 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754755429152018944285249408646753 3055623156911818767722928996389926083984176716830774779868802405124876263946970339824714116 cert459 = true := by
  decide +kernel
/-- The coverage subtree at node 451; `checked451` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert451 : Certificate 303 1228 1694 := .split ⟨99, of_decide_eq_true rfl⟩ cert452 cert459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked451 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501057044065 3055623156911818767722928996389926083984176716830774779868802405124876263946970339824714116 cert451 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501057044065 3055623156911818767722928996389926083984176716830774779868802405124876263946970339824714116 13144160376333730721491710074312911532516439081892875119529754755429152018944285249408646753 3055623156911818767722928996389926083984176716830774779868803038950176378061671088176316804 ⟨99, of_decide_eq_true rfl⟩ cert452 cert459 (by decide +kernel) checked452 checked459
/-- The coverage subtree at node 449; `checked449` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert449 : Certificate 303 1228 1694 := .split ⟨25, of_decide_eq_true rfl⟩ cert450 cert451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked449 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501023489633 3055623156911818767722928996389926083984176716830774779868802405124876263946970339824714116 cert449 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501023489633 3055623156911818767722928996389926083984176716830774779868802405124876263946970339824714116 13144160376333730721491710074312911532516439081892875119529754121603851904829584501057044065 3055623156911818767722928996389926083984176716830774779868802405124876263946970339858268548 ⟨25, of_decide_eq_true rfl⟩ cert450 cert451 (by decide +kernel) checked450 checked451
/-- The coverage subtree at node 460; `checked460` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert460 : Certificate 303 1228 1694 := (.reject ⟨145, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked460 : Certificate.checkMask projection candidates clauses 13144160391510831442005218440871207679575180540036678549624594131383636355914774229189181025 3055623141734718047209420629831629936925435258686971349773962395345091812861780611659022724 cert460 = true := by
  decide +kernel
/-- The coverage subtree at node 448; `checked448` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert448 : Certificate 303 1228 1694 := .split ⟨273, of_decide_eq_true rfl⟩ cert449 cert460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked448 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501023489633 3055623141734718047209420629831629936925435258686971349773962395345091812861780611659022724 cert448 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501023489633 3055623141734718047209420629831629936925435258686971349773962395345091812861780611659022724 13144160391510831442005218440871207679575180540036678549624594131383636355914774229189181025 3055623156911818767722928996389926083984176716830774779868802405124876263946970339824714116 ⟨273, of_decide_eq_true rfl⟩ cert449 cert460 (by decide +kernel) checked449 checked460
/-- The coverage subtree at node 446; `checked446` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert446 : Certificate 303 1228 1694 := .split ⟨251, of_decide_eq_true rfl⟩ cert447 cert448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked446 : Certificate.checkMask projection candidates clauses 13144160376333727102988921408181804545923157560395754704842733320336225671780084253738188385 3055623141734718047209420629831629936925435258686971349773962395345091812861780611659022724 cert446 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333727102988921408181804545923157560395754704842733320336225671780084253738188385 3055623141734718047209420629831629936925435258686971349773962395345091812861780611659022724 13144160376333730721491710074312911532516439081892875119529754121603851904829584501023489633 3055623141734721665712209295962736923518716780184091764460983196612718045911280858944323972 ⟨251, of_decide_eq_true rfl⟩ cert447 cert448 (by decide +kernel) checked447 checked448
/-- The coverage subtree at node 444; `checked444` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert444 : Certificate 303 1228 1694 := .split ⟨256, of_decide_eq_true rfl⟩ cert445 cert446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked444 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055623141734718047209420629831629936925435258686971349773962395345091812861780611659022724 cert444 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055623141734718047209420629831629936925435258686971349773962395345091812861780611659022724 13144160376333727102988921408181804545923157560395754704842733320336225671780084253738188385 3055623141734833839298657946027053507910443946594824619758628035909131270445788524788662660 ⟨256, of_decide_eq_true rfl⟩ cert445 cert446 (by decide +kernel) checked445 checked446
/-- The coverage subtree at node 461; `checked461` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert461 : Certificate 303 1228 1694 := (.reject ⟨185, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked461 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196093932794592865 3055623141734718047209420629831629936925435258686971349773962395345091812861763019472978308 cert461 = true := by
  decide +kernel
/-- The coverage subtree at node 443; `checked443` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert443 : Certificate 303 1228 1694 := .split ⟨44, of_decide_eq_true rfl⟩ cert444 cert461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked443 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055623141734718047209420629831629936925435258686971349773962395345091812861763019472978308 cert443 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055623141734718047209420629831629936925435258686971349773962395345091812861763019472978308 13144160376333611310899684091986380974938148872487901434858067679772186214196093932794592865 3055623141734718047209420629831629936925435258686971349773962395345091812861780611659022724 ⟨44, of_decide_eq_true rfl⟩ cert444 cert461 (by decide +kernel) checked444 checked461
/-- The coverage subtree at node 462; `checked462` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert462 : Certificate 303 1228 1694 := (.reject ⟨227, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked462 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148875342396820269987441888758153095066613374041697 3055623141734718047209420629831629936925435255832475964362042633228519873962772746707485060 cert462 = true := by
  decide +kernel
/-- The coverage subtree at node 442; `checked442` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert442 : Certificate 303 1228 1694 := .split ⟨151, of_decide_eq_true rfl⟩ cert443 cert462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked442 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055623141734718047209420629831629936925435255832475964362042633228519873962772746707485060 cert442 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055623141734718047209420629831629936925435255832475964362042633228519873962772746707485060 13144160376333611310899684091986380974938148875342396820269987441888758153095066613374041697 3055623141734718047209420629831629936925435258686971349773962395345091812861763019472978308 ⟨151, of_decide_eq_true rfl⟩ cert443 cert462 (by decide +kernel) checked443 checked462
/-- The coverage subtree at node 463; `checked463` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert463 : Certificate 303 1228 1694 := (.reject ⟨213, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked463 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067680391156233838766478058110561 3055623141734718047209420629831629936925435255832475964362042632609549854320082609257922948 cert463 = true := by
  decide +kernel
/-- The coverage subtree at node 441; `checked441` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert441 : Certificate 303 1228 1694 := .split ⟨89, of_decide_eq_true rfl⟩ cert442 cert463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked441 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055623141734718047209420629831629936925435255832475964362042632609549854320082609257922948 cert441 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055623141734718047209420629831629936925435255832475964362042632609549854320082609257922948 13144160376333611310899684091986380974938148872487901434858067680391156233838766478058110561 3055623141734718047209420629831629936925435255832475964362042633228519873962772746707485060 ⟨89, of_decide_eq_true rfl⟩ cert442 cert463 (by decide +kernel) checked442 checked463
/-- The coverage subtree at node 464; `checked464` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert464 : Certificate 303 1228 1694 := (.reject ⟨166, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked464 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186218807762359035936353 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535044 cert464 = true := by
  decide +kernel
/-- The coverage subtree at node 440; `checked440` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert440 : Certificate 303 1228 1694 := .split ⟨62, of_decide_eq_true rfl⟩ cert441 cert464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked440 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535044 cert440 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535044 13144160376333611310899684091986380974938148872487901434858067679772186218807762359035936353 3055623141734718047209420629831629936925435255832475964362042632609549854320082609257922948 ⟨62, of_decide_eq_true rfl⟩ cert441 cert464 (by decide +kernel) checked441 checked464
/-- The coverage subtree at node 465; `checked465` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert465 : Certificate 303 1228 1694 := (.reject ⟨165, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked465 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548453 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535040 cert465 = true := by
  decide +kernel
/-- The coverage subtree at node 439; `checked439` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert439 : Certificate 303 1228 1694 := .split ⟨2, of_decide_eq_true rfl⟩ cert440 cert465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked439 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535040 cert439 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535040 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548453 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535044 ⟨2, of_decide_eq_true rfl⟩ cert440 cert465 (by decide +kernel) checked440 checked465
/-- The coverage subtree at node 403; `checked403` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert403 : Certificate 303 1228 1694 := .split ⟨133, of_decide_eq_true rfl⟩ cert404 cert439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked403 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535040 cert403 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535040 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055623141734718047209420629831629936925435255832486853397784102640380677695834407413301632 ⟨133, of_decide_eq_true rfl⟩ cert404 cert439 (by decide +kernel) checked404 checked439
/-- The coverage subtree at node 401; `checked401` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert401 : Certificate 303 1228 1694 := .split ⟨302, of_decide_eq_true rfl⟩ cert402 cert403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked401 : Certificate.checkMask projection candidates clauses 4996016470995666965825901338348868330732275297824145543277764412323830187155291699292192353 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535040 cert401 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4996016470995666965825901338348868330732275297824145543277764412323830187155291699292192353 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535040 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 11203767047072662392283203383469142581131308830496220966906604430027075048761743415564124544 ⟨302, of_decide_eq_true rfl⟩ cert402 cert403 (by decide +kernel) checked402 checked403
/-- The coverage subtree at node 399; `checked399` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert399 : Certificate 303 1228 1694 := .split ⟨116, of_decide_eq_true rfl⟩ cert400 cert401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked399 : Certificate.checkMask projection candidates clauses 4996016470995666965825901338348868330732275297824145543194687662587272945098803758024670817 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535040 cert399 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4996016470995666965825901338348868330732275297824145543194687662587272945098803758024670817 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535040 4996016470995666965825901338348868330732275297824145543277764412323830187155291699292192353 3055623141734718047209420629831629936925435255832475964445119382346107091764884532098056576 ⟨116, of_decide_eq_true rfl⟩ cert400 cert401 (by decide +kernel) checked400 checked401
/-- The coverage subtree at node 397; `checked397` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert397 : Certificate 303 1228 1694 := .split ⟨301, of_decide_eq_true rfl⟩ cert398 cert399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked397 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535040 cert397 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535040 4996016470995666965825901338348868330732275297824145543194687662587272945098803758024670817 7129695094403690219746312006650386259028372043164348465634323531318312449235070003197329792 ⟨301, of_decide_eq_true rfl⟩ cert398 cert399 (by decide +kernel) checked398 checked399
/-- The coverage subtree at node 466; `checked466` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert466 : Certificate 303 1228 1694 := (.reject ⟨75, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked466 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345662070369 3055623141734718047209420629831629936925435255832475964362042632609549849708396590826340736 cert466 = true := by
  decide +kernel
/-- The coverage subtree at node 396; `checked396` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert396 : Certificate 303 1228 1694 := .split ⟨22, of_decide_eq_true rfl⟩ cert397 cert466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked396 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 3055623141734718047209420629831629936925435255832475964362042632609549849708396590826340736 cert396 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 3055623141734718047209420629831629936925435255832475964362042632609549849708396590826340736 921944518326694793289009961530112008629338510492273041922406763878510345572130345662070369 3055623141734718047209420629831629936925435255832475964362042632609549849708396590830535040 ⟨22, of_decide_eq_true rfl⟩ cert397 cert466 (by decide +kernel) checked397 checked466
/-- The coverage subtree at node 467; `checked467` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert467 : Certificate 303 1228 1694 := (.reject ⟨1342, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked467 : Certificate.checkMask projection candidates clauses 2958980494661180879557455649939490169680806904158209292558547213232891645335467051841273441 1018587165400231960940974941422251775873966862166539713725902183255168549945059884642943360 cert467 = true := by
  decide +kernel
/-- The coverage subtree at node 395; `checked395` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert395 : Certificate 303 1228 1694 := .split ⟨300, of_decide_eq_true rfl⟩ cert396 cert467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked395 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018587165400231960940974941422251775873966862166539713725902183255168549945059884642943360 cert395 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018587165400231960940974941422251775873966862166539713725902183255168549945059884642943360 2958980494661180879557455649939490169680806904158209292558547213232891645335467051841273441 3055623141734718047209420629831629936925435255832475964362042632609549849708396590826340736 ⟨300, of_decide_eq_true rfl⟩ cert396 cert467 (by decide +kernel) checked396 checked467
/-- The coverage subtree at node 468; `checked468` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert468 : Certificate 303 1228 1694 := (.reject ⟨1290, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked468 : Certificate.checkMask projection candidates clauses 921946460995587019018080880992018832148245152899112094061928015690920084476415550866374241 1018585222731339735211904021960344952355060219759700661586380931442758811040774679434445184 cert468 = true := by
  decide +kernel
/-- The coverage subtree at node 394; `checked394` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert394 : Certificate 303 1228 1694 := .split ⟨280, of_decide_eq_true rfl⟩ cert395 cert468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked394 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018585222731339735211904021960344952355060219759700661586380931442758811040774679434445184 cert394 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018585222731339735211904021960344952355060219759700661586380931442758811040774679434445184 921946460995587019018080880992018832148245152899112094061928015690920084476415550866374241 1018587165400231960940974941422251775873966862166539713725902183255168549945059884642943360 ⟨280, of_decide_eq_true rfl⟩ cert395 cert468 (by decide +kernel) checked395 checked468
/-- The coverage subtree at node 469; `checked469` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert469 : Certificate 303 1228 1694 := (.reject ⟨1292, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked469 : Certificate.checkMask projection candidates clauses 921948403664479244747151800453925655667151795305951146201449267503329823380700756074872417 1018581337393555283753762183036531305317246934946022557307338427817939333232204269017448832 cert469 = true := by
  decide +kernel
/-- The coverage subtree at node 393; `checked393` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert393 : Certificate 303 1228 1694 := .split ⟨281, of_decide_eq_true rfl⟩ cert394 cert469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked393 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018581337393555283753762183036531305317246934946022557307338427817939333232204269017448832 cert393 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018581337393555283753762183036531305317246934946022557307338427817939333232204269017448832 921948403664479244747151800453925655667151795305951146201449267503329823380700756074872417 1018585222731339735211904021960344952355060219759700661586380931442758811040774679434445184 ⟨281, of_decide_eq_true rfl⟩ cert394 cert469 (by decide +kernel) checked394 checked469
/-- The coverage subtree at node 470; `checked470` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert470 : Certificate 303 1228 1694 := (.reject ⟨588, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked470 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273044580862755448342091379744466218565217 1018581337393555283753762183036531305317246934946022554648882436248107587424590148456759680 cert470 = true := by
  decide +kernel
/-- The coverage subtree at node 392; `checked392` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert392 : Certificate 303 1228 1694 := .split ⟨121, of_decide_eq_true rfl⟩ cert393 cert470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked392 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018581337393555283753762183036531305317246934946022554648882436248107587424590148456759680 cert392 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018581337393555283753762183036531305317246934946022554648882436248107587424590148456759680 921944518326694793289009961530112008629338510492273044580862755448342091379744466218565217 1018581337393555283753762183036531305317246934946022557307338427817939333232204269017448832 ⟨121, of_decide_eq_true rfl⟩ cert393 cert470 (by decide +kernel) checked393 checked470
/-- The coverage subtree at node 471; `checked471` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert471 : Certificate 303 1228 1694 := (.reject ⟨1285, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked471 : Certificate.checkMask projection candidates clauses 921945489661140906153545421261065420388791831695692567992167389784715215024272948262125153 1018580366059109170889226723305577893557793613742603028579121810341902717972447545852510592 cert471 = true := by
  decide +kernel
/-- The coverage subtree at node 391; `checked391` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert391 : Certificate 303 1228 1694 := .split ⟨279, of_decide_eq_true rfl⟩ cert392 cert471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked391 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580366059109170889226723305577893557793613742603028579121810341902717972447545852510592 cert391 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580366059109170889226723305577893557793613742603028579121810341902717972447545852510592 921945489661140906153545421261065420388791831695692567992167389784715215024272948262125153 1018581337393555283753762183036531305317246934946022554648882436248107587424590148456759680 ⟨279, of_decide_eq_true rfl⟩ cert392 cert471 (by decide +kernel) checked392 checked471
/-- The coverage subtree at node 472; `checked472` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert472 : Certificate 303 1228 1694 := (.reject ⟨1270, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked472 : Certificate.checkMask projection candidates clauses 921944639743500557397076893996481185099270175642700482681126842116785954253648170983407201 1018580244642303406781159790839208717087861948592175587820401732103627109290929720526979456 cert472 = true := by
  decide +kernel
/-- The coverage subtree at node 390; `checked390` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert390 : Certificate 303 1228 1694 := .split ⟨276, of_decide_eq_true rfl⟩ cert391 cert472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked390 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642303406781159790839208717087861948592175587820401732103627109290929720526979456 cert390 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642303406781159790839208717087861948592175587820401732103627109290929720526979456 921944639743500557397076893996481185099270175642700482681126842116785954253648170983407201 1018580366059109170889226723305577893557793613742603028579121810341902717972447545852510592 ⟨276, of_decide_eq_true rfl⟩ cert391 cert472 (by decide +kernel) checked391 checked472
/-- The coverage subtree at node 473; `checked473` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert473 : Certificate 303 1228 1694 := (.reject ⟨1204, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked473 : Certificate.checkMask projection candidates clauses 921944518326694793289011646526778705544325677180715980649323866200036754357910414633516641 1018580244642303406781158105842542020172874781903732649093484629782100700505149651551338880 cert473 = true := by
  decide +kernel
/-- The coverage subtree at node 389; `checked389` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert389 : Certificate 303 1228 1694 := .split ⟨220, of_decide_eq_true rfl⟩ cert390 cert473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked389 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642303406781158105842542020172874781903732649093484629782100700505149651551338880 cert389 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642303406781158105842542020172874781903732649093484629782100700505149651551338880 921944518326694793289011646526778705544325677180715980649323866200036754357910414633516641 1018580244642303406781159790839208717087861948592175587820401732103627109290929720526979456 ⟨220, of_decide_eq_true rfl⟩ cert390 cert473 (by decide +kernel) checked390 checked473
/-- The coverage subtree at node 474; `checked474` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert474 : Certificate 303 1228 1694 := (.reject ⟨1202, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked474 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345724984929 1018580244642303406781158105842542020172874781903732649093484629782100700505149651484230016 cert474 = true := by
  decide +kernel
/-- The coverage subtree at node 388; `checked388` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert388 : Certificate 303 1228 1694 := .split ⟨26, of_decide_eq_true rfl⟩ cert389 cert474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked388 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642303406781158105842542020172874781903732649093484629782100700505149651484230016 cert388 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642303406781158105842542020172874781903732649093484629782100700505149651484230016 921944518326694793289009961530112008629338510492273041922406763878510345572130345724984929 1018580244642303406781158105842542020172874781903732649093484629782100700505149651551338880 ⟨26, of_decide_eq_true rfl⟩ cert389 cert474 (by decide +kernel) checked389 checked474
/-- The coverage subtree at node 475; `checked475` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert475 : Certificate 303 1228 1694 := (.reject ⟨798, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked475 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008677228996144332068746105108476957507560215943226113633 1018580244642303406781158105842542020124984296251673622269786285183653538517064053915992448 cert475 = true := by
  decide +kernel
/-- The coverage subtree at node 387; `checked387` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert387 : Certificate 303 1228 1694 := .split ⟨175, of_decide_eq_true rfl⟩ cert388 cert475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked387 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642303406781158105842542020124984296251673622269786285183653538517064053915992448 cert387 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642303406781158105842542020124984296251673622269786285183653538517064053915992448 921944518326694793289009961530112008677228996144332068746105108476957507560215943226113633 1018580244642303406781158105842542020172874781903732649093484629782100700505149651484230016 ⟨175, of_decide_eq_true rfl⟩ cert388 cert475 (by decide +kernel) checked388 checked475
/-- The coverage subtree at node 476; `checked476` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert476 : Certificate 303 1228 1694 := (.reject ⟨1144, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked476 : Certificate.checkMask projection candidates clauses 921944518326696602540404294595665501925979271240833249265917164512323462096880469300526689 1018580244642301597529763772776988526828343535503113414926275884549840421992313930273341824 cert476 = true := by
  decide +kernel
/-- The coverage subtree at node 386; `checked386` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert386 : Certificate 303 1228 1694 := .split ⟨250, of_decide_eq_true rfl⟩ cert387 cert476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked386 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642301597529763772776988526828343535503113414926275884549840421992313930273341824 cert386 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642301597529763772776988526828343535503113414926275884549840421992313930273341824 921944518326696602540404294595665501925979271240833249265917164512323462096880469300526689 1018580244642303406781158105842542020124984296251673622269786285183653538517064053915992448 ⟨250, of_decide_eq_true rfl⟩ cert387 cert476 (by decide +kernel) checked387 checked476
/-- The coverage subtree at node 477; `checked477` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert477 : Certificate 303 1228 1694 := (.reject ⟨236, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked477 : Certificate.checkMask projection candidates clauses 921944518326694793289010382779278682858085302164383776604136039458891947768575362901786209 1018580244642301597529763351527821852599596743831002680244546608969458819795868913029431680 cert477 = true := by
  decide +kernel
/-- The coverage subtree at node 385; `checked385` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert385 : Certificate 303 1228 1694 := .split ⟨218, of_decide_eq_true rfl⟩ cert386 cert477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked385 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642301597529763351527821852599596743831002680244546608969458819795868913029431680 cert385 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642301597529763351527821852599596743831002680244546608969458819795868913029431680 921944518326694793289010382779278682858085302164383776604136039458891947768575362901786209 1018580244642301597529763772776988526828343535503113414926275884549840421992313930273341824 ⟨218, of_decide_eq_true rfl⟩ cert386 cert477 (by decide +kernel) checked386 checked477
/-- The coverage subtree at node 478; `checked478` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert478 : Certificate 303 1228 1694 := (.reject ⟨1153, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked478 : Certificate.checkMask projection candidates clauses 921944518326723741311319290578967901375590682469236359418573174019520209968132323940286049 1018580244642272649507454022478965959853344571854039362748380198828448955399866934747021696 cert478 = true := by
  decide +kernel
/-- The coverage subtree at node 384; `checked384` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert384 : Certificate 303 1228 1694 := .split ⟨254, of_decide_eq_true rfl⟩ cert385 cert478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked384 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272649507454022478965959853344571854039362748380198828448955399866934747021696 cert384 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272649507454022478965959853344571854039362748380198828448955399866934747021696 921944518326723741311319290578967901375590682469236359418573174019520209968132323940286049 1018580244642301597529763351527821852599596743831002680244546608969458819795868913029431680 ⟨254, of_decide_eq_true rfl⟩ cert385 cert478 (by decide +kernel) checked385 checked478
/-- The coverage subtree at node 479; `checked479` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert479 : Certificate 303 1228 1694 := (.reject ⟨1138, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked479 : Certificate.checkMask projection candidates clauses 921944518326694906367222107346709101960378558039058054881376163918123665354927228385541729 1018580244642272536429241876662368866522304524307254349789410798788835635617070052019356032 cert479 = true := by
  decide +kernel
/-- The coverage subtree at node 383; `checked383` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert383 : Certificate 303 1228 1694 := .split ⟨246, of_decide_eq_true rfl⟩ cert384 cert479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked383 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272536429241876662368866522304524307254349789410798788835635617070052019356032 cert383 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272536429241876662368866522304524307254349789410798788835635617070052019356032 921944518326694906367222107346709101960378558039058054881376163918123665354927228385541729 1018580244642272649507454022478965959853344571854039362748380198828448955399866934747021696 ⟨246, of_decide_eq_true rfl⟩ cert384 cert479 (by decide +kernel) checked384 checked479
/-- The coverage subtree at node 480; `checked480` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert480 : Certificate 303 1228 1694 := (.reject ⟨1134, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked480 : Certificate.checkMask projection candidates clauses 921944518326694849828116034438410555294858534265665548401891463898317005463528787021708897 1018580244642272479890135803754070319856784500533861843309926098769028975725671610655523200 cert480 = true := by
  decide +kernel
/-- The coverage subtree at node 382; `checked382` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert382 : Certificate 303 1228 1694 := .split ⟨245, of_decide_eq_true rfl⟩ cert383 cert480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked382 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272479890135803754070319856784500533861843309926098769028975725671610655523200 cert382 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272479890135803754070319856784500533861843309926098769028975725671610655523200 921944518326694849828116034438410555294858534265665548401891463898317005463528787021708897 1018580244642272536429241876662368866522304524307254349789410798788835635617070052019356032 ⟨245, of_decide_eq_true rfl⟩ cert383 cert480 (by decide +kernel) checked383 checked480
/-- The coverage subtree at node 481; `checked481` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert481 : Certificate 303 1228 1694 := (.reject ⟨1130, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked481 : Certificate.checkMask projection candidates clauses 921944518326694821558562997984261281962098522378969295162149113888413675517829566339792481 1018580244642272451620582767299921046524024488647165590070183748759125645779972389973606784 cert481 = true := by
  decide +kernel
/-- The coverage subtree at node 381; `checked381` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert381 : Certificate 303 1228 1694 := .split ⟨244, of_decide_eq_true rfl⟩ cert382 cert481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked381 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451620582767299921046524024488647165590070183748759125645779972389973606784 cert381 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451620582767299921046524024488647165590070183748759125645779972389973606784 921944518326694821558562997984261281962098522378969295162149113888413675517829566339792481 1018580244642272479890135803754070319856784500533861843309926098769028975725671610655523200 ⟨244, of_decide_eq_true rfl⟩ cert382 cert481 (by decide +kernel) checked382 checked481
/-- The coverage subtree at node 482; `checked482` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert482 : Certificate 303 1228 1694 := (.reject ⟨1084, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked482 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112057669195818200716509389511632688404221371782255533145697 1018580244642272451620582767299920997484167180938722122603078879949231769980320480098337152 cert482 = true := by
  decide +kernel
/-- The coverage subtree at node 380; `checked380` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert380 : Certificate 303 1228 1694 := .split ⟨185, of_decide_eq_true rfl⟩ cert381 cert482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked380 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451620582767299920997484167180938722122603078879949231769980320480098337152 cert380 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451620582767299920997484167180938722122603078879949231769980320480098337152 921944518326694793289009961530112057669195818200716509389511632688404221371782255533145697 1018580244642272451620582767299921046524024488647165590070183748759125645779972389973606784 ⟨185, of_decide_eq_true rfl⟩ cert381 cert482 (by decide +kernel) checked381 checked482
/-- The coverage subtree at node 483; `checked483` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert483 : Certificate 303 1228 1694 := (.reject ⟨1073, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked483 : Certificate.checkMask projection candidates clauses 921944518326694793295911707876902572416773266354550067374857872850680732127292869881675361 1018580244642272451613681020953130433696732425076445097150627770977061383425157955874537856 cert483 = true := by
  decide +kernel
/-- The coverage subtree at node 379; `checked379` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert379 : Certificate 303 1228 1694 := .split ⟨232, of_decide_eq_true rfl⟩ cert380 cert483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked379 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451613681020953130433696732425076445097150627770977061383425157955874537856 cert379 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451613681020953130433696732425076445097150627770977061383425157955874537856 921944518326694793295911707876902572416773266354550067374857872850680732127292869881675361 1018580244642272451620582767299920997484167180938722122603078879949231769980320480098337152 ⟨232, of_decide_eq_true rfl⟩ cert380 cert483 (by decide +kernel) checked380 checked483
/-- The coverage subtree at node 484; `checked484` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert484 : Certificate 303 1228 1694 := (.reject ⟨917, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked484 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530312875884870884276715787183949409203825620946353194762288737 1018580244642272451613681020952929566441200051292002351889085125651746108050935106770125184 cert484 = true := by
  decide +kernel
/-- The coverage subtree at node 378; `checked378` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert378 : Certificate 303 1228 1694 := .split ⟨197, of_decide_eq_true rfl⟩ cert379 cert484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked378 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451613681020952929566441200051292002351889085125651746108050935106770125184 cert378 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451613681020952929566441200051292002351889085125651746108050935106770125184 921944518326694793289009961530312875884870884276715787183949409203825620946353194762288737 1018580244642272451613681020953130433696732425076445097150627770977061383425157955874537856 ⟨197, of_decide_eq_true rfl⟩ cert379 cert484 (by decide +kernel) checked379 checked484
/-- The coverage subtree at node 485; `checked485` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert485 : Certificate 303 1228 1694 := (.reject ⟨894, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked485 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530137117036280057215328385080099594544174754993908201795927649 1018580244642272451613681020952904458034258504568947008731392294986081698629157250632073600 cert485 = true := by
  decide +kernel
/-- The coverage subtree at node 377; `checked377` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert377 : Certificate 303 1228 1694 := .split ⟨194, of_decide_eq_true rfl⟩ cert378 cert485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked377 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451613681020952904458034258504568947008731392294986081698629157250632073600 cert377 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451613681020952904458034258504568947008731392294986081698629157250632073600 921944518326694793289009961530137117036280057215328385080099594544174754993908201795927649 1018580244642272451613681020952929566441200051292002351889085125651746108050935106770125184 ⟨194, of_decide_eq_true rfl⟩ cert378 cert485 (by decide +kernel) checked378 checked485
/-- The coverage subtree at node 486; `checked486` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert486 : Certificate 303 1228 1694 := (.reject ⟨891, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked486 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530124562832809283853800713501253179211342550283019273726901857 1018580244642272451613681020952891903830787731207419337152545879653249493918268322563047808 cert486 = true := by
  decide +kernel
/-- The coverage subtree at node 376; `checked376` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert376 : Certificate 303 1228 1694 := .split ⟨193, of_decide_eq_true rfl⟩ cert377 cert486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked376 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451613681020952891903830787731207419337152545879653249493918268322563047808 cert376 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451613681020952891903830787731207419337152545879653249493918268322563047808 921944518326694793289009961530124562832809283853800713501253179211342550283019273726901857 1018580244642272451613681020952904458034258504568947008731392294986081698629157250632073600 ⟨193, of_decide_eq_true rfl⟩ cert377 cert486 (by decide +kernel) checked377 checked486
/-- The coverage subtree at node 487; `checked487` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert487 : Certificate 303 1228 1694 := (.reject ⟨828, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked487 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112014759320673955828475355794872479747080047086834392284769 1018580244642272451613681020952891897700805567743863903719157771052012759443311833828639104 cert487 = true := by
  decide +kernel
/-- The coverage subtree at node 375; `checked375` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert375 : Certificate 303 1228 1694 := .split ⟨182, of_decide_eq_true rfl⟩ cert376 cert487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked375 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451613681020952891897700805567743863903719157771052012759443311833828639104 cert375 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451613681020952891897700805567743863903719157771052012759443311833828639104 921944518326694793289009961530112014759320673955828475355794872479747080047086834392284769 1018580244642272451613681020952891903830787731207419337152545879653249493918268322563047808 ⟨182, of_decide_eq_true rfl⟩ cert376 cert487 (by decide +kernel) checked376 checked487
/-- The coverage subtree at node 488; `checked488` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert488 : Certificate 303 1228 1694 := (.reject ⟨768, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked488 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629339971993910372825324967563343061855150001590419041 1018580244642272451613681020952891897700804106242226572816239567367180043160292177896096128 cert488 = true := by
  decide +kernel
/-- The coverage subtree at node 374; `checked374` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert374 : Certificate 303 1228 1694 := .split ⟨160, of_decide_eq_true rfl⟩ cert375 cert488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked374 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451613681020952891897700804106242226572816239567367180043160292177896096128 cert374 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451613681020952891897700804106242226572816239567367180043160292177896096128 921944518326694793289009961530112008629339971993910372825324967563343061855150001590419041 1018580244642272451613681020952891897700805567743863903719157771052012759443311833828639104 ⟨160, of_decide_eq_true rfl⟩ cert375 cert488 (by decide +kernel) checked375 checked488
/-- The coverage subtree at node 489; `checked489` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert489 : Certificate 303 1228 1694 := (.reject ⟨761, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked489 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338601836125375103839151608812390339819074153660001 1018580244642272451613681020952891897700804014898374239634807179636877998392603449400312192 cert489 = true := by
  decide +kernel
/-- The coverage subtree at node 373; `checked373` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert373 : Certificate 303 1228 1694 := .split ⟨156, of_decide_eq_true rfl⟩ cert374 cert489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked373 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451613681020952891897700804014898374239634807179636877998392603449400312192 cert373 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580244642272451613681020952891897700804014898374239634807179636877998392603449400312192 921944518326694793289009961530112008629338601836125375103839151608812390339819074153660001 1018580244642272451613681020952891897700804106242226572816239567367180043160292177896096128 ⟨156, of_decide_eq_true rfl⟩ cert374 cert489 (by decide +kernel) checked374 checked489
/-- The coverage subtree at node 490; `checked490` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert490 : Certificate 303 1228 1694 := (.reject ⟨748, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked490 : Certificate.checkMask projection candidates clauses 921944579035097675343043427763296596864304343067486762301766802997648149912889258320641633 1018580183933869569559647554719707309465838182323160519255447140517740194051844536737546624 cert490 = true := by
  decide +kernel
/-- The coverage subtree at node 372; `checked372` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert372 : Certificate 303 1228 1694 := .split ⟨275, of_decide_eq_true rfl⟩ cert373 cert490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked372 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580183933869569559647554719707309465838182323160519255447140517740194051844536737546624 cert372 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580183933869569559647554719707309465838182323160519255447140517740194051844536737546624 921944579035097675343043427763296596864304343067486762301766802997648149912889258320641633 1018580244642272451613681020952891897700804014898374239634807179636877998392603449400312192 ⟨275, of_decide_eq_true rfl⟩ cert373 cert490 (by decide +kernel) checked373 checked490
/-- The coverage subtree at node 491; `checked491` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert491 : Certificate 303 1228 1694 := (.reject ⟨64, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked491 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345658924641 1018580183933869569559647554719707309465838182323160519255447140517740194051844536736498048 cert491 = true := by
  decide +kernel
/-- The coverage subtree at node 371; `checked371` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert371 : Certificate 303 1228 1694 := .split ⟨20, of_decide_eq_true rfl⟩ cert372 cert491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked371 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580183933869569559647554719707309465838182323160519255447140517740194051844536736498048 cert371 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580183933869569559647554719707309465838182323160519255447140517740194051844536736498048 921944518326694793289009961530112008629338510492273041922406763878510345572130345658924641 1018580183933869569559647554719707309465838182323160519255447140517740194051844536737546624 ⟨20, of_decide_eq_true rfl⟩ cert372 cert491 (by decide +kernel) checked372 checked491
/-- The coverage subtree at node 492; `checked492` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert492 : Certificate 303 1228 1694 := (.reject ⟨703, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked492 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572132544681131617 1018580183933869569559647554719707309465838182323160519255447140517740194051842337713242496 cert492 = true := by
  decide +kernel
/-- The coverage subtree at node 370; `checked370` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert370 : Certificate 303 1228 1694 := .split ⟨41, of_decide_eq_true rfl⟩ cert371 cert492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked370 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580183933869569559647554719707309465838182323160519255447140517740194051842337713242496 cert370 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580183933869569559647554719707309465838182323160519255447140517740194051842337713242496 921944518326694793289009961530112008629338510492273041922406763878510345572132544681131617 1018580183933869569559647554719707309465838182323160519255447140517740194051844536736498048 ⟨41, of_decide_eq_true rfl⟩ cert371 cert492 (by decide +kernel) checked371 checked492
/-- The coverage subtree at node 368; `checked368` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert368 : Certificate 303 1228 1694 := .split ⟨19, of_decide_eq_true rfl⟩ cert369 cert370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked368 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657351777 1018580183933869569559647554719707309465838182323160519255447140517740194051842337713242496 cert368 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657351777 1018580183933869569559647554719707309465838182323160519255447140517740194051842337713242496 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018580183933869569559647554719707309465838182323160519255447140517740194051842337713766784 ⟨19, of_decide_eq_true rfl⟩ cert369 cert370 (by decide +kernel) checked369 checked370
/-- The coverage subtree at node 366; `checked366` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert366 : Certificate 303 1228 1694 := .split ⟨18, of_decide_eq_true rfl⟩ cert367 cert368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked366 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 1018580183933869569559647554719707309465838182323160519255447140517740194051842337713242496 cert366 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 1018580183933869569559647554719707309465838182323160519255447140517740194051842337713242496 921944518326694793289009961530112008629338510492273041922406763878510345572130345657351777 1018580183933869569559647554719707309465838182323160519255447140517740194051842337713504640 ⟨18, of_decide_eq_true rfl⟩ cert367 cert368 (by decide +kernel) checked367 checked368
/-- The coverage subtree at node 493; `checked493` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert493 : Certificate 303 1228 1694 := (.reject ⟨201, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked493 : Certificate.checkMask projection candidates clauses 921944518327157961645959226311806292569373262123686121861069326134668175908161998175649377 1018580183933406401202698289938013025525803430691747439316784578261582363715810685194682752 cert493 = true := by
  decide +kernel
/-- The coverage subtree at node 365; `checked365` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert365 : Certificate 303 1228 1694 := .split ⟨258, of_decide_eq_true rfl⟩ cert366 cert493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked365 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 1018580183933406401202698289938013025525803430691747439316784578261582363715810685194682752 cert365 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 1018580183933406401202698289938013025525803430691747439316784578261582363715810685194682752 921944518327157961645959226311806292569373262123686121861069326134668175908161998175649377 1018580183933869569559647554719707309465838182323160519255447140517740194051842337713242496 ⟨258, of_decide_eq_true rfl⟩ cert366 cert493 (by decide +kernel) checked366 checked493
/-- The coverage subtree at node 494; `checked494` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert494 : Certificate 303 1228 1694 := (.reject ⟨243, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked494 : Certificate.checkMask projection candidates clauses 1940462506493937836423232805734801089155072707325241167240476988555700995453798698748788321 62195766163358068475445733323945000069233858779313998714353584391713834142332102984064 cert494 = true := by
  decide +kernel
/-- The coverage subtree at node 364; `checked364` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert364 : Certificate 303 1228 1694 := .split ⟨299, of_decide_eq_true rfl⟩ cert365 cert494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked364 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 62195766163358068475445733323945000069233858779313998714353584391713834142332102984064 cert364 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 62195766163358068475445733323945000069233858779313998714353584391713834142332102984064 1940462506493937836423232805734801089155072707325241167240476988555700995453798698748788321 1018580183933406401202698289938013025525803430691747439316784578261582363715810685194682752 ⟨299, of_decide_eq_true rfl⟩ cert365 cert494 (by decide +kernel) checked365 checked494
/-- The coverage subtree at node 495; `checked495` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert495 : Certificate 303 1228 1694 := (.reject ⟨663, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked495 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492316598065372644001833657521881611988156001 62195766163358068475445733323945000069233858735757855748473461068401884391065771917696 cert495 = true := by
  decide +kernel
/-- The coverage subtree at node 363; `checked363` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert363 : Certificate 303 1228 1694 := .split ⟨135, of_decide_eq_true rfl⟩ cert364 cert495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked363 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 62195766163358068475445733323945000069233858735757855748473461068401884391065771917696 cert363 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 62195766163358068475445733323945000069233858735757855748473461068401884391065771917696 921944518326694793289009961530112008629338510492316598065372644001833657521881611988156001 62195766163358068475445733323945000069233858779313998714353584391713834142332102984064 ⟨135, of_decide_eq_true rfl⟩ cert364 cert495 (by decide +kernel) checked364 checked495
/-- The coverage subtree at node 496; `checked496` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert496 : Certificate 303 1228 1694 := (.reject ⟨606, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked496 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273212063590224347742077259434061541195361 62195766163358068475445733323945000069233858735587714565012991836670197087349887811968 cert496 = true := by
  decide +kernel
/-- The coverage subtree at node 362; `checked362` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert362 : Certificate 303 1228 1694 := .split ⟨127, of_decide_eq_true rfl⟩ cert363 cert496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked362 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 62195766163358068475445733323945000069233858735587714565012991836670197087349887811968 cert362 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 62195766163358068475445733323945000069233858735587714565012991836670197087349887811968 921944518326694793289009961530112008629338510492273212063590224347742077259434061541195361 62195766163358068475445733323945000069233858735757855748473461068401884391065771917696 ⟨127, of_decide_eq_true rfl⟩ cert363 cert496 (by decide +kernel) checked363 checked496
/-- The coverage subtree at node 497; `checked497` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert497 : Certificate 303 1228 1694 := (.reject ⟨591, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked497 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273047239318747018173837187358586778467937 62195766163358068475445733323945000069233858735582397653029852173178581859108766433664 cert497 = true := by
  decide +kernel
/-- The coverage subtree at node 361; `checked361` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert361 : Certificate 303 1228 1694 := .split ⟨122, of_decide_eq_true rfl⟩ cert362 cert497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked361 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 62195766163358068475445733323945000069233858735582397653029852173178581859108766433664 cert361 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 62195766163358068475445733323945000069233858735582397653029852173178581859108766433664 921944518326694793289009961530112008629338510492273047239318747018173837187358586778467937 62195766163358068475445733323945000069233858735587714565012991836670197087349887811968 ⟨122, of_decide_eq_true rfl⟩ cert362 cert497 (by decide +kernel) checked362 checked497
/-- The coverage subtree at node 498; `checked498` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert498 : Certificate 303 1228 1694 := (.reject ⟨581, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked498 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273042088560263351624829685106228192132705 62195766163358068475445733323945000069233858735582231499530379058694468883226231390592 cert498 = true := by
  decide +kernel
/-- The coverage subtree at node 360; `checked360` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert360 : Certificate 303 1228 1694 := .split ⟨117, of_decide_eq_true rfl⟩ cert361 cert498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked360 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 62195766163358068475445733323945000069233858735582231499530379058694468883226231390592 cert360 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 62195766163358068475445733323945000069233858735582231499530379058694468883226231390592 921944518326694793289009961530112008629338510492273042088560263351624829685106228192132705 62195766163358068475445733323945000069233858735582397653029852173178581859108766433664 ⟨117, of_decide_eq_true rfl⟩ cert361 cert498 (by decide +kernel) checked361 checked498
/-- The coverage subtree at node 499; `checked499` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert499 : Certificate 303 1228 1694 := (.reject ⟨532, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked499 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922416905083312171407342319282732641 62195766163358068475445733323945000069233858735582231489389174256868633671252605747584 cert499 = true := by
  decide +kernel
/-- The coverage subtree at node 359; `checked359` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert359 : Certificate 303 1228 1694 := .split ⟨103, of_decide_eq_true rfl⟩ cert360 cert499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked359 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 62195766163358068475445733323945000069233858735582231489389174256868633671252605747584 cert359 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 62195766163358068475445733323945000069233858735582231489389174256868633671252605747584 921944518326694793289009961530112008629338510492273041922416905083312171407342319282732641 62195766163358068475445733323945000069233858735582231499530379058694468883226231390592 ⟨103, of_decide_eq_true rfl⟩ cert360 cert499 (by decide +kernel) checked360 checked499
/-- The coverage subtree at node 357; `checked357` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert357 : Certificate 303 1228 1694 := .split ⟨124, of_decide_eq_true rfl⟩ cert358 cert359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked357 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735582231489389174256868633671252605747584 cert357 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735582231489389174256868633671252605747584 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 62195766163358068475445733323945000069233858735603499137321732910835094584217091260800 ⟨124, of_decide_eq_true rfl⟩ cert358 cert359 (by decide +kernel) checked358 checked359
/-- The coverage subtree at node 500; `checked500` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert500 : Certificate 303 1228 1694 := (.reject ⟨508, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked500 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654760098970456607340618877874781793 62195766163358068475445733323945000069233858735582231488121523656640404269755902542208 cert500 = true := by
  decide +kernel
/-- The coverage subtree at node 356; `checked356` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert356 : Certificate 303 1228 1694 := .split ⟨100, of_decide_eq_true rfl⟩ cert357 cert500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked356 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735582231488121523656640404269755902542208 cert356 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735582231488121523656640404269755902542208 921944518326694793289009961530112008629338510492273020654760098970456607340618877874781793 62195766163358068475445733323945000069233858735582231489389174256868633671252605747584 ⟨100, of_decide_eq_true rfl⟩ cert357 cert500 (by decide +kernel) checked357 checked500
/-- The coverage subtree at node 501; `checked501` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert501 : Certificate 303 1228 1694 := (.reject ⟨499, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked501 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758910548018893375554974715526753 62195766163358068475445733323945000069233858735582231488042295494126139932162358591872 cert501 = true := by
  decide +kernel
/-- The coverage subtree at node 355; `checked355` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert355 : Certificate 303 1228 1694 := .split ⟨96, of_decide_eq_true rfl⟩ cert356 cert501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked355 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735582231488042295494126139932162358591872 cert355 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735582231488042295494126139932162358591872 921944518326694793289009961530112008629338510492273020654758910548018893375554974715526753 62195766163358068475445733323945000069233858735582231488121523656640404269755902542208 ⟨96, of_decide_eq_true rfl⟩ cert356 cert501 (by decide +kernel) checked356 checked501
/-- The coverage subtree at node 502; `checked502` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert502 : Certificate 303 1228 1694 := (.reject ⟨198, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked502 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758870933937636243386177943551585 62195766163358068475445733323945000069233858735582231488002681412869007763365586616704 cert502 = true := by
  decide +kernel
/-- The coverage subtree at node 354; `checked354` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert354 : Certificate 303 1228 1694 := .split ⟨95, of_decide_eq_true rfl⟩ cert355 cert502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked354 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735582231488002681412869007763365586616704 cert354 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735582231488002681412869007763365586616704 921944518326694793289009961530112008629338510492273020654758870933937636243386177943551585 62195766163358068475445733323945000069233858735582231488042295494126139932162358591872 ⟨95, of_decide_eq_true rfl⟩ cert355 cert502 (by decide +kernel) checked355 checked502
/-- The coverage subtree at node 503; `checked503` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert503 : Certificate 303 1228 1694 := (.reject ⟨488, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked503 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758851126897007677301779557564001 62195766163358068475445733323945000069233858735582231487982874372240441678967200629120 cert503 = true := by
  decide +kernel
/-- The coverage subtree at node 353; `checked353` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert353 : Certificate 303 1228 1694 := .split ⟨94, of_decide_eq_true rfl⟩ cert354 cert503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked353 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735582231487982874372240441678967200629120 cert353 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735582231487982874372240441678967200629120 921944518326694793289009961530112008629338510492273020654758851126897007677301779557564001 62195766163358068475445733323945000069233858735582231488002681412869007763365586616704 ⟨94, of_decide_eq_true rfl⟩ cert354 cert503 (by decide +kernel) checked354 checked503
/-- The coverage subtree at node 504; `checked504` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert504 : Certificate 303 1228 1694 := (.reject ⟨486, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked504 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758836271616536252738480768073313 62195766163358068475445733323945000069233858735582231487977922612083300157867604132224 cert504 = true := by
  decide +kernel
/-- The coverage subtree at node 352; `checked352` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert352 : Certificate 303 1228 1694 := .split ⟨92, of_decide_eq_true rfl⟩ cert353 cert504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked352 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735582231487977922612083300157867604132224 cert352 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735582231487977922612083300157867604132224 921944518326694793289009961530112008629338510492273020654758836271616536252738480768073313 62195766163358068475445733323945000069233858735582231487982874372240441678967200629120 ⟨92, of_decide_eq_true rfl⟩ cert353 cert504 (by decide +kernel) checked353 checked504
/-- The coverage subtree at node 505; `checked505` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert505 : Certificate 303 1228 1694 := (.reject ⟨447, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked505 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831339199192225051447966875233 62195766163358068475445733323945000069233858735582231487977903269270186323800808833408 cert505 = true := by
  decide +kernel
/-- The coverage subtree at node 351; `checked351` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert351 : Certificate 303 1228 1694 := .split ⟨84, of_decide_eq_true rfl⟩ cert352 cert505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked351 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735582231487977903269270186323800808833408 cert351 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735582231487977903269270186323800808833408 921944518326694793289009961530112008629338510492273020654758831339199192225051447966875233 62195766163358068475445733323945000069233858735582231487977922612083300157867604132224 ⟨84, of_decide_eq_true rfl⟩ cert352 cert505 (by decide +kernel) checked352 checked505
/-- The coverage subtree at node 506; `checked506` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert506 : Certificate 303 1228 1694 := (.reject ⟨439, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked506 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273021983986827104772252015024441451920993 62195766163358068475445733323945000069233858735580902259982118353397282516740528488832 cert506 = true := by
  decide +kernel
/-- The coverage subtree at node 350; `checked350` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert350 : Certificate 303 1228 1694 := .split ⟨120, of_decide_eq_true rfl⟩ cert351 cert506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked350 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735580902259982118353397282516740528488832 cert350 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475445733323945000069233858735580902259982118353397282516740528488832 921944518326694793289009961530112008629338510492273021983986827104772252015024441451920993 62195766163358068475445733323945000069233858735582231487977903269270186323800808833408 ⟨120, of_decide_eq_true rfl⟩ cert351 cert506 (by decide +kernel) checked351 checked506
/-- The coverage subtree at node 507; `checked507` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert507 : Certificate 303 1228 1694 := (.reject ⟨373, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked507 : Certificate.checkMask projection candidates clauses 921944518326694793289010172154695345743711906328328387995623469110047180209439889793531489 62195766163358068475235108740607885695838022680213561395344328162596184294231906533760 cert507 = true := by
  decide +kernel
/-- The coverage subtree at node 349; `checked349` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert349 : Certificate 303 1228 1694 := .split ⟨217, of_decide_eq_true rfl⟩ cert350 cert507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked349 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475235108740607885695838022680213561395344328162596184294231906533760 cert349 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475235108740607885695838022680213561395344328162596184294231906533760 921944518326694793289010172154695345743711906328328387995623469110047180209439889793531489 62195766163358068475445733323945000069233858735580902259982118353397282516740528488832 ⟨217, of_decide_eq_true rfl⟩ cert350 cert507 (by decide +kernel) checked350 checked507
/-- The coverage subtree at node 508; `checked508` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert508 : Certificate 303 1228 1694 := (.reject ⟨349, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked508 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319861101477700250816790113 62195766163358068475235108740607885695838022680213561395344328157873817811362261320064 cert508 = true := by
  decide +kernel
/-- The coverage subtree at node 348; `checked348` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert348 : Certificate 303 1228 1694 := .split ⟨72, of_decide_eq_true rfl⟩ cert349 cert508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked348 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475235108740607885695838022680213561395344328157873817811362261320064 cert348 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475235108740607885695838022680213561395344328157873817811362261320064 921944518326694793289009961530112008629338510492273020654758831319861101477700250816790113 62195766163358068475235108740607885695838022680213561395344328162596184294231906533760 ⟨72, of_decide_eq_true rfl⟩ cert349 cert508 (by decide +kernel) checked349 checked508
/-- The coverage subtree at node 509; `checked509` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert509 : Certificate 303 1228 1694 := (.reject ⟨288, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked509 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856380264138885778423393 62195766163358068475235108740607885695838022680213561395344328157872664889857654473088 cert509 = true := by
  decide +kernel
/-- The coverage subtree at node 347; `checked347` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert347 : Certificate 303 1228 1694 := .split ⟨60, of_decide_eq_true rfl⟩ cert348 cert509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked347 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475235108740607885695838022680213561395344328157872664889857654473088 cert347 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 62195766163358068475235108740607885695838022680213561395344328157872664889857654473088 921944518326694793289009961530112008629338510492273020654758831319856380264138885778423393 62195766163358068475235108740607885695838022680213561395344328157873817811362261320064 ⟨60, of_decide_eq_true rfl⟩ cert348 cert509 (by decide +kernel) checked348 checked509
/-- The coverage subtree at node 510; `checked510` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert510 : Certificate 303 1228 1694 := (.reject ⟨146, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked510 : Certificate.checkMask projection candidates clauses 922006683731246016619279384311130361234351067511122689119438889316968024048343947843518049 30361612134738205812327722255280683281003830545096715286331046227727763290982531456 cert510 = true := by
  decide +kernel
/-- The coverage subtree at node 346; `checked346` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert346 : Certificate 303 1228 1694 := .split ⟨285, of_decide_eq_true rfl⟩ cert347 cert510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked346 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286331046227727763290982531456 cert346 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286331046227727763290982531456 922006683731246016619279384311130361234351067511122689119438889316968024048343947843518049 62195766163358068475235108740607885695838022680213561395344328157872664889857654473088 ⟨285, of_decide_eq_true rfl⟩ cert347 cert510 (by decide +kernel) checked347 checked510
/-- The coverage subtree at node 511; `checked511` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert511 : Certificate 303 1228 1694 := (.reject ⟨24, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked511 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576545 30361612134738205812327722255280683281003830545096715286331046227727763290982531328 cert511 = true := by
  decide +kernel
/-- The coverage subtree at node 345; `checked345` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert345 : Certificate 303 1228 1694 := .split ⟨7, of_decide_eq_true rfl⟩ cert346 cert511
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked345 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286331046227727763290982531328 cert345 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286331046227727763290982531328 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576545 30361612134738205812327722255280683281003830545096715286331046227727763290982531456 ⟨7, of_decide_eq_true rfl⟩ cert346 cert511 (by decide +kernel) checked346 checked511
/-- The coverage subtree at node 512; `checked512` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert512 : Certificate 303 1228 1694 := (.reject ⟨277, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked512 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831329527785668134414569225825 30361612134738205812327722255280683281003830545096715286321374821170846257584881920 cert512 = true := by
  decide +kernel
/-- The coverage subtree at node 344; `checked344` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert344 : Certificate 303 1228 1694 := .split ⟨83, of_decide_eq_true rfl⟩ cert345 cert512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked344 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286321374821170846257584881920 cert344 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286321374821170846257584881920 921944518326694793289009961530112008629338510492273020654758831329527785668134414569225825 30361612134738205812327722255280683281003830545096715286331046227727763290982531328 ⟨83, of_decide_eq_true rfl⟩ cert345 cert512 (by decide +kernel) checked345 checked512
/-- The coverage subtree at node 513; `checked513` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert513 : Certificate 303 1228 1694 := (.reject ⟨150, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked513 : Certificate.checkMask projection candidates clauses 921944518326694793289009961735800078294489265761644168474427644442698362315414864090152545 30361612134738205812122034185615532525734459397277046473198532837966648774666305792 cert513 = true := by
  decide +kernel
/-- The coverage subtree at node 343; `checked343` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert343 : Certificate 303 1228 1694 := .split ⟨207, of_decide_eq_true rfl⟩ cert344 cert513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked343 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812122034185615532525734459397277046473198532837966648774666305792 cert343 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812122034185615532525734459397277046473198532837966648774666305792 921944518326694793289009961735800078294489265761644168474427644442698362315414864090152545 30361612134738205812327722255280683281003830545096715286321374821170846257584881920 ⟨207, of_decide_eq_true rfl⟩ cert344 cert513 (by decide +kernel) checked344 checked513
/-- The coverage subtree at node 514; `checked514` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert514 : Certificate 303 1228 1694 := (.reject ⟨242, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked514 : Certificate.checkMask projection candidates clauses 921944548680896234316026694646704302746821426779879880844438850879425281281596837502959201 7410693711189079005441891498049609446852537087366453638963935796269318334923008 cert514 = true := by
  decide +kernel
/-- The coverage subtree at node 342; `checked342` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert342 : Certificate 303 1228 1694 := .split ⟨274, of_decide_eq_true rfl⟩ cert343 cert514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked342 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852537087366453638963935796269318334923008 cert342 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852537087366453638963935796269318334923008 921944548680896234316026694646704302746821426779879880844438850879425281281596837502959201 30361612134738205812122034185615532525734459397277046473198532837966648774666305792 ⟨274, of_decide_eq_true rfl⟩ cert343 cert514 (by decide +kernel) checked343 checked514
/-- The coverage subtree at node 515; `checked515` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert515 : Certificate 303 1228 1694 := (.reject ⟨239, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked515 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273031288582797599183362341673863414333025 7410693711189079005441891498049609446852526453542487359636952565812836092166400 cert515 = true := by
  decide +kernel
/-- The coverage subtree at node 341; `checked341` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert341 : Certificate 303 1228 1694 := .split ⟨123, of_decide_eq_true rfl⟩ cert342 cert515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked341 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852526453542487359636952565812836092166400 cert341 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852526453542487359636952565812836092166400 921944518326694793289009961530112008629338510492273031288582797599183362341673863414333025 7410693711189079005441891498049609446852537087366453638963935796269318334923008 ⟨123, of_decide_eq_true rfl⟩ cert342 cert515 (by decide +kernel) checked342 checked515
/-- The coverage subtree at node 516; `checked516` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert516 : Certificate 303 1228 1694 := (.reject ⟨44, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked516 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171592801 7410693711189079005441891498049609446852526453542487359636952565812836092150016 cert516 = true := by
  decide +kernel
/-- The coverage subtree at node 340; `checked340` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert340 : Certificate 303 1228 1694 := .split ⟨14, of_decide_eq_true rfl⟩ cert341 cert516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked340 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852526453542487359636952565812836092150016 cert340 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852526453542487359636952565812836092150016 921944518326694793289009961530112008629338510492273020654758831319856379111217381171592801 7410693711189079005441891498049609446852526453542487359636952565812836092166400 ⟨14, of_decide_eq_true rfl⟩ cert341 cert516 (by decide +kernel) checked341 checked516
/-- The coverage subtree at node 517; `checked517` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert517 : Certificate 303 1228 1694 := (.reject ⟨159, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked517 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319857559702838098582879841 7410693711189079005441891498049609446852526453542487359635771974192118680846592 cert517 = true := by
  decide +kernel
/-- The coverage subtree at node 339; `checked339` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert339 : Certificate 303 1228 1694 := .split ⟨70, of_decide_eq_true rfl⟩ cert340 cert517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked339 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852526453542487359635771974192118680846592 cert339 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852526453542487359635771974192118680846592 921944518326694793289009961530112008629338510492273020654758831319857559702838098582879841 7410693711189079005441891498049609446852526453542487359636952565812836092150016 ⟨70, of_decide_eq_true rfl⟩ cert340 cert517 (by decide +kernel) checked340 checked517
/-- The coverage subtree at node 337; `checked337` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert337 : Certificate 303 1228 1694 := .split ⟨31, of_decide_eq_true rfl⟩ cert338 cert339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked337 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217379024092769 7410693711189079005441891498049609446852526453542487359635771974192118680846592 cert337 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217379024092769 7410693711189079005441891498049609446852526453542487359635771974192118680846592 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852526453542487359635771974192120828330240 ⟨31, of_decide_eq_true rfl⟩ cert338 cert339 (by decide +kernel) checked338 checked339
/-- The coverage subtree at node 518; `checked518` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert518 : Certificate 303 1228 1694 := (.reject ⟨76, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked518 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217379040869985 7410693711189079005441891498049609446852526453542487359635771974192118664069376 cert518 = true := by
  decide +kernel
/-- The coverage subtree at node 336; `checked336` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert336 : Certificate 303 1228 1694 := .split ⟨24, of_decide_eq_true rfl⟩ cert337 cert518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked336 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217379024092769 7410693711189079005441891498049609446852526453542487359635771974192118664069376 cert336 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217379024092769 7410693711189079005441891498049609446852526453542487359635771974192118664069376 921944518326694793289009961530112008629338510492273020654758831319856379111217379040869985 7410693711189079005441891498049609446852526453542487359635771974192118680846592 ⟨24, of_decide_eq_true rfl⟩ cert337 cert518 (by decide +kernel) checked337 checked518
/-- The coverage subtree at node 334; `checked334` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert334 : Certificate 303 1228 1694 := .split ⟨221, of_decide_eq_true rfl⟩ cert335 cert336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked334 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446852526453542487359635771974192118664069376 cert334 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446852526453542487359635771974192118664069376 921944518326694793289009961530112008629338510492273020654758831319856379111217379024092769 7410693711192448998775285328023942823738403907376692002688589545752256615350528 ⟨221, of_decide_eq_true rfl⟩ cert335 cert336 (by decide +kernel) checked335 checked336
/-- The coverage subtree at node 519; `checked519` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert519 : Certificate 303 1228 1694 := (.reject ⟨68, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked519 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115408921272407566738465217514532874238344801 7410693711189079005441891498049609446830748382059547297974115999316485498536192 cert519 = true := by
  decide +kernel
/-- The coverage subtree at node 333; `checked333` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert333 : Certificate 303 1228 1694 := .split ⟨134, of_decide_eq_true rfl⟩ cert334 cert519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked333 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446830748382059547297974115999316485498536192 cert333 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446830748382059547297974115999316485498536192 921944518326694793289006591536778614799364177115408921272407566738465217514532874238344801 7410693711189079005441891498049609446852526453542487359635771974192118664069376 ⟨134, of_decide_eq_true rfl⟩ cert334 cert519 (by decide +kernel) checked334 checked519
/-- The coverage subtree at node 520; `checked520` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert520 : Certificate 303 1228 1694 := (.reject ⟨58, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked520 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072877153 7410693711189079005441891498049609446830748382059547297974115999316485498470656 cert520 = true := by
  decide +kernel
/-- The coverage subtree at node 332; `checked332` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert332 : Certificate 303 1228 1694 := .split ⟨16, of_decide_eq_true rfl⟩ cert333 cert520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked332 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446830748382059547297974115999316485498470656 cert332 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446830748382059547297974115999316485498470656 921944518326694793289006591536778614799364177115387143200924626676803561539657241072877153 7410693711189079005441891498049609446830748382059547297974115999316485498536192 ⟨16, of_decide_eq_true rfl⟩ cert333 cert520 (by decide +kernel) checked333 checked520
/-- The coverage subtree at node 521; `checked521` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert521 : Certificate 303 1228 1694 := (.reject ⟨32, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked521 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811873 7410693711189079005441891498049609446830748382059547297974115999316485498470400 cert521 = true := by
  decide +kernel
/-- The coverage subtree at node 331; `checked331` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert331 : Certificate 303 1228 1694 := .split ⟨8, of_decide_eq_true rfl⟩ cert332 cert521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked331 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446830748382059547297974115999316485498470400 cert331 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446830748382059547297974115999316485498470400 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811873 7410693711189079005441891498049609446830748382059547297974115999316485498470656 ⟨8, of_decide_eq_true rfl⟩ cert332 cert521 (by decide +kernel) checked332 checked521
/-- The coverage subtree at node 522; `checked522` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert522 : Certificate 303 1228 1694 := (.reject ⟨51, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked522 : Certificate.checkMask projection candidates clauses 921944518326694793289007434035111963256857760459608612564383177837566765932547275560631905 7410693711188236507108543040556026102609279018600996137210911606426451010650112 cert522 = true := by
  decide +kernel
/-- The coverage subtree at node 330; `checked330` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert330 : Certificate 303 1228 1694 := .split ⟨219, of_decide_eq_true rfl⟩ cert331 cert522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked330 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711188236507108543040556026102609279018600996137210911606426451010650112 cert330 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711188236507108543040556026102609279018600996137210911606426451010650112 921944518326694793289007434035111963256857760459608612564383177837566765932547275560631905 7410693711189079005441891498049609446830748382059547297974115999316485498470400 ⟨219, of_decide_eq_true rfl⟩ cert331 cert522 (by decide +kernel) checked331 checked522
/-- The coverage subtree at node 523; `checked523` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert523 : Certificate 303 1228 1694 := (.reject ⟨50, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked523 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657249662746209 7410693711188236507108543040556026102609279018600996137210911606426442420715520 cert523 = true := by
  decide +kernel
/-- The coverage subtree at node 329; `checked329` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert329 : Certificate 303 1228 1694 := .split ⟨33, of_decide_eq_true rfl⟩ cert330 cert523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked329 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711188236507108543040556026102609279018600996137210911606426442420715520 cert329 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711188236507108543040556026102609279018600996137210911606426442420715520 921944518326694793289006591536778614799364177115387143200924626676803561539657249662746209 7410693711188236507108543040556026102609279018600996137210911606426451010650112 ⟨33, of_decide_eq_true rfl⟩ cert330 cert523 (by decide +kernel) checked330 checked523
/-- The coverage subtree at node 524; `checked524` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert524 : Certificate 303 1228 1694 := (.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨681, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨508, of_decide_eq_true rfl⟩)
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
(.reject ⟨63, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨64, of_decide_eq_true rfl⟩)
(.split ⟨220, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨244, of_decide_eq_true rfl⟩
(.reject ⟨152, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨171, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨243, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨277, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.reject ⟨159, of_decide_eq_true rfl⟩)
(.split ⟨254, of_decide_eq_true rfl⟩
(.reject ⟨121, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨297, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨299, of_decide_eq_true rfl⟩)
(.split ⟨156, of_decide_eq_true rfl⟩
(.reject ⟨304, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨305, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨329, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨413, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨125, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.reject ⟨210, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨256, of_decide_eq_true rfl⟩
(.reject ⟨379, of_decide_eq_true rfl⟩)
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨123, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨415, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨416, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.reject ⟨211, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨160, of_decide_eq_true rfl⟩
(.reject ⟨422, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨430, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨472, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨360, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨361, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨366, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨473, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨488, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨489, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨490, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨492, of_decide_eq_true rfl⟩)
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨493, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨511, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨505, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨182, of_decide_eq_true rfl⟩
(.reject ⟨519, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨191, of_decide_eq_true rfl⟩
(.reject ⟨634, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨642, of_decide_eq_true rfl⟩)
(.split ⟨279, of_decide_eq_true rfl⟩
(.reject ⟨609, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨250, of_decide_eq_true rfl⟩
(.reject ⟨798, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨903, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨1144, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨2, of_decide_eq_true rfl⟩
(.reject ⟨1176, of_decide_eq_true rfl⟩)
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨626, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨1179, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1195, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨1227, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1260, of_decide_eq_true rfl⟩)
(.split ⟨281, of_decide_eq_true rfl⟩
(.reject ⟨1290, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨1292, of_decide_eq_true rfl⟩)
(.split ⟨282, of_decide_eq_true rfl⟩
(.reject ⟨1336, of_decide_eq_true rfl⟩)
(.split ⟨261, of_decide_eq_true rfl⟩
(.reject ⟨1294, of_decide_eq_true rfl⟩)
(.split ⟨217, of_decide_eq_true rfl⟩
(.reject ⟨1523, of_decide_eq_true rfl⟩)
(.split ⟨283, of_decide_eq_true rfl⟩
(.reject ⟨1581, of_decide_eq_true rfl⟩)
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
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨185, of_decide_eq_true rfl⟩
(.reject ⟨1019, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨1197, of_decide_eq_true rfl⟩)
(.split ⟨242, of_decide_eq_true rfl⟩
(.accept ⟨987, of_decide_eq_true rfl⟩)
(.reject ⟨356, of_decide_eq_true rfl⟩)))
(.reject ⟨1173, of_decide_eq_true rfl⟩))
(.reject ⟨1172, of_decide_eq_true rfl⟩))
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨1170, of_decide_eq_true rfl⟩)))
(.reject ⟨1018, of_decide_eq_true rfl⟩))
(.reject ⟨215, of_decide_eq_true rfl⟩))
(.reject ⟨1017, of_decide_eq_true rfl⟩))
(.reject ⟨1016, of_decide_eq_true rfl⟩))
(.reject ⟨967, of_decide_eq_true rfl⟩))
(.reject ⟨653, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨587, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩))
(.reject ⟨217, of_decide_eq_true rfl⟩))
(.reject ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨242, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨256, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨354, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨1015, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨1227, of_decide_eq_true rfl⟩))))))
(.reject ⟨356, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))))))))))
(.reject ⟨495, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))))
(.reject ⟨105, of_decide_eq_true rfl⟩)))))
(.reject ⟨98, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨30, of_decide_eq_true rfl⟩))))))))
(.reject ⟨350, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨582, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked524 : Certificate.checkMask projection candidates clauses 921944518334105487000194828043887157839920203217996422219525622775328846916163681369767521 38685626229920002123759616 cert524 = true := by
  decide +kernel
/-- The coverage subtree at node 328; `checked328` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert328 : Certificate 303 1228 1694 := .split ⟨262, of_decide_eq_true rfl⟩ cert329 cert524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked328 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 38685626229920002123759616 cert328 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 38685626229920002123759616 921944518334105487000194828043887157839920203217996422219525622775328846916163681369767521 7410693711188236507108543040556026102609279018600996137210911606426442420715520 ⟨262, of_decide_eq_true rfl⟩ cert329 cert524 (by decide +kernel) checked329 checked524
/-- The coverage subtree at node 326; `checked326` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert326 : Certificate 303 1228 1694 := .split ⟨228, of_decide_eq_true rfl⟩ cert327 cert328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked326 : Certificate.checkMask projection candidates clauses 921944518326694793288575232390104204562649504873994829110146432366042912379959583308824161 38685626229920002123759616 cert326 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793288575232390104204562649504873994829110146432366042912379959583308824161 38685626229920002123759616 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 431359146674410236714672241392314090778194349446275389617659887747072 ⟨228, of_decide_eq_true rfl⟩ cert327 cert328 (by decide +kernel) checked327 checked328
/-- The coverage subtree at node 324; `checked324` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert324 : Certificate 303 1228 1694 := .split ⟨111, of_decide_eq_true rfl⟩ cert325 cert326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked324 : Certificate.checkMask projection candidates clauses 921944518326694793288575232390104204562649504873994829107550283936775498565694335144214113 38685626229920002123759616 cert324 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793288575232390104204562649504873994829107550283936775498565694335144214113 38685626229920002123759616 921944518326694793288575232390104204562649504873994829110146432366042912379959583308824161 2596148467953040044185250288369664 ⟨111, of_decide_eq_true rfl⟩ cert325 cert326 (by decide +kernel) checked325 checked326
/-- The coverage subtree at node 322; `checked322` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert322 : Certificate 303 1228 1694 := .split ⟨176, of_decide_eq_true rfl⟩ cert323 cert324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked322 : Certificate.checkMask projection candidates clauses 921944518326694793288575232390104204466868533569876775460153594739881174589523140007738977 38685626229920002123759616 cert322 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793288575232390104204466868533569876775460153594739881174589523140007738977 38685626229920002123759616 921944518326694793288575232390104204562649504873994829107550283936775498565694335144214113 95780971304118053647396689235579950206091197260234752 ⟨176, of_decide_eq_true rfl⟩ cert323 cert324 (by decide +kernel) checked323 checked324
/-- The coverage subtree at node 320; `checked320` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert320 : Certificate 303 1228 1694 := .split ⟨249, of_decide_eq_true rfl⟩ cert321 cert322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked320 : Certificate.checkMask projection candidates clauses 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413665 38685626229920002123759616 cert320 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413665 38685626229920002123759616 921944518326694793288575232390104204466868533569876775460153594739881174589523140007738977 904625697166532776746648320380374280103671755200355592184492295063945084928 ⟨249, of_decide_eq_true rfl⟩ cert321 cert322 (by decide +kernel) checked321 checked322
/-- The coverage subtree at node 318; `checked318` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert318 : Certificate 303 1228 1694 := .split ⟨0, of_decide_eq_true rfl⟩ cert319 cert320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked318 : Certificate.checkMask projection candidates clauses 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413664 38685626229920002123759616 cert318 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413664 38685626229920002123759616 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413665 38685626229920002123759617 ⟨0, of_decide_eq_true rfl⟩ cert319 cert320 (by decide +kernel) checked319 checked320
/-- The coverage subtree at node 316; `checked316` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert316 : Certificate 303 1228 1694 := .split ⟨174, of_decide_eq_true rfl⟩ cert317 cert318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked316 : Certificate.checkMask projection candidates clauses 921944518326693888662878065857327457794602910369567158376549222123751035333105279402294880 38685626229920002123759616 cert316 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326693888662878065857327457794602910369567158376549222123751035333105279402294880 38685626229920002123759616 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413664 23945242826029513411849172337909207223962800907878400 ⟨174, of_decide_eq_true rfl⟩ cert317 cert318 (by decide +kernel) checked317 checked318
/-- The coverage subtree at node 314; `checked314` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert314 : Certificate 303 1228 1694 := .split ⟨236, of_decide_eq_true rfl⟩ cert315 cert316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked314 : Certificate.checkMask projection candidates clauses 921944518326693888552450124308678437195646816573134751137331478569024850450504891821506144 38685626229920002123759616 cert314 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326693888552450124308678437195646816573134751137331478569024850450504891821506144 38685626229920002123759616 921944518326693888662878065857327457794602910369567158376549222123751035333105279402294880 110427941548649020598956093796432407239217743593411811112520389704548352 ⟨236, of_decide_eq_true rfl⟩ cert315 cert316 (by decide +kernel) checked315 checked316
/-- The coverage subtree at node 312; `checked312` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert312 : Certificate 303 1228 1694 := .split ⟨240, of_decide_eq_true rfl⟩ cert313 cert314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked312 : Certificate.checkMask projection candidates clauses 921944518326693886785603059530294107612349315830216235309847581693405892328898690528886368 38685626229920002123759616 cert312 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326693886785603059530294107612349315830216235309847581693405892328898690528886368 38685626229920002123759616 921944518326693888552450124308678437195646816573134751137331478569024850450504891821506144 1766847064778384329583297500742918515827483896914304584351526203416379392 ⟨240, of_decide_eq_true rfl⟩ cert313 cert314 (by decide +kernel) checked313 checked314
/-- The coverage subtree at node 310; `checked310` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert310 : Certificate 303 1228 1694 := .split ⟨263, of_decide_eq_true rfl⟩ cert311 cert312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked310 : Certificate.checkMask projection candidates clauses 921944518311872499363226586516077021531237263624997677272645589496355321575885809934974560 38685626229920002123759616 cert310 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872499363226586516077021531237263624997677272645589496355321575885809934974560 38685626229920002123759616 921944518326693886785603059530294107612349315830216235309847581693405892328898690528886368 14821387422376473014217086081112052205218558037201992235736196982932882717671424 ⟨263, of_decide_eq_true rfl⟩ cert311 cert312 (by decide +kernel) checked311 checked312
/-- The coverage subtree at node 308; `checked308` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert308 : Certificate 303 1228 1694 := .split ⟨66, of_decide_eq_true rfl⟩ cert309 cert310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked308 : Certificate.checkMask projection candidates clauses 921944518311872499363226586516077021531237263624997677272645589496355247788909515096768096 38685626229920002123759616 cert308 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872499363226586516077021531237263624997677272645589496355247788909515096768096 38685626229920002123759616 921944518311872499363226586516077021531237263624997677272645589496355321575885809934974560 38685700016896296961966080 ⟨66, of_decide_eq_true rfl⟩ cert309 cert310 (by decide +kernel) checked309 checked310
/-- The coverage subtree at node 306; `checked306` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert306 : Certificate 303 1228 1694 := .split ⟨241, of_decide_eq_true rfl⟩ cert307 cert308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked306 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528544 38685626229920002123759616 cert306 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528544 38685626229920002123759616 921944518311872499363226586516077021531237263624997677272645589496355247788909515096768096 3533694129556768659166595001485837031654967793789923542473132404708999168 ⟨241, of_decide_eq_true rfl⟩ cert307 cert308 (by decide +kernel) checked307 checked308
/-- The coverage subtree at node 304; `checked304` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert304 : Certificate 303 1228 1694 := .split ⟨5, of_decide_eq_true rfl⟩ cert305 cert306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked304 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528512 38685626229920002123759616 cert304 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528512 38685626229920002123759616 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528544 38685626229920002123759648 ⟨5, of_decide_eq_true rfl⟩ cert305 cert306 (by decide +kernel) checked305 checked306
/-- The coverage subtree at node 302; `checked302` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert302 : Certificate 303 1228 1694 := .split ⟨56, of_decide_eq_true rfl⟩ cert303 cert304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked302 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600576 38685626229920002123759616 cert302 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600576 38685626229920002123759616 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528512 38685626301977596161687552 ⟨56, of_decide_eq_true rfl⟩ cert303 cert304 (by decide +kernel) checked303 checked304
/-- The coverage subtree at node 300; `checked300` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert300 : Certificate 303 1228 1694 := .split ⟨6, of_decide_eq_true rfl⟩ cert301 cert302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked300 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600512 38685626229920002123759616 cert300 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600512 38685626229920002123759616 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600576 38685626229920002123759680 ⟨6, of_decide_eq_true rfl⟩ cert301 cert302 (by decide +kernel) checked301 checked302
/-- The coverage subtree at node 298; `checked298` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert298 : Certificate 303 1228 1694 := .split ⟨239, of_decide_eq_true rfl⟩ cert299 cert300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked298 : Certificate.checkMask projection candidates clauses 921944518311872494946108924570116197572993511767701387703935847307307852412836417827290624 38685626229920002123759616 cert298 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494946108924570116197572993511767701387703935847307307852412836417827290624 38685626229920002123759616 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600512 883423532389192164791648750371459257913741948476495105290723102770069504 ⟨239, of_decide_eq_true rfl⟩ cert299 cert300 (by decide +kernel) checked299 checked300
/-- The coverage subtree at node 296; `checked296` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert296 : Certificate 303 1228 1694 := .split ⟨131, of_decide_eq_true rfl⟩ cert297 cert298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked296 : Certificate.checkMask projection candidates clauses 921944518311872494946108924570116197572993511767698665445000479799600145415976963681598976 38685626229920002123759616 cert296 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494946108924570116197572993511767698665445000479799600145415976963681598976 38685626229920002123759616 921944518311872494946108924570116197572993511767701387703935847307307852412836417827290624 2722258935367546393333226779456269451264 ⟨131, of_decide_eq_true rfl⟩ cert297 cert298 (by decide +kernel) checked297 checked298
/-- The coverage subtree at node 294; `checked294` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert294 : Certificate 303 1228 1694 := .split ⟨238, of_decide_eq_true rfl⟩ cert295 cert296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked294 : Certificate.checkMask projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580695405885575413358444032 38685626229920002123759616 cert294 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580695405885575413358444032 38685626229920002123759616 921944518311872494946108924570116197572993511767698665445000479799600145415976963681598976 441711766194596082395824375185729628956870974257590365760321552446914560 ⟨238, of_decide_eq_true rfl⟩ cert295 cert296 (by decide +kernel) checked295 checked296
/-- The coverage subtree at node 292; `checked292` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert292 : Certificate 303 1228 1694 := .split ⟨64, of_decide_eq_true rfl⟩ cert293 cert294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked292 : Certificate.checkMask projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580695387438831339648892416 38685626229920002123759616 cert292 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580695387438831339648892416 38685626229920002123759616 921944518311872494504397158375520115177169136581969036488129505580695405885575413358444032 38685644676664075833311232 ⟨64, of_decide_eq_true rfl⟩ cert293 cert294 (by decide +kernel) checked293 checked294
/-- The coverage subtree at node 290; `checked290` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert290 : Certificate 303 1228 1694 := .split ⟨63, of_decide_eq_true rfl⟩ cert291 cert292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked290 : Certificate.checkMask projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580695378215459302794116608 38685626229920002123759616 cert290 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580695378215459302794116608 38685626229920002123759616 921944518311872494504397158375520115177169136581969036488129505580695387438831339648892416 38685635453292038978535424 ⟨63, of_decide_eq_true rfl⟩ cert291 cert292 (by decide +kernel) checked291 checked292
/-- The coverage subtree at node 288; `checked288` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert288 : Certificate 303 1228 1694 := .split ⟨181, of_decide_eq_true rfl⟩ cert289 cert290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked288 : Certificate.checkMask projection candidates clauses 921944518311872494504397158375520112112178054850191319771435451280077010977981058426912256 38685626229920002123759616 cert288 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494504397158375520112112178054850191319771435451280077010977981058426912256 38685626229920002123759616 921944518311872494504397158375520115177169136581969036488129505580695378215459302794116608 3064991081731777716716694054339303993467398246490963968 ⟨181, of_decide_eq_true rfl⟩ cert289 cert290 (by decide +kernel) checked289 checked290
/-- The coverage subtree at node 286; `checked286` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert286 : Certificate 303 1228 1694 := .split ⟨231, of_decide_eq_true rfl⟩ cert287 cert288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked286 : Certificate.checkMask projection candidates clauses 921944518311872494500946285202124830218460676919052807045209896793991817700399796315012608 38685626229920002123759616 cert286 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494500946285202124830218460676919052807045209896793991817700399796315012608 38685626229920002123759616 921944518311872494504397158375520112112178054850191319771435451280077010977981058426912256 3450873173395281893717377931138512726225554524770819507501264235659264 ⟨231, of_decide_eq_true rfl⟩ cert287 cert288 (by decide +kernel) checked287 checked288
/-- The coverage subtree at node 284; `checked284` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert284 : Certificate 303 1228 1694 := .split ⟨257, of_decide_eq_true rfl⟩ cert285 cert286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked284 : Certificate.checkMask projection candidates clauses 921944518311640910322471652811277688248443301103346267075878615665912902532383970055732736 38685626229920002123759616 cert284 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311640910322471652811277688248443301103346267075878615665912902532383970055732736 38685626229920002123759616 921944518311872494500946285202124830218460676919052807045209896793991817700399796315012608 231584178474632390847141970017375815706539969331281166764541397935828383039488 ⟨257, of_decide_eq_true rfl⟩ cert285 cert286 (by decide +kernel) checked285 checked286
/-- The coverage subtree at node 282; `checked282` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert282 : Certificate 303 1228 1694 := .split ⟨255, of_decide_eq_true rfl⟩ cert283 cert284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked282 : Certificate.checkMask projection candidates clauses 921944518311583014277852994713565902755938957149419632083545795383893173740380013490912768 38685626229920002123759616 cert282 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311583014277852994713565902755938957149419632083545795383893173740380013490912768 38685626229920002123759616 921944518311640910322471652811277688248443301103346267075878615665912902532383970055732736 57896044618658097711785492504343953926634992332820320705355021923958688579584 ⟨255, of_decide_eq_true rfl⟩ cert283 cert284 (by decide +kernel) checked283 checked284
/-- The coverage subtree at node 280; `checked280` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert280 : Certificate 303 1228 1694 := .split ⟨130, of_decide_eq_true rfl⟩ cert281 cert282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked280 : Certificate.checkMask projection candidates clauses 921944518311583014277852994713565902755938957149418270954078111630039320241950286418066944 38685626229920002123759616 cert280 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311583014277852994713565902755938957149418270954078111630039320241950286418066944 38685626229920002123759616 921944518311583014277852994713565902755938957149419632083545795383893173740380013490912768 1361129467683792539479728349729196605440 ⟨130, of_decide_eq_true rfl⟩ cert281 cert282 (by decide +kernel) checked281 checked282
/-- The coverage subtree at node 278; `checked278` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert278 : Certificate 303 1228 1694 := .split ⟨128, of_decide_eq_true rfl⟩ cert279 cert280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked278 : Certificate.checkMask projection candidates clauses 921944518311583014277852994713565902755938957149417930671711190691575856867342854649855488 38685626229920002123759616 cert278 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311583014277852994713565902755938957149417930671711190691575856867342854649855488 38685626229920002123759616 921944518311583014277852994713565902755938957149418270954078111630039320241950286418066944 340282366920977149089604527433891971072 ⟨128, of_decide_eq_true rfl⟩ cert279 cert280 (by decide +kernel) checked279 checked280
/-- The coverage subtree at node 276; `checked276` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert276 : Certificate 303 1228 1694 := .split ⟨150, of_decide_eq_true rfl⟩ cert277 cert278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked276 : Certificate.checkMask projection candidates clauses 921944518311583014277852994713565902755938955722170237965751309633289887417847718267108864 38685626229920002123759616 cert276 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311583014277852994713565902755938955722170237965751309633289887417847718267108864 38685626229920002123759616 921944518311583014277852994713565902755938957149417930671711190691575856867342854649855488 1427247692705959881096971595679415138506506240 ⟨150, of_decide_eq_true rfl⟩ cert277 cert278 (by decide +kernel) checked277 checked278
/-- The coverage subtree at node 274; `checked274` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert274 : Certificate 303 1228 1694 := .split ⟨260, of_decide_eq_true rfl⟩ cert275 cert276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked274 : Certificate.checkMask projection candidates clauses 921944518309730340850055935586788766995799949196517918211101060608658566073721108192869888 38685626229920002123759616 cert274 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518309730340850055935586788766995799949196517918211101060608658566073721108192869888 38685626229920002123759616 921944518311583014277852994713565902755938955722170237965751309633289887417847718267108864 1852673427797059126777135760139006525652319754650249063316947574046612197998592 ⟨260, of_decide_eq_true rfl⟩ cert275 cert276 (by decide +kernel) checked275 checked276
/-- The coverage subtree at node 272; `checked272` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert272 : Certificate 303 1228 1694 := .split ⟨291, of_decide_eq_true rfl⟩ cert273 cert274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked272 : Certificate.checkMask projection candidates clauses 917965932418452047712812877601614200274996299990139136471577348793513290097620841188605440 38685626229920002123759616 cert272 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932418452047712812877601614200274996299990139136471577348793513290097620841188605440 38685626229920002123759616 921944518309730340850055935586788766995799949196517918211101060608658566073721108192869888 3978585891278293137243057985174566720803649206378781739523711853830902206020269128024064 ⟨291, of_decide_eq_true rfl⟩ cert273 cert274 (by decide +kernel) checked273 checked274
/-- The coverage subtree at node 270; `checked270` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert270 : Certificate 303 1228 1694 := .split ⟨59, of_decide_eq_true rfl⟩ cert271 cert272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked270 : Certificate.checkMask projection candidates clauses 917965932418452047712812877601614200274996299990139136471577348793513289521160088885181952 38685626229920002123759616 cert270 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932418452047712812877601614200274996299990139136471577348793513289521160088885181952 38685626229920002123759616 917965932418452047712812877601614200274996299990139136471577348793513290097620841188605440 38685626806380754427183104 ⟨59, of_decide_eq_true rfl⟩ cert271 cert272 (by decide +kernel) checked271 checked272
/-- The coverage subtree at node 268; `checked268` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert268 : Certificate 303 1228 1694 := .split ⟨222, of_decide_eq_true rfl⟩ cert269 cert270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked268 : Certificate.checkMask projection candidates clauses 917965932418452047712806137614947412615047633236367381563908939507407654378039812982619648 38685626229920002123759616 cert268 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932418452047712806137614947412615047633236367381563908939507407654378039812982619648 38685626229920002123759616 917965932418452047712812877601614200274996299990139136471577348793513289521160088885181952 6739986666787659948666753771754907668409324791261373040278026321920 ⟨222, of_decide_eq_true rfl⟩ cert269 cert270 (by decide +kernel) checked269 checked270
/-- The coverage subtree at node 266; `checked266` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert266 : Certificate 303 1228 1694 := .split ⟨237, of_decide_eq_true rfl⟩ cert267 cert268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked266 : Certificate.checkMask projection candidates clauses 917965932418452047491950254517649371417135445643502567085473452397955284612839037821042176 38685626229920002123759616 cert266 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932418452047491950254517649371417135445643502567085473452397955284612839037821042176 38685626229920002123759616 917965932418452047712806137614947412615047633236367381563908939507407654378039812982619648 220855883097298041197912187592864814478435487148137995995120777285337088 ⟨237, of_decide_eq_true rfl⟩ cert267 cert268 (by decide +kernel) checked267 checked268
/-- The coverage subtree at node 264; `checked264` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert264 : Certificate 303 1228 1694 := .split ⟨204, of_decide_eq_true rfl⟩ cert265 cert266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked264 : Certificate.checkMask projection candidates clauses 917965932418452047491950254491938362708991601234831173608014850757600036712314352456220160 38685626229920002123759616 cert264 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932418452047491950254491938362708991601234831173608014850757600036712314352456220160 38685626229920002123759616 917965932418452047491950254517649371417135445643502567085473452397955284612839037821042176 25711008708143844408671393477458601679040874130444687488581632 ⟨204, of_decide_eq_true rfl⟩ cert265 cert266 (by decide +kernel) checked265 checked266
/-- The coverage subtree at node 262; `checked262` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert262 : Certificate 303 1228 1694 := .split ⟨180, of_decide_eq_true rfl⟩ cert263 cert264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked262 : Certificate.checkMask projection candidates clauses 917965932418452047491950254491938361176496060368942315249667823607290853093575230272617984 38685626229920002123759616 cert262 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932418452047491950254491938361176496060368942315249667823607290853093575230272617984 38685626229920002123759616 917965932418452047491950254491938362708991601234831173608014850757600036712314352456220160 1532495540865888858358347027188994809848659124307361792 ⟨180, of_decide_eq_true rfl⟩ cert263 cert264 (by decide +kernel) checked263 checked264
/-- The coverage subtree at node 260; `checked260` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert260 : Certificate 303 1228 1694 := .split ⟨169, of_decide_eq_true rfl⟩ cert261 cert262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked260 : Certificate.checkMask projection candidates clauses 917965932418452047491950254491938361175747771530628892955547536972940116187511392810614272 38685626229920002123759616 cert260 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932418452047491950254491938361175747771530628892955547536972940116187511392810614272 38685626229920002123759616 917965932418452047491950254491938361176496060368942315249667823607290853093575230272617984 748288838313422294120286673036363135983839585763328 ⟨169, of_decide_eq_true rfl⟩ cert261 cert262 (by decide +kernel) checked261 checked262
/-- The coverage subtree at node 258; `checked258` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert258 : Certificate 303 1228 1694 := .split ⟨163, of_decide_eq_true rfl⟩ cert259 cert260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked258 : Certificate.checkMask projection candidates clauses 917965932418452047491950254491938361175736079517530245732201907494278385923354145350270464 38685626229920002123759616 cert258 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932418452047491950254491938361175736079517530245732201907494278385923354145350270464 38685626229920002123759616 917965932418452047491950254491938361175747771530628892955547536972940116187511392810614272 11692013098647223345629517347356494077249584103424 ⟨163, of_decide_eq_true rfl⟩ cert259 cert260 (by decide +kernel) checked259 checked260
/-- The coverage subtree at node 256; `checked256` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert256 : Certificate 303 1228 1694 := .split ⟨226, of_decide_eq_true rfl⟩ cert257 cert258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked256 : Certificate.checkMask projection candidates clauses 917965932418452047491842414705269758616557411457182167209507358916588223633429730909273600 38685626229920002123759616 cert256 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932418452047491842414705269758616557411457182167209507358916588223633429730909273600 38685626229920002123759616 917965932418452047491950254491938361175736079517530245732201907494278385923354145350270464 107839786668602559178668060348078522694548616375788519844416564756480 ⟨226, of_decide_eq_true rfl⟩ cert257 cert258 (by decide +kernel) checked257 checked258
/-- The coverage subtree at node 254; `checked254` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert254 : Certificate 303 1228 1694 := .split ⟨80, of_decide_eq_true rfl⟩ cert255 cert256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked254 : Certificate.checkMask projection candidates clauses 917965932418452047491842414705269758616557411457182167209507358915379297813815101734567424 38685626229920002123759616 cert254 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932418452047491842414705269758616557411457182167209507358915379297813815101734567424 38685626229920002123759616 917965932418452047491842414705269758616557411457182167209507358916588223633429730909273600 39894552049534631298465792 ⟨80, of_decide_eq_true rfl⟩ cert255 cert256 (by decide +kernel) checked255 checked256
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 303 1228 1694 := .split ⟨54, of_decide_eq_true rfl⟩ cert253 cert254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 917965932418452047491842414705269758616557411457182167209507358915379297795800703225085440 38685626229920002123759616 cert252 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932418452047491842414705269758616557411457182167209507358915379297795800703225085440 38685626229920002123759616 917965932418452047491842414705269758616557411457182167209507358915379297813815101734567424 38685626247934400633241600 ⟨54, of_decide_eq_true rfl⟩ cert253 cert254 (by decide +kernel) checked253 checked254
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 303 1228 1694 := .split ⟨125, of_decide_eq_true rfl⟩ cert251 cert252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 917965932418452047491842414705269758616557411457182124674211493798071364873974774254059008 38685626229920002123759616 cert250 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932418452047491842414705269758616557411457182124674211493798071364873974774254059008 38685626229920002123759616 917965932418452047491842414705269758616557411457182167209507358915379297795800703225085440 42535295865155993559151745931094786048 ⟨125, of_decide_eq_true rfl⟩ cert251 cert252 (by decide +kernel) checked251 checked252
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 303 1228 1694 := .split ⟨139, of_decide_eq_true rfl⟩ cert249 cert250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 917965932418452047491842414705269758616557411456485226386757411824898373677954512956997120 38685626229920002123759616 cert248 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932418452047491842414705269758616557411456485226386757411824898373677954512956997120 38685626229920002123759616 917965932418452047491842414705269758616557411457182124674211493798071364873974774254059008 696898287454082011858617425940263420821504 ⟨139, of_decide_eq_true rfl⟩ cert249 cert250 (by decide +kernel) checked249 checked250
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 303 1228 1694 := .split ⟨211, of_decide_eq_true rfl⟩ cert247 cert248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 917965932418452047491842411414260643974145327146546861272056401859426642410794786259779072 38685626229920002123759616 cert246 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932418452047491842411414260643974145327146546861272056401859426642410794786259779072 38685626229920002123759616 917965932418452047491842414705269758616557411456485226386757411824898373677954512956997120 3291009114642412084309938365114701010004157357497079728820977664 ⟨211, of_decide_eq_true rfl⟩ cert247 cert248 (by decide +kernel) checked247 checked248
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 303 1228 1694 := .split ⟨297, of_decide_eq_true rfl⟩ cert245 cert246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 663336435376641286708286700363088373842711777938304829942538845690128979940377697986854400 38685626229920002123759616 cert244 = true := by
  exact Certificate.checkMask_split projection candidates clauses 663336435376641286708286700363088373842711777938304829942538845690128979940377697986854400 38685626229920002123759616 917965932418452047491842411414260643974145327146546861272056401859426642410794786259779072 254629497041810760783555711051172270131433549208242031329517556207983288700337090396684288 ⟨297, of_decide_eq_true rfl⟩ cert245 cert246 (by decide +kernel) checked245 checked246
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 303 1228 1694 := .split ⟨290, of_decide_eq_true rfl⟩ cert243 cert244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556341952327564484722176 38685626229920002123759616 cert242 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556341952327564484722176 38685626229920002123759616 663336435376641286708286700363088373842711777938304829942538845690128979940377697986854400 1989292945639146568621528992587283360401824603189390869761855946258264217970135625891840 ⟨290, of_decide_eq_true rfl⟩ cert243 cert244 (by decide +kernel) checked243 checked244
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 303 1228 1694 := .split ⟨65, of_decide_eq_true rfl⟩ cert241 cert242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065618944 38685626229920002123759616 cert240 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065618944 38685626229920002123759616 661347142431002140139665171370501090482309953335115439072776989782556341952327564484722176 38685663123408149542862848 ⟨65, of_decide_eq_true rfl⟩ cert241 cert242 (by decide +kernel) checked241 checked242
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 303 1228 1694 := .split ⟨13, of_decide_eq_true rfl⟩ cert239 cert240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065610752 38685626229920002123759616 cert238 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065610752 38685626229920002123759616 661347142431002140139665171370501090482309953335115439072776989782556305058839417065618944 38685626229920002123767808 ⟨13, of_decide_eq_true rfl⟩ cert239 cert240 (by decide +kernel) checked239 checked240
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 303 1228 1694 := .split ⟨12, of_decide_eq_true rfl⟩ cert237 cert238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065606656 38685626229920002123759616 cert236 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065606656 38685626229920002123759616 661347142431002140139665171370501090482309953335115439072776989782556305058839417065610752 38685626229920002123763712 ⟨12, of_decide_eq_true rfl⟩ cert237 cert238 (by decide +kernel) checked237 checked238
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 303 1228 1694 := .split ⟨11, of_decide_eq_true rfl⟩ cert235 cert236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065604608 38685626229920002123759616 cert234 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065604608 38685626229920002123759616 661347142431002140139665171370501090482309953335115439072776989782556305058839417065606656 38685626229920002123761664 ⟨11, of_decide_eq_true rfl⟩ cert235 cert236 (by decide +kernel) checked235 checked236
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 303 1228 1694 := .split ⟨9, of_decide_eq_true rfl⟩ cert233 cert234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065604096 38685626229920002123759616 cert232 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065604096 38685626229920002123759616 661347142431002140139665171370501090482309953335115439072776989782556305058839417065604608 38685626229920002123760128 ⟨9, of_decide_eq_true rfl⟩ cert233 cert234 (by decide +kernel) checked233 checked234
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 303 1228 1694 := .split ⟨10, of_decide_eq_true rfl⟩ cert231 cert232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065603072 38685626229920002123759616 cert230 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142431002140139665171370501090482309953335115439072776989782556305058839417065603072 38685626229920002123759616 661347142431002140139665171370501090482309953335115439072776989782556305058839417065604096 38685626229920002123760640 ⟨10, of_decide_eq_true rfl⟩ cert231 cert232 (by decide +kernel) checked231 checked232
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 303 1228 1694 := .split ⟨287, of_decide_eq_true rfl⟩ cert229 cert230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 661098480812797246818587480246427680062259725259716765214056757794109725310333150377836544 38685626229920002123759616 cert228 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661098480812797246818587480246427680062259725259716765214056757794109725310333150377836544 38685626229920002123759616 661347142431002140139665171370501090482309953335115439072776989782556305058839417065603072 248661618204893321077691124073410420050228075398673858720232027132205978426268811526144 ⟨287, of_decide_eq_true rfl⟩ cert229 cert230 (by decide +kernel) checked229 checked230
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 303 1228 1694 := .split ⟨202, of_decide_eq_true rfl⟩ cert227 cert228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 661098480812797246818587480239999927885223764157548916844692107384020913335201979036631040 38685626229920002123759616 cert226 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661098480812797246818587480239999927885223764157548916844692107384020913335201979036631040 38685626229920002123759616 661098480812797246818587480246427680062259725259716765214056757794109725310333150377836544 6427752177035961102167848369364650448774438205051173464965120 ⟨202, of_decide_eq_true rfl⟩ cert227 cert228 (by decide +kernel) checked227 checked228
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 303 1228 1694 := .split ⟨91, of_decide_eq_true rfl⟩ cert225 cert226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 661098480812797246818587480239999927885223764157548916844692104908140834764441429238382592 38685626229920002123759616 cert224 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661098480812797246818587480239999927885223764157548916844692104908140834764441429238382592 38685626229920002123759616 661098480812797246818587480239999927885223764157548916844692107384020913335201979036631040 2514565704800680551922008064 ⟨91, of_decide_eq_true rfl⟩ cert225 cert226 (by decide +kernel) checked225 checked226
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 303 1228 1694 := .split ⟨55, of_decide_eq_true rfl⟩ cert223 cert224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 661098480812797246818587480239999927885223764157548916844692104908140834728412632219418624 38685626229920002123759616 cert222 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661098480812797246818587480239999927885223764157548916844692104908140834728412632219418624 38685626229920002123759616 661098480812797246818587480239999927885223764157548916844692104908140834764441429238382592 38685626265948799142723584 ⟨55, of_decide_eq_true rfl⟩ cert223 cert224 (by decide +kernel) checked223 checked224
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 303 1228 1694 := .split ⟨68, of_decide_eq_true rfl⟩ cert221 cert222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 661098480812797246818587480239999927885223764157548916844692104908140539580507452866592768 38685626229920002123759616 cert220 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661098480812797246818587480239999927885223764157548916844692104908140539580507452866592768 38685626229920002123759616 661098480812797246818587480239999927885223764157548916844692104908140834728412632219418624 38685921377825181476585472 ⟨68, of_decide_eq_true rfl⟩ cert221 cert222 (by decide +kernel) checked221 checked222
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 303 1228 1694 := .split ⟨292, of_decide_eq_true rfl⟩ cert219 cert220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 653141309030240660544101364269650794443616465744791353365644681277849987628306918858063872 38685626229920002123759616 cert218 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030240660544101364269650794443616465744791353365644681277849987628306918858063872 38685626229920002123759616 661098480812797246818587480239999927885223764157548916844692104908140539580507452866592768 7957171782556586274486115970349133441607298412757563479047423668976178182120536132288512 ⟨292, of_decide_eq_true rfl⟩ cert219 cert220 (by decide +kernel) checked219 checked220
/-- The coverage subtree at node 525; `checked525` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert525 : Certificate 303 1228 1694 := (.reject ⟨115, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked525 : Certificate.checkMask projection candidates clauses 653141309030240660544101364269650794443616465744791353365644681277849987628306987577540608 38685626229919933404282880 cert525 = true := by
  decide +kernel
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 303 1228 1694 := .split ⟨36, of_decide_eq_true rfl⟩ cert218 cert525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 653141309030240660544101364269650794443616465744791353365644681277849987628306918858063872 38685626229919933404282880 cert217 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030240660544101364269650794443616465744791353365644681277849987628306918858063872 38685626229919933404282880 653141309030240660544101364269650794443616465744791353365644681277849987628306987577540608 38685626229920002123759616 ⟨36, of_decide_eq_true rfl⟩ cert218 cert525 (by decide +kernel) checked218 checked525
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 303 1228 1694 := .split ⟨61, of_decide_eq_true rfl⟩ cert216 cert217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 653141309030240660544101364269650794443616465744791353365644681277849985322463909644369920 38685626229919933404282880 cert215 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030240660544101364269650794443616465744791353365644681277849985322463909644369920 38685626229919933404282880 653141309030240660544101364269650794443616465744791353365644681277849987628306918858063872 38685628535762942617976832 ⟨61, of_decide_eq_true rfl⟩ cert216 cert217 (by decide +kernel) checked216 checked217
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 303 1228 1694 := .split ⟨57, of_decide_eq_true rfl⟩ cert214 cert215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 653141309030240660544101364269650794443616465744791353365644681277849985178348721568514048 38685626229919933404282880 cert213 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030240660544101364269650794443616465744791353365644681277849985178348721568514048 38685626229919933404282880 653141309030240660544101364269650794443616465744791353365644681277849985322463909644369920 38685626374035121480138752 ⟨57, of_decide_eq_true rfl⟩ cert214 cert215 (by decide +kernel) checked214 checked215
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 303 1228 1694 := .split ⟨201, of_decide_eq_true rfl⟩ cert212 cert213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 653141309030240660544101364266436918355098485193707429180962356072805579190783135897911296 38685626229919933404282880 cert211 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030240660544101364266436918355098485193707429180962356072805579190783135897911296 38685626229919933404282880 653141309030240660544101364269650794443616465744791353365644681277849985178348721568514048 3213876088517980551083924184682325243730032217485519074885632 ⟨201, of_decide_eq_true rfl⟩ cert212 cert213 (by decide +kernel) checked212 checked213
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 303 1228 1694 := .split ⟨81, of_decide_eq_true rfl⟩ cert210 cert211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 653141309030240660544101364266436918355098485193707429180962356070387727551553877548498944 38685626229919933404282880 cert209 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030240660544101364266436918355098485193707429180962356070387727551553877548498944 38685626229919933404282880 653141309030240660544101364266436918355098485193707429180962356072805579190783135897911296 41103477869149191753695232 ⟨81, of_decide_eq_true rfl⟩ cert210 cert211 (by decide +kernel) checked210 checked211
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 303 1228 1694 := .split ⟨252, of_decide_eq_true rfl⟩ cert208 cert209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 653141309030233423538524032004222945168535442199466599806920753535135261452553382977896448 38685626229919933404282880 cert207 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030233423538524032004222945168535442199466599806920753535135261452553382977896448 38685626229919933404282880 653141309030240660544101364266436918355098485193707429180962356070387727551553877548498944 7237005577332262213973186563042994240829374041602573938092328920427974885376 ⟨252, of_decide_eq_true rfl⟩ cert208 cert209 (by decide +kernel) checked208 checked209
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 303 1228 1694 := .split ⟨34, of_decide_eq_true rfl⟩ cert206 cert207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 653141309030233423538524032004222945168535442199466599806920753535135261452553365798027264 38685626229919933404282880 cert205 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030233423538524032004222945168535442199466599806920753535135261452553365798027264 38685626229919933404282880 653141309030233423538524032004222945168535442199466599806920753535135261452553382977896448 38685626229919950584152064 ⟨34, of_decide_eq_true rfl⟩ cert206 cert207 (by decide +kernel) checked206 checked207
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 303 1228 1694 := .split ⟨45, of_decide_eq_true rfl⟩ cert204 cert205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 653141309030233423538524032004222945168535442199466599806920753535135261452518181425938432 38685626229919933404282880 cert203 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030233423538524032004222945168535442199466599806920753535135261452518181425938432 38685626229919933404282880 653141309030233423538524032004222945168535442199466599806920753535135261452553365798027264 38685626229955117776371712 ⟨45, of_decide_eq_true rfl⟩ cert204 cert205 (by decide +kernel) checked204 checked205
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 303 1228 1694 := .split ⟨229, of_decide_eq_true rfl⟩ cert202 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874124695106097716681971625364364913613963133122865897963520 38685626229919933404282880 cert201 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030233423537661313710874124695106097716681971625364364913613963133122865897963520 38685626229919933404282880 653141309030233423538524032004222945168535442199466599806920753535135261452518181425938432 862718293348820473429344482784628181556388660206924549315248932257792 ⟨229, of_decide_eq_true rfl⟩ cert202 cert203 (by decide +kernel) checked202 checked203
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 303 1228 1694 := .split ⟨87, of_decide_eq_true rfl⟩ cert200 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874124695106097716681971625364364758871458222450331535572992 38685626229919933404282880 cert199 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030233423537661313710874124695106097716681971625364364758871458222450331535572992 38685626229919933404282880 653141309030233423537661313710874124695106097716681971625364364913613963133122865897963520 193428131140592467766673408 ⟨87, of_decide_eq_true rfl⟩ cert200 cert201 (by decide +kernel) checked200 checked201
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 303 1228 1694 := .split ⟨86, of_decide_eq_true rfl⟩ cert198 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874124695106097716681971625364364681500205767114064354377728 38685626229919933404282880 cert197 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030233423537661313710874124695106097716681971625364364681500205767114064354377728 38685626229919933404282880 653141309030233423537661313710874124695106097716681971625364364758871458222450331535572992 116056878685256200585478144 ⟨86, of_decide_eq_true rfl⟩ cert198 cert199 (by decide +kernel) checked198 checked199
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 303 1228 1694 := .split ⟨179, of_decide_eq_true rfl⟩ cert196 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874123928858327283737542446190851106345613957744503262576640 38685626229919933404282880 cert195 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030233423537661313710874123928858327283737542446190851106345613957744503262576640 38685626229919933404282880 653141309030233423537661313710874124695106097716681971625364364681500205767114064354377728 766247770432944429179173513613840218039289494496083968 ⟨179, of_decide_eq_true rfl⟩ cert196 cert197 (by decide +kernel) checked196 checked197
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 303 1228 1694 := .split ⟨153, of_decide_eq_true rfl⟩ cert194 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874123928858315865756000798511802640057858361783412200603648 38685626229919933404282880 cert193 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030233423537661313710874123928858315865756000798511802640057858361783412200603648 38685626229919933404282880 653141309030233423537661313710874123928858327283737542446190851106345613957744503262576640 11417981541647679048504973381825881024466255872 ⟨153, of_decide_eq_true rfl⟩ cert194 cert195 (by decide +kernel) checked194 checked195
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 303 1228 1694 := .split ⟨97, of_decide_eq_true rfl⟩ cert192 cert193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874123928858315865756000798511644183732829833108225112702976 38685626229919933404282880 cert191 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030233423537661313710874123928858315865756000798511644183732829833108225112702976 38685626229919933404282880 653141309030233423537661313710874123928858315865756000798511802640057858361783412200603648 158495010654758595120492183552 ⟨97, of_decide_eq_true rfl⟩ cert192 cert193 (by decide +kernel) checked192 checked193
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 303 1228 1694 := .split ⟨101, of_decide_eq_true rfl⟩ cert190 cert191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874123928858315865756000798509108882532373374305231706292224 38685626229919933404282880 cert189 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030233423537661313710874123928858315865756000798509108882532373374305231706292224 38685626229919933404282880 653141309030233423537661313710874123928858315865756000798511644183732829833108225112702976 2535339886082688722926810693632 ⟨101, of_decide_eq_true rfl⟩ cert190 cert191 (by decide +kernel) checked190 checked191
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 303 1228 1694 := .split ⟨102, of_decide_eq_true rfl⟩ cert188 cert189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874123928858315865756000798504038280131460456699244893470720 38685626229919933404282880 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030233423537661313710874123928858315865756000798504038280131460456699244893470720 38685626229919933404282880 653141309030233423537661313710874123928858315865756000798509108882532373374305231706292224 5070641086539147525920217104384 ⟨102, of_decide_eq_true rfl⟩ cert188 cert189 (by decide +kernel) checked188 checked189
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 303 1228 1694 := .split ⟨21, of_decide_eq_true rfl⟩ cert186 cert187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 653141309030233423537661313710874123928858315865756000798504038280131460456699244891373568 38685626229919933404282880 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 653141309030233423537661313710874123928858315865756000798504038280131460456699244891373568 38685626229919933404282880 653141309030233423537661313710874123928858315865756000798504038280131460456699244893470720 38685626229919933406380032 ⟨21, of_decide_eq_true rfl⟩ cert186 cert187 (by decide +kernel) checked186 checked187
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 303 1228 1694 := .split ⟨296, of_decide_eq_true rfl⟩ cert184 cert185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260195482629221490700754911232 38685626229919933404282880 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260195482629221490700754911232 38685626229919933404282880 653141309030233423537661313710874123928858315865756000798504038280131460456699244891373568 127314748520905380391777855525586135065716774604121015664758778123334457465128477540745216 ⟨296, of_decide_eq_true rfl⟩ cert184 cert185 (by decide +kernel) checked184 checked185
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 303 1228 1694 := .split ⟨79, of_decide_eq_true rfl⟩ cert182 cert183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683386167558144 38685626229919933404282880 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683386167558144 38685626229919933404282880 525826560509328043145883458185287988863141541261634985133745260195482629221490700754911232 39290089139727247991635968 ⟨79, of_decide_eq_true rfl⟩ cert182 cert183 (by decide +kernel) checked182 checked183
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 303 1228 1694 := .split ⟨23, of_decide_eq_true rfl⟩ cert180 cert181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683386159169536 38685626229919933404282880 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683386159169536 38685626229919933404282880 525826560509328043145883458185287988863141541261634985133745260194878166311683386167558144 38685626229919933412671488 ⟨23, of_decide_eq_true rfl⟩ cert180 cert181 (by decide +kernel) checked180 checked181
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 303 1228 1694 := .split ⟨29, of_decide_eq_true rfl⟩ cert178 cert179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683385622298624 38685626229919933404282880 cert177 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683385622298624 38685626229919933404282880 525826560509328043145883458185287988863141541261634985133745260194878166311683386159169536 38685626229919933941153792 ⟨29, of_decide_eq_true rfl⟩ cert178 cert179 (by decide +kernel) checked178 checked179
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 303 1228 1694 := .split ⟨32, of_decide_eq_true rfl⟩ cert176 cert177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683381327331328 38685626229919933404282880 cert175 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683381327331328 38685626229919933404282880 525826560509328043145883458185287988863141541261634985133745260194878166311683385622298624 38685626229919937699250176 ⟨32, of_decide_eq_true rfl⟩ cert176 cert177 (by decide +kernel) checked176 checked177
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 303 1228 1694 := .split ⟨30, of_decide_eq_true rfl⟩ cert174 cert175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683380253589504 38685626229919933404282880 cert173 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525826560509328043145883458185287988863141541261634985133745260194878166311683380253589504 38685626229919933404282880 525826560509328043145883458185287988863141541261634985133745260194878166311683381327331328 38685626229919934478024704 ⟨30, of_decide_eq_true rfl⟩ cert174 cert175 (by decide +kernel) checked174 checked175
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 303 1228 1694 := .split ⟨105, of_decide_eq_true rfl⟩ cert172 cert173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 525826560509328043145883458185287988863141541261634985133704695375670862970835485751017472 38685626229919933404282880 cert171 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525826560509328043145883458185287988863141541261634985133704695375670862970835485751017472 38685626229919933404282880 525826560509328043145883458185287988863141541261634985133745260194878166311683380253589504 40564857892929570767827906854912 ⟨105, of_decide_eq_true rfl⟩ cert172 cert173 (by decide +kernel) checked172 checked173
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 303 1228 1694 := .split ⟨203, of_decide_eq_true rfl⟩ cert170 cert171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 525826560509328043145883458172432484509069619057299288394975394555493239020573143068606464 38685626229919933404282880 cert169 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525826560509328043145883458172432484509069619057299288394975394555493239020573143068606464 38685626229919933404282880 525826560509328043145883458185287988863141541261634985133704695375670862970835485751017472 12855504354071922204335696738729300858863250180182276086693888 ⟨203, of_decide_eq_true rfl⟩ cert170 cert171 (by decide +kernel) checked170 checked171
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 303 1228 1694 := .split ⟨149, of_decide_eq_true rfl⟩ cert168 cert169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 525826560509328043145883458172432484509069618343675442041995454026350254295825574877233152 38685626229919933404282880 cert167 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525826560509328043145883458172432484509069618343675442041995454026350254295825574877233152 38685626229919933404282880 525826560509328043145883458172432484509069619057299288394975394555493239020573143068606464 713623846352979940567828610954667501595656192 ⟨149, of_decide_eq_true rfl⟩ cert168 cert169 (by decide +kernel) checked168 checked169
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 303 1228 1694 := .split ⟨52, of_decide_eq_true rfl⟩ cert166 cert167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 525826560509328043145883458172432484509069618343675442041995454026350254291321975249862656 38685626229919933404282880 cert165 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525826560509328043145883458172432484509069618343675442041995454026350254291321975249862656 38685626229919933404282880 525826560509328043145883458172432484509069618343675442041995454026350254295825574877233152 38685626234423533031653376 ⟨52, of_decide_eq_true rfl⟩ cert166 cert167 (by decide +kernel) checked166 checked167
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 303 1228 1694 := .split ⟨42, of_decide_eq_true rfl⟩ cert164 cert165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 525826560509328043145883458172432484509069618343675442041995454026350254291317577203351552 38685626229919933404282880 cert163 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525826560509328043145883458172432484509069618343675442041995454026350254291317577203351552 38685626229919933404282880 525826560509328043145883458172432484509069618343675442041995454026350254291321975249862656 38685626229924331450793984 ⟨42, of_decide_eq_true rfl⟩ cert164 cert165 (by decide +kernel) checked164 checked165
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 303 1228 1694 := .split ⟨107, of_decide_eq_true rfl⟩ cert162 cert163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 525826560509328043145883458172432484509069618343675442041833194749521040927925999193063424 38685626229919933404282880 cert161 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525826560509328043145883458172432484509069618343675442041833194749521040927925999193063424 38685626229919933404282880 525826560509328043145883458172432484509069618343675442041995454026350254291317577203351552 162259315514839593311511414571008 ⟨107, of_decide_eq_true rfl⟩ cert162 cert163 (by decide +kernel) checked162 checked163
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 303 1228 1694 := .split ⟨293, of_decide_eq_true rfl⟩ cert160 cert161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 509912216944214870596911226231734217625855021518160315083738347488939937023524931176005632 38685626229919933404282880 cert159 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214870596911226231734217625855021518160315083738347488939937023524931176005632 38685626229919933404282880 525826560509328043145883458172432484509069618343675442041833194749521040927925999193063424 15914343565113172548972231940698266883214596825515126958094847299266730134321001421340672 ⟨293, of_decide_eq_true rfl⟩ cert160 cert161 (by decide +kernel) checked160 checked161
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 303 1228 1694 := .split ⟨234, of_decide_eq_true rfl⟩ cert158 cert159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 509912216944214870569304240844571962476115998069052213273933911600258390802874834280808448 38685626229919933404282880 cert157 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214870569304240844571962476115998069052213273933911600258390802874834280808448 38685626229919933404282880 509912216944214870596911226231734217625855021518160315083738347488939937023524931176005632 27606985387162255149739023449108101809804435927367172450570030299480064 ⟨234, of_decide_eq_true rfl⟩ cert158 cert159 (by decide +kernel) checked158 checked159
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 303 1228 1694 := .split ⟨186, of_decide_eq_true rfl⟩ cert156 cert157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 509912216944214870569304240844571864396401382652165278339724173980470639203571014530269184 38685626229919933404282880 cert155 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214870569304240844571864396401382652165278339724173980470639203571014530269184 38685626229919933404282880 509912216944214870569304240844571962476115998069052213273933911600258390802874834280808448 98079714615416886934934209737658473377829223753154822144 ⟨186, of_decide_eq_true rfl⟩ cert156 cert157 (by decide +kernel) checked156 checked157
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 303 1228 1694 := .split ⟨170, of_decide_eq_true rfl⟩ cert154 cert155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 509912216944214870569304240844571864394904804975538433751483600711769165391443339606261760 38685626229919933404282880 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214870569304240844571864394904804975538433751483600711769165391443339606261760 38685626229919933404282880 509912216944214870569304240844571864396401382652165278339724173980470639203571014530269184 1496577676626844588240573307387100042047608328290304 ⟨170, of_decide_eq_true rfl⟩ cert154 cert155 (by decide +kernel) checked154 checked155
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 303 1228 1694 := .split ⟨138, of_decide_eq_true rfl⟩ cert152 cert153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 509912216944214870569304240844571864394904804975189984607756559725182669793433208957730816 38685626229919933404282880 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214870569304240844571864394904804975189984607756559725182669793433208957730816 38685626229919933404282880 509912216944214870569304240844571864394904804975538433751483600711769165391443339606261760 348449143727041025272121827930064052813824 ⟨138, of_decide_eq_true rfl⟩ cert152 cert153 (by decide +kernel) checked152 checked153
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 303 1228 1694 := .split ⟨71, of_decide_eq_true rfl⟩ cert150 cert151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 509912216944214870569304240844571864394904804975189984607756559725180308610191774135123968 38685626229919933404282880 cert149 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214870569304240844571864394904804975189984607756559725180308610191774135123968 38685626229919933404282880 509912216944214870569304240844571864394904804975189984607756559725182669793433208957730816 38687987413161368226889728 ⟨71, of_decide_eq_true rfl⟩ cert150 cert151 (by decide +kernel) checked150 checked151
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 303 1228 1694 := .split ⟨214, of_decide_eq_true rfl⟩ cert148 cert149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 509912216944214870569304214516498947255608130495683063690148480001406458472913960557379584 38685626229919933404282880 cert147 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214870569304214516498947255608130495683063690148480001406458472913960557379584 38685626229919933404282880 509912216944214870569304240844571864394904804975189984607756559725180308610191774135123968 26328072917139296674479506920917608079762459476367197746982027264 ⟨214, of_decide_eq_true rfl⟩ cert148 cert149 (by decide +kernel) checked148 checked149
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 303 1228 1694 := .split ⟨43, of_decide_eq_true rfl⟩ cert146 cert147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 509912216944214870569304214516498947255608130495683063690148480001406458472905164464357376 38685626229919933404282880 cert145 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214870569304214516498947255608130495683063690148480001406458472905164464357376 38685626229919933404282880 509912216944214870569304214516498947255608130495683063690148480001406458472913960557379584 38685626229928729497305088 ⟨43, of_decide_eq_true rfl⟩ cert146 cert147 (by decide +kernel) checked146 checked147
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 303 1228 1694 := .split ⟨235, of_decide_eq_true rfl⟩ cert144 cert145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 509912216944214870514090243742174436956130083597466860070539608224043366031604970673963008 38685626229919933404282880 cert143 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214870514090243742174436956130083597466860070539608224043366031604970673963008 38685626229919933404282880 509912216944214870569304214516498947255608130495683063690148480001406458472905164464357376 55213970774324510299478046898216203619608871816048718671220127194677248 ⟨235, of_decide_eq_true rfl⟩ cert144 cert145 (by decide +kernel) checked144 checked145
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 303 1228 1694 := .split ⟨90, of_decide_eq_true rfl⟩ cert142 cert143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 509912216944214870514090243742174436956130083597466860070539606986103326746224695774838784 38685626229919933404282880 cert141 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214870514090243742174436956130083597466860070539606986103326746224695774838784 38685626229919933404282880 509912216944214870514090243742174436956130083597466860070539608224043366031604970673963008 1276625665515300208303407104 ⟨90, of_decide_eq_true rfl⟩ cert142 cert143 (by decide +kernel) checked142 checked143
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 303 1228 1694 := .split ⟨198, of_decide_eq_true rfl⟩ cert140 cert141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 509912216944214870514090243741772702445065336028581369547454316335472775997778997566013440 38685626229919933404282880 cert139 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214870514090243741772702445065336028581369547454316335472775997778997566013440 38685626229919933404282880 509912216944214870514090243742174436956130083597466860070539606986103326746224695774838784 401734511064747568885490523085290689316176978365631613108224 ⟨198, of_decide_eq_true rfl⟩ cert140 cert141 (by decide +kernel) checked140 checked141
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 303 1228 1694 := .split ⟨15, of_decide_eq_true rfl⟩ cert138 cert139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 509912216944214870514090243741772702445065336028581369547454316335472775997778997565980672 38685626229919933404282880 cert137 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214870514090243741772702445065336028581369547454316335472775997778997565980672 38685626229919933404282880 509912216944214870514090243741772702445065336028581369547454316335472775997778997566013440 38685626229919933404315648 ⟨15, of_decide_eq_true rfl⟩ cert138 cert139 (by decide +kernel) checked138 checked139
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 303 1228 1694 := .split ⟨50, of_decide_eq_true rfl⟩ cert136 cert137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 509912216944214870514090243741772702445065336028581369547454316335472775996653097659138048 38685626229919933404282880 cert135 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214870514090243741772702445065336028581369547454316335472775996653097659138048 38685626229919933404282880 509912216944214870514090243741772702445065336028581369547454316335472775997778997565980672 38685626231045833311125504 ⟨50, of_decide_eq_true rfl⟩ cert136 cert137 (by decide +kernel) checked136 checked137
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 303 1228 1694 := .split ⟨243, of_decide_eq_true rfl⟩ cert134 cert135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 509912216944214856379313725514698065778685330085233242927583141330521111023803487318179840 38685626229919933404282880 cert133 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214856379313725514698065778685330085233242927583141330521111023803487318179840 38685626229919933404282880 509912216944214870514090243741772702445065336028581369547454316335472775996653097659138048 14134776518227074636666380005943348126619871175043637291202769543745241088 ⟨243, of_decide_eq_true rfl⟩ cert134 cert135 (by decide +kernel) checked134 checked135
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 303 1228 1694 := .split ⟨208, of_decide_eq_true rfl⟩ cert132 cert133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 509912216944214856379313725103321926448383819546490947288245515084837144615408521481027584 38685626229919933404282880 cert131 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214856379313725103321926448383819546490947288245515084837144615408521481027584 38685626229919933404282880 509912216944214856379313725514698065778685330085233242927583141330521111023803487318179840 411376139330301510538742295639337626284369592638314899241435136 ⟨208, of_decide_eq_true rfl⟩ cert132 cert133 (by decide +kernel) checked132 checked133
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 303 1228 1694 := .split ⟨162, of_decide_eq_true rfl⟩ cert130 cert131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 509912216944214856379313725103321926448377973539941623676572700345506279483329897750855680 38685626229919933404282880 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214856379313725103321926448377973539941623676572700345506279483329897750855680 38685626229919933404282880 509912216944214856379313725103321926448383819546490947288245515084837144615408521481027584 5846006549323611672814778016491361998557134454784 ⟨162, of_decide_eq_true rfl⟩ cert130 cert131 (by decide +kernel) checked130 checked131
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 303 1228 1694 := .split ⟨35, of_decide_eq_true rfl⟩ cert128 cert129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 509912216944214856379313725103321926448377973539941623676572700345506279483329863391117312 38685626229919933404282880 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509912216944214856379313725103321926448377973539941623676572700345506279483329863391117312 38685626229919933404282880 509912216944214856379313725103321926448377973539941623676572700345506279483329897750855680 38685626229919967764021248 ⟨35, of_decide_eq_true rfl⟩ cert128 cert129 (by decide +kernel) checked128 checked129
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 303 1228 1694 := .split ⟨288, of_decide_eq_true rfl⟩ cert126 cert127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 509414893707805069737158342855175105608277517389144275959132236368613119986317330015584256 38685626229919933404282880 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509414893707805069737158342855175105608277517389144275959132236368613119986317330015584256 38685626229919933404282880 509912216944214856379313725103321926448377973539941623676572700345506279483329863391117312 497323236409786642155382248146820840100456150797347717440464015578785726932466779815936 ⟨288, of_decide_eq_true rfl⟩ cert126 cert127 (by decide +kernel) checked126 checked127
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 303 1228 1694 := .split ⟨298, of_decide_eq_true rfl⟩ cert124 cert125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 155899624183548170046920752830565345410418972660213300097124030017795045483153469734912 38685626229919933404282880 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 155899624183548170046920752830565345410418972660213300097124030017795045483153469734912 38685626229919933404282880 509414893707805069737158342855175105608277517389144275959132236368613119986317330015584256 509258994083621521567111422102344540262867098416484062659035112377280951170754109950132224 ⟨298, of_decide_eq_true rfl⟩ cert124 cert125 (by decide +kernel) checked124 checked125
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 303 1228 1694 := .split ⟨38, of_decide_eq_true rfl⟩ cert122 cert123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 155899624183548170046920752830565345410418972660213300097124030017795045482878591827968 38685626229919933404282880 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 155899624183548170046920752830565345410418972660213300097124030017795045482878591827968 38685626229919933404282880 155899624183548170046920752830565345410418972660213300097124030017795045483153469734912 38685626229920208282189824 ⟨38, of_decide_eq_true rfl⟩ cert122 cert123 (by decide +kernel) checked122 checked123
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 303 1228 1694 := .split ⟨284, of_decide_eq_true rfl⟩ cert120 cert121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 124816921907936504912209362321389042904140463235379067757095031461972576919595255857152 38685626229919933404282880 cert119 = true := by
  exact Certificate.checkMask_split projection candidates clauses 124816921907936504912209362321389042904140463235379067757095031461972576919595255857152 38685626229919933404282880 155899624183548170046920752830565345410418972660213300097124030017795045482878591827968 31082702275611665134711390509176302506278509424834232340029037241448698483216740253696 ⟨284, of_decide_eq_true rfl⟩ cert120 cert121 (by decide +kernel) checked120 checked121
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 303 1228 1694 := .split ⟨145, of_decide_eq_true rfl⟩ cert118 cert119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 124816921907936504912209362321389042904140418633888670695848748390536031622872243896320 38685626229919933404282880 cert117 = true := by
  exact Certificate.checkMask_split projection candidates clauses 124816921907936504912209362321389042904140418633888670695848748390536031622872243896320 38685626229919933404282880 124816921907936504912209362321389042904140463235379067757095031461972576919595255857152 44601490397061246321757062775216656416243712 ⟨145, of_decide_eq_true rfl⟩ cert118 cert119 (by decide +kernel) checked118 checked119
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 303 1228 1694 := .split ⟨146, of_decide_eq_true rfl⟩ cert116 cert117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 124816921907936504912209362321389042904140329430907876573356182247662941029426219974656 38685626229919933404282880 cert115 = true := by
  exact Certificate.checkMask_split projection candidates clauses 124816921907936504912209362321389042904140329430907876573356182247662941029426219974656 38685626229919933404282880 124816921907936504912209362321389042904140418633888670695848748390536031622872243896320 89202980794122492604828499320513379428204544 ⟨146, of_decide_eq_true rfl⟩ cert116 cert117 (by decide +kernel) checked116 checked117
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 303 1228 1694 := .split ⟨143, of_decide_eq_true rfl⟩ cert114 cert115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 124816921907936504912209362321389042904140318280535277308044611479803804705245466984448 38685626229919933404282880 cert113 = true := by
  exact Certificate.checkMask_split projection candidates clauses 124816921907936504912209362321389042904140318280535277308044611479803804705245466984448 38685626229919933404282880 124816921907936504912209362321389042904140329430907876573356182247662941029426219974656 11150372599265311609453485366244114157273088 ⟨143, of_decide_eq_true rfl⟩ cert114 cert115 (by decide +kernel) checked114 checked115
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 303 1228 1694 := .split ⟨141, of_decide_eq_true rfl⟩ cert112 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 124816921907936504912209362321389042904140315492942127491716718787839020624200278736896 38685626229919933404282880 cert111 = true := by
  exact Certificate.checkMask_split projection candidates clauses 124816921907936504912209362321389042904140315492942127491716718787839020624200278736896 38685626229919933404282880 124816921907936504912209362321389042904140318280535277308044611479803804705245466984448 2787593149816327931377591014000978592530432 ⟨141, of_decide_eq_true rfl⟩ cert112 cert113 (by decide +kernel) checked112 checked113
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 303 1228 1694 := .split ⟨37, of_decide_eq_true rfl⟩ cert110 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 124816921907936504912209362321389042904140315492942127491716718787839020624062839783424 38685626229919933404282880 cert109 = true := by
  exact Certificate.checkMask_split projection candidates clauses 124816921907936504912209362321389042904140315492942127491716718787839020624062839783424 38685626229919933404282880 124816921907936504912209362321389042904140315492942127491716718787839020624200278736896 38685626229920070843236352 ⟨37, of_decide_eq_true rfl⟩ cert110 cert111 (by decide +kernel) checked110 checked111
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 303 1228 1694 := .split ⟨223, of_decide_eq_true rfl⟩ cert108 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 124816921907936504898729388987813723006806807949432312154898146576568734383511034658816 38685626229919933404282880 cert107 = true := by
  exact Certificate.checkMask_split projection candidates clauses 124816921907936504898729388987813723006806807949432312154898146576568734383511034658816 38685626229919933404282880 124816921907936504912209362321389042904140315492942127491716718787839020624062839783424 13479973333575319897333507543509815336818610896896516160485209407488 ⟨223, of_decide_eq_true rfl⟩ cert108 cert109 (by decide +kernel) checked108 checked109
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 303 1228 1694 := .split ⟨264, of_decide_eq_true rfl⟩ cert106 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 124816892265161660145783360553641560782702397512316237750913752475427228357749846835200 38685626229919933404282880 cert105 = true := by
  exact Certificate.checkMask_split projection candidates clauses 124816892265161660145783360553641560782702397512316237750913752475427228357749846835200 38685626229919933404282880 124816921907936504898729388987813723006806807949432312154898146576568734383511034658816 29642774844752946028434172162224104410437116074403984432786767735945694592106496 ⟨264, of_decide_eq_true rfl⟩ cert106 cert107 (by decide +kernel) checked106 checked107
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 303 1228 1694 := .split ⟨286, of_decide_eq_true rfl⟩ cert104 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 486083162714999606937798516936350757588359812979308390797758252137354104616502951936 38685626229919933404282880 cert103 = true := by
  exact Certificate.checkMask_split projection candidates clauses 486083162714999606937798516936350757588359812979308390797758252137354104616502951936 38685626229919933404282880 124816892265161660145783360553641560782702397512316237750913752475427228357749846835200 124330809102446660538845562036705210025114037699336929360116032908916104173066748166144 ⟨286, of_decide_eq_true rfl⟩ cert104 cert105 (by decide +kernel) checked104 checked105
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 303 1228 1694 := .split ⟨110, of_decide_eq_true rfl⟩ cert102 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 486083162714999606937798516936350757588359812979307092723543618430446971992420646912 38685626229919933404282880 cert101 = true := by
  exact Certificate.checkMask_split projection candidates clauses 486083162714999606937798516936350757588359812979307092723543618430446971992420646912 38685626229919933404282880 486083162714999606937798516936350757588359812979308390797758252137354104616502951936 1298074253319333137052557486587904 ⟨110, of_decide_eq_true rfl⟩ cert102 cert103 (by decide +kernel) checked102 checked103
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 303 1228 1694 := .split ⟨265, of_decide_eq_true rfl⟩ cert100 cert101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 486023877165310101045741648592026309379538938747158284754755416147434920470044999680 38685626229919933404282880 cert99 = true := by
  exact Certificate.checkMask_split projection candidates clauses 486023877165310101045741648592026309379538938747158284754755416147434920470044999680 38685626229919933404282880 486083162714999606937798516936350757588359812979307092723543618430446971992420646912 59285549689505892056868344324448208820874232148807968826887909241971455779930112 ⟨265, of_decide_eq_true rfl⟩ cert100 cert101 (by decide +kernel) checked100 checked101
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 303 1228 1694 := .split ⟨78, of_decide_eq_true rfl⟩ cert98 cert99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 486023877165310101045741648592026309379538938747158284754755113915980016812751323136 38685626229919933404282880 cert97 = true := by
  exact Certificate.checkMask_split projection candidates clauses 486023877165310101045741648592026309379538938747158284754755113915980016812751323136 38685626229919933404282880 486023877165310101045741648592026309379538938747158284754755416147434920470044999680 38987857684823590697959424 ⟨78, of_decide_eq_true rfl⟩ cert98 cert99 (by decide +kernel) checked98 checked99
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 303 1228 1694 := .split ⟨206, of_decide_eq_true rfl⟩ cert96 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 486023877165310101045638804557193734001904253173248450348193692924377918071292035072 38685626229919933404282880 cert95 = true := by
  exact Certificate.checkMask_split projection candidates clauses 486023877165310101045638804557193734001904253173248450348193692924377918071292035072 38685626229919933404282880 486023877165310101045741648592026309379538938747158284754755113915980016812751323136 102844034832575377634685573909834406600106617832018674863570944 ⟨206, of_decide_eq_true rfl⟩ cert96 cert97 (by decide +kernel) checked96 checked97
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 303 1228 1694 := .split ⟨142, of_decide_eq_true rfl⟩ cert94 cert95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 486023877165310101045638804557193734001898677986948817692408308994809755980915539968 38685626229919933404282880 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 486023877165310101045638804557193734001898677986948817692408308994809755980915539968 38685626229919933404282880 486023877165310101045638804557193734001904253173248450348193692924377918071292035072 5575186299632655824069555798082023780777984 ⟨142, of_decide_eq_true rfl⟩ cert94 cert95 (by decide +kernel) checked94 checked95
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 303 1228 1694 := .split ⟨144, of_decide_eq_true rfl⟩ cert92 cert93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 486023877165310101045638804557193734001876377241750287069266773276537107619409559552 38685626229919933404282880 cert91 = true := by
  exact Certificate.checkMask_split projection candidates clauses 486023877165310101045638804557193734001876377241750287069266773276537107619409559552 38685626229919933404282880 486023877165310101045638804557193734001898677986948817692408308994809755980915539968 22300745198530623180221344502568294910263296 ⟨144, of_decide_eq_true rfl⟩ cert92 cert93 (by decide +kernel) checked92 checked93
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 303 1228 1694 := .split ⟨69, of_decide_eq_true rfl⟩ cert90 cert91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 486023877165310101045638804557193734001876377241750287069266772686241297260703907840 38685626229919933404282880 cert89 = true := by
  exact Certificate.checkMask_split projection candidates clauses 486023877165310101045638804557193734001876377241750287069266772686241297260703907840 38685626229919933404282880 486023877165310101045638804557193734001876377241750287069266773276537107619409559552 38686216525730292109934592 ⟨69, of_decide_eq_true rfl⟩ cert90 cert91 (by decide +kernel) checked90 checked91
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 303 1228 1694 := .split ⟨227, of_decide_eq_true rfl⟩ cert88 cert89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 486023877165309885366065467352075376665755681084704897972111392361661448431821914112 38685626229919933404282880 cert87 = true := by
  exact Certificate.checkMask_split projection candidates clauses 486023877165309885366065467352075376665755681084704897972111392361661448431821914112 38685626229919933404282880 486023877165310101045638804557193734001876377241750287069266772686241297260703907840 215679573337205118357336120696157045389097194065950809768762286276608 ⟨227, of_decide_eq_true rfl⟩ cert88 cert89 (by decide +kernel) checked88 checked89
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 303 1228 1694 := .split ⟨210, of_decide_eq_true rfl⟩ cert86 cert87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 486023877165309885364419962794754170623600711902147547467128656496027868568473305088 38685626229919933404282880 cert85 = true := by
  exact Certificate.checkMask_split projection candidates clauses 486023877165309885364419962794754170623600711902147547467128656496027868568473305088 38685626229919933404282880 486023877165309885366065467352075376665755681084704897972111392361661448431821914112 1645504557321206042154969182557350505021421491863499796752891904 ⟨210, of_decide_eq_true rfl⟩ cert86 cert87 (by decide +kernel) checked86 checked87
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 303 1228 1694 := .split ⟨278, of_decide_eq_true rfl⟩ cert84 cert85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 356654108877617634554486088874443962999002139112667154175554061301797267171180544 38685626229919933404282880 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356654108877617634554486088874443962999002139112667154175554061301797267171180544 38685626229919933404282880 486023877165309885364419962794754170623600711902147547467128656496027868568473305088 485667223056432267729865476705879726660601709763034880312991788060955991234706407424 ⟨278, of_decide_eq_true rfl⟩ cert84 cert85 (by decide +kernel) checked84 checked85
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 303 1228 1694 := .split ⟨215, of_decide_eq_true rfl⟩ cert82 cert83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 356654108877617581898340254595850614039988297277450994728006361027241640015691776 38685626229919933404282880 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356654108877617581898340254595850614039988297277450994728006361027241640015691776 38685626229919933404282880 356654108877617634554486088874443962999002139112667154175554061301797267171180544 52656145834278593348959013841835216159486233326504475560559771648 ⟨215, of_decide_eq_true rfl⟩ cert82 cert83 (by decide +kernel) checked82 checked83
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 303 1228 1694 := .split ⟨216, of_decide_eq_true rfl⟩ cert80 cert81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 356654108877617476586048586038663916121960613607018675832910960478130385704714240 38685626229919933404282880 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356654108877617476586048586038663916121960613607018675832910960478130385704714240 38685626229919933404282880 356654108877617581898340254595850614039988297277450994728006361027241640015691776 105312291668557186697918027683670432318933781026779031187715260416 ⟨216, of_decide_eq_true rfl⟩ cert80 cert81 (by decide +kernel) checked80 checked81
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 303 1228 1694 := .split ⟨48, of_decide_eq_true rfl⟩ cert78 cert79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 356654108877617476586048586038663916121960613607018675832910960477848910728003584 38685626229919933404282880 cert77 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356654108877617476586048586038663916121960613607018675832910960477848910728003584 38685626229919933404282880 356654108877617476586048586038663916121960613607018675832910960478130385704714240 38685626230201408380993536 ⟨48, of_decide_eq_true rfl⟩ cert78 cert79 (by decide +kernel) checked78 checked79
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 303 1228 1694 := .split ⟨112, of_decide_eq_true rfl⟩ cert76 cert77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 356654108877617476586048586038663916121960613601826378974376132849318414398783488 38685626229919933404282880 cert75 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356654108877617476586048586038663916121960613601826378974376132849318414398783488 38685626229919933404282880 356654108877617476586048586038663916121960613607018675832910960477848910728003584 5192296897220453858450429733502976 ⟨112, of_decide_eq_true rfl⟩ cert76 cert77 (by decide +kernel) checked76 checked77
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 303 1228 1694 := .split ⟨209, of_decide_eq_true rfl⟩ cert74 cert75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 356654108877617475763296307378060895044476022323151126483008200032528482724478976 38685626229919933404282880 cert73 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356654108877617475763296307378060895044476022323151126483008200032528482724478976 38685626229919933404282880 356654108877617476586048586038663916121960613601826378974376132849318414398783488 822752278660603021077484591278675252530053559046709865078587392 ⟨209, of_decide_eq_true rfl⟩ cert74 cert75 (by decide +kernel) checked74 checked75
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 303 1228 1694 := .split ⟨113, of_decide_eq_true rfl⟩ cert72 cert73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 356654108877617475763296307378060895044476022312766532765938544775467490066038784 38685626229919933404282880 cert71 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356654108877617475763296307378060895044476022312766532765938544775467490066038784 38685626229919933404282880 356654108877617475763296307378060895044476022323151126483008200032528482724478976 10384593755755281486980926062723072 ⟨113, of_decide_eq_true rfl⟩ cert72 cert73 (by decide +kernel) checked72 checked73
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 303 1228 1694 := .split ⟨75, of_decide_eq_true rfl⟩ cert70 cert71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 356654108877617475763296307378060895044476022312766532765900765843604532904329216 38685626229919933404282880 cert69 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356654108877617475763296307378060895044476022312766532765900765843604532904329216 38685626229919933404282880 356654108877617475763296307378060895044476022312766532765938544775467490066038784 38723405161782890565992448 ⟨75, of_decide_eq_true rfl⟩ cert70 cert71 (by decide +kernel) checked70 checked71
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 303 1228 1694 := .split ⟨233, of_decide_eq_true rfl⟩ cert68 cert69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 356654108863813983069715179803191383319921971407864314821559992733279484456730624 38685626229919933404282880 cert67 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356654108863813983069715179803191383319921971407864314821559992733279484456730624 38685626229919933404282880 356654108877617475763296307378060895044476022312766532765900765843604532904329216 13803492693581127574869511724554050904902217983026399340244981851881472 ⟨233, of_decide_eq_true rfl⟩ cert68 cert69 (by decide +kernel) checked68 checked69
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 303 1228 1694 := .split ⟨108, of_decide_eq_true rfl⟩ cert66 cert67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 356654108863813983069715179803191383319921971407539796267901566006496328436154368 38685626229919933404282880 cert65 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356654108863813983069715179803191383319921971407539796267901566006496328436154368 38685626229919933404282880 356654108863813983069715179803191383319921971407864314821559992733279484456730624 324518592344052956703089424859136 ⟨108, of_decide_eq_true rfl⟩ cert66 cert67 (by decide +kernel) checked66 checked67
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 303 1228 1694 := .split ⟨253, of_decide_eq_true rfl⟩ cert64 cert65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 356639634852659318545287233430065297331440312659456591197396633808495339294949376 38685626229919933404282880 cert63 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356639634852659318545287233430065297331440312659456591197396633808495339294949376 38685626229919933404282880 356654108863813983069715179803191383319921971407539796267901566006496328436154368 14474011154664524427946373126085988481658748083205109190558427920922545487872 ⟨253, of_decide_eq_true rfl⟩ cert64 cert65 (by decide +kernel) checked64 checked65
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 303 1228 1694 := .split ⟨109, of_decide_eq_true rfl⟩ cert62 cert63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 356639634852659318545287233430065297331440312658807554090079780354929027253796864 38685626229919933404282880 cert61 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356639634852659318545287233430065297331440312658807554090079780354929027253796864 38685626229919933404282880 356639634852659318545287233430065297331440312659456591197396633808495339294949376 649037146002479683486245445435392 ⟨109, of_decide_eq_true rfl⟩ cert62 cert63 (by decide +kernel) checked62 checked63
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 303 1228 1694 := .split ⟨205, of_decide_eq_true rfl⟩ cert60 cert61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 356639634852659318493865216013777608514097525703890350809369284553879656524152832 38685626229919933404282880 cert59 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356639634852659318493865216013777608514097525703890350809369284553879656524152832 38685626229919933404282880 356639634852659318545287233430065297331440312658807554090079780354929027253796864 51422017416287688817342786954917203319396122030969304133926912 ⟨205, of_decide_eq_true rfl⟩ cert60 cert61 (by decide +kernel) checked60 checked61
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 303 1228 1694 := .split ⟨39, of_decide_eq_true rfl⟩ cert58 cert59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 356639634852659318493865216013777608514097525703890350809369284553879106768338944 38685626229919933404282880 cert57 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356639634852659318493865216013777608514097525703890350809369284553879106768338944 38685626229919933404282880 356639634852659318493865216013777608514097525703890350809369284553879656524152832 38685626229920483160096768 ⟨39, of_decide_eq_true rfl⟩ cert58 cert59 (by decide +kernel) checked58 checked59
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 303 1228 1694 := .split ⟨40, of_decide_eq_true rfl⟩ cert56 cert57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 356639634852659318493865216013777608514097525703890350809369284553878007256711168 38685626229919933404282880 cert55 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356639634852659318493865216013777608514097525703890350809369284553878007256711168 38685626229919933404282880 356639634852659318493865216013777608514097525703890350809369284553879106768338944 38685626229921032915910656 ⟨40, of_decide_eq_true rfl⟩ cert56 cert57 (by decide +kernel) checked56 checked57
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 303 1228 1694 := .split ⟨126, of_decide_eq_true rfl⟩ cert54 cert55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 356639634852659318493865216013777608514097440633298620574753418710226149314658304 38685626229919933404282880 cert53 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356639634852659318493865216013777608514097440633298620574753418710226149314658304 38685626229919933404282880 356639634852659318493865216013777608514097525703890350809369284553878007256711168 85070591730273301492073571791346335744 ⟨126, of_decide_eq_true rfl⟩ cert54 cert55 (by decide +kernel) checked54 checked55
/-- The coverage subtree at node 526; `checked526` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert526 : Certificate 303 1228 1694 := (.reject ⟨245, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked526 : Certificate.checkMask projection candidates clauses 356639634852659318493865216013777608514097440633298620574753418712477949128343552 38685626227668133590597632 cert526 = true := by
  decide +kernel
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 303 1228 1694 := .split ⟨51, of_decide_eq_true rfl⟩ cert53 cert526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 356639634852659318493865216013777608514097440633298620574753418710226149314658304 38685626227668133590597632 cert52 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356639634852659318493865216013777608514097440633298620574753418710226149314658304 38685626227668133590597632 356639634852659318493865216013777608514097440633298620574753418712477949128343552 38685626229919933404282880 ⟨51, of_decide_eq_true rfl⟩ cert53 cert526 (by decide +kernel) checked53 checked526
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 303 1228 1694 := .split ⟨183, of_decide_eq_true rfl⟩ cert51 cert52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 356639634852659318493865203753813281586986573766522403372279949760313171845840896 38685626227668133590597632 cert50 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356639634852659318493865203753813281586986573766522403372279949760313171845840896 38685626227668133590597632 356639634852659318493865216013777608514097440633298620574753418710226149314658304 12259964326927110866866776217241159095177581111059415040 ⟨183, of_decide_eq_true rfl⟩ cert51 cert52 (by decide +kernel) checked51 checked52
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 303 1228 1694 := .split ⟨46, of_decide_eq_true rfl⟩ cert49 cert50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 356639634852659318493865203753813281586986573766522403372279949760242803101663232 38685626227668133590597632 cert48 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356639634852659318493865203753813281586986573766522403372279949760242803101663232 38685626227668133590597632 356639634852659318493865203753813281586986573766522403372279949760313171845840896 38685626227738502334775296 ⟨46, of_decide_eq_true rfl⟩ cert49 cert50 (by decide +kernel) checked49 checked50
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 303 1228 1694 := .split ⟨184, of_decide_eq_true rfl⟩ cert47 cert48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 356639634852659318493865179233884627732764840032969968967333011860416848164028416 38685626227668133590597632 cert46 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356639634852659318493865179233884627732764840032969968967333011860416848164028416 38685626227668133590597632 356639634852659318493865203753813281586986573766522403372279949760242803101663232 24519928653854221733733552434443632564127494088528232448 ⟨184, of_decide_eq_true rfl⟩ cert47 cert48 (by decide +kernel) checked47 checked48
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 303 1228 1694 := .split ⟨47, of_decide_eq_true rfl⟩ cert45 cert46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 356639634852659318493865179233884627732764840032969968967333011860276110675673088 38685626227668133590597632 cert44 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356639634852659318493865179233884627732764840032969968967333011860276110675673088 38685626227668133590597632 356639634852659318493865179233884627732764840032969968967333011860416848164028416 38685626227808871078952960 ⟨47, of_decide_eq_true rfl⟩ cert45 cert46 (by decide +kernel) checked45 checked46
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 303 1228 1694 := .split ⟨129, of_decide_eq_true rfl⟩ cert43 cert44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 356639634852659318493865179233884627732764159468236127090406085111061247139250176 38685626227668133590597632 cert42 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356639634852659318493865179233884627732764159468236127090406085111061247139250176 38685626227668133590597632 356639634852659318493865179233884627732764840032969968967333011860276110675673088 680564733841915612552976882997127020544 ⟨129, of_decide_eq_true rfl⟩ cert43 cert44 (by decide +kernel) checked43 checked44
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 303 1228 1694 := .split ⟨195, of_decide_eq_true rfl⟩ cert41 cert42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 356639634852659318493814962420001534286653473152850465759077266267505534863147008 38685626227668133590597632 cert40 = true := by
  exact Certificate.checkMask_split projection candidates clauses 356639634852659318493814962420001534286653473152850465759077266267505534863147008 38685626227668133590597632 356639634852659318493865179233884627732764159468236127090406085111061247139250176 50216813883093446110686315385661370014445071223845866700800 ⟨195, of_decide_eq_true rfl⟩ cert41 cert42 (by decide +kernel) checked41 checked42
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 303 1228 1694 := .split ⟨259, of_decide_eq_true rfl⟩ cert39 cert40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 355713298138760788930426394539932031023827313275525341246761605595442229826027520 38685626227668133590597632 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298138760788930426394539932031023827313275525341246761605595442229826027520 38685626227668133590597632 356639634852659318493814962420001534286653473152850465759077266267505534863147008 926336713898529563388567880069503262826159877325124551001286899731438627717120 ⟨259, of_decide_eq_true rfl⟩ cert39 cert40 (by decide +kernel) checked39 checked40
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 303 1228 1694 := .split ⟨177, of_decide_eq_true rfl⟩ cert37 cert38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 355713298138760788930426394348370088415591205980731962852972957643099839553077248 38685626227668133590597632 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298138760788930426394348370088415591205980731962852972957643099839553077248 38685626227668133590597632 355713298138760788930426394539932031023827313275525341246761605595442229826027520 191561942608236107294793378432474274180010523863547904 ⟨177, of_decide_eq_true rfl⟩ cert37 cert38 (by decide +kernel) checked37 checked38
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 303 1228 1694 := .split ⟨178, of_decide_eq_true rfl⟩ cert35 cert36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 355713298138760788930426393965246203199118991391145206065395661738415059007176704 38685626227668133590597632 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298138760788930426393965246203199118991391145206065395661738415059007176704 38685626227668133590597632 355713298138760788930426394348370088415591205980731962852972957643099839553077248 383123885216472214589586756826262922132352914136498176 ⟨178, of_decide_eq_true rfl⟩ cert35 cert36 (by decide +kernel) checked35 checked36
/-- The coverage subtree at node 527; `checked527` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert527 : Certificate 303 1228 1694 := (.reject ⟨449, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked527 : Certificate.checkMask projection candidates clauses 355713298138760788930426393965246203199118991391145206104081287966083192597774336 0 cert527 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 303 1228 1694 := .split ⟨85, of_decide_eq_true rfl⟩ cert34 cert527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 355713298138760788930426393965246203199118991391145206065395661738415059007176704 0 cert33 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298138760788930426393965246203199118991391145206065395661738415059007176704 0 355713298138760788930426393965246203199118991391145206104081287966083192597774336 38685626227668133590597632 ⟨85, of_decide_eq_true rfl⟩ cert34 cert527 (by decide +kernel) checked34 checked527
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 303 1228 1694 := .split ⟨73, of_decide_eq_true rfl⟩ cert32 cert33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 355713298138760788930426393965246203199118991391145206065386217005449319716749312 0 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298138760788930426393965246203199118991391145206065386217005449319716749312 0 355713298138760788930426393965246203199118991391145206065395661738415059007176704 9444732965739290427392 ⟨73, of_decide_eq_true rfl⟩ cert32 cert33 (by decide +kernel) checked32 checked33
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 303 1228 1694 := .split ⟨74, of_decide_eq_true rfl⟩ cert30 cert31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 355713298138760788930426393965246203199118991391145206065367327539517841135894528 0 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298138760788930426393965246203199118991391145206065367327539517841135894528 0 355713298138760788930426393965246203199118991391145206065386217005449319716749312 18889465931478580854784 ⟨74, of_decide_eq_true rfl⟩ cert30 cert31 (by decide +kernel) checked30 checked31
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 303 1228 1694 := .split ⟨49, of_decide_eq_true rfl⟩ cert28 cert29
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 355713298138760788930426393965246203199118991391145206065367327538954891182473216 0 cert27 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298138760788930426393965246203199118991391145206065367327538954891182473216 0 355713298138760788930426393965246203199118991391145206065367327539517841135894528 562949953421312 ⟨49, of_decide_eq_true rfl⟩ cert28 cert29 (by decide +kernel) checked28 checked29
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 303 1228 1694 := .split ⟨192, of_decide_eq_true rfl⟩ cert26 cert27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 355713298138760788930420116863510816518355155601721998398951225183510427147960320 0 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298138760788930420116863510816518355155601721998398951225183510427147960320 0 355713298138760788930426393965246203199118991391145206065367327538954891182473216 6277101735386680763835789423207666416102355444464034512896 ⟨192, of_decide_eq_true rfl⟩ cert26 cert27 (by decide +kernel) checked26 checked27
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 303 1228 1694 := .split ⟨199, of_decide_eq_true rfl⟩ cert24 cert25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 355713298138760788929616647841381321380584174555551417097690123686619030730309632 0 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298138760788929616647841381321380584174555551417097690123686619030730309632 0 355713298138760788930420116863510816518355155601721998398951225183510427147960320 803469022129495137770981046170581301261101496891396417650688 ⟨199, of_decide_eq_true rfl⟩ cert24 cert25 (by decide +kernel) checked24 checked25
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 303 1228 1694 := .split ⟨266, of_decide_eq_true rfl⟩ cert22 cert23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 237142198759749004815879959192484903738835710257935479521285557662515985979015168 0 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198759749004815879959192484903738835710257935479521285557662515985979015168 0 355713298138760788929616647841381321380584174555551417097690123686619030730309632 118571099379011784113736688648896417641748464297615937576404566024103044751294464 ⟨266, of_decide_eq_true rfl⟩ cert22 cert23 (by decide +kernel) checked22 checked23
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 303 1228 1694 := .split ⟨190, of_decide_eq_true rfl⟩ cert20 cert21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 237142198759749004815878389917051057068644751310579677604681532073654869970386944 0 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198759749004815878389917051057068644751310579677604681532073654869970386944 0 237142198759749004815879959192484903738835710257935479521285557662515985979015168 1569275433846670190958947355801916604025588861116008628224 ⟨190, of_decide_eq_true rfl⟩ cert20 cert21 (by decide +kernel) checked20 checked21
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 303 1228 1694 := .split ⟨157, of_decide_eq_true rfl⟩ cert18 cert19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 237142198759749004815878389917050874380940084947714902144077442538277412978819072 0 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198759749004815878389917050874380940084947714902144077442538277412978819072 0 237142198759749004815878389917051057068644751310579677604681532073654869970386944 182687704666362864775460604089535377456991567872 ⟨157, of_decide_eq_true rfl⟩ cert18 cert19 (by decide +kernel) checked18 checked19
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 303 1228 1694 := .split ⟨152, of_decide_eq_true rfl⟩ cert16 cert17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 237142198759749004815878389917050868671949314123875377910933564740296867447832576 0 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198759749004815878389917050868671949314123875377910933564740296867447832576 0 237142198759749004815878389917050874380940084947714902144077442538277412978819072 5708990770823839524233143877797980545530986496 ⟨152, of_decide_eq_true rfl⟩ cert16 cert17 (by decide +kernel) checked16 checked17
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 303 1228 1694 := .split ⟨267, of_decide_eq_true rfl⟩ cert14 cert15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 1725436588405012619258033388452385528643502758124432692090777945243648 0 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1725436588405012619258033388452385528643502758124432692090777945243648 0 237142198759749004815878389917050868671949314123875377910933564740296867447832576 237142198758023568227473377297792835283496928595231875152809132048206089502588928 ⟨267, of_decide_eq_true rfl⟩ cert14 cert15 (by decide +kernel) checked14 checked15
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 303 1228 1694 := .split ⟨230, of_decide_eq_true rfl⟩ cert12 cert13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 1707371672399344422883129165530725515081836053300146889293824 0 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1707371672399344422883129165530725515081836053300146889293824 0 1725436588405012619258033388452385528643502758124432692090777945243648 1725436586697640946858688965569256363112777243042596638790631055949824 ⟨230, of_decide_eq_true rfl⟩ cert12 cert13 (by decide +kernel) checked12 checked13
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 303 1228 1694 := .split ⟨200, of_decide_eq_true rfl⟩ cert10 cert11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 100433628140354147341167073189562912559633059517354053992448 0 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 100433628140354147341167073189562912559633059517354053992448 0 1707371672399344422883129165530725515081836053300146889293824 1606938044258990275541962092341162602522202993782792835301376 ⟨200, of_decide_eq_true rfl⟩ cert10 cert11 (by decide +kernel) checked10 checked11
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 303 1228 1694 := .split ⟨196, of_decide_eq_true rfl⟩ cert8 cert9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 374167255119794442418240249901995372405929501786112 0 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 374167255119794442418240249901995372405929501786112 0 100433628140354147341167073189562912559633059517354053992448 100433627766186892221372630771322662657637687111424552206336 ⟨196, of_decide_eq_true rfl⟩ cert8 cert9 (by decide +kernel) checked8 checked9
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 303 1228 1694 := .split ⟨168, of_decide_eq_true rfl⟩ cert6 cert7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 22835963083295358096932726626919374010770784256 0 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 22835963083295358096932726626919374010770784256 0 374167255119794442418240249901995372405929501786112 374144419156711147060143317175368453031918731001856 ⟨168, of_decide_eq_true rfl⟩ cert6 cert7 (by decide +kernel) checked6 checked7
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 303 1228 1694 := .split ⟨154, of_decide_eq_true rfl⟩ cert4 cert5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 151115727451828646838272 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 151115727451828646838272 0 22835963083295358096932726626919374010770784256 22835963083295358096932575511191922182123945984 ⟨154, of_decide_eq_true rfl⟩ cert4 cert5 (by decide +kernel) checked4 checked5
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 303 1228 1694 := .split ⟨77, of_decide_eq_true rfl⟩ cert2 cert3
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
