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
def rowValueChunk0 (i : Fin 501) : Nat := (if i.val < 64 then (if i.val < 32 then (if i.val < 16 then (if i.val < 8 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then 0 else 262144) else (if i.val < 3 then 131072 else 393216)) else (if i.val < 6 then (if i.val < 5 then 163840 else 425984) else (if i.val < 7 then 266240 else 397312))) else (if i.val < 12 then (if i.val < 10 then (if i.val < 9 then 430080 else 2048) else (if i.val < 11 then 264192 else 133120)) else (if i.val < 14 then (if i.val < 13 then 395264 else 165888) else (if i.val < 15 then 428032 else 268288)))) else (if i.val < 24 then (if i.val < 20 then (if i.val < 18 then (if i.val < 17 then 399360 else 432128) else (if i.val < 19 then 1024 else 263168)) else (if i.val < 22 then (if i.val < 21 then 132096 else 394240) else (if i.val < 23 then 164864 else 427008))) else (if i.val < 28 then (if i.val < 26 then (if i.val < 25 then 267264 else 398336) else (if i.val < 27 then 431104 else 3072)) else (if i.val < 30 then (if i.val < 29 then 265216 else 134144) else (if i.val < 31 then 396288 else 166912))))) else (if i.val < 48 then (if i.val < 40 then (if i.val < 36 then (if i.val < 34 then (if i.val < 33 then 429056 else 269312) else (if i.val < 35 then 400384 else 433152)) else (if i.val < 38 then (if i.val < 37 then 512 else 262656) else (if i.val < 39 then 131584 else 393728))) else (if i.val < 44 then (if i.val < 42 then (if i.val < 41 then 164352 else 426496) else (if i.val < 43 then 266752 else 397824)) else (if i.val < 46 then (if i.val < 45 then 430592 else 2560) else (if i.val < 47 then 264704 else 133632)))) else (if i.val < 56 then (if i.val < 52 then (if i.val < 50 then (if i.val < 49 then 395776 else 166400) else (if i.val < 51 then 428544 else 268800)) else (if i.val < 54 then (if i.val < 53 then 399872 else 432640) else (if i.val < 55 then 1536 else 263680))) else (if i.val < 60 then (if i.val < 58 then (if i.val < 57 then 132608 else 394752) else (if i.val < 59 then 165376 else 427520)) else (if i.val < 62 then (if i.val < 61 then 267776 else 398848) else (if i.val < 63 then 431616 else 3584)))))) else (if i.val < 96 then (if i.val < 80 then (if i.val < 72 then (if i.val < 68 then (if i.val < 66 then (if i.val < 65 then 265728 else 134656) else (if i.val < 67 then 396800 else 167424)) else (if i.val < 70 then (if i.val < 69 then 429568 else 269824) else (if i.val < 71 then 400896 else 433664))) else (if i.val < 76 then (if i.val < 74 then (if i.val < 73 then 266496 else 397568) else (if i.val < 75 then 430336 else 267008)) else (if i.val < 78 then (if i.val < 77 then 398080 else 430848) else (if i.val < 79 then 268160 else 399232)))) else (if i.val < 88 then (if i.val < 84 then (if i.val < 82 then (if i.val < 81 then 432000 else 16) else (if i.val < 83 then 262160 else 131088)) else (if i.val < 86 then (if i.val < 85 then 393232 else 163856) else (if i.val < 87 then 426000 else 266256))) else (if i.val < 92 then (if i.val < 90 then (if i.val < 89 then 397328 else 430096) else (if i.val < 91 then 2064 else 264208)) else (if i.val < 94 then (if i.val < 93 then 133136 else 395280) else (if i.val < 95 then 165904 else 428048))))) else (if i.val < 112 then (if i.val < 104 then (if i.val < 100 then (if i.val < 98 then (if i.val < 97 then 268304 else 399376) else (if i.val < 99 then 432144 else 1040)) else (if i.val < 102 then (if i.val < 101 then 263184 else 132112) else (if i.val < 103 then 394256 else 164880))) else (if i.val < 108 then (if i.val < 106 then (if i.val < 105 then 427024 else 267280) else (if i.val < 107 then 398352 else 431120)) else (if i.val < 110 then (if i.val < 109 then 3088 else 265232) else (if i.val < 111 then 134160 else 396304)))) else (if i.val < 120 then (if i.val < 116 then (if i.val < 114 then (if i.val < 113 then 166928 else 429072) else (if i.val < 115 then 269328 else 400400)) else (if i.val < 118 then (if i.val < 117 then 433168 else 528) else (if i.val < 119 then 262672 else 131600))) else (if i.val < 124 then (if i.val < 122 then (if i.val < 121 then 393744 else 164368) else (if i.val < 123 then 426512 else 266768)) else (if i.val < 126 then (if i.val < 125 then 397840 else 430608) else (if i.val < 127 then 2576 else 264720)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 1 of `rowValue` covering candidate indices `128` to `255`. -/
def rowValueChunk1 (i : Fin 501) : Nat := (if i.val < 192 then (if i.val < 160 then (if i.val < 144 then (if i.val < 136 then (if i.val < 132 then (if i.val < 130 then (if i.val < 129 then 133648 else 395792) else (if i.val < 131 then 166416 else 428560)) else (if i.val < 134 then (if i.val < 133 then 268816 else 399888) else (if i.val < 135 then 432656 else 1552))) else (if i.val < 140 then (if i.val < 138 then (if i.val < 137 then 263696 else 132624) else (if i.val < 139 then 394768 else 165392)) else (if i.val < 142 then (if i.val < 141 then 427536 else 267792) else (if i.val < 143 then 398864 else 431632)))) else (if i.val < 152 then (if i.val < 148 then (if i.val < 146 then (if i.val < 145 then 3600 else 265744) else (if i.val < 147 then 134672 else 396816)) else (if i.val < 150 then (if i.val < 149 then 167440 else 429584) else (if i.val < 151 then 269840 else 400912))) else (if i.val < 156 then (if i.val < 154 then (if i.val < 153 then 433680 else 266512) else (if i.val < 155 then 397584 else 430352)) else (if i.val < 158 then (if i.val < 157 then 267024 else 398096) else (if i.val < 159 then 430864 else 268176))))) else (if i.val < 176 then (if i.val < 168 then (if i.val < 164 then (if i.val < 162 then (if i.val < 161 then 399248 else 432016) else (if i.val < 163 then 48 else 262192)) else (if i.val < 166 then (if i.val < 165 then 131120 else 393264) else (if i.val < 167 then 163888 else 426032))) else (if i.val < 172 then (if i.val < 170 then (if i.val < 169 then 266288 else 397360) else (if i.val < 171 then 430128 else 2096)) else (if i.val < 174 then (if i.val < 173 then 264240 else 133168) else (if i.val < 175 then 395312 else 165936)))) else (if i.val < 184 then (if i.val < 180 then (if i.val < 178 then (if i.val < 177 then 428080 else 268336) else (if i.val < 179 then 399408 else 432176)) else (if i.val < 182 then (if i.val < 181 then 1072 else 263216) else (if i.val < 183 then 132144 else 394288))) else (if i.val < 188 then (if i.val < 186 then (if i.val < 185 then 164912 else 427056) else (if i.val < 187 then 148528 else 410672)) else (if i.val < 190 then (if i.val < 189 then 267312 else 398384) else (if i.val < 191 then 431152 else 3120)))))) else (if i.val < 224 then (if i.val < 208 then (if i.val < 200 then (if i.val < 196 then (if i.val < 194 then (if i.val < 193 then 265264 else 134192) else (if i.val < 195 then 396336 else 166960)) else (if i.val < 198 then (if i.val < 197 then 429104 else 269360) else (if i.val < 199 then 400432 else 433200))) else (if i.val < 204 then (if i.val < 202 then (if i.val < 201 then 560 else 262704) else (if i.val < 203 then 131632 else 393776)) else (if i.val < 206 then (if i.val < 205 then 164400 else 426544) else (if i.val < 207 then 266800 else 397872)))) else (if i.val < 216 then (if i.val < 212 then (if i.val < 210 then (if i.val < 209 then 430640 else 2608) else (if i.val < 211 then 264752 else 133680)) else (if i.val < 214 then (if i.val < 213 then 395824 else 166448) else (if i.val < 215 then 428592 else 268848))) else (if i.val < 220 then (if i.val < 218 then (if i.val < 217 then 399920 else 432688) else (if i.val < 219 then 1584 else 263728)) else (if i.val < 222 then (if i.val < 221 then 132656 else 394800) else (if i.val < 223 then 165424 else 427568))))) else (if i.val < 240 then (if i.val < 232 then (if i.val < 228 then (if i.val < 226 then (if i.val < 225 then 267824 else 398896) else (if i.val < 227 then 431664 else 3632)) else (if i.val < 230 then (if i.val < 229 then 265776 else 134704) else (if i.val < 231 then 396848 else 167472))) else (if i.val < 236 then (if i.val < 234 then (if i.val < 233 then 429616 else 269872) else (if i.val < 235 then 400944 else 433712)) else (if i.val < 238 then (if i.val < 237 then 266544 else 397616) else (if i.val < 239 then 430384 else 267056)))) else (if i.val < 248 then (if i.val < 244 then (if i.val < 242 then (if i.val < 241 then 398128 else 430896) else (if i.val < 243 then 268208 else 399280)) else (if i.val < 246 then (if i.val < 245 then 432048 else 8) else (if i.val < 247 then 262152 else 131080))) else (if i.val < 252 then (if i.val < 250 then (if i.val < 249 then 393224 else 163848) else (if i.val < 251 then 425992 else 266248)) else (if i.val < 254 then (if i.val < 253 then 397320 else 430088) else (if i.val < 255 then 2056 else 264200)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 2 of `rowValue` covering candidate indices `256` to `383`. -/
def rowValueChunk2 (i : Fin 501) : Nat := (if i.val < 320 then (if i.val < 288 then (if i.val < 272 then (if i.val < 264 then (if i.val < 260 then (if i.val < 258 then (if i.val < 257 then 133128 else 395272) else (if i.val < 259 then 165896 else 428040)) else (if i.val < 262 then (if i.val < 261 then 268296 else 399368) else (if i.val < 263 then 432136 else 520))) else (if i.val < 268 then (if i.val < 266 then (if i.val < 265 then 262664 else 131592) else (if i.val < 267 then 393736 else 164360)) else (if i.val < 270 then (if i.val < 269 then 426504 else 266760) else (if i.val < 271 then 397832 else 430600)))) else (if i.val < 280 then (if i.val < 276 then (if i.val < 274 then (if i.val < 273 then 2568 else 264712) else (if i.val < 275 then 133640 else 395784)) else (if i.val < 278 then (if i.val < 277 then 166408 else 428552) else (if i.val < 279 then 268808 else 399880))) else (if i.val < 284 then (if i.val < 282 then (if i.val < 281 then 432648 else 1544) else (if i.val < 283 then 263688 else 132616)) else (if i.val < 286 then (if i.val < 285 then 394760 else 165384) else (if i.val < 287 then 427528 else 267784))))) else (if i.val < 304 then (if i.val < 296 then (if i.val < 292 then (if i.val < 290 then (if i.val < 289 then 398856 else 431624) else (if i.val < 291 then 3592 else 265736)) else (if i.val < 294 then (if i.val < 293 then 134664 else 396808) else (if i.val < 295 then 167432 else 429576))) else (if i.val < 300 then (if i.val < 298 then (if i.val < 297 then 269832 else 400904) else (if i.val < 299 then 433672 else 266504)) else (if i.val < 302 then (if i.val < 301 then 397576 else 430344) else (if i.val < 303 then 267016 else 398088)))) else (if i.val < 312 then (if i.val < 308 then (if i.val < 306 then (if i.val < 305 then 430856 else 268168) else (if i.val < 307 then 399240 else 432008)) else (if i.val < 310 then (if i.val < 309 then 4 else 262148) else (if i.val < 311 then 131076 else 393220))) else (if i.val < 316 then (if i.val < 314 then (if i.val < 313 then 163844 else 425988) else (if i.val < 315 then 266244 else 397316)) else (if i.val < 318 then (if i.val < 317 then 430084 else 2052) else (if i.val < 319 then 264196 else 133124)))))) else (if i.val < 352 then (if i.val < 336 then (if i.val < 328 then (if i.val < 324 then (if i.val < 322 then (if i.val < 321 then 395268 else 165892) else (if i.val < 323 then 428036 else 268292)) else (if i.val < 326 then (if i.val < 325 then 399364 else 432132) else (if i.val < 327 then 2116 else 264260))) else (if i.val < 332 then (if i.val < 330 then (if i.val < 329 then 133188 else 395332) else (if i.val < 331 then 165956 else 428100)) else (if i.val < 334 then (if i.val < 333 then 231492 else 268356) else (if i.val < 335 then 399428 else 432196)))) else (if i.val < 344 then (if i.val < 340 then (if i.val < 338 then (if i.val < 337 then 20 else 262164) else (if i.val < 339 then 131092 else 393236)) else (if i.val < 342 then (if i.val < 341 then 163860 else 426004) else (if i.val < 343 then 266260 else 397332))) else (if i.val < 348 then (if i.val < 346 then (if i.val < 345 then 430100 else 2068) else (if i.val < 347 then 264212 else 133140)) else (if i.val < 350 then (if i.val < 349 then 395284 else 165908) else (if i.val < 351 then 428052 else 268308))))) else (if i.val < 368 then (if i.val < 360 then (if i.val < 356 then (if i.val < 354 then (if i.val < 353 then 399380 else 432148) else (if i.val < 355 then 1044 else 263188)) else (if i.val < 358 then (if i.val < 357 then 132116 else 394260) else (if i.val < 359 then 164884 else 427028))) else (if i.val < 364 then (if i.val < 362 then (if i.val < 361 then 267284 else 398356) else (if i.val < 363 then 431124 else 3092)) else (if i.val < 366 then (if i.val < 365 then 265236 else 134164) else (if i.val < 367 then 396308 else 166932)))) else (if i.val < 376 then (if i.val < 372 then (if i.val < 370 then (if i.val < 369 then 429076 else 269332) else (if i.val < 371 then 400404 else 433172)) else (if i.val < 374 then (if i.val < 373 then 2132 else 264276) else (if i.val < 375 then 133204 else 395348))) else (if i.val < 380 then (if i.val < 378 then (if i.val < 377 then 165972 else 428116) else (if i.val < 379 then 231508 else 268372)) else (if i.val < 382 then (if i.val < 381 then 399444 else 432212) else (if i.val < 383 then 3156 else 265300)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 3 of `rowValue` covering candidate indices `384` to `500`. -/
def rowValueChunk3 (i : Fin 501) : Nat := (if i.val < 442 then (if i.val < 413 then (if i.val < 398 then (if i.val < 391 then (if i.val < 387 then (if i.val < 385 then 134228 else (if i.val < 386 then 396372 else 166996)) else (if i.val < 389 then (if i.val < 388 then 429140 else 232532) else (if i.val < 390 then 269396 else 400468))) else (if i.val < 394 then (if i.val < 392 then 433236 else (if i.val < 393 then 3188 else 265332)) else (if i.val < 396 then (if i.val < 395 then 134260 else 396404) else (if i.val < 397 then 167028 else 429172)))) else (if i.val < 405 then (if i.val < 401 then (if i.val < 399 then 232564 else (if i.val < 400 then 150644 else 412788)) else (if i.val < 403 then (if i.val < 402 then 248948 else 269428) else (if i.val < 404 then 400500 else 433268))) else (if i.val < 409 then (if i.val < 407 then (if i.val < 406 then 12 else 262156) else (if i.val < 408 then 131084 else 393228)) else (if i.val < 411 then (if i.val < 410 then 163852 else 425996) else (if i.val < 412 then 266252 else 397324))))) else (if i.val < 427 then (if i.val < 420 then (if i.val < 416 then (if i.val < 414 then 430092 else (if i.val < 415 then 2060 else 264204)) else (if i.val < 418 then (if i.val < 417 then 133132 else 395276) else (if i.val < 419 then 165900 else 428044))) else (if i.val < 423 then (if i.val < 421 then 268300 else (if i.val < 422 then 399372 else 432140)) else (if i.val < 425 then (if i.val < 424 then 266508 else 397580) else (if i.val < 426 then 430348 else 2124)))) else (if i.val < 434 then (if i.val < 430 then (if i.val < 428 then 264268 else (if i.val < 429 then 133196 else 395340)) else (if i.val < 432 then (if i.val < 431 then 165964 else 428108) else (if i.val < 433 then 231500 else 268364))) else (if i.val < 438 then (if i.val < 436 then (if i.val < 435 then 399436 else 432204) else (if i.val < 437 then 192060 else 542)) else (if i.val < 440 then (if i.val < 439 then 262686 else 131614) else (if i.val < 441 then 393758 else 164382)))))) else (if i.val < 471 then (if i.val < 456 then (if i.val < 449 then (if i.val < 445 then (if i.val < 443 then 426526 else (if i.val < 444 then 266782 else 397854)) else (if i.val < 447 then (if i.val < 446 then 430622 else 2590) else (if i.val < 448 then 264734 else 133662))) else (if i.val < 452 then (if i.val < 450 then 395806 else (if i.val < 451 then 166430 else 428574)) else (if i.val < 454 then (if i.val < 453 then 268830 else 399902) else (if i.val < 455 then 432670 else 1566)))) else (if i.val < 463 then (if i.val < 459 then (if i.val < 457 then 263710 else (if i.val < 458 then 132638 else 394782)) else (if i.val < 461 then (if i.val < 460 then 165406 else 427550) else (if i.val < 462 then 267806 else 398878))) else (if i.val < 467 then (if i.val < 465 then (if i.val < 464 then 431646 else 3614) else (if i.val < 466 then 265758 else 134686)) else (if i.val < 469 then (if i.val < 468 then 396830 else 167454) else (if i.val < 470 then 429598 else 269854))))) else (if i.val < 486 then (if i.val < 478 then (if i.val < 474 then (if i.val < 472 then 400926 else (if i.val < 473 then 433694 else 267038)) else (if i.val < 476 then (if i.val < 475 then 398110 else 430878) else (if i.val < 477 then 2654 else 264798))) else (if i.val < 482 then (if i.val < 480 then (if i.val < 479 then 133726 else 395870) else (if i.val < 481 then 166494 else 428638)) else (if i.val < 484 then (if i.val < 483 then 232030 else 268894) else (if i.val < 485 then 399966 else 432734)))) else (if i.val < 493 then (if i.val < 489 then (if i.val < 487 then 3678 else (if i.val < 488 then 265822 else 134750)) else (if i.val < 491 then (if i.val < 490 then 396894 else 167518) else (if i.val < 492 then 429662 else 233054))) else (if i.val < 497 then (if i.val < 495 then (if i.val < 494 then 269918 else 400990) else (if i.val < 496 then 433758 else 268287)) else (if i.val < 499 then (if i.val < 498 then 399359 else 432127) else (if i.val < 500 then 415743 else 522239)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The natural-number encoding of each candidate, with the first coordinate as bit zero. -/
def rowValue (i : Fin 501) : Nat := (if i.val < 256 then (if i.val < 128 then rowValueChunk0 i else rowValueChunk1 i) else (if i.val < 384 then rowValueChunk2 i else rowValueChunk3 i))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The finite table of candidate assignments to the projected study coordinates. -/
def candidates (i : Fin 501) (j : Fin 19) : Bool := (rowValue i).testBit j.val
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The inclusion of the ordered study coordinates into the full Boolean theory. -/
def projection (i : Fin 19) : Fin 307 := (if i.val < 9 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then ⟨53, of_decide_eq_true rfl⟩ else ⟨245, of_decide_eq_true rfl⟩) else (if i.val < 3 then ⟨1, of_decide_eq_true rfl⟩ else ⟨99, of_decide_eq_true rfl⟩)) else (if i.val < 6 then (if i.val < 5 then ⟨274, of_decide_eq_true rfl⟩ else ⟨17, of_decide_eq_true rfl⟩) else (if i.val < 7 then ⟨116, of_decide_eq_true rfl⟩ else (if i.val < 8 then ⟨3, of_decide_eq_true rfl⟩ else ⟨215, of_decide_eq_true rfl⟩)))) else (if i.val < 14 then (if i.val < 11 then (if i.val < 10 then ⟨280, of_decide_eq_true rfl⟩ else ⟨275, of_decide_eq_true rfl⟩) else (if i.val < 12 then ⟨94, of_decide_eq_true rfl⟩ else (if i.val < 13 then ⟨107, of_decide_eq_true rfl⟩ else ⟨265, of_decide_eq_true rfl⟩))) else (if i.val < 16 then (if i.val < 15 then ⟨82, of_decide_eq_true rfl⟩ else ⟨134, of_decide_eq_true rfl⟩) else (if i.val < 17 then ⟨4, of_decide_eq_true rfl⟩ else (if i.val < 18 then ⟨105, of_decide_eq_true rfl⟩ else ⟨133, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The study-independent clauses, in canonical order. -/
@[expose]
noncomputable def commonClauses (i : Fin 3100) : List (Literal 307) := (if i.val < 1550 then (if i.val < 775 then (if i.val < 387 then (if i.val < 193 then (if i.val < 96 then (if i.val < 48 then (if i.val < 24 then (if i.val < 12 then (if i.val < 6 then (if i.val < 3 then (if i.val < 1 then [(⟨0, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else (if i.val < 2 then [(⟨0, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨0, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])) else (if i.val < 4 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 5 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 9 then (if i.val < 7 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else (if i.val < 8 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 10 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false)] else (if i.val < 11 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 18 then (if i.val < 15 then (if i.val < 13 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 14 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 16 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else (if i.val < 17 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 21 then (if i.val < 19 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 20 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 22 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 23 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 36 then (if i.val < 30 then (if i.val < 27 then (if i.val < 25 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else (if i.val < 26 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 28 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 29 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 33 then (if i.val < 31 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 32 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)])) else (if i.val < 34 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 35 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 42 then (if i.val < 39 then (if i.val < 37 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 38 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 40 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 41 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 45 then (if i.val < 43 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else (if i.val < 44 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)])) else (if i.val < 46 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else (if i.val < 47 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 72 then (if i.val < 60 then (if i.val < 54 then (if i.val < 51 then (if i.val < 49 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 50 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 52 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else (if i.val < 53 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 57 then (if i.val < 55 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 56 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)])) else (if i.val < 58 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 59 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 66 then (if i.val < 63 then (if i.val < 61 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else (if i.val < 62 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)])) else (if i.val < 64 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else (if i.val < 65 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 69 then (if i.val < 67 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else (if i.val < 68 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 70 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else (if i.val < 71 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 84 then (if i.val < 78 then (if i.val < 75 then (if i.val < 73 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 74 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false)])) else (if i.val < 76 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false)] else (if i.val < 77 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 81 then (if i.val < 79 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 80 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true), (⟨95, of_decide_eq_true rfl⟩, true)])) else (if i.val < 82 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true), (⟨162, of_decide_eq_true rfl⟩, true)] else (if i.val < 83 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 90 then (if i.val < 87 then (if i.val < 85 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false)] else (if i.val < 86 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)])) else (if i.val < 88 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 89 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, false)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 93 then (if i.val < 91 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else (if i.val < 92 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)])) else (if i.val < 94 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 95 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 144 then (if i.val < 120 then (if i.val < 108 then (if i.val < 102 then (if i.val < 99 then (if i.val < 97 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else (if i.val < 98 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 100 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 101 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 105 then (if i.val < 103 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 104 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)])) else (if i.val < 106 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else (if i.val < 107 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 114 then (if i.val < 111 then (if i.val < 109 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 110 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 112 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 113 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 117 then (if i.val < 115 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else (if i.val < 116 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)])) else (if i.val < 118 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else (if i.val < 119 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 132 then (if i.val < 126 then (if i.val < 123 then (if i.val < 121 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else (if i.val < 122 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 124 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 125 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 129 then (if i.val < 127 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 128 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 130 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else (if i.val < 131 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 138 then (if i.val < 135 then (if i.val < 133 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else (if i.val < 134 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 136 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else (if i.val < 137 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 141 then (if i.val < 139 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 140 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])) else (if i.val < 142 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 143 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 168 then (if i.val < 156 then (if i.val < 150 then (if i.val < 147 then (if i.val < 145 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 146 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 148 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 149 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 153 then (if i.val < 151 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 152 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)])) else (if i.val < 154 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 155 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 162 then (if i.val < 159 then (if i.val < 157 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 158 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 160 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 161 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 165 then (if i.val < 163 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else (if i.val < 164 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)])) else (if i.val < 166 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else (if i.val < 167 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 180 then (if i.val < 174 then (if i.val < 171 then (if i.val < 169 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 170 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 172 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 173 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 177 then (if i.val < 175 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 176 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 178 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 179 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 186 then (if i.val < 183 then (if i.val < 181 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 182 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, false)])) else (if i.val < 184 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 185 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 189 then (if i.val < 187 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 188 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 191 then (if i.val < 190 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)]) else (if i.val < 192 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 290 then (if i.val < 241 then (if i.val < 217 then (if i.val < 205 then (if i.val < 199 then (if i.val < 196 then (if i.val < 194 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else (if i.val < 195 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 197 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 198 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 202 then (if i.val < 200 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 201 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])) else (if i.val < 203 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 204 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 211 then (if i.val < 208 then (if i.val < 206 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else (if i.val < 207 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 209 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 210 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 214 then (if i.val < 212 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 213 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 215 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 216 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 229 then (if i.val < 223 then (if i.val < 220 then (if i.val < 218 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 219 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])) else (if i.val < 221 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else (if i.val < 222 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 226 then (if i.val < 224 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else (if i.val < 225 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)])) else (if i.val < 227 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)] else (if i.val < 228 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 235 then (if i.val < 232 then (if i.val < 230 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else (if i.val < 231 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)])) else (if i.val < 233 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else (if i.val < 234 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 238 then (if i.val < 236 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 237 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 239 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 240 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 265 then (if i.val < 253 then (if i.val < 247 then (if i.val < 244 then (if i.val < 242 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else (if i.val < 243 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])) else (if i.val < 245 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else (if i.val < 246 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 250 then (if i.val < 248 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 249 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])) else (if i.val < 251 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 252 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨222, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨222, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 259 then (if i.val < 256 then (if i.val < 254 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true), (⟨293, of_decide_eq_true rfl⟩, false)] else (if i.val < 255 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 257 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 258 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 262 then (if i.val < 260 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else (if i.val < 261 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 263 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 264 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 277 then (if i.val < 271 then (if i.val < 268 then (if i.val < 266 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 267 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)])) else (if i.val < 269 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] else (if i.val < 270 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 274 then (if i.val < 272 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 273 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 275 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else (if i.val < 276 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 283 then (if i.val < 280 then (if i.val < 278 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else (if i.val < 279 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 281 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 282 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 286 then (if i.val < 284 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else (if i.val < 285 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false)])) else (if i.val < 288 then (if i.val < 287 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)]) else (if i.val < 289 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 338 then (if i.val < 314 then (if i.val < 302 then (if i.val < 296 then (if i.val < 293 then (if i.val < 291 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 292 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 294 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 295 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 299 then (if i.val < 297 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 298 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 300 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 301 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 308 then (if i.val < 305 then (if i.val < 303 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else (if i.val < 304 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])) else (if i.val < 306 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else (if i.val < 307 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 311 then (if i.val < 309 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 310 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])) else (if i.val < 312 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 313 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 326 then (if i.val < 320 then (if i.val < 317 then (if i.val < 315 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else (if i.val < 316 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 318 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else (if i.val < 319 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 323 then (if i.val < 321 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 322 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])) else (if i.val < 324 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 325 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 332 then (if i.val < 329 then (if i.val < 327 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 328 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 330 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 331 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 335 then (if i.val < 333 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else (if i.val < 334 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 336 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 337 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 362 then (if i.val < 350 then (if i.val < 344 then (if i.val < 341 then (if i.val < 339 then [(⟨37, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 340 then [(⟨37, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])) else (if i.val < 342 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 343 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 347 then (if i.val < 345 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else (if i.val < 346 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])) else (if i.val < 348 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 349 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 356 then (if i.val < 353 then (if i.val < 351 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 352 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)])) else (if i.val < 354 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else (if i.val < 355 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 359 then (if i.val < 357 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 358 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)])) else (if i.val < 360 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 361 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 374 then (if i.val < 368 then (if i.val < 365 then (if i.val < 363 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 364 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)])) else (if i.val < 366 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else (if i.val < 367 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 371 then (if i.val < 369 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else (if i.val < 370 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)])) else (if i.val < 372 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 373 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 380 then (if i.val < 377 then (if i.val < 375 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 376 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)])) else (if i.val < 378 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 379 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 383 then (if i.val < 381 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 382 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 385 then (if i.val < 384 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)]) else (if i.val < 386 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 581 then (if i.val < 484 then (if i.val < 435 then (if i.val < 411 then (if i.val < 399 then (if i.val < 393 then (if i.val < 390 then (if i.val < 388 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 389 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 391 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 392 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 396 then (if i.val < 394 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else (if i.val < 395 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)])) else (if i.val < 397 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 398 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 405 then (if i.val < 402 then (if i.val < 400 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 401 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true), (⟨300, of_decide_eq_true rfl⟩, true)])) else (if i.val < 403 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else (if i.val < 404 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 408 then (if i.val < 406 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 407 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])) else (if i.val < 409 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 410 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 423 then (if i.val < 417 then (if i.val < 414 then (if i.val < 412 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 413 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 415 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 416 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 420 then (if i.val < 418 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 419 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)])) else (if i.val < 421 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 422 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 429 then (if i.val < 426 then (if i.val < 424 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 425 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)])) else (if i.val < 427 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 428 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 432 then (if i.val < 430 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 431 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 433 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 434 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 459 then (if i.val < 447 then (if i.val < 441 then (if i.val < 438 then (if i.val < 436 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 437 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)])) else (if i.val < 439 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else (if i.val < 440 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 444 then (if i.val < 442 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else (if i.val < 443 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 445 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, false)] else (if i.val < 446 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 453 then (if i.val < 450 then (if i.val < 448 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 449 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)])) else (if i.val < 451 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else (if i.val < 452 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 456 then (if i.val < 454 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 455 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 457 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 458 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 471 then (if i.val < 465 then (if i.val < 462 then (if i.val < 460 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 461 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)])) else (if i.val < 463 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 464 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 468 then (if i.val < 466 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 467 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)])) else (if i.val < 469 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else (if i.val < 470 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 477 then (if i.val < 474 then (if i.val < 472 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else (if i.val < 473 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)])) else (if i.val < 475 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)] else (if i.val < 476 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 480 then (if i.val < 478 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 479 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 482 then (if i.val < 481 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 483 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 532 then (if i.val < 508 then (if i.val < 496 then (if i.val < 490 then (if i.val < 487 then (if i.val < 485 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 486 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 488 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 489 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨115, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 493 then (if i.val < 491 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 492 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 494 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else (if i.val < 495 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 502 then (if i.val < 499 then (if i.val < 497 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 498 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 500 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 501 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 505 then (if i.val < 503 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 504 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true), (⟨121, of_decide_eq_true rfl⟩, true)])) else (if i.val < 506 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else (if i.val < 507 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 520 then (if i.val < 514 then (if i.val < 511 then (if i.val < 509 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 510 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 512 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 513 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 517 then (if i.val < 515 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 516 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])) else (if i.val < 518 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false)] else (if i.val < 519 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 526 then (if i.val < 523 then (if i.val < 521 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false)] else (if i.val < 522 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false)])) else (if i.val < 524 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false)] else (if i.val < 525 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 529 then (if i.val < 527 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false)] else (if i.val < 528 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false)])) else (if i.val < 530 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 531 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 556 then (if i.val < 544 then (if i.val < 538 then (if i.val < 535 then (if i.val < 533 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else (if i.val < 534 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])) else (if i.val < 536 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 537 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 541 then (if i.val < 539 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else (if i.val < 540 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 542 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else (if i.val < 543 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 550 then (if i.val < 547 then (if i.val < 545 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] else (if i.val < 546 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 548 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 549 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨54, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 553 then (if i.val < 551 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else (if i.val < 552 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 554 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 555 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 568 then (if i.val < 562 then (if i.val < 559 then (if i.val < 557 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else (if i.val < 558 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 560 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 561 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 565 then (if i.val < 563 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 564 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 566 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else (if i.val < 567 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 574 then (if i.val < 571 then (if i.val < 569 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else (if i.val < 570 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)])) else (if i.val < 572 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 573 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 577 then (if i.val < 575 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else (if i.val < 576 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 579 then (if i.val < 578 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 580 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 678 then (if i.val < 629 then (if i.val < 605 then (if i.val < 593 then (if i.val < 587 then (if i.val < 584 then (if i.val < 582 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 583 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)])) else (if i.val < 585 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 586 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 590 then (if i.val < 588 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 589 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 591 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 592 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 599 then (if i.val < 596 then (if i.val < 594 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else (if i.val < 595 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 597 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 598 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 602 then (if i.val < 600 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 601 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨268, of_decide_eq_true rfl⟩, true)])) else (if i.val < 603 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 604 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 617 then (if i.val < 611 then (if i.val < 608 then (if i.val < 606 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else (if i.val < 607 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)])) else (if i.val < 609 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 610 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 614 then (if i.val < 612 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 613 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])) else (if i.val < 615 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else (if i.val < 616 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 623 then (if i.val < 620 then (if i.val < 618 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 619 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 621 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else (if i.val < 622 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 626 then (if i.val < 624 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 625 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 627 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 628 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 653 then (if i.val < 641 then (if i.val < 635 then (if i.val < 632 then (if i.val < 630 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else (if i.val < 631 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 633 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 634 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 638 then (if i.val < 636 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 637 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 639 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else (if i.val < 640 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 647 then (if i.val < 644 then (if i.val < 642 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 643 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 645 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 646 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 650 then (if i.val < 648 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 649 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 651 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, false)] else (if i.val < 652 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 665 then (if i.val < 659 then (if i.val < 656 then (if i.val < 654 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 655 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)])) else (if i.val < 657 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 658 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true), (⟨238, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 662 then (if i.val < 660 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 661 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 663 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 664 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 671 then (if i.val < 668 then (if i.val < 666 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 667 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 669 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 670 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 674 then (if i.val < 672 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else (if i.val < 673 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 676 then (if i.val < 675 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)]) else (if i.val < 677 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, false)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 726 then (if i.val < 702 then (if i.val < 690 then (if i.val < 684 then (if i.val < 681 then (if i.val < 679 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 680 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])) else (if i.val < 682 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 683 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 687 then (if i.val < 685 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 686 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)])) else (if i.val < 688 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 689 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 696 then (if i.val < 693 then (if i.val < 691 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] else (if i.val < 692 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)])) else (if i.val < 694 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else (if i.val < 695 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 699 then (if i.val < 697 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else (if i.val < 698 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 700 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 701 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 714 then (if i.val < 708 then (if i.val < 705 then (if i.val < 703 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else (if i.val < 704 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 706 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else (if i.val < 707 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 711 then (if i.val < 709 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 710 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 712 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 713 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 720 then (if i.val < 717 then (if i.val < 715 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 716 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 718 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 719 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 723 then (if i.val < 721 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 722 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 724 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 725 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 750 then (if i.val < 738 then (if i.val < 732 then (if i.val < 729 then (if i.val < 727 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 728 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 730 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 731 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 735 then (if i.val < 733 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 734 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 736 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else (if i.val < 737 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 744 then (if i.val < 741 then (if i.val < 739 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 740 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 742 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 743 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 747 then (if i.val < 745 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 746 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 748 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 749 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 762 then (if i.val < 756 then (if i.val < 753 then (if i.val < 751 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false)] else (if i.val < 752 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 754 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 755 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 759 then (if i.val < 757 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else (if i.val < 758 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)])) else (if i.val < 760 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false)] else (if i.val < 761 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 768 then (if i.val < 765 then (if i.val < 763 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else (if i.val < 764 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 766 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false)] else (if i.val < 767 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 771 then (if i.val < 769 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 770 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)])) else (if i.val < 773 then (if i.val < 772 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]) else (if i.val < 774 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false)])))))))))) else (if i.val < 1162 then (if i.val < 968 then (if i.val < 871 then (if i.val < 823 then (if i.val < 799 then (if i.val < 787 then (if i.val < 781 then (if i.val < 778 then (if i.val < 776 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else (if i.val < 777 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, false)])) else (if i.val < 779 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else (if i.val < 780 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 784 then (if i.val < 782 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 783 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])) else (if i.val < 785 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 786 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 793 then (if i.val < 790 then (if i.val < 788 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 789 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 791 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 792 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 796 then (if i.val < 794 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 795 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)])) else (if i.val < 797 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 798 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 811 then (if i.val < 805 then (if i.val < 802 then (if i.val < 800 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else (if i.val < 801 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 803 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else (if i.val < 804 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 808 then (if i.val < 806 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 807 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])) else (if i.val < 809 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 810 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 817 then (if i.val < 814 then (if i.val < 812 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 813 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 815 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 816 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 820 then (if i.val < 818 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 819 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 821 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else (if i.val < 822 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 847 then (if i.val < 835 then (if i.val < 829 then (if i.val < 826 then (if i.val < 824 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 825 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)])) else (if i.val < 827 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 828 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 832 then (if i.val < 830 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨280, of_decide_eq_true rfl⟩, true)] else (if i.val < 831 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 833 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 834 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 841 then (if i.val < 838 then (if i.val < 836 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else (if i.val < 837 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 839 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 840 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 844 then (if i.val < 842 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 843 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)])) else (if i.val < 845 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else (if i.val < 846 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 859 then (if i.val < 853 then (if i.val < 850 then (if i.val < 848 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else (if i.val < 849 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 851 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 852 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 856 then (if i.val < 854 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else (if i.val < 855 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 857 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 858 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 865 then (if i.val < 862 then (if i.val < 860 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else (if i.val < 861 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 863 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 864 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 868 then (if i.val < 866 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 867 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 869 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 870 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 919 then (if i.val < 895 then (if i.val < 883 then (if i.val < 877 then (if i.val < 874 then (if i.val < 872 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 873 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])) else (if i.val < 875 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 876 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 880 then (if i.val < 878 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else (if i.val < 879 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 881 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else (if i.val < 882 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 889 then (if i.val < 886 then (if i.val < 884 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else (if i.val < 885 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 887 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else (if i.val < 888 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 892 then (if i.val < 890 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else (if i.val < 891 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 893 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 894 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 907 then (if i.val < 901 then (if i.val < 898 then (if i.val < 896 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨36, of_decide_eq_true rfl⟩, true)] else (if i.val < 897 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 899 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 900 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 904 then (if i.val < 902 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 903 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 905 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 906 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨136, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 913 then (if i.val < 910 then (if i.val < 908 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 909 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)])) else (if i.val < 911 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else (if i.val < 912 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 916 then (if i.val < 914 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)] else (if i.val < 915 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)])) else (if i.val < 917 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 918 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 943 then (if i.val < 931 then (if i.val < 925 then (if i.val < 922 then (if i.val < 920 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 921 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 923 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 924 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 928 then (if i.val < 926 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 927 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 929 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 930 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 937 then (if i.val < 934 then (if i.val < 932 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else (if i.val < 933 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])) else (if i.val < 935 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 936 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 940 then (if i.val < 938 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else (if i.val < 939 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 941 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 942 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 955 then (if i.val < 949 then (if i.val < 946 then (if i.val < 944 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 945 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 947 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨43, of_decide_eq_true rfl⟩, false)] else (if i.val < 948 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 952 then (if i.val < 950 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 951 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])) else (if i.val < 953 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 954 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 961 then (if i.val < 958 then (if i.val < 956 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else (if i.val < 957 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 959 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 960 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 964 then (if i.val < 962 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 963 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)])) else (if i.val < 966 then (if i.val < 965 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 967 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1065 then (if i.val < 1016 then (if i.val < 992 then (if i.val < 980 then (if i.val < 974 then (if i.val < 971 then (if i.val < 969 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 970 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])) else (if i.val < 972 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else (if i.val < 973 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 977 then (if i.val < 975 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else (if i.val < 976 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)])) else (if i.val < 978 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else (if i.val < 979 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 986 then (if i.val < 983 then (if i.val < 981 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else (if i.val < 982 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 984 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 985 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 989 then (if i.val < 987 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 988 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 990 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 991 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1004 then (if i.val < 998 then (if i.val < 995 then (if i.val < 993 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 994 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)])) else (if i.val < 996 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 997 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1001 then (if i.val < 999 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else (if i.val < 1000 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1002 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 1003 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1010 then (if i.val < 1007 then (if i.val < 1005 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 1006 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1008 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 1009 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1013 then (if i.val < 1011 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 1012 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1014 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 1015 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1040 then (if i.val < 1028 then (if i.val < 1022 then (if i.val < 1019 then (if i.val < 1017 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 1018 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1020 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else (if i.val < 1021 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1025 then (if i.val < 1023 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 1024 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1026 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 1027 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1034 then (if i.val < 1031 then (if i.val < 1029 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1030 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1032 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 1033 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1037 then (if i.val < 1035 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 1036 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1038 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 1039 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1052 then (if i.val < 1046 then (if i.val < 1043 then (if i.val < 1041 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 1042 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1044 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1045 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1049 then (if i.val < 1047 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 1048 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1050 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 1051 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1058 then (if i.val < 1055 then (if i.val < 1053 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 1054 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1056 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 1057 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1061 then (if i.val < 1059 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1060 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1063 then (if i.val < 1062 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1064 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1113 then (if i.val < 1089 then (if i.val < 1077 then (if i.val < 1071 then (if i.val < 1068 then (if i.val < 1066 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 1067 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1069 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 1070 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1074 then (if i.val < 1072 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else (if i.val < 1073 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1075 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1076 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1083 then (if i.val < 1080 then (if i.val < 1078 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 1079 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1081 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 1082 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1086 then (if i.val < 1084 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 1085 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1087 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 1088 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1101 then (if i.val < 1095 then (if i.val < 1092 then (if i.val < 1090 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else (if i.val < 1091 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1093 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 1094 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1098 then (if i.val < 1096 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 1097 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1099 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 1100 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1107 then (if i.val < 1104 then (if i.val < 1102 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1103 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1105 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 1106 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1110 then (if i.val < 1108 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else (if i.val < 1109 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1111 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 1112 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1137 then (if i.val < 1125 then (if i.val < 1119 then (if i.val < 1116 then (if i.val < 1114 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else (if i.val < 1115 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1117 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else (if i.val < 1118 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1122 then (if i.val < 1120 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else (if i.val < 1121 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1123 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 1124 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1131 then (if i.val < 1128 then (if i.val < 1126 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else (if i.val < 1127 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1129 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 1130 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1134 then (if i.val < 1132 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 1133 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1135 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else (if i.val < 1136 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1149 then (if i.val < 1143 then (if i.val < 1140 then (if i.val < 1138 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 1139 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1141 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 1142 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1146 then (if i.val < 1144 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 1145 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1147 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 1148 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1155 then (if i.val < 1152 then (if i.val < 1150 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else (if i.val < 1151 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1153 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else (if i.val < 1154 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1158 then (if i.val < 1156 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else (if i.val < 1157 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1160 then (if i.val < 1159 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1161 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1356 then (if i.val < 1259 then (if i.val < 1210 then (if i.val < 1186 then (if i.val < 1174 then (if i.val < 1168 then (if i.val < 1165 then (if i.val < 1163 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else (if i.val < 1164 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1166 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 1167 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨37, of_decide_eq_true rfl⟩, false)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨146, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1171 then (if i.val < 1169 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true), (⟨195, of_decide_eq_true rfl⟩, false)] else (if i.val < 1170 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1172 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 1173 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1180 then (if i.val < 1177 then (if i.val < 1175 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false)] else (if i.val < 1176 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1178 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false)] else (if i.val < 1179 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1183 then (if i.val < 1181 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)] else (if i.val < 1182 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1184 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 1185 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1198 then (if i.val < 1192 then (if i.val < 1189 then (if i.val < 1187 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 1188 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1190 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 1191 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1195 then (if i.val < 1193 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] else (if i.val < 1194 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1196 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 1197 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1204 then (if i.val < 1201 then (if i.val < 1199 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1200 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1202 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else (if i.val < 1203 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1207 then (if i.val < 1205 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else (if i.val < 1206 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1208 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 1209 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1234 then (if i.val < 1222 then (if i.val < 1216 then (if i.val < 1213 then (if i.val < 1211 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 1212 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨264, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1214 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 1215 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1219 then (if i.val < 1217 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 1218 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1220 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else (if i.val < 1221 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1228 then (if i.val < 1225 then (if i.val < 1223 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 1224 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1226 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 1227 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1231 then (if i.val < 1229 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else (if i.val < 1230 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1232 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1233 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1246 then (if i.val < 1240 then (if i.val < 1237 then (if i.val < 1235 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 1236 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1238 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 1239 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1243 then (if i.val < 1241 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)] else (if i.val < 1242 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1244 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 1245 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1252 then (if i.val < 1249 then (if i.val < 1247 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 1248 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1250 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 1251 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1255 then (if i.val < 1253 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 1254 then [(⟨125, of_decide_eq_true rfl⟩, true), (⟨129, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1257 then (if i.val < 1256 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1258 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1307 then (if i.val < 1283 then (if i.val < 1271 then (if i.val < 1265 then (if i.val < 1262 then (if i.val < 1260 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 1261 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1263 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else (if i.val < 1264 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1268 then (if i.val < 1266 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 1267 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1269 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 1270 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1277 then (if i.val < 1274 then (if i.val < 1272 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)] else (if i.val < 1273 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1275 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 1276 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1280 then (if i.val < 1278 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1279 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1281 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1282 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1295 then (if i.val < 1289 then (if i.val < 1286 then (if i.val < 1284 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 1285 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1287 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1288 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1292 then (if i.val < 1290 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1291 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1293 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1294 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1301 then (if i.val < 1298 then (if i.val < 1296 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 1297 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1299 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 1300 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1304 then (if i.val < 1302 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 1303 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1305 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 1306 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1331 then (if i.val < 1319 then (if i.val < 1313 then (if i.val < 1310 then (if i.val < 1308 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 1309 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1311 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false)] else (if i.val < 1312 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1316 then (if i.val < 1314 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 1315 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1317 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1318 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 1325 then (if i.val < 1322 then (if i.val < 1320 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 1321 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1323 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 1324 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1328 then (if i.val < 1326 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 1327 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1329 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 1330 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1343 then (if i.val < 1337 then (if i.val < 1334 then (if i.val < 1332 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else (if i.val < 1333 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1335 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 1336 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1340 then (if i.val < 1338 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, false)] else (if i.val < 1339 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1341 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1342 then [(⟨101, of_decide_eq_true rfl⟩, true), (⟨18, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1349 then (if i.val < 1346 then (if i.val < 1344 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)] else (if i.val < 1345 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1347 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else (if i.val < 1348 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1352 then (if i.val < 1350 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 1351 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1354 then (if i.val < 1353 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1355 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1453 then (if i.val < 1404 then (if i.val < 1380 then (if i.val < 1368 then (if i.val < 1362 then (if i.val < 1359 then (if i.val < 1357 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else (if i.val < 1358 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1360 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 1361 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1365 then (if i.val < 1363 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else (if i.val < 1364 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1366 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 1367 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1374 then (if i.val < 1371 then (if i.val < 1369 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 1370 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1372 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 1373 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1377 then (if i.val < 1375 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 1376 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1378 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 1379 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1392 then (if i.val < 1386 then (if i.val < 1383 then (if i.val < 1381 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else (if i.val < 1382 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1384 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 1385 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1389 then (if i.val < 1387 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else (if i.val < 1388 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1390 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else (if i.val < 1391 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1398 then (if i.val < 1395 then (if i.val < 1393 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else (if i.val < 1394 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1396 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 1397 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1401 then (if i.val < 1399 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else (if i.val < 1400 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1402 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 1403 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 1428 then (if i.val < 1416 then (if i.val < 1410 then (if i.val < 1407 then (if i.val < 1405 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else (if i.val < 1406 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, false)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1408 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else (if i.val < 1409 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1413 then (if i.val < 1411 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else (if i.val < 1412 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1414 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 1415 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1422 then (if i.val < 1419 then (if i.val < 1417 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else (if i.val < 1418 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1420 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 1421 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1425 then (if i.val < 1423 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 1424 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1426 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 1427 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1440 then (if i.val < 1434 then (if i.val < 1431 then (if i.val < 1429 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else (if i.val < 1430 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1432 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 1433 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1437 then (if i.val < 1435 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else (if i.val < 1436 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1438 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 1439 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1446 then (if i.val < 1443 then (if i.val < 1441 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 1442 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨144, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1444 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else (if i.val < 1445 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1449 then (if i.val < 1447 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 1448 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1451 then (if i.val < 1450 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1452 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1501 then (if i.val < 1477 then (if i.val < 1465 then (if i.val < 1459 then (if i.val < 1456 then (if i.val < 1454 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1455 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1457 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else (if i.val < 1458 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1462 then (if i.val < 1460 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 1461 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1463 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 1464 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1471 then (if i.val < 1468 then (if i.val < 1466 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 1467 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1469 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 1470 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)] else [(⟨149, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1474 then (if i.val < 1472 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else (if i.val < 1473 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1475 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else (if i.val < 1476 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1489 then (if i.val < 1483 then (if i.val < 1480 then (if i.val < 1478 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else (if i.val < 1479 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1481 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 1482 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1486 then (if i.val < 1484 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else (if i.val < 1485 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1487 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 1488 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1495 then (if i.val < 1492 then (if i.val < 1490 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else (if i.val < 1491 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1493 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else (if i.val < 1494 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1498 then (if i.val < 1496 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else (if i.val < 1497 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1499 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 1500 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1525 then (if i.val < 1513 then (if i.val < 1507 then (if i.val < 1504 then (if i.val < 1502 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else (if i.val < 1503 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1505 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 1506 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1510 then (if i.val < 1508 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else (if i.val < 1509 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1511 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 1512 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1519 then (if i.val < 1516 then (if i.val < 1514 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 1515 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1517 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 1518 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1522 then (if i.val < 1520 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 1521 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1523 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 1524 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1537 then (if i.val < 1531 then (if i.val < 1528 then (if i.val < 1526 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 1527 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1529 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 1530 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1534 then (if i.val < 1532 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else (if i.val < 1533 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1535 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 1536 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1543 then (if i.val < 1540 then (if i.val < 1538 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1539 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1541 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else (if i.val < 1542 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1546 then (if i.val < 1544 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 1545 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1548 then (if i.val < 1547 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1549 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))))))))) else (if i.val < 2325 then (if i.val < 1937 then (if i.val < 1743 then (if i.val < 1646 then (if i.val < 1598 then (if i.val < 1574 then (if i.val < 1562 then (if i.val < 1556 then (if i.val < 1553 then (if i.val < 1551 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1552 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1554 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 1555 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1559 then (if i.val < 1557 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1558 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1560 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 1561 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1568 then (if i.val < 1565 then (if i.val < 1563 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else (if i.val < 1564 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1566 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1567 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else [(⟨157, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1571 then (if i.val < 1569 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 1570 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1572 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 1573 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1586 then (if i.val < 1580 then (if i.val < 1577 then (if i.val < 1575 then [(⟨125, of_decide_eq_true rfl⟩, true), (⟨158, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 1576 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1578 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 1579 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1583 then (if i.val < 1581 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 1582 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1584 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 1585 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1592 then (if i.val < 1589 then (if i.val < 1587 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else (if i.val < 1588 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1590 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else (if i.val < 1591 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1595 then (if i.val < 1593 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 1594 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1596 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else (if i.val < 1597 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨161, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1622 then (if i.val < 1610 then (if i.val < 1604 then (if i.val < 1601 then (if i.val < 1599 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 1600 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨161, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1602 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else (if i.val < 1603 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨161, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1607 then (if i.val < 1605 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else (if i.val < 1606 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else [(⟨161, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1608 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 1609 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1616 then (if i.val < 1613 then (if i.val < 1611 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 1612 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1614 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else (if i.val < 1615 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1619 then (if i.val < 1617 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 1618 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨163, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1620 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else (if i.val < 1621 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)] else [(⟨163, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1634 then (if i.val < 1628 then (if i.val < 1625 then (if i.val < 1623 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 1624 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨163, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1626 then [(⟨164, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 1627 then [(⟨164, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨164, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1631 then (if i.val < 1629 then [(⟨164, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 1630 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨165, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1632 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else (if i.val < 1633 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨165, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1640 then (if i.val < 1637 then (if i.val < 1635 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1636 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1638 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 1639 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1643 then (if i.val < 1641 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 1642 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1644 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true), (⟨254, of_decide_eq_true rfl⟩, false)] else (if i.val < 1645 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true), (⟨254, of_decide_eq_true rfl⟩, false)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1694 then (if i.val < 1670 then (if i.val < 1658 then (if i.val < 1652 then (if i.val < 1649 then (if i.val < 1647 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 1648 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1650 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 1651 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨167, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1655 then (if i.val < 1653 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 1654 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨167, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1656 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 1657 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨167, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1664 then (if i.val < 1661 then (if i.val < 1659 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 1660 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨167, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1662 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 1663 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨167, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1667 then (if i.val < 1665 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 1666 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1668 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else (if i.val < 1669 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 1682 then (if i.val < 1676 then (if i.val < 1673 then (if i.val < 1671 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 1672 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1674 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 1675 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1679 then (if i.val < 1677 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else (if i.val < 1678 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1680 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else (if i.val < 1681 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1688 then (if i.val < 1685 then (if i.val < 1683 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else (if i.val < 1684 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else [(⟨171, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1686 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 1687 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨171, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1691 then (if i.val < 1689 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 1690 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨172, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1692 then [(⟨172, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, true)] else (if i.val < 1693 then [(⟨172, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨173, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1718 then (if i.val < 1706 then (if i.val < 1700 then (if i.val < 1697 then (if i.val < 1695 then [(⟨173, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 1696 then [(⟨174, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨174, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1698 then [(⟨174, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 1699 then [(⟨174, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨174, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1703 then (if i.val < 1701 then [(⟨174, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 1702 then [(⟨174, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨175, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1704 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else (if i.val < 1705 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨175, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1712 then (if i.val < 1709 then (if i.val < 1707 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else (if i.val < 1708 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨176, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1710 then [(⟨176, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 1711 then [(⟨177, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨177, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1715 then (if i.val < 1713 then [(⟨177, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 1714 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨178, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1716 then [(⟨178, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else (if i.val < 1717 then [(⟨178, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1730 then (if i.val < 1724 then (if i.val < 1721 then (if i.val < 1719 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1720 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1722 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 1723 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1727 then (if i.val < 1725 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 1726 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1728 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 1729 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1736 then (if i.val < 1733 then (if i.val < 1731 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 1732 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1734 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 1735 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1739 then (if i.val < 1737 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 1738 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1741 then (if i.val < 1740 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1742 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1840 then (if i.val < 1791 then (if i.val < 1767 then (if i.val < 1755 then (if i.val < 1749 then (if i.val < 1746 then (if i.val < 1744 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 1745 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1747 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 1748 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1752 then (if i.val < 1750 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1751 then [(⟨117, of_decide_eq_true rfl⟩, true), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1753 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1754 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1761 then (if i.val < 1758 then (if i.val < 1756 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 1757 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1759 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 1760 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1764 then (if i.val < 1762 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 1763 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1765 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 1766 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1779 then (if i.val < 1773 then (if i.val < 1770 then (if i.val < 1768 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 1769 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1771 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else (if i.val < 1772 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1776 then (if i.val < 1774 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 1775 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1777 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 1778 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1785 then (if i.val < 1782 then (if i.val < 1780 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 1781 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1783 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 1784 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1788 then (if i.val < 1786 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 1787 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1789 then [(⟨286, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)] else (if i.val < 1790 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨224, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1815 then (if i.val < 1803 then (if i.val < 1797 then (if i.val < 1794 then (if i.val < 1792 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 1793 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1795 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else (if i.val < 1796 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨186, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1800 then (if i.val < 1798 then [(⟨186, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 1799 then [(⟨186, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨186, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1801 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 1802 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1809 then (if i.val < 1806 then (if i.val < 1804 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else (if i.val < 1805 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1807 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else (if i.val < 1808 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1812 then (if i.val < 1810 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else (if i.val < 1811 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1813 then [(⟨2, of_decide_eq_true rfl⟩, true), (⟨67, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false)] else (if i.val < 1814 then [(⟨18, of_decide_eq_true rfl⟩, true), (⟨187, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1827 then (if i.val < 1821 then (if i.val < 1818 then (if i.val < 1816 then [(⟨25, of_decide_eq_true rfl⟩, true), (⟨248, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, false)] else (if i.val < 1817 then [(⟨25, of_decide_eq_true rfl⟩, true), (⟨249, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false)] else [(⟨25, of_decide_eq_true rfl⟩, true), (⟨249, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1819 then [(⟨31, of_decide_eq_true rfl⟩, true), (⟨271, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else (if i.val < 1820 then [(⟨33, of_decide_eq_true rfl⟩, true), (⟨136, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, true), (⟨285, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1824 then (if i.val < 1822 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨288, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 1823 then [(⟨78, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true), (⟨191, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1825 then [(⟨84, of_decide_eq_true rfl⟩, true), (⟨140, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else (if i.val < 1826 then [(⟨84, of_decide_eq_true rfl⟩, true), (⟨140, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else [(⟨84, of_decide_eq_true rfl⟩, true), (⟨271, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1833 then (if i.val < 1830 then (if i.val < 1828 then [(⟨84, of_decide_eq_true rfl⟩, true), (⟨293, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else (if i.val < 1829 then [(⟨116, of_decide_eq_true rfl⟩, true), (⟨128, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1831 then [(⟨117, of_decide_eq_true rfl⟩, true), (⟨290, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 1832 then [(⟨121, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1836 then (if i.val < 1834 then [(⟨125, of_decide_eq_true rfl⟩, true), (⟨234, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 1835 then [(⟨125, of_decide_eq_true rfl⟩, true), (⟨234, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨235, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1838 then (if i.val < 1837 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨192, of_decide_eq_true rfl⟩, true), (⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1839 then [(⟨232, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, true), (⟨293, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1888 then (if i.val < 1864 then (if i.val < 1852 then (if i.val < 1846 then (if i.val < 1843 then (if i.val < 1841 then [(⟨265, of_decide_eq_true rfl⟩, true), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 1842 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1844 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 1845 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1849 then (if i.val < 1847 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1848 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨189, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1850 then [(⟨189, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 1851 then [(⟨190, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨191, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1858 then (if i.val < 1855 then (if i.val < 1853 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else (if i.val < 1854 then [(⟨192, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨192, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1856 then [(⟨192, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else (if i.val < 1857 then [(⟨192, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨192, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1861 then (if i.val < 1859 then [(⟨192, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 1860 then [(⟨192, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨192, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1862 then [(⟨192, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else (if i.val < 1863 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨193, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1876 then (if i.val < 1870 then (if i.val < 1867 then (if i.val < 1865 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 1866 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨193, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1868 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else (if i.val < 1869 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨193, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1873 then (if i.val < 1871 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 1872 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false)] else [(⟨193, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1874 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 1875 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1882 then (if i.val < 1879 then (if i.val < 1877 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1878 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1880 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else (if i.val < 1881 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1885 then (if i.val < 1883 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else (if i.val < 1884 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1886 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 1887 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1912 then (if i.val < 1900 then (if i.val < 1894 then (if i.val < 1891 then (if i.val < 1889 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 1890 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1892 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 1893 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1897 then (if i.val < 1895 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else (if i.val < 1896 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1898 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else (if i.val < 1899 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1906 then (if i.val < 1903 then (if i.val < 1901 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 1902 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1904 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 1905 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1909 then (if i.val < 1907 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else (if i.val < 1908 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1910 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else (if i.val < 1911 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1924 then (if i.val < 1918 then (if i.val < 1915 then (if i.val < 1913 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else (if i.val < 1914 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1916 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 1917 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1921 then (if i.val < 1919 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 1920 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1922 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 1923 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1930 then (if i.val < 1927 then (if i.val < 1925 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1926 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1928 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1929 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1933 then (if i.val < 1931 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 1932 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1935 then (if i.val < 1934 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1936 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 2131 then (if i.val < 2034 then (if i.val < 1985 then (if i.val < 1961 then (if i.val < 1949 then (if i.val < 1943 then (if i.val < 1940 then (if i.val < 1938 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 1939 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1941 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else (if i.val < 1942 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1946 then (if i.val < 1944 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 1945 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1947 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1948 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1955 then (if i.val < 1952 then (if i.val < 1950 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 1951 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1953 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1954 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1958 then (if i.val < 1956 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else (if i.val < 1957 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1959 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else (if i.val < 1960 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1973 then (if i.val < 1967 then (if i.val < 1964 then (if i.val < 1962 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else (if i.val < 1963 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1965 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 1966 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1970 then (if i.val < 1968 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 1969 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1971 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else (if i.val < 1972 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1979 then (if i.val < 1976 then (if i.val < 1974 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 1975 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1977 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true), (⟨282, of_decide_eq_true rfl⟩, true)] else (if i.val < 1978 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1982 then (if i.val < 1980 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 1981 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1983 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 1984 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨202, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2009 then (if i.val < 1997 then (if i.val < 1991 then (if i.val < 1988 then (if i.val < 1986 then [(⟨202, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 1987 then [(⟨202, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else [(⟨202, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1989 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 1990 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1994 then (if i.val < 1992 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else (if i.val < 1993 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨204, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1995 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 1996 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨204, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2003 then (if i.val < 2000 then (if i.val < 1998 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else (if i.val < 1999 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨205, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2001 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 2002 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨205, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2006 then (if i.val < 2004 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 2005 then [(⟨206, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨206, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2007 then [(⟨206, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 2008 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2021 then (if i.val < 2015 then (if i.val < 2012 then (if i.val < 2010 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 2011 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2013 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 2014 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2018 then (if i.val < 2016 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else (if i.val < 2017 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2019 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 2020 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2027 then (if i.val < 2024 then (if i.val < 2022 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 2023 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2025 then [(⟨208, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 2026 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2030 then (if i.val < 2028 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 2029 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2032 then (if i.val < 2031 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2033 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 2082 then (if i.val < 2058 then (if i.val < 2046 then (if i.val < 2040 then (if i.val < 2037 then (if i.val < 2035 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else (if i.val < 2036 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2038 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 2039 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 2043 then (if i.val < 2041 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)] else (if i.val < 2042 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2044 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 2045 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2052 then (if i.val < 2049 then (if i.val < 2047 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 2048 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨211, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2050 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 2051 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨212, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2055 then (if i.val < 2053 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 2054 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨213, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2056 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else (if i.val < 2057 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨213, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2070 then (if i.val < 2064 then (if i.val < 2061 then (if i.val < 2059 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 2060 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨213, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2062 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 2063 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2067 then (if i.val < 2065 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else (if i.val < 2066 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2068 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 2069 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 2076 then (if i.val < 2073 then (if i.val < 2071 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 2072 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2074 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 2075 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2079 then (if i.val < 2077 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else (if i.val < 2078 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2080 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 2081 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2106 then (if i.val < 2094 then (if i.val < 2088 then (if i.val < 2085 then (if i.val < 2083 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 2084 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2086 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else (if i.val < 2087 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2091 then (if i.val < 2089 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 2090 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2092 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 2093 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2100 then (if i.val < 2097 then (if i.val < 2095 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 2096 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2098 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 2099 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2103 then (if i.val < 2101 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 2102 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2104 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 2105 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2118 then (if i.val < 2112 then (if i.val < 2109 then (if i.val < 2107 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 2108 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2110 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 2111 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2115 then (if i.val < 2113 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 2114 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2116 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 2117 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2124 then (if i.val < 2121 then (if i.val < 2119 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 2120 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2122 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 2123 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2127 then (if i.val < 2125 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else (if i.val < 2126 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2129 then (if i.val < 2128 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2130 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 2228 then (if i.val < 2179 then (if i.val < 2155 then (if i.val < 2143 then (if i.val < 2137 then (if i.val < 2134 then (if i.val < 2132 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else (if i.val < 2133 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨221, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2135 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else (if i.val < 2136 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨221, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2140 then (if i.val < 2138 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 2139 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2141 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 2142 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2149 then (if i.val < 2146 then (if i.val < 2144 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 2145 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2147 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 2148 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, false)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨121, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 2152 then (if i.val < 2150 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else (if i.val < 2151 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2153 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 2154 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2167 then (if i.val < 2161 then (if i.val < 2158 then (if i.val < 2156 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 2157 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2159 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 2160 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2164 then (if i.val < 2162 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 2163 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2165 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 2166 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2173 then (if i.val < 2170 then (if i.val < 2168 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 2169 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2171 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else (if i.val < 2172 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2176 then (if i.val < 2174 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 2175 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2177 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 2178 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2203 then (if i.val < 2191 then (if i.val < 2185 then (if i.val < 2182 then (if i.val < 2180 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 2181 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2183 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else (if i.val < 2184 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2188 then (if i.val < 2186 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 2187 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2189 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 2190 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2197 then (if i.val < 2194 then (if i.val < 2192 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] else (if i.val < 2193 then [(⟨226, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨226, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, false)])) else (if i.val < 2195 then [(⟨226, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else (if i.val < 2196 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨227, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2200 then (if i.val < 2198 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 2199 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨227, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2201 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else (if i.val < 2202 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨227, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2215 then (if i.val < 2209 then (if i.val < 2206 then (if i.val < 2204 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 2205 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨227, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)])) else (if i.val < 2207 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else (if i.val < 2208 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨227, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2212 then (if i.val < 2210 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 2211 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨227, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2213 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else (if i.val < 2214 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨227, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2221 then (if i.val < 2218 then (if i.val < 2216 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else (if i.val < 2217 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨227, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2219 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else (if i.val < 2220 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨227, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2224 then (if i.val < 2222 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 2223 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2226 then (if i.val < 2225 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2227 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 2276 then (if i.val < 2252 then (if i.val < 2240 then (if i.val < 2234 then (if i.val < 2231 then (if i.val < 2229 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 2230 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2232 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 2233 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2237 then (if i.val < 2235 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 2236 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2238 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 2239 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2246 then (if i.val < 2243 then (if i.val < 2241 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 2242 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2244 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false)] else (if i.val < 2245 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 2249 then (if i.val < 2247 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 2248 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false)])) else (if i.val < 2250 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 2251 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2264 then (if i.val < 2258 then (if i.val < 2255 then (if i.val < 2253 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else (if i.val < 2254 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2256 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 2257 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2261 then (if i.val < 2259 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 2260 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2262 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 2263 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2270 then (if i.val < 2267 then (if i.val < 2265 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else (if i.val < 2266 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨125, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2268 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 2269 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2273 then (if i.val < 2271 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else (if i.val < 2272 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2274 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else (if i.val < 2275 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2300 then (if i.val < 2288 then (if i.val < 2282 then (if i.val < 2279 then (if i.val < 2277 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 2278 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2280 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 2281 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2285 then (if i.val < 2283 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 2284 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2286 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 2287 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2294 then (if i.val < 2291 then (if i.val < 2289 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else (if i.val < 2290 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2292 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 2293 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2297 then (if i.val < 2295 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 2296 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2298 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else (if i.val < 2299 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2312 then (if i.val < 2306 then (if i.val < 2303 then (if i.val < 2301 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 2302 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2304 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 2305 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2309 then (if i.val < 2307 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 2308 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2310 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false)] else (if i.val < 2311 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2318 then (if i.val < 2315 then (if i.val < 2313 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 2314 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false)])) else (if i.val < 2316 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false)] else (if i.val < 2317 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 2321 then (if i.val < 2319 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 2320 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2323 then (if i.val < 2322 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2324 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨239, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])))))))))) else (if i.val < 2712 then (if i.val < 2518 then (if i.val < 2421 then (if i.val < 2373 then (if i.val < 2349 then (if i.val < 2337 then (if i.val < 2331 then (if i.val < 2328 then (if i.val < 2326 then [(⟨239, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else (if i.val < 2327 then [(⟨240, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨240, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2329 then [(⟨240, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 2330 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2334 then (if i.val < 2332 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 2333 then [(⟨125, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2335 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else (if i.val < 2336 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2343 then (if i.val < 2340 then (if i.val < 2338 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else (if i.val < 2339 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2341 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 2342 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2346 then (if i.val < 2344 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)] else (if i.val < 2345 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2347 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else (if i.val < 2348 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2361 then (if i.val < 2355 then (if i.val < 2352 then (if i.val < 2350 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 2351 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2353 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 2354 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2358 then (if i.val < 2356 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 2357 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)])) else (if i.val < 2359 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 2360 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2367 then (if i.val < 2364 then (if i.val < 2362 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 2363 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨247, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2365 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 2366 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨248, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2370 then (if i.val < 2368 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 2369 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨249, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2371 then [(⟨249, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 2372 then [(⟨249, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨249, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2397 then (if i.val < 2385 then (if i.val < 2379 then (if i.val < 2376 then (if i.val < 2374 then [(⟨250, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 2375 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2377 then [(⟨252, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else (if i.val < 2378 then [(⟨252, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2382 then (if i.val < 2380 then [(⟨253, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 2381 then [(⟨253, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)] else [(⟨253, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2383 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 2384 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2391 then (if i.val < 2388 then (if i.val < 2386 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 2387 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true), (⟨174, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2389 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 2390 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, false)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true), (⟨230, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2394 then (if i.val < 2392 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 2393 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2395 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 2396 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨256, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2409 then (if i.val < 2403 then (if i.val < 2400 then (if i.val < 2398 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 2399 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2401 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 2402 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2406 then (if i.val < 2404 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else (if i.val < 2405 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2407 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false)] else (if i.val < 2408 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2415 then (if i.val < 2412 then (if i.val < 2410 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)] else (if i.val < 2411 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2413 then [(⟨258, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 2414 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2418 then (if i.val < 2416 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 2417 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2419 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else (if i.val < 2420 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 2469 then (if i.val < 2445 then (if i.val < 2433 then (if i.val < 2427 then (if i.val < 2424 then (if i.val < 2422 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 2423 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2425 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 2426 then [(⟨264, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2430 then (if i.val < 2428 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 2429 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2431 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 2432 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2439 then (if i.val < 2436 then (if i.val < 2434 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 2435 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2437 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 2438 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2442 then (if i.val < 2440 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 2441 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2443 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 2444 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2457 then (if i.val < 2451 then (if i.val < 2448 then (if i.val < 2446 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else (if i.val < 2447 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2449 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else (if i.val < 2450 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2454 then (if i.val < 2452 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else (if i.val < 2453 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2455 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else (if i.val < 2456 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2463 then (if i.val < 2460 then (if i.val < 2458 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 2459 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2461 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else (if i.val < 2462 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2466 then (if i.val < 2464 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 2465 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2467 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 2468 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2493 then (if i.val < 2481 then (if i.val < 2475 then (if i.val < 2472 then (if i.val < 2470 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else (if i.val < 2471 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2473 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 2474 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2478 then (if i.val < 2476 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 2477 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2479 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 2480 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2487 then (if i.val < 2484 then (if i.val < 2482 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 2483 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2485 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 2486 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2490 then (if i.val < 2488 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 2489 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2491 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else (if i.val < 2492 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2505 then (if i.val < 2499 then (if i.val < 2496 then (if i.val < 2494 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else (if i.val < 2495 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2497 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 2498 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2502 then (if i.val < 2500 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 2501 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2503 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 2504 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2511 then (if i.val < 2508 then (if i.val < 2506 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 2507 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2509 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 2510 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2514 then (if i.val < 2512 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else (if i.val < 2513 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2516 then (if i.val < 2515 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2517 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 2615 then (if i.val < 2566 then (if i.val < 2542 then (if i.val < 2530 then (if i.val < 2524 then (if i.val < 2521 then (if i.val < 2519 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 2520 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2522 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else (if i.val < 2523 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2527 then (if i.val < 2525 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else (if i.val < 2526 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2528 then [(⟨271, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 2529 then [(⟨271, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨271, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2536 then (if i.val < 2533 then (if i.val < 2531 then [(⟨271, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 2532 then [(⟨271, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨273, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2534 then [(⟨273, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 2535 then [(⟨273, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨273, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 2539 then (if i.val < 2537 then [(⟨273, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 2538 then [(⟨273, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2540 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 2541 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2554 then (if i.val < 2548 then (if i.val < 2545 then (if i.val < 2543 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 2544 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2546 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else (if i.val < 2547 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2551 then (if i.val < 2549 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 2550 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2552 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 2553 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2560 then (if i.val < 2557 then (if i.val < 2555 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else (if i.val < 2556 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)])) else (if i.val < 2558 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else (if i.val < 2559 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2563 then (if i.val < 2561 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else (if i.val < 2562 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2564 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else (if i.val < 2565 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2590 then (if i.val < 2578 then (if i.val < 2572 then (if i.val < 2569 then (if i.val < 2567 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 2568 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2570 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else (if i.val < 2571 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2575 then (if i.val < 2573 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 2574 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2576 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 2577 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2584 then (if i.val < 2581 then (if i.val < 2579 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 2580 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2582 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 2583 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2587 then (if i.val < 2585 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else (if i.val < 2586 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2588 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else (if i.val < 2589 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2602 then (if i.val < 2596 then (if i.val < 2593 then (if i.val < 2591 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 2592 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2594 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 2595 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2599 then (if i.val < 2597 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 2598 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2600 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 2601 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 2608 then (if i.val < 2605 then (if i.val < 2603 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else (if i.val < 2604 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨281, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2606 then [(⟨281, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 2607 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2611 then (if i.val < 2609 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 2610 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2613 then (if i.val < 2612 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2614 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 2663 then (if i.val < 2639 then (if i.val < 2627 then (if i.val < 2621 then (if i.val < 2618 then (if i.val < 2616 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else (if i.val < 2617 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2619 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 2620 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2624 then (if i.val < 2622 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 2623 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2625 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨122, of_decide_eq_true rfl⟩, true)] else (if i.val < 2626 then [(⟨283, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨283, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2633 then (if i.val < 2630 then (if i.val < 2628 then [(⟨284, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 2629 then [(⟨284, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨284, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2631 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨122, of_decide_eq_true rfl⟩, true)] else (if i.val < 2632 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2636 then (if i.val < 2634 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else (if i.val < 2635 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2637 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else (if i.val < 2638 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨286, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2651 then (if i.val < 2645 then (if i.val < 2642 then (if i.val < 2640 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 2641 then [(⟨287, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2643 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 2644 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2648 then (if i.val < 2646 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 2647 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨19, of_decide_eq_true rfl⟩, false)])) else (if i.val < 2649 then [(⟨289, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 2650 then [(⟨290, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨291, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2657 then (if i.val < 2654 then (if i.val < 2652 then [(⟨291, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 2653 then [(⟨291, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨291, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2655 then [(⟨291, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 2656 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨292, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2660 then (if i.val < 2658 then [(⟨292, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 2659 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2661 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else (if i.val < 2662 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2687 then (if i.val < 2675 then (if i.val < 2669 then (if i.val < 2666 then (if i.val < 2664 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 2665 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2667 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 2668 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2672 then (if i.val < 2670 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 2671 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2673 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else (if i.val < 2674 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2681 then (if i.val < 2678 then (if i.val < 2676 then [(⟨294, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 2677 then [(⟨295, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2679 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 2680 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2684 then (if i.val < 2682 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else (if i.val < 2683 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2685 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else (if i.val < 2686 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2699 then (if i.val < 2693 then (if i.val < 2690 then (if i.val < 2688 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 2689 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2691 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 2692 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2696 then (if i.val < 2694 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else (if i.val < 2695 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨298, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2697 then [(⟨298, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 2698 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2705 then (if i.val < 2702 then (if i.val < 2700 then [(⟨300, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 2701 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨301, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2703 then [(⟨301, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 2704 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨301, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2708 then (if i.val < 2706 then [(⟨301, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else (if i.val < 2707 then [(⟨302, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2710 then (if i.val < 2709 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2711 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 2906 then (if i.val < 2809 then (if i.val < 2760 then (if i.val < 2736 then (if i.val < 2724 then (if i.val < 2718 then (if i.val < 2715 then (if i.val < 2713 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 2714 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2716 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else (if i.val < 2717 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2721 then (if i.val < 2719 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 2720 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2722 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 2723 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2730 then (if i.val < 2727 then (if i.val < 2725 then [(⟨304, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 2726 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2728 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 2729 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2733 then (if i.val < 2731 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 2732 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2734 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 2735 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2748 then (if i.val < 2742 then (if i.val < 2739 then (if i.val < 2737 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 2738 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2740 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else (if i.val < 2741 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 2745 then (if i.val < 2743 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false)] else (if i.val < 2744 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2746 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 2747 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2754 then (if i.val < 2751 then (if i.val < 2749 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 2750 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)])) else (if i.val < 2752 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)] else (if i.val < 2753 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2757 then (if i.val < 2755 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)] else (if i.val < 2756 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2758 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else (if i.val < 2759 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 2784 then (if i.val < 2772 then (if i.val < 2766 then (if i.val < 2763 then (if i.val < 2761 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 2762 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2764 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 2765 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2769 then (if i.val < 2767 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 2768 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2770 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 2771 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2778 then (if i.val < 2775 then (if i.val < 2773 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 2774 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2776 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 2777 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2781 then (if i.val < 2779 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 2780 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2782 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else (if i.val < 2783 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2796 then (if i.val < 2790 then (if i.val < 2787 then (if i.val < 2785 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else (if i.val < 2786 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2788 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 2789 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2793 then (if i.val < 2791 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 2792 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2794 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)] else (if i.val < 2795 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2802 then (if i.val < 2799 then (if i.val < 2797 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 2798 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2800 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 2801 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2805 then (if i.val < 2803 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else (if i.val < 2804 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2807 then (if i.val < 2806 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false)]) else (if i.val < 2808 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 2857 then (if i.val < 2833 then (if i.val < 2821 then (if i.val < 2815 then (if i.val < 2812 then (if i.val < 2810 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 2811 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2813 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 2814 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2818 then (if i.val < 2816 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 2817 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2819 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 2820 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2827 then (if i.val < 2824 then (if i.val < 2822 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 2823 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2825 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 2826 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2830 then (if i.val < 2828 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else (if i.val < 2829 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2831 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 2832 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2845 then (if i.val < 2839 then (if i.val < 2836 then (if i.val < 2834 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 2835 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)])) else (if i.val < 2837 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else (if i.val < 2838 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2842 then (if i.val < 2840 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 2841 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2843 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else (if i.val < 2844 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2851 then (if i.val < 2848 then (if i.val < 2846 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 2847 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2849 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 2850 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2854 then (if i.val < 2852 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else (if i.val < 2853 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2855 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else (if i.val < 2856 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2881 then (if i.val < 2869 then (if i.val < 2863 then (if i.val < 2860 then (if i.val < 2858 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 2859 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2861 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 2862 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2866 then (if i.val < 2864 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 2865 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2867 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 2868 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2875 then (if i.val < 2872 then (if i.val < 2870 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else (if i.val < 2871 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2873 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else (if i.val < 2874 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2878 then (if i.val < 2876 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 2877 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2879 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 2880 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2893 then (if i.val < 2887 then (if i.val < 2884 then (if i.val < 2882 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else (if i.val < 2883 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2885 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 2886 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2890 then (if i.val < 2888 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 2889 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2891 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 2892 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2899 then (if i.val < 2896 then (if i.val < 2894 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)] else (if i.val < 2895 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2897 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else (if i.val < 2898 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2902 then (if i.val < 2900 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 2901 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2904 then (if i.val < 2903 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2905 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 3003 then (if i.val < 2954 then (if i.val < 2930 then (if i.val < 2918 then (if i.val < 2912 then (if i.val < 2909 then (if i.val < 2907 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 2908 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2910 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else (if i.val < 2911 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2915 then (if i.val < 2913 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else (if i.val < 2914 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2916 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else (if i.val < 2917 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2924 then (if i.val < 2921 then (if i.val < 2919 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 2920 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2922 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else (if i.val < 2923 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2927 then (if i.val < 2925 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 2926 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2928 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 2929 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2942 then (if i.val < 2936 then (if i.val < 2933 then (if i.val < 2931 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else (if i.val < 2932 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2934 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else (if i.val < 2935 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2939 then (if i.val < 2937 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 2938 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2940 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else (if i.val < 2941 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2948 then (if i.val < 2945 then (if i.val < 2943 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 2944 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2946 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else (if i.val < 2947 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2951 then (if i.val < 2949 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else (if i.val < 2950 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2952 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)] else (if i.val < 2953 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2978 then (if i.val < 2966 then (if i.val < 2960 then (if i.val < 2957 then (if i.val < 2955 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else (if i.val < 2956 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2958 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else (if i.val < 2959 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2963 then (if i.val < 2961 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 2962 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2964 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else (if i.val < 2965 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2972 then (if i.val < 2969 then (if i.val < 2967 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else (if i.val < 2968 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2970 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 2971 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2975 then (if i.val < 2973 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 2974 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2976 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else (if i.val < 2977 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2990 then (if i.val < 2984 then (if i.val < 2981 then (if i.val < 2979 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else (if i.val < 2980 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2982 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 2983 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2987 then (if i.val < 2985 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else (if i.val < 2986 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2988 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else (if i.val < 2989 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2996 then (if i.val < 2993 then (if i.val < 2991 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else (if i.val < 2992 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2994 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)] else (if i.val < 2995 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2999 then (if i.val < 2997 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else (if i.val < 2998 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3001 then (if i.val < 3000 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)]) else (if i.val < 3002 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 3051 then (if i.val < 3027 then (if i.val < 3015 then (if i.val < 3009 then (if i.val < 3006 then (if i.val < 3004 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 3005 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3007 then [(⟨225, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3008 then [(⟨232, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 3012 then (if i.val < 3010 then [(⟨181, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3011 then [(⟨270, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3013 then [(⟨237, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3014 then [(⟨71, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 3021 then (if i.val < 3018 then (if i.val < 3016 then [(⟨297, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3017 then [(⟨268, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3019 then [(⟨289, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3020 then [(⟨219, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 3024 then (if i.val < 3022 then [(⟨187, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3023 then [(⟨47, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3025 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3026 then [(⟨201, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 3039 then (if i.val < 3033 then (if i.val < 3030 then (if i.val < 3028 then [(⟨170, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3029 then [(⟨277, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3031 then [(⟨303, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3032 then [(⟨151, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 3036 then (if i.val < 3034 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3035 then [(⟨111, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3037 then [(⟨206, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3038 then [(⟨172, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨239, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 3045 then (if i.val < 3042 then (if i.val < 3040 then [(⟨199, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3041 then [(⟨74, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3043 then [(⟨282, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3044 then [(⟨257, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 3048 then (if i.val < 3046 then [(⟨95, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3047 then [(⟨222, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3049 then [(⟨224, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3050 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 3075 then (if i.val < 3063 then (if i.val < 3057 then (if i.val < 3054 then (if i.val < 3052 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 3053 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3055 then [(⟨225, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 3056 then [(⟨232, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 3060 then (if i.val < 3058 then [(⟨181, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 3059 then [(⟨270, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3061 then [(⟨237, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 3062 then [(⟨71, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 3069 then (if i.val < 3066 then (if i.val < 3064 then [(⟨297, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 3065 then [(⟨268, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3067 then [(⟨289, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 3068 then [(⟨219, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 3072 then (if i.val < 3070 then [(⟨187, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 3071 then [(⟨47, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3073 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 3074 then [(⟨201, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 3087 then (if i.val < 3081 then (if i.val < 3078 then (if i.val < 3076 then [(⟨170, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 3077 then [(⟨277, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3079 then [(⟨303, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 3080 then [(⟨151, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 3084 then (if i.val < 3082 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 3083 then [(⟨111, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3085 then [(⟨206, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 3086 then [(⟨172, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨239, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 3093 then (if i.val < 3090 then (if i.val < 3088 then [(⟨199, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 3089 then [(⟨74, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3091 then [(⟨282, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 3092 then [(⟨257, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 3096 then (if i.val < 3094 then [(⟨95, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 3095 then [(⟨222, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 3098 then (if i.val < 3097 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 3099 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨306, of_decide_eq_true rfl⟩, true)]))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 3103) : List (Literal 307) := if h : i.val < 3100 then commonClauses ⟨i.val, h⟩ else (if i.val < 3101 then [(⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 3102 then [(⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true)]))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 307 501 3103 := (.reject ⟨3100, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 151115727451828646838272 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 307 501 3103 := (.reject ⟨805, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 151115727451828646838272 91343852333181432387730302044767688728495783936 cert4 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 307 501 3103 := (.reject ⟨806, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 91343852333181432387730453160495140557142622208 1496577676626844588240573268701473812127674924007424 cert6 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 307 501 3103 := (.reject ⟨807, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 1496669020479177769672960999154634307268232066629632 803469022129495137770981046170581301261101496891396417650688 cert8 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 307 501 3103 := (.reject ⟨808, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 803469023626164158250158815843542300415735804159628484280320 12855504354071922204335696738729300820177623950262342682411008 cert10 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 307 501 3103 := (.reject ⟨809, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 13658973377698086362585855554572843120593359754421971166691328 13803492693581127574869511724554050904902217944340773110325048447598592 cert12 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 307 501 3103 := (.reject ⟨810, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 13803492707240100952567598087139906459475061064934132864747019614289920 14821387422376473014217086081112052205218558037201992197050570753012880593911808 cert14 = true := by
  decide +kernel
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 307 501 3103 := (.reject ⟨811, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 14821387436179965721457187033679650292358464496677053261984703617759900208201728 1897137590064188545819787018382342682267975428761855001222473056387900515834396672 cert17 = true := by
  decide +kernel
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 307 501 3103 := (.reject ⟨1222, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 1911958977500368511541244205416022332560333893258532054484457760003408616228913152 22835963083295358096932575511194173981937631232 cert19 = true := by
  decide +kernel
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 307 501 3103 := (.reject ⟨1540, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 1911958977500368511541244205416022355396296976553890151417033271195330798352859136 730750818665451459101842416358143761627779956736 cert21 = true := by
  decide +kernel
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 307 501 3103 := (.reject ⟨1554, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 1911958977500368511541244205416023086147115642005349253259449629336840626319130624 12554203470773361527671578846415332832204713140727882711040 cert23 = true := by
  decide +kernel
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 307 501 3103 := (.reject ⟨1581, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 1911958977500368511541256759619493859508643313584195668592281834047729554388156416 948568795032094272909893509191171341133987714380927500611236528195076157824040960 cert25 = true := by
  decide +kernel
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 307 501 3103 := (.reject ⟨471, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 2860527772532462784451150268810665200642631027965123169203518362240553912398512128 6427752177035961102167848369364650410088811977382971154890752 cert27 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 307 501 3103 := (.reject ⟨1682, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 2860527772532462784457578020987701161744798876334487819613607174215685083739717632 50216813883093446110686315385661331328818845807512089788416 cert29 = true := by
  decide +kernel
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 307 501 3103 := (.reject ⟨1862, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944935993059240796015820800 2814749767106560 cert31 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 307 501 3103 := (.reject ⟨1947, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944935993059803745969242112 18889468183278394540032 cert33 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 307 501 3103 := (.reject ⟨754, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944954882525735224550096896 9444735217539104112640 cert35 = true := by
  decide +kernel
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 307 501 3103 := (.reject ⟨1948, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944964327258700963840524288 1532495540865888858358347027227680436076327189178482688 cert38 = true := by
  decide +kernel
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 307 501 3103 := (.reject ⟨1720, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 2860527772532462784457628239334079796056798421008220508095273510877440086024126464 766247770432944429179173513652525844266957628086681600 cert40 = true := by
  decide +kernel
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 307 501 3103 := (.reject ⟨1721, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 2860527772532462784457628240100327566489742850187394021670428102686809647115927552 7410693711188236507108543040556026102609279018600996175896537834094507291836416 cert42 = true := by
  decide +kernel
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 307 501 3103 := (.reject ⟨1949, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 2867938466243651020964736783140883592592352129205995017768953388063316087412883456 401734511064747568885490523085290728001803206033765203705856 cert44 = true := by
  decide +kernel
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 307 501 3103 := (.reject ⟨1950, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161237619729080308419583938811761785621708800 1361129467683831225105956017794067726336 cert46 = true := by
  decide +kernel
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 307 501 3103 := (.reject ⟨1261, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310191512694554624 77371252457728804483235840 cert48 = true := by
  decide +kernel
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 307 501 3103 := (.reject ⟨455, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310332250182909952 77371252457588341872787456 cert50 = true := by
  decide +kernel
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 307 501 3103 := (.reject ⟨456, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310332525060816896 196159429230833773869868419475316946755656195706495959040 cert52 = true := by
  decide +kernel
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 307 501 3103 := (.reject ⟨468, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 2867938466243651020965138713811377570995012850726967467413013295508940164561895424 77371252457658435739058176 cert54 = true := by
  decide +kernel
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 307 501 3103 := (.reject ⟨470, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 2867938466243651020965138713811377570995012850726967467413013295509010533306073088 98079714615416886934934209737697159004056891886745419776 cert56 = true := by
  decide +kernel
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 307 501 3103 := (.reject ⟨1262, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899785661177205032801047108314353056612352 170141183460546602984144891782878986240 cert58 = true := by
  decide +kernel
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 307 501 3103 := (.reject ⟨1229, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795618068940718080 77371252457589166506508288 cert60 = true := by
  decide +kernel
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 307 501 3103 := (.reject ⟨345, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795619168452345856 77371252457588616750694400 cert62 = true := by
  decide +kernel
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 307 501 3103 := (.reject ⟨1801, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795619718208159744 411376139330301510538742295639337626323055218865983032832032768 cert64 = true := by
  decide +kernel
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 307 501 3103 := (.reject ⟨1805, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 2867938466243651021376514951221393696950642251441698291747716745204014684045312000 1298074292004959364720691077185536 cert66 = true := by
  decide +kernel
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 307 501 3103 := (.reject ⟨1113, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 2867938466243651021376514951221393696950642251442996365962350452111147308127617024 115792089237316195423570985008687907853269984665640641410710041595980124520448 cert68 = true := by
  decide +kernel
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 307 501 3103 := (.reject ⟨1114, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 2868054258332888337571938522206402384858495521427662006526389909695155221257256960 29642774844752946028434172162224104410437116074403984471472393963613828182704128 cert70 = true := by
  decide +kernel
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 307 501 3103 := (.reject ⟨1117, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 2897697033177641283600372694368626489268932637502065990920491051201180982445080576 649037184688105911154379036033024 cert72 = true := by
  decide +kernel
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 307 501 3103 := (.reject ⟨1806, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 2897697033177641283600372694368626489268932637502715028027807904654747294486233088 110427941548649020598956093796432407239217743632097437340188454575669248 cert74 = true := by
  decide +kernel
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 307 501 3103 := (.reject ⟨1953, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 2897697033288069225149021714967582583065365044741932771582534089537347682067021824 79789104096817325344292864 cert76 = true := by
  decide +kernel
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 307 501 3103 := (.reject ⟨845, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 2897697033288069225149021714967582583065365044741932771584951941176576940416434176 77371252457869541971591168 cert78 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 307 501 3103 := (.reject ⟨461, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 2897697033288069225149021714967582583065365044741932771584951941176858415393144832 842498333348457493583344221469363458551238134456850478101482700800 cert80 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 307 501 3103 := (.reject ⟨473, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 2897697033288070067647355063425076166409586514105391322745715145569748449880965120 421249166674228746791672110734681729275657752854654033084238790656 cert82 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 307 501 3103 := (.reject ⟨476, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 2897697033288070488896521737653822958081697248787120598326096747766193467124875264 3885337784451458141838923813647037813284813678104279042503702190730266158477411876864 cert84 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 307 501 3103 := (.reject ⟨1980, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 3888235481484746212327820335384691636242895375353066163101950916225574763877541871616 77409031389451024156590080 cert86 = true := by
  decide +kernel
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 307 501 3103 := (.reject ⟨1981, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 3888235481484746212327820335384691636242895375353066163101950954004506626834703581184 20769187511510562971710052311760896 cert88 = true := by
  decide +kernel
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 307 501 3103 := (.reject ⟨1131, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 3888235481484746212327820335384691636242895375353086932289385093315020748820020461568 6582018229284824168619876730229402020008314714991907520389316608 cert90 = true := by
  decide +kernel
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 307 501 3103 := (.reject ⟨1137, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 3888235481484746212334402353613976460411515252083316334309316036777555068273414897664 10384593794440907714649059653320960 cert93 = true := by
  decide +kernel
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 307 501 3103 := (.reject ⟨2095, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 3888235481484746212334402353613976460411515252083326718903033106432812129266073337856 13164036458569648337239753460458804039939258177526226973783752960 cert95 = true := by
  decide +kernel
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 307 501 3103 := (.reject ⟨2058, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 3888235481484746212347566390072546108748755005543785522942894993357880768172862210048 3291009114642412084309938365114701010042842983724747793692098816 cert97 = true := by
  decide +kernel
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 307 501 3103 := (.reject ⟨2049, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 3888235481484746212350857399187188520833064943908900223952860465089147927899559428096 8148143905337944345073782753637512644205873574663745002544561797494896451510934891728470272 cert99 = true := by
  decide +kernel
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 307 501 3103 := (.reject ⟨2096, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 8148147793573425829819995104494911831394394407728688911444785750277990288201274724293017600 1725436586697640946858688965569256363112777320413849096378698050830592 cert101 = true := by
  decide +kernel
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 307 501 3103 := (.reject ⟨2256, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 8148147793573425829821720541081609472341253096694258167807898527521032884840065355348967424 77371842753398425700532480 cert103 = true := by
  decide +kernel
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 307 501 3103 := (.reject ⟨2257, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 8148147793573425829821720541081609472341253096694258167807898527521033475135875714054619136 44601490397061246360442689002884790006841600 cert105 = true := by
  decide +kernel
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 307 501 3103 := (.reject ⟨1443, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 8148147793573425829821720541081609472341253096738859658204959773804104911681172437066579968 11150372599265311648139111593912247747870976 cert107 = true := by
  decide +kernel
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 307 501 3103 := (.reject ⟨2258, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 8148147793573425829821720541081609472341253096750010030804225085374872770817496617819570176 822752278660603021077484591278675252568739185274377998669185280 cert109 = true := by
  decide +kernel
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 307 501 3103 := (.reject ⟨2420, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 8148147793573425829821720541904361751001856117827494622082900337866240703634286549493874688 2596148506638666271853315159490816 cert111 = true := by
  decide +kernel
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 307 501 3103 := (.reject ⟨1121, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 8148147793573425829821720541904361751001856117827494622085496486295508117448551797658484736 994646472819573284310764496293641680200912301594695434880928031157571451613133745946880 cert113 = true := by
  decide +kernel
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 307 501 3103 := (.reject ⟨2421, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 8149142440046245403106031306400655392682057030129089317520377414249294436442576864409550848 5192296935906080086118563324100864 cert115 = true := by
  decide +kernel
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 307 501 3103 := (.reject ⟨1125, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 8149142440046245403106031306400655392682057030129089317525569711107829264071107360738770944 463168356949264781694283940034751631413079938662562333529082793619719513440512 cert117 = true := by
  decide +kernel
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 307 501 3103 := (.reject ⟨1446, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 8149142440046708571462980571182349676622091781760502397464232273363987094407139013257330688 77371252457588204433834240 cert119 = true := by
  decide +kernel
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 307 501 3103 := (.reject ⟨2412, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 8149142440046708571462980571182349676622091781760502397464232273363987094407139150696284160 178405961588244985209656998638774959042724096 cert121 = true := by
  decide +kernel
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 307 501 3103 := (.reject ⟨1452, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 8149142440046708571462980571182349676622091781938908359052477258496272840588326042744127488 248661618204893321077691124073410420050228075398673858720232065817832206094333682647296 cert123 = true := by
  decide +kernel
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 307 501 3103 := (.reject ⟨1455, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 8149391101664913464784058262306423087042142010014307032911197490484719420336832309431894016 7957171782556586274486115970349133441607298412757563479047423707661804409788601003409664 cert125 = true := by
  decide +kernel
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 307 501 3103 := (.reject ⟨1447, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 8157348273447470051058544378276772220483749308427064596390244914115009972289032843440422912 77371252457588101354619136 cert127 = true := by
  decide +kernel
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 307 501 3103 := (.reject ⟨323, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 8157348273447470051058544378276772220483749308427064596390244914115009972289032877800161280 89202980794122492643514125548181513018802432 cert129 = true := by
  decide +kernel
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 307 501 3103 := (.reject ⟨2482, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 8157348273447470051058544378276772220483749308516267577184367406681152845379626323824082944 77673483912491724288557312 cert131 = true := by
  decide +kernel
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 307 501 3103 := (.reject ⟨833, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 8157348273447470051058544378276772220483749308516267577184367406681455076834529981117759488 474284397516047136454946754595585670566993857190463750382989516554000246000058624 cert133 = true := by
  decide +kernel
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 307 501 3103 := (.reject ⟨2050, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 8157348273921754448574591514731718975079334979083261434374831156987073340930942160122937344 113078212145816597093331040047546785012958969400116984572240384949722546432 cert135 = true := by
  decide +kernel
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 307 501 3103 := (.reject ⟨2484, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 8157348273921754561652803660548316068410375026630046447333800557026686660713739042850603008 237142198758023568227473377297792835283496928595231875230180384505794156497469696 cert137 = true := by
  decide +kernel
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 307 501 3103 := (.reject ⟨2497, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 8157348274158896760410827228775789445708167861913543375929032432179495792761945132353191936 107839786668602559178668060348078522694548655061414747512481435877632 cert139 = true := by
  decide +kernel
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 307 501 3103 := (.reject ⟨2506, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068562458048267346529973891454451726980757185955051869546794188800 5575186299632655862755182025750157371375872 cert141 = true := by
  decide +kernel
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 307 501 3103 := (.reject ⟨1430, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068562458048267346529979466640751359636542569884620031637170683904 22300745198530623218906970730236428500861184 cert143 = true := by
  decide +kernel
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 307 501 3103 := (.reject ⟨1432, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068562458048267346530001767385949890259684105602892679998676664320 356811923176489970341942744819961851090567424 cert145 = true := by
  decide +kernel
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 307 501 3103 := (.reject ⟨2509, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068562458048267346530358579309126380229948677095255053782772350976 23384026197294446691259034694712985902561915568384 cert147 = true := by
  decide +kernel
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 307 501 3103 := (.reject ⟨3101, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068562458048267369914384776603573071488906000555783368277693038592 77371252458713966901723392 cert149 = true := by
  decide +kernel
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 307 501 3103 := (.reject ⟨494, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068562458048267369914384776603573071488906000555784494177599881216 77371252457588066994913536 cert151 = true := by
  decide +kernel
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 307 501 3103 := (.reject ⟨141, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068562458048267369914384776603573071488906000555784494177599913984 3213876088517980551083924184682325282415658445153652665483520 cert153 = true := by
  decide +kernel
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 307 501 3103 := (.reject ⟨147, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068565671924355887894935860527757753814111044961772059763270516736 2553251331028348616793129216 cert155 = true := by
  decide +kernel
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 307 501 3103 := (.reject ⟨1971, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068565671924355887894935860527757753816586925040342820313068765184 441711766194596082395824375185729628956870974296275991987989617318035712 cert157 = true := by
  decide +kernel
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 307 501 3103 := (.reject ⟨3102, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 8157348274158896760852646834760268006751712270121590156714624790805829779873221863391920128 77371252457596863087902976 cert159 = true := by
  decide +kernel
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 307 501 3103 := (.reject ⟨358, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 8157348274158896760852646834760268006751712270121590156714624790805829779873230659484942336 210624583337114373395836055367340864637867562053555810575616835840 cert161 = true := by
  decide +kernel
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 307 501 3103 := (.reject ⟨362, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 8157348274158896760852647045384851343866085665957645524055489428596020580971453168106897408 77373613640829501817487616 cert163 = true := by
  decide +kernel
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 307 501 3103 := (.reject ⟨363, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 8157348274158896760852647045384851343866085665957645524055489428596022942154694602929504256 696898287454082050544243653608328291942656 cert165 = true := by
  decide +kernel
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 307 501 3103 := (.reject ⟨364, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 8157348274158896760852647045384851343866085665958342422342943510569195933350714864226566144 5986310706507378352962293152177147706098766690910464 cert167 = true := by
  decide +kernel
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 307 501 3103 := (.reject ⟨365, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 8157348274158896760852647045384851343872071976664849800695905803644001828599225563922595840 784637716923335095479473677901035673265252018624999194880 cert169 = true := by
  decide +kernel
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 307 501 3103 := (.reject ⟨367, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 8157348274158896760852647045384852128509788899999945280169583704602303841393656121926909952 220855883097298041197912187592864814478435487186823622222788842156458240 cert171 = true := by
  decide +kernel
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 307 501 3103 := (.reject ⟨368, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 8157348274158896761073502928482150169707701087592810094648019191711756211158856897088487424 254629497041810760783555711051172270131433549208242031329517556246668914928005155267805440 cert173 = true := by
  decide +kernel
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 307 501 3103 := (.reject ⟨371, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 8411977771200707521857058639533322439839134636801052125977536747881053873629273985361412096 57896044618658097711785492504343953926634992332820359390981249592023559700736 cert175 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 307 501 3103 := (.reject ⟨402, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297631034225331638980754978760969869568163073602421277941926232064 324518631105237048097137338876160 cert178 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 307 501 3103 := (.reject ⟨412, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297631034225331638980754978760970194086716732029148061097946808320 77446810321318379364811008 cert180 = true := by
  decide +kernel
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 307 501 3103 := (.reject ⟨469, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297631034225331638980754978760970194086716732029148065495993319424 77446810325817580945670400 cert182 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 307 501 3103 := (.reject ⟨729, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297631034225331638980754978760970194086716732029152569095620689920 348449143727041064033305919324111966830848 cert184 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 307 501 3103 := (.reject ⟨734, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297631034225331638980755327210113921127703318524750579226269220864 2854495385411919762194018749220304254083793152 cert186 = true := by
  decide +kernel
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 307 501 3103 := (.reject ⟨735, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297631034225331638983609822595525840889819890463649569499034714112 102844034832575377634685573909834406638867801923412722777587968 cert188 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 307 501 3103 := (.reject ⟨740, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435675296381311455251668240494002176 81129715861417003009770323443968 cert190 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 307 501 3103 := (.reject ⟨149, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364029499146240 77446810321313982392041728 cert192 = true := by
  decide +kernel
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 307 501 3103 := (.reject ⟨164, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364030572888064 77446810321313985613267200 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 307 501 3103 := (.reject ⟨292, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364034867855360 77446810321313981989388544 cert197 = true := by
  decide +kernel
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 307 501 3103 := (.reject ⟨289, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364035404726272 77446810321313981460906240 cert199 = true := by
  decide +kernel
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 307 501 3103 := (.reject ⟨293, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364035413114880 78051273231121296039870720 cert201 = true := by
  decide +kernel
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 307 501 3103 := (.reject ⟨400, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426020330524843171350000467968 2037035976334486086268445688409378161051468393665936250636140449431828110084650687635915008 cert203 = true := by
  decide +kernel
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 307 501 3103 := (.reject ⟨742, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256421215682754910444420071896875374711824606508056183865344 77446810321313981454614784 cert205 = true := by
  decide +kernel
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 307 501 3103 := (.reject ⟨786, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256421215682754910444420071896875374711824606508056185962496 10141282248636156525955078160640 cert207 = true := by
  decide +kernel
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 307 501 3103 := (.reject ⟨787, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256421215682754910444420071907016579513650441720029811605504 5070679847723238919968265339136 cert209 = true := by
  decide +kernel
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 307 501 3103 := (.reject ⟨791, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256421215682754910444420071912087181914563359326016624427008 316990096867378664355628318976 cert211 = true := by
  decide +kernel
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 307 501 3103 := (.reject ⟨792, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256421215682754910444420071912404094564620416676390800228352 45671926166590716193942597832705158345700409600 cert213 = true := by
  decide +kernel
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 307 501 3103 := (.reject ⟨793, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256421215682800582370586662628597959715642800520755048120320 3064991081731777716716694054378065177558792225819721984 cert215 = true := by
  decide +kernel
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 307 501 3103 := (.reject ⟨378, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256424280673882314148303379322652260334010037998999415324672 232189315231986515814908160 cert217 = true := by
  decide +kernel
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 307 501 3103 := (.reject ⟨379, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256424280673882314148303379322652415076514948671533777715200 386931820142659050177298688 cert219 = true := by
  decide +kernel
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 307 501 3103 := (.reject ⟨794, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256424280673882314148303379322652724561524770016602502496256 6901746346790563787434755862277025452451109049617196876476505676316928 cert221 = true := by
  decide +kernel
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 307 501 3103 := (.reject ⟨819, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732490046988068108638176425328831773761696731911325179126726295552 85070591730312062676164965839394570496 cert223 = true := by
  decide +kernel
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 307 501 3103 := (.reject ⟨831, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732490046988068108638176425413902365491931347777168830984668348416 77446810321349165824606464 cert225 = true := by
  decide +kernel
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 307 501 3103 := (.reject ⟨440, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732490046988068108638176425413902365491931347777168866169040437248 77446810321313998632386816 cert227 = true := by
  decide +kernel
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 307 501 3103 := (.reject ⟨472, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732490046988068108638176425413902365491931347777168866186220306432 25711008708143844408671393477458601717802058221838666817339648 cert229 = true := by
  decide +kernel
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 307 501 3103 := (.reject ⟨847, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732515757996776252482585096807379824093571703025069390871585128448 1569275433846670190958947355801994050835910175097461145856 cert231 = true := by
  decide +kernel
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 307 501 3103 := (.reject ⟨850, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732515759566051686329255287766327179895488307050658251987593756672 174224571863520570740058120319046776783104 cert233 = true := by
  decide +kernel
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 307 501 3103 := (.reject ⟨919, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600298457257052918022144 77446810465429169528373504 cert235 = true := by
  decide +kernel
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 307 501 3103 := (.reject ⟨306, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600298601372240993878016 77447105469219160805343488 cert237 = true := by
  decide +kernel
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 307 501 3103 := (.reject ⟨340, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600593749277420346703872 77446812627156990666211584 cert239 = true := by
  decide +kernel
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 307 501 3103 := (.reject ⟨583, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600596055120429560397824 127314748520905380391777855525586135065716774604121015664758778162095641556522594308456704 cert242 = true := by
  decide +kernel
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 307 501 3103 := (.reject ⟨799, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 10576328496056156884568802588041345701117403103859583006563802194066249427290328973696860160 77446819544686087026770176 cert244 = true := by
  decide +kernel
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 307 501 3103 := (.reject ⟨310, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 10576328496056156884568802588041345701117403103859583006563802194066249436513701010551635968 862718293348820473429344482784628181556388698968108640709365699969280 cert246 = true := by
  decide +kernel
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 307 501 3103 := (.reject ⟨635, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 10576328496056156884569665306334694521590832448342367634745358582687770734833096326079610880 77446828768058123881545984 cert248 = true := by
  decide +kernel
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 307 501 3103 := (.reject ⟨312, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 10576328496056156884569665306334694521590832448342367634745358582687770753279840399789162496 6129982163463555433433388108678683544796270538906403072 cert250 = true := by
  decide +kernel
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 307 501 3103 := (.reject ⟨313, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 10576328496056156884569665306334694527720814611805923068178746691289007487754796888523571200 118571099379011784113736688648896417641748464297615937653851376345417094923288832 cert252 = true := by
  decide +kernel
/-- The coverage subtree at node 254; `checked254` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert254 : Certificate 307 501 3103 := (.reject ⟨357, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked254 : Certificate.checkMask projection candidates clauses 10576328496174727983948677090448431216369711029447671532476362628865412053778899933274865664 53919893334301279589334030174039261347274366291891466276257392492800 cert254 = true := by
  decide +kernel
/-- The coverage subtree at node 256; `checked256` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert256 : Certificate 307 501 3103 := (.reject ⟨636, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked256 : Certificate.checkMask projection candidates clauses 10576328496174727983948731010341765517649300363477845571737709903154257134923862140495364096 3533694129556768659166595001485837031654967793828684726564526452757233920 cert256 = true := by
  decide +kernel
/-- The coverage subtree at node 258; `checked258` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert258 : Certificate 307 501 3103 := (.reject ⟨644, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked258 : Certificate.checkMask projection candidates clauses 10576328496174727987482425139898534176815895364963682603392677696905495051167074543080603648 680564733841954373737070528913708417280 cert258 = true := by
  decide +kernel
/-- The coverage subtree at node 260; `checked260` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert260 : Certificate 307 501 3103 := (.reject ⟨359, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked260 : Certificate.checkMask projection candidates clauses 10576328496174727987482425139898534176815895364963683283957411538782421977916289406617026560 27606985387162255149739023449108101809804435966128356541964147067191552 cert260 = true := by
  decide +kernel
/-- The coverage subtree at node 262; `checked262` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert262 : Certificate 307 501 3103 := (.reject ⟨645, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked262 : Certificate.checkMask projection candidates clauses 10576328496174727987510032125285696431965634388412791385767215974671103524136939503512223744 5444517870735092862224315032958463377664 cert262 = true := by
  decide +kernel
/-- The coverage subtree at node 264; `checked264` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert264 : Certificate 307 501 3103 := (.reject ⟨646, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked264 : Certificate.checkMask projection candidates clauses 10576328496174727987510032125285696431965634388412796830285086709686518938130658411803607040 7067388259113537318333190002971674063309935587579922642807738855342473472 cert264 = true := by
  decide +kernel
/-- The coverage subtree at node 266; `checked266` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert266 : Certificate 307 501 3103 := (.reject ⟨931, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked266 : Certificate.checkMask projection candidates clauses 10576328496174727994577420384399233750298824391384470893595022297188994770617083216974086144 77446810357342847190958336 cert266 = true := by
  decide +kernel
/-- The coverage subtree at node 268; `checked268` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert268 : Certificate 307 501 3103 := (.reject ⟨555, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked268 : Certificate.checkMask projection candidates clauses 10576328496174727994577420384399233750298824391384470893595022297188994770653112013993050112 5029206967462835149768491264 cert268 = true := by
  decide +kernel
/-- The coverage subtree at node 270; `checked270` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert270 : Certificate 307 501 3103 := (.reject ⟨557, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked270 : Certificate.checkMask projection candidates clauses 10576328496174727994577420384399233750298824391384470893595022302140754927794633113589547008 51422017416287688817342786954917203358157306122363420901638400 cert270 = true := by
  decide +kernel
/-- The coverage subtree at node 272; `checked272` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert272 : Certificate 307 501 3103 := (.reject ⟨980, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked272 : Certificate.checkMask projection candidates clauses 10576328496174727994577420384450655767715112080201813680549939505421465423595682484319191040 3978585891278293137243057985174566720803649206378781739523711892592086297414317176258816 cert272 = true := by
  decide +kernel
/-- The coverage subtree at node 274; `checked274` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert274 : Certificate 307 501 3103 := (.reject ⟨981, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked274 : Certificate.checkMask projection candidates clauses 10580307082066006287714663442435830334435915729408192462289463217236610699571782751323455488 205688069665150755269371147819668813200288793525511533090570496 cert274 = true := by
  decide +kernel
/-- The coverage subtree at node 276; `checked276` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert276 : Certificate 307 501 3103 := (.reject ⟨982, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked276 : Certificate.checkMask projection candidates clauses 10580307082066006287714663442641518404101066484677563610109132030359452682775980234242031616 4074071952668972172536891376818756322102936787331872501272280898786209409847987462538789120 cert276 = true := by
  decide +kernel
/-- The coverage subtree at node 278; `checked278` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert278 : Certificate 307 501 3103 := (.reject ⟨1014, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked278 : Certificate.checkMask projection candidates clauses 14654379034734978460251554819460274726204003272009436111381412929068215282302653646608826368 77446810897774802475417856 cert278 = true := by
  decide +kernel
/-- The coverage subtree at node 280; `checked280` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert280 : Certificate 307 501 3103 := (.reject ⟨593, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked280 : Certificate.checkMask projection candidates clauses 14654379034734978460251554819460274726204003272009436111381412929068215282879114398912249856 63657374260452690195888927762793067532858387302060507832379389119771225938918322240225536 cert280 = true := by
  decide +kernel
/-- The coverage subtree at node 282; `checked282` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert282 : Certificate 307 501 3103 := (.reject ⟨1067, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked282 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980481024 77446810321314050171995392 cert282 = true := by
  decide +kernel
/-- The coverage subtree at node 284; `checked284` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert284 : Certificate 307 501 3103 := (.reject ⟨97, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked284 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980482048 77446810321314050171994880 cert284 = true := by
  decide +kernel
/-- The coverage subtree at node 286; `checked286` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert286 : Certificate 307 501 3103 := (.reject ⟨96, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked286 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980482560 77446810321314050171996416 cert286 = true := by
  decide +kernel
/-- The coverage subtree at node 288; `checked288` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert288 : Certificate 307 501 3103 := (.reject ⟨98, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked288 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980484608 77446810321314050171998464 cert288 = true := by
  decide +kernel
/-- The coverage subtree at node 290; `checked290` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert290 : Certificate 307 501 3103 := (.reject ⟨99, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked290 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980488704 77446810321314050172002560 cert290 = true := by
  decide +kernel
/-- The coverage subtree at node 292; `checked292` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert292 : Certificate 307 501 3103 := (.reject ⟨1068, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked292 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980496896 77446847214802197591097600 cert292 = true := by
  decide +kernel
/-- The coverage subtree at node 294; `checked294` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert294 : Certificate 307 501 3103 := (.reject ⟨652, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked294 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539735390206818399600128 77446884108290345010200832 cert294 = true := by
  decide +kernel
/-- The coverage subtree at node 296; `checked296` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert296 : Certificate 307 501 3103 := (.reject ⟨1071, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked296 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539809177183113237806592 31828687130226345097944463881396533766429193651030253916189694598609018130116186206109952 cert296 = true := by
  decide +kernel
/-- The coverage subtree at node 298; `checked298` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert298 : Certificate 307 501 3103 := (.reject ⟨1103, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked298 : Certificate.checkMask projection candidates clauses 14749865096125657495545388211104464327503290852962526873129982012631702016985985249271922176 26328072917139296674479506920917608079801220660458591863749738752 cert298 = true := by
  decide +kernel
/-- The coverage subtree at node 300; `checked300` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert300 : Certificate 307 501 3103 := (.reject ⟨1224, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked300 : Certificate.checkMask projection candidates clauses 14749865096125657495545388237432537244642587527442033794047590092355475867123263062849666560 47890485652059026823698344675893972309399647740231936 cert300 = true := by
  decide +kernel
/-- The coverage subtree at node 302; `checked302` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert302 : Certificate 307 501 3103 := (.reject ⟨1251, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked302 : Certificate.checkMask projection candidates clauses 14749865096125657495545388237432537244690478013094092820871288436953923029111348660417904128 5708990770823839524310590688119294595702980864 cert302 = true := by
  decide +kernel
/-- The coverage subtree at node 304; `checked304` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert304 : Certificate 307 501 3103 := (.reject ⟨1257, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked304 : Certificate.checkMask projection candidates clauses 14749865096125657495545388237432537244690478018803083591695127961187066906909329205948890624 2722258935367585154517318173504317686016 cert304 = true := by
  decide +kernel
/-- The coverage subtree at node 306; `checked306` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert306 : Certificate 307 501 3103 := (.reject ⟨1348, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked306 : Certificate.checkMask projection candidates clauses 14749865096125657495545388237432537244690478018803086313954063328694774613906188660094582272 95780971304118053647396689274341134297485245308469504 cert306 = true := by
  decide +kernel
/-- The coverage subtree at node 308; `checked308` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert308 : Certificate 307 501 3103 := (.reject ⟨1350, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked308 : Certificate.checkMask projection candidates clauses 14749865096125657495545388237432537244786258990107204367601460017891668937882359855231057408 3138550867693340381917894711603910654861499036282189250816 cert308 = true := by
  decide +kernel
/-- The coverage subtree at node 310; `checked310` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert310 : Certificate 307 501 3103 := (.reject ⟨1359, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked310 : Certificate.checkMask projection candidates clauses 14749865096125657495545388237432540383337126683447586285496171621724876989060082087248313856 1393796574908164023792792713354572766118144 cert310 = true := by
  decide +kernel
/-- The coverage subtree at node 312; `checked312` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert312 : Certificate 307 501 3103 := (.reject ⟨639, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked312 : Certificate.checkMask projection candidates clauses 14749865096125657495545388237432540383337126683448980082071079785671222971452122609842437632 3450873173395281893717377931138512726225554563532003598895312283894016 cert312 = true := by
  decide +kernel
/-- The coverage subtree at node 314; `checked314` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert314 : Certificate 307 501 3103 := (.reject ⟨1380, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked314 : Certificate.checkMask projection candidates clauses 14749865096125657495548839110605935665230844061380118594797305340157308164729703871954337280 1852673427797059126777135760139006525652319754650249102078131665440660246233344 cert314 = true := by
  decide +kernel
/-- The coverage subtree at node 316; `checked316` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert316 : Certificate 307 501 3103 := (.reject ⟨1413, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked316 : Certificate.checkMask projection candidates clauses 14749865096127510168976636169732712800990983067905770914551955589181939486073830482028576256 77446810339328448681476352 cert316 = true := by
  decide +kernel
/-- The coverage subtree at node 318; `checked318` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert318 : Certificate 307 501 3103 := (.reject ⟨549, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked318 : Certificate.checkMask projection candidates clauses 14749865096127510168976636169732712800990983067905770914551955589181939486091844880538058240 14134776518227074636666380005943348126619871175082398475294163660512952576 cert318 = true := by
  decide +kernel
/-- The coverage subtree at node 320; `checked320` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert320 : Certificate 307 501 3103 := (.reject ⟨1703, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked320 : Certificate.checkMask projection candidates clauses 14749865096127510183111412687959787437657363073849119041171826764186891151064694490879016448 23945242826029513411849172376670391315356848956113152 cert320 = true := by
  decide +kernel
/-- The coverage subtree at node 322; `checked322` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert322 : Certificate 307 501 3103 := (.reject ⟨1696, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked322 : Certificate.checkMask projection candidates clauses 14749865096127510183111412687959787437681308316675148554583675936486114732058737289663135232 1809251394333065553493296640760748560207343510400711259926846064173814644992 cert322 = true := by
  decide +kernel
/-- The coverage subtree at node 324; `checked324` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert324 : Certificate 307 501 3103 := (.reject ⟨1704, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked324 : Certificate.checkMask projection candidates clauses 14749865096127511992362807021025340930977949077423708761927186337119927848583487413305785856 3618502788666131106986593281521497120414687020801345073043370814297457295616 cert324 = true := by
  decide +kernel
/-- The coverage subtree at node 326; `checked326` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert326 : Certificate 307 501 3103 := (.reject ⟨1706, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked326 : Certificate.checkMask projection candidates clauses 14749865096127515610865595687156447917571230598920829176614207138387554081632987660591087104 1989292945639146568621528992587283360401824603189390869761855985019448309364183674126592 cert326 = true := by
  decide +kernel
/-- The coverage subtree at node 328; `checked328` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert328 : Certificate 307 501 3103 := (.reject ⟨1708, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked328 : Certificate.checkMask projection candidates clauses 14751854389073154757434217216149035200931632423524018567483968994295126719621037794093219328 77446810321314050171994369 cert328 = true := by
  decide +kernel
/-- The coverage subtree at node 330; `checked330` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert330 : Certificate 307 501 3103 := (.reject ⟨0, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked330 : Certificate.checkMask projection candidates clauses 14751854389073154757434217216149035200931632423524018567483968994295126719621037794093219329 7237005577332262213973186563042994240829374041602612699276420314544742596864 cert330 = true := by
  decide +kernel
/-- The coverage subtree at node 332; `checked332` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert332 : Certificate 307 501 3103 := (.reject ⟨1722, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked332 : Certificate.checkMask projection candidates clauses 14751854389073161994439794548411249174118195466518259396858010596830379185720038288663821825 78655736140928679346700544 cert332 = true := by
  decide +kernel
/-- The coverage subtree at node 334; `checked334` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert334 : Certificate 307 501 3103 := (.reject ⟨343, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked334 : Certificate.checkMask projection candidates clauses 14751854389073161994439794548411249174118195466518259396858010596831588111539652917838528001 1766847064778384329583297500742918515827483896953065768442920251464614144 cert334 = true := by
  decide +kernel
/-- The coverage subtree at node 336; `checked336` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert336 : Certificate 307 501 3103 := (.reject ⟨1725, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked336 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633503701492967261177912685494493707207069661259119131147777 46768052394588893382517992093731377943040013369600 cert336 = true := by
  decide +kernel
/-- The coverage subtree at node 338; `checked338` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert338 : Certificate 307 501 3103 := (.reject ⟨1631, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked338 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633503701539735313572501578877011621853990717888108972523009 2993155353253689176481146614849757945569400020009216 cert338 = true := by
  decide +kernel
/-- The coverage subtree at node 340; `checked340` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert340 : Certificate 307 501 3103 := (.reject ⟨1851, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked340 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633503704532890666826190755358158159256938342143458820537857 383123885216472214589586756865024106225998830717894912 cert340 = true := by
  decide +kernel
/-- The coverage subtree at node 342; `checked342` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert342 : Certificate 307 501 3103 := (.reject ⟨2084, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked342 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633504087656775883298405344944914946834234246828239366438401 77446810321314050171994432 cert342 = true := by
  decide +kernel
/-- The coverage subtree at node 344; `checked344` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert344 : Certificate 307 501 3103 := (.reject ⟨2085, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked344 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633504087656775883298405344944914946834234246828239366438465 77446810393371644209922304 cert344 = true := by
  decide +kernel
/-- The coverage subtree at node 346; `checked346` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert346 : Certificate 307 501 3103 := (.reject ⟨2086, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked346 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633504087656775883298405344944914946834234318885833404366401 12259964326927110866866776217279920279271227027640811776 cert346 = true := by
  decide +kernel
/-- The coverage subtree at node 348; `checked348` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert348 : Certificate 307 501 3103 := (.reject ⟨2089, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked348 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633516347621102810409272211721132149307703268798810873183809 77446810321314050171994400 cert348 = true := by
  decide +kernel
/-- The coverage subtree at node 350; `checked350` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert350 : Certificate 307 501 3103 := (.reject ⟨2090, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked350 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633516347621102810409272211721132149307703268798810873183841 28269553036454149273332760011886696253239742350087350140267013270853910784 cert350 = true := by
  decide +kernel
/-- The coverage subtree at node 352; `checked352` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert352 : Certificate 307 501 3103 := (.reject ⟨2321, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked352 : Certificate.checkMask projection candidates clauses 14751854389073162024476194649643782789680381114697105525451463482159211033214498031555100257 883423532389192164791648750371459257913741948515256289382117150818304256 cert352 = true := by
  decide +kernel
/-- The coverage subtree at node 354; `checked354` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert354 : Certificate 307 501 3103 := (.reject ⟨2374, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked354 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865068564783365205430597020512275301132201410145 2787593149816327970138775105395095360241920 cert354 = true := by
  decide +kernel
/-- The coverage subtree at node 360; `checked360` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert360 : Certificate 307 501 3103 := (.reject ⟨144, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked360 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352376515021758489712477059382177389657697 59285549689505892056868344324448574196283607409833384904165205325946424091754752 cert360 = true := by
  decide +kernel
/-- The coverage subtree at node 366; `checked366` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert366 : Certificate 307 501 3103 := (.reject ⟨175, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked366 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352419050317623607020409981208106360684129 59285549689542961983535676454166241342071773009679650983761577641033278915952896 cert366 = true := by
  decide +kernel
/-- The coverage subtree at node 369; `checked369` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert369 : Certificate 307 501 3103 := (.reject ⟨294, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked369 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689209970933345 59285549689516002036868525814371574326984753379006013839339037068552177469964544 cert369 = true := by
  decide +kernel
/-- The coverage subtree at node 372; `checked372` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert372 : Certificate 307 501 3103 := (.reject ⟨503, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked372 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212118416993 59285549689516002036868525814371574326984753379006013839340217660172892734046464 cert372 = true := by
  decide +kernel
/-- The coverage subtree at node 374; `checked374` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert374 : Certificate 307 501 3103 := (.reject ⟨162, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked374 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212118679137 59285549689516002036868525814371574326984753379006013839340217660172892734308608 cert374 = true := by
  decide +kernel
/-- The coverage subtree at node 415; `checked415` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert415 : Certificate 307 501 3103 := (.reject ⟨1691, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked415 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 48889423649232467035619789393111292202556936527474708049649416901417684602459455577377554816 cert415 = true := by
  decide +kernel
/-- The coverage subtree at node 417; `checked417` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert417 : Certificate 307 501 3103 := (.reject ⟨1831, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked417 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438847144760224557434666665094654246497 48889423649232467035619789393111292202556936527474708049483263401963912931460313761637810560 cert417 = true := by
  decide +kernel
/-- The coverage subtree at node 419; `checked419` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert419 : Certificate 307 501 3103 := (.reject ⟨1840, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked419 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438847144760243900247780499161449545313 48889423649232467035619789393111292251596793835183151516950368270754463994146131604717781376 cert419 = true := by
  decide +kernel
/-- The coverage subtree at node 434; `checked434` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert434 : Certificate 307 501 3103 := (.reject ⟨3028, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked434 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 114074630273176784117330753118004999333722083961959610033108412312892282119569612002915598720 cert434 = true := by
  decide +kernel
/-- The coverage subtree at node 436; `checked436` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert436 : Certificate 307 501 3103 := (.reject ⟨3076, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked436 : Certificate.checkMask projection candidates clauses 79937005631776716785949907171079743307798670437104842926670744008393995716006925669193530977 179259781515880338877921015147105100487369072559269570053464906692232483711996386600784314752 cert436 = true := by
  decide +kernel
/-- The coverage subtree at node 438; `checked438` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert438 : Certificate 307 501 3103 := (.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨259, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨254, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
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
(.accept ⟨245, of_decide_eq_true rfl⟩)
(.accept ⟨246, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨254, of_decide_eq_true rfl⟩)
(.accept ⟨255, of_decide_eq_true rfl⟩)))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨263, of_decide_eq_true rfl⟩)
(.accept ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨272, of_decide_eq_true rfl⟩)
(.accept ⟨273, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨281, of_decide_eq_true rfl⟩)
(.accept ⟨282, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨290, of_decide_eq_true rfl⟩)
(.accept ⟨291, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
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
(.accept ⟨251, of_decide_eq_true rfl⟩)
(.accept ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨269, of_decide_eq_true rfl⟩)
(.accept ⟨278, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨287, of_decide_eq_true rfl⟩)
(.accept ⟨296, of_decide_eq_true rfl⟩)))))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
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
(.accept ⟨247, of_decide_eq_true rfl⟩)
(.accept ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨256, of_decide_eq_true rfl⟩)
(.accept ⟨257, of_decide_eq_true rfl⟩)))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨265, of_decide_eq_true rfl⟩)
(.accept ⟨266, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨274, of_decide_eq_true rfl⟩)
(.accept ⟨275, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨283, of_decide_eq_true rfl⟩)
(.accept ⟨284, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨292, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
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
(.accept ⟨252, of_decide_eq_true rfl⟩)
(.accept ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨270, of_decide_eq_true rfl⟩)
(.accept ⟨279, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨288, of_decide_eq_true rfl⟩)
(.accept ⟨297, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1017, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩)))
(.reject ⟨769, of_decide_eq_true rfl⟩))
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨81, of_decide_eq_true rfl⟩)
(.accept ⟨82, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨90, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.accept ⟨100, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨109, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨117, of_decide_eq_true rfl⟩)
(.accept ⟨118, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨127, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨135, of_decide_eq_true rfl⟩)
(.accept ⟨136, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨144, of_decide_eq_true rfl⟩)
(.accept ⟨145, of_decide_eq_true rfl⟩)))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨162, of_decide_eq_true rfl⟩)
(.accept ⟨163, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨171, of_decide_eq_true rfl⟩)
(.accept ⟨172, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.accept ⟨181, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨191, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩))))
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
(.accept ⟨228, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨96, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨105, of_decide_eq_true rfl⟩)
(.accept ⟨114, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨132, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨141, of_decide_eq_true rfl⟩)
(.accept ⟨150, of_decide_eq_true rfl⟩))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨168, of_decide_eq_true rfl⟩)
(.accept ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨188, of_decide_eq_true rfl⟩)
(.accept ⟨197, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨215, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨224, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩)))))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨84, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨92, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨101, of_decide_eq_true rfl⟩)
(.accept ⟨102, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨119, of_decide_eq_true rfl⟩)
(.accept ⟨120, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨128, of_decide_eq_true rfl⟩)
(.accept ⟨129, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨137, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.accept ⟨147, of_decide_eq_true rfl⟩)))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨164, of_decide_eq_true rfl⟩)
(.accept ⟨165, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨173, of_decide_eq_true rfl⟩)
(.accept ⟨174, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨182, of_decide_eq_true rfl⟩)
(.accept ⟨183, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨193, of_decide_eq_true rfl⟩)
(.accept ⟨194, of_decide_eq_true rfl⟩))))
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
(.accept ⟨230, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨88, of_decide_eq_true rfl⟩)
(.accept ⟨97, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨115, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨124, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨142, of_decide_eq_true rfl⟩)
(.accept ⟨151, of_decide_eq_true rfl⟩))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨169, of_decide_eq_true rfl⟩)
(.accept ⟨178, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨189, of_decide_eq_true rfl⟩)
(.accept ⟨198, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.accept ⟨216, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨234, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1017, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩)))
(.reject ⟨830, of_decide_eq_true rfl⟩)))
(.reject ⟨1968, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨308, of_decide_eq_true rfl⟩)
(.accept ⟨309, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨317, of_decide_eq_true rfl⟩)
(.accept ⟨318, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨405, of_decide_eq_true rfl⟩)
(.accept ⟨406, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨414, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨314, of_decide_eq_true rfl⟩)
(.accept ⟨323, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨411, of_decide_eq_true rfl⟩)
(.accept ⟨420, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨326, of_decide_eq_true rfl⟩)
(.accept ⟨327, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨426, of_decide_eq_true rfl⟩)
(.accept ⟨427, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨333, of_decide_eq_true rfl⟩)
(.accept ⟨433, of_decide_eq_true rfl⟩))))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨310, of_decide_eq_true rfl⟩)
(.accept ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨319, of_decide_eq_true rfl⟩)
(.accept ⟨320, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨407, of_decide_eq_true rfl⟩)
(.accept ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨416, of_decide_eq_true rfl⟩)
(.accept ⟨417, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨315, of_decide_eq_true rfl⟩)
(.accept ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨412, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨328, of_decide_eq_true rfl⟩)
(.accept ⟨329, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨428, of_decide_eq_true rfl⟩)
(.accept ⟨429, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨334, of_decide_eq_true rfl⟩)
(.accept ⟨434, of_decide_eq_true rfl⟩))))))
(.reject ⟨1017, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩)))
(.reject ⟨827, of_decide_eq_true rfl⟩))
(.reject ⟨769, of_decide_eq_true rfl⟩))
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨336, of_decide_eq_true rfl⟩)
(.accept ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨345, of_decide_eq_true rfl⟩)
(.accept ⟨346, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨354, of_decide_eq_true rfl⟩)
(.accept ⟨355, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨363, of_decide_eq_true rfl⟩)
(.accept ⟨364, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨342, of_decide_eq_true rfl⟩)
(.accept ⟨351, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨360, of_decide_eq_true rfl⟩)
(.accept ⟨369, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨372, of_decide_eq_true rfl⟩)
(.accept ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨382, of_decide_eq_true rfl⟩)
(.accept ⟨383, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨379, of_decide_eq_true rfl⟩)
(.accept ⟨389, of_decide_eq_true rfl⟩))))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨338, of_decide_eq_true rfl⟩)
(.accept ⟨339, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨347, of_decide_eq_true rfl⟩)
(.accept ⟨348, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨356, of_decide_eq_true rfl⟩)
(.accept ⟨357, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨365, of_decide_eq_true rfl⟩)
(.accept ⟨366, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨352, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨361, of_decide_eq_true rfl⟩)
(.accept ⟨370, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨374, of_decide_eq_true rfl⟩)
(.accept ⟨375, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨384, of_decide_eq_true rfl⟩)
(.accept ⟨385, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨380, of_decide_eq_true rfl⟩)
(.accept ⟨390, of_decide_eq_true rfl⟩))))))
(.reject ⟨1017, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨766, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨768, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨392, of_decide_eq_true rfl⟩)
(.accept ⟨393, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.accept ⟨402, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨394, of_decide_eq_true rfl⟩)
(.accept ⟨395, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.accept ⟨403, of_decide_eq_true rfl⟩)))
(.reject ⟨1017, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩)))))))
(.reject ⟨830, of_decide_eq_true rfl⟩)))
(.reject ⟨828, of_decide_eq_true rfl⟩)))
(.reject ⟨13, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨72, of_decide_eq_true rfl⟩)
(.accept ⟨75, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨299, of_decide_eq_true rfl⟩)
(.accept ⟨302, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨73, of_decide_eq_true rfl⟩)
(.accept ⟨76, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨300, of_decide_eq_true rfl⟩)
(.accept ⟨303, of_decide_eq_true rfl⟩)))
(.reject ⟨1017, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩)))
(.reject ⟨2071, of_decide_eq_true rfl⟩))
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨15, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨305, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨79, of_decide_eq_true rfl⟩)
(.accept ⟨306, of_decide_eq_true rfl⟩))
(.reject ⟨1017, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))))))
(.reject ⟨769, of_decide_eq_true rfl⟩))
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨153, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨236, of_decide_eq_true rfl⟩)
(.accept ⟨239, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨157, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨237, of_decide_eq_true rfl⟩)
(.accept ⟨240, of_decide_eq_true rfl⟩)))
(.reject ⟨1017, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩)))
(.reject ⟨2071, of_decide_eq_true rfl⟩))
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨15, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.accept ⟨242, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨160, of_decide_eq_true rfl⟩)
(.accept ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨1017, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))))))
(.reject ⟨830, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨2067, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.accept ⟨423, of_decide_eq_true rfl⟩)
(.accept ⟨424, of_decide_eq_true rfl⟩))
(.reject ⟨830, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩)))
(.reject ⟨15, of_decide_eq_true rfl⟩))
(.reject ⟨828, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩)))
(.reject ⟨2069, of_decide_eq_true rfl⟩))))
(.reject ⟨788, of_decide_eq_true rfl⟩)))
(.reject ⟨2310, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨784, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨785, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨186, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩))
(.reject ⟨782, of_decide_eq_true rfl⟩))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨768, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨399, of_decide_eq_true rfl⟩)
(.accept ⟨400, of_decide_eq_true rfl⟩)))))
(.reject ⟨1017, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨789, of_decide_eq_true rfl⟩)))
(.reject ⟨616, of_decide_eq_true rfl⟩)))
(.reject ⟨15, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨780, of_decide_eq_true rfl⟩)))))
(.reject ⟨2660, of_decide_eq_true rfl⟩))
(.reject ⟨1788, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨2339, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨2341, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨2345, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨2346, of_decide_eq_true rfl⟩)
(.split ⟨286, of_decide_eq_true rfl⟩
(.reject ⟨2347, of_decide_eq_true rfl⟩)
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨2348, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨2698, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨437, of_decide_eq_true rfl⟩)
(.accept ⟨438, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨446, of_decide_eq_true rfl⟩)
(.accept ⟨447, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨455, of_decide_eq_true rfl⟩)
(.accept ⟨456, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨464, of_decide_eq_true rfl⟩)
(.accept ⟨465, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨452, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨461, of_decide_eq_true rfl⟩)
(.accept ⟨470, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨476, of_decide_eq_true rfl⟩)
(.accept ⟨477, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨486, of_decide_eq_true rfl⟩)
(.accept ⟨487, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨493, of_decide_eq_true rfl⟩))))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨439, of_decide_eq_true rfl⟩)
(.accept ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨448, of_decide_eq_true rfl⟩)
(.accept ⟨449, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨457, of_decide_eq_true rfl⟩)
(.accept ⟨458, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨466, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨444, of_decide_eq_true rfl⟩)
(.accept ⟨453, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨462, of_decide_eq_true rfl⟩)
(.accept ⟨471, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨479, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨488, of_decide_eq_true rfl⟩)
(.accept ⟨489, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩))))))
(.reject ⟨1017, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩)))
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.accept ⟨473, of_decide_eq_true rfl⟩)
(.accept ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨2071, of_decide_eq_true rfl⟩))
(.reject ⟨782, of_decide_eq_true rfl⟩))
(.reject ⟨2069, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨2310, of_decide_eq_true rfl⟩))
(.reject ⟨778, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩)))
(.reject ⟨1139, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨493, of_decide_eq_true rfl⟩))
(.reject ⟨501, of_decide_eq_true rfl⟩))
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨15, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨539, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.reject ⟨542, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨544, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1968, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨2067, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.reject ⟨2347, of_decide_eq_true rfl⟩)
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨2348, of_decide_eq_true rfl⟩)
(.split ⟨227, of_decide_eq_true rfl⟩
(.reject ⟨2695, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨2196, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.accept ⟨496, of_decide_eq_true rfl⟩)
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.accept ⟨497, of_decide_eq_true rfl⟩)
(.accept ⟨499, of_decide_eq_true rfl⟩))
(.reject ⟨1017, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩)))))))
(.reject ⟨2069, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨2383, of_decide_eq_true rfl⟩))
(.reject ⟨2072, of_decide_eq_true rfl⟩))
(.reject ⟨1875, of_decide_eq_true rfl⟩))
(.reject ⟨445, of_decide_eq_true rfl⟩))
(.reject ⟨496, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨275, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked438 : Certificate.checkMask projection candidates clauses 210307308117183826307130431229279945615092647631724762967383732767074398900860474864930963041 48889479030473229356740491088904898180075095364649671790823400873613742183117713038212415872 cert438 = true := by
  decide +kernel
/-- The coverage subtree at node 439; `checked439` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert439 : Certificate 307 501 3103 := (.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨259, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨254, of_decide_eq_true rfl⟩
(.reject ⟨351, of_decide_eq_true rfl⟩)
(.split ⟨276, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨411, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨1284, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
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
(.accept ⟨249, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨258, of_decide_eq_true rfl⟩)
(.accept ⟨259, of_decide_eq_true rfl⟩)))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨267, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨276, of_decide_eq_true rfl⟩)
(.accept ⟨277, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨285, of_decide_eq_true rfl⟩)
(.accept ⟨286, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨294, of_decide_eq_true rfl⟩)
(.accept ⟨295, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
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
(.accept ⟨253, of_decide_eq_true rfl⟩)
(.accept ⟨262, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨271, of_decide_eq_true rfl⟩)
(.accept ⟨280, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨289, of_decide_eq_true rfl⟩)
(.accept ⟨298, of_decide_eq_true rfl⟩)))))))
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨74, of_decide_eq_true rfl⟩)
(.accept ⟨77, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨301, of_decide_eq_true rfl⟩)
(.accept ⟨304, of_decide_eq_true rfl⟩)))
(.reject ⟨2071, of_decide_eq_true rfl⟩))
(.reject ⟨2069, of_decide_eq_true rfl⟩)))))
(.reject ⟨769, of_decide_eq_true rfl⟩))
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨85, of_decide_eq_true rfl⟩)
(.accept ⟨86, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨94, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨103, of_decide_eq_true rfl⟩)
(.accept ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨112, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨122, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨130, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨139, of_decide_eq_true rfl⟩)
(.accept ⟨140, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨148, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩)))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨166, of_decide_eq_true rfl⟩)
(.accept ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨176, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨195, of_decide_eq_true rfl⟩)
(.accept ⟨196, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨204, of_decide_eq_true rfl⟩)
(.accept ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨213, of_decide_eq_true rfl⟩)
(.accept ⟨214, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨223, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨231, of_decide_eq_true rfl⟩)
(.accept ⟨232, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨89, of_decide_eq_true rfl⟩)
(.accept ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨107, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨125, of_decide_eq_true rfl⟩)
(.accept ⟨134, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨143, of_decide_eq_true rfl⟩)
(.accept ⟨152, of_decide_eq_true rfl⟩))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨170, of_decide_eq_true rfl⟩)
(.accept ⟨179, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨190, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨208, of_decide_eq_true rfl⟩)
(.accept ⟨217, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨226, of_decide_eq_true rfl⟩)
(.accept ⟨235, of_decide_eq_true rfl⟩)))))))
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨155, of_decide_eq_true rfl⟩)
(.accept ⟨158, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨238, of_decide_eq_true rfl⟩)
(.accept ⟨241, of_decide_eq_true rfl⟩)))
(.reject ⟨2071, of_decide_eq_true rfl⟩))
(.reject ⟨2069, of_decide_eq_true rfl⟩)))))
(.reject ⟨830, of_decide_eq_true rfl⟩)))
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨15, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨307, of_decide_eq_true rfl⟩))
(.reject ⟨769, of_decide_eq_true rfl⟩))
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨830, of_decide_eq_true rfl⟩)))
(.reject ⟨2069, of_decide_eq_true rfl⟩))))))))
(.reject ⟨1968, of_decide_eq_true rfl⟩))
(.reject ⟨27, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨312, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨321, of_decide_eq_true rfl⟩)
(.accept ⟨322, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨409, of_decide_eq_true rfl⟩)
(.accept ⟨410, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨418, of_decide_eq_true rfl⟩)
(.accept ⟨419, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨316, of_decide_eq_true rfl⟩)
(.accept ⟨325, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨413, of_decide_eq_true rfl⟩)
(.accept ⟨422, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨330, of_decide_eq_true rfl⟩)
(.accept ⟨331, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨430, of_decide_eq_true rfl⟩)
(.accept ⟨431, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨335, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨19, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨332, of_decide_eq_true rfl⟩)
(.accept ⟨432, of_decide_eq_true rfl⟩)))
(.reject ⟨26, of_decide_eq_true rfl⟩)))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨827, of_decide_eq_true rfl⟩))
(.reject ⟨769, of_decide_eq_true rfl⟩))
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨340, of_decide_eq_true rfl⟩)
(.accept ⟨341, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨349, of_decide_eq_true rfl⟩)
(.accept ⟨350, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨358, of_decide_eq_true rfl⟩)
(.accept ⟨359, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨367, of_decide_eq_true rfl⟩)
(.accept ⟨368, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨353, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨362, of_decide_eq_true rfl⟩)
(.accept ⟨371, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨376, of_decide_eq_true rfl⟩)
(.accept ⟨377, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨386, of_decide_eq_true rfl⟩)
(.accept ⟨387, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨381, of_decide_eq_true rfl⟩)
(.accept ⟨391, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨19, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨378, of_decide_eq_true rfl⟩)
(.accept ⟨388, of_decide_eq_true rfl⟩)))
(.reject ⟨26, of_decide_eq_true rfl⟩)))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨766, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨768, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨396, of_decide_eq_true rfl⟩)
(.accept ⟨397, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨398, of_decide_eq_true rfl⟩)
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.accept ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨26, of_decide_eq_true rfl⟩)))))))
(.reject ⟨830, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨2067, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨425, of_decide_eq_true rfl⟩)
(.reject ⟨2069, of_decide_eq_true rfl⟩))
(.reject ⟨830, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩)))))
(.reject ⟨768, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨788, of_decide_eq_true rfl⟩)))
(.reject ⟨15, of_decide_eq_true rfl⟩))
(.reject ⟨828, of_decide_eq_true rfl⟩)))
(.reject ⟨2310, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨775, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨773, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨770, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨776, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨766, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨401, of_decide_eq_true rfl⟩)
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨788, of_decide_eq_true rfl⟩))
(.reject ⟨15, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩)))))
(.reject ⟨26, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))))))
(.reject ⟨2660, of_decide_eq_true rfl⟩))
(.reject ⟨2074, of_decide_eq_true rfl⟩))
(.reject ⟨1788, of_decide_eq_true rfl⟩))
(.reject ⟨542, of_decide_eq_true rfl⟩))
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨2339, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨2341, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨2345, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨2346, of_decide_eq_true rfl⟩)
(.split ⟨286, of_decide_eq_true rfl⟩
(.reject ⟨2347, of_decide_eq_true rfl⟩)
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨2348, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨2698, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨441, of_decide_eq_true rfl⟩)
(.accept ⟨442, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨450, of_decide_eq_true rfl⟩)
(.accept ⟨451, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨459, of_decide_eq_true rfl⟩)
(.accept ⟨460, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨468, of_decide_eq_true rfl⟩)
(.accept ⟨469, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨454, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨472, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨480, of_decide_eq_true rfl⟩)
(.accept ⟨481, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨490, of_decide_eq_true rfl⟩)
(.accept ⟨491, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨19, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨482, of_decide_eq_true rfl⟩)
(.accept ⟨492, of_decide_eq_true rfl⟩)))
(.reject ⟨26, of_decide_eq_true rfl⟩)))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨475, of_decide_eq_true rfl⟩)
(.reject ⟨2071, of_decide_eq_true rfl⟩))
(.reject ⟨782, of_decide_eq_true rfl⟩))
(.reject ⟨2069, of_decide_eq_true rfl⟩)))
(.reject ⟨26, of_decide_eq_true rfl⟩))))
(.reject ⟨2074, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨16, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨544, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨768, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨498, of_decide_eq_true rfl⟩)
(.reject ⟨2069, of_decide_eq_true rfl⟩)))
(.reject ⟨26, of_decide_eq_true rfl⟩))))))))))))))))))
(.reject ⟨2310, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩)))))
(.reject ⟨1018, of_decide_eq_true rfl⟩))))
(.reject ⟨380, of_decide_eq_true rfl⟩))))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨491, of_decide_eq_true rfl⟩))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨410, of_decide_eq_true rfl⟩))
(.reject ⟨409, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked439 : Certificate.checkMask projection candidates clauses 210307308117183826307130431229279945615092647631724784745455215707136060556835350498096496225 48889479030473229356740491088904898180075095364649650012751917933552080527142837405046882688 cert439 = true := by
  decide +kernel
/-- The coverage subtree at node 437; `checked437` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert437 : Certificate 307 501 3103 := .split ⟨134, of_decide_eq_true rfl⟩ cert438 cert439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked437 : Certificate.checkMask projection candidates clauses 210307308117183826307130431229279945615092647631724762967383732767074398900860474864930963041 48889479030473229356740491088904898180075095364649650012751917933552080527142837405046882688 cert437 = true := by
  exact Certificate.checkMask_split projection candidates clauses 210307308117183826307130431229279945615092647631724762967383732767074398900860474864930963041 48889479030473229356740491088904898180075095364649650012751917933552080527142837405046882688 210307308117183826307130431229279945615092647631724784745455215707136060556835350498096496225 48889479030473229356740491088904898180075095364649671790823400873613742183117713038212415872 ⟨134, of_decide_eq_true rfl⟩ cert438 cert439 (by decide +kernel) checked438 checked439
/-- The coverage subtree at node 435; `checked435` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert435 : Certificate 307 501 3103 := .split ⟨306, of_decide_eq_true rfl⟩ cert436 cert437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked435 : Certificate.checkMask projection candidates clauses 79937005631776716785949907171079743307798670437104842926670744008393995716006925669193530977 48889479030473229356740491088904898180075095364649650012751917933552080527142837405046882688 cert435 = true := by
  exact Certificate.checkMask_split projection candidates clauses 79937005631776716785949907171079743307798670437104842926670744008393995716006925669193530977 48889479030473229356740491088904898180075095364649650012751917933552080527142837405046882688 210307308117183826307130431229279945615092647631724762967383732767074398900860474864930963041 179259781515880338877921015147105100487369072559269570053464906692232483711996386600784314752 ⟨306, of_decide_eq_true rfl⟩ cert436 cert437 (by decide +kernel) checked436 checked437
/-- The coverage subtree at node 433; `checked433` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert433 : Certificate 307 501 3103 := .split ⟨305, of_decide_eq_true rfl⟩ cert434 cert435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked433 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889479030473229356740491088904898180075095364649650012751917933552080527142837405046882688 cert433 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889479030473229356740491088904898180075095364649650012751917933552080527142837405046882688 79937005631776716785949907171079743307798670437104842926670744008393995716006925669193530977 114074630273176784117330753118004999333722083961959610033108412312892282119569612002915598720 ⟨305, of_decide_eq_true rfl⟩ cert434 cert435 (by decide +kernel) checked434 checked435
/-- The coverage subtree at node 440; `checked440` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert440 : Certificate 307 501 3103 := (.reject ⟨2613, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked440 : Certificate.checkMask projection candidates clauses 14751862159748730928275928819827269448227308409422239114872334636303433079197291892158807649 48889471259797660453824207411057270885999468795022293804193832926302441571525696584212889984 cert440 = true := by
  decide +kernel
/-- The coverage subtree at node 432; `checked432` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert432 : Certificate 307 501 3103 := .split ⟨282, of_decide_eq_true rfl⟩ cert433 cert440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked432 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889471259797660453824207411057270885999468795022293804193832926302441571525696584212889984 cert432 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889471259797660453824207411057270885999468795022293804193832926302441571525696584212889984 14751862159748730928275928819827269448227308409422239114872334636303433079197291892158807649 48889479030473229356740491088904898180075095364649650012751917933552080527142837405046882688 ⟨282, of_decide_eq_true rfl⟩ cert433 cert440 (by decide +kernel) checked433 checked440
/-- The coverage subtree at node 441; `checked441` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert441 : Certificate 307 501 3103 := (.reject ⟨2536, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked441 : Certificate.checkMask projection candidates clauses 14751854404250262745873153508537938301210423297938686336409089638833578574665340799490506337 48889471244620559733310699044498974738940727336878490374098992916522657120440506856047198592 cert441 = true := by
  decide +kernel
/-- The coverage subtree at node 431; `checked431` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert431 : Certificate 307 501 3103 := .split ⟨273, of_decide_eq_true rfl⟩ cert432 cert441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked431 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889471244620559733310699044498974738940727336878490374098992916522657120440506856047198592 cert431 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889471244620559733310699044498974738940727336878490374098992916522657120440506856047198592 14751854404250262745873153508537938301210423297938686336409089638833578574665340799490506337 48889471259797660453824207411057270885999468795022293804193832926302441571525696584212889984 ⟨273, of_decide_eq_true rfl⟩ cert432 cert441 (by decide +kernel) checked432 checked441
/-- The coverage subtree at node 442; `checked442` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert442 : Certificate 307 501 3103 := (.reject ⟨2370, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked442 : Certificate.checkMask projection candidates clauses 14751854389073162929985342308512418900800002220169163009986004829370700681842526133146140257 48889471244620558828685001877966197992292406956504210270427237716205750562178131794225873280 cert442 = true := by
  decide +kernel
/-- The coverage subtree at node 430; `checked430` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert430 : Certificate 307 501 3103 := .split ⟨249, of_decide_eq_true rfl⟩ cert431 cert442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked430 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889471244620558828685001877966197992292406956504210270427237716205750562178131794225873280 cert430 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889471244620558828685001877966197992292406956504210270427237716205750562178131794225873280 14751854389073162929985342308512418900800002220169163009986004829370700681842526133146140257 48889471244620559733310699044498974738940727336878490374098992916522657120440506856047198592 ⟨249, of_decide_eq_true rfl⟩ cert431 cert442 (by decide +kernel) checked431 checked442
/-- The coverage subtree at node 443; `checked443` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert443 : Certificate 307 501 3103 := (.reject ⟨2362, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked443 : Certificate.checkMask projection candidates clauses 14751854389073162251516069433612836340813761934888452932232188429133020763145744836780146273 48889471244620558602528577586333003805630326861410640244509298916126523922612538028770541952 cert443 = true := by
  decide +kernel
/-- The coverage subtree at node 429; `checked429` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert429 : Certificate 307 501 3103 := .split ⟨247, of_decide_eq_true rfl⟩ cert430 cert443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked429 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889471244620558602528577586333003805630326861410640244509298916126523922612538028770541952 cert429 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889471244620558602528577586333003805630326861410640244509298916126523922612538028770541952 14751854389073162251516069433612836340813761934888452932232188429133020763145744836780146273 48889471244620558828685001877966197992292406956504210270427237716205750562178131794225873280 ⟨247, of_decide_eq_true rfl⟩ cert430 cert443 (by decide +kernel) checked430 checked443
/-- The coverage subtree at node 444; `checked444` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert444 : Certificate 307 501 3103 := (.reject ⟨2309, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked444 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642546470540301462430646051088579532945129977366350326972001 48889471244620558602528577586333003413311468399743092504772459965647372916215322749768384896 cert444 = true := by
  decide +kernel
/-- The coverage subtree at node 428; `checked428` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert428 : Certificate 307 501 3103 := .split ⟨188, of_decide_eq_true rfl⟩ cert429 cert444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked428 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889471244620558602528577586333003413311468399743092504772459965647372916215322749768384896 cert428 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889471244620558602528577586333003413311468399743092504772459965647372916215322749768384896 14751854389073162025359645141979642546470540301462430646051088579532945129977366350326972001 48889471244620558602528577586333003805630326861410640244509298916126523922612538028770541952 ⟨188, of_decide_eq_true rfl⟩ cert429 cert444 (by decide +kernel) checked429 checked444
/-- The coverage subtree at node 445; `checked445` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert445 : Certificate 307 501 3103 := (.reject ⟨1913, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked445 : Certificate.checkMask projection candidates clauses 14751869930424299831192212497674896742302934979049595323430419643553072034814432712992800353 48889455703269420796696010230637748825160215260488380087656289951148095004981041108100399488 cert445 = true := by
  decide +kernel
/-- The coverage subtree at node 427; `checked427` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert427 : Certificate 307 501 3103 := .split ⟨283, of_decide_eq_true rfl⟩ cert428 cert445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked427 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889455703269420796696010230637748825160215260488380087656289951148095004981041108100399488 cert427 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889455703269420796696010230637748825160215260488380087656289951148095004981041108100399488 14751869930424299831192212497674896742302934979049595323430419643553072034814432712992800353 48889471244620558602528577586333003413311468399743092504772459965647372916215322749768384896 ⟨283, of_decide_eq_true rfl⟩ cert428 cert445 (by decide +kernel) checked428 checked445
/-- The coverage subtree at node 446; `checked446` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert446 : Certificate 307 501 3103 := (.reject ⟨1909, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked446 : Certificate.checkMask projection candidates clauses 14751855360407608138224180601710595565911135160998302432384010254959998993032293673929064033 48889454731934974683831474770906795413400761939284960561586529325241890135528898505496150400 cert446 = true := by
  decide +kernel
/-- The coverage subtree at node 426; `checked426` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert426 : Certificate 307 501 3103 := .split ⟨279, of_decide_eq_true rfl⟩ cert427 cert446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked426 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889454731934974683831474770906795413400761939284960561586529325241890135528898505496150400 cert426 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889454731934974683831474770906795413400761939284960561586529325241890135528898505496150400 14751855360407608138224180601710595565911135160998302432384010254959998993032293673929064033 48889455703269420796696010230637748825160215260488380087656289951148095004981041108100399488 ⟨279, of_decide_eq_true rfl⟩ cert427 cert446 (by decide +kernel) checked427 checked446
/-- The coverage subtree at node 447; `checked447` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert447 : Certificate 307 501 3103 := (.reject ⟨2168, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked447 : Certificate.checkMask projection candidates clauses 14751854389073162025359658621952975729471579173302426416129586447626005393866391623129939553 48889454731934974683831461290933461838080864605777417051771192506669678865242657953691025792 cert447 = true := by
  decide +kernel
/-- The coverage subtree at node 425; `checked425` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert425 : Certificate 307 501 3103 := .split ⟨223, of_decide_eq_true rfl⟩ cert426 cert447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked425 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889454731934974683831461290933461838080864605777417051771192506669678865242657953691025792 cert425 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889454731934974683831461290933461838080864605777417051771192506669678865242657953691025792 14751854389073162025359658621952975729471579173302426416129586447626005393866391623129939553 48889454731934974683831474770906795413400761939284960561586529325241890135528898505496150400 ⟨223, of_decide_eq_true rfl⟩ cert426 cert447 (by decide +kernel) checked426 checked447
/-- The coverage subtree at node 448; `checked448` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert448 : Certificate 307 501 3103 := (.reject ⟨2028, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked448 : Certificate.checkMask projection candidates clauses 14751854389073162025414859112753966664451159886693099109933858500831157216021451265115209313 48889454731934974683776247320159137327781386558879200848151583634892315772801357759900631424 cert448 = true := by
  decide +kernel
/-- The coverage subtree at node 424; `checked424` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert424 : Certificate 307 501 3103 := .split ⟨235, of_decide_eq_true rfl⟩ cert425 cert448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked424 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889454731934974683776247320159137327781386558879200848151583634892315772801357759900631424 cert424 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889454731934974683776247320159137327781386558879200848151583634892315772801357759900631424 14751854389073162025414859112753966664451159886693099109933858500831157216021451265115209313 48889454731934974683831461290933461838080864605777417051771192506669678865242657953691025792 ⟨235, of_decide_eq_true rfl⟩ cert425 cert448 (by decide +kernel) checked425 checked448
/-- The coverage subtree at node 449; `checked449` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert449 : Certificate 307 501 3103 := (.reject ⟨458, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked449 : Certificate.checkMask projection candidates clauses 14751854389073393609538119774370489296121699215610589446283580910181873038748166897584094817 48889454731934743099597772687768290185811369183063494308182252353764236857633341933641351552 cert449 = true := by
  decide +kernel
/-- The coverage subtree at node 423; `checked423` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert423 : Certificate 307 501 3103 := .split ⟨257, of_decide_eq_true rfl⟩ cert424 cert449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked423 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889454731934743099597772687768290185811369183063494308182252353764236857633341933641351552 cert423 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889454731934743099597772687768290185811369183063494308182252353764236857633341933641351552 14751854389073393609538119774370489296121699215610589446283580910181873038748166897584094817 48889454731934974683776247320159137327781386558879200848151583634892315772801357759900631424 ⟨257, of_decide_eq_true rfl⟩ cert424 cert449 (by decide +kernel) checked424 checked449
/-- The coverage subtree at node 450; `checked450` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert450 : Certificate 307 501 3103 := (.reject ⟨1957, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked450 : Certificate.checkMask projection candidates clauses 14751885471775437637024779853370151330454188118304307740546589658052349946048714354660785761 48889423649232467487932637976377781009508862904554069473949912324765681035164778650305380736 cert450 = true := by
  decide +kernel
/-- The coverage subtree at node 422; `checked422` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert422 : Certificate 307 501 3103 := .split ⟨284, of_decide_eq_true rfl⟩ cert423 cert450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked422 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889423649232467487932637976377781009508862904554069473949912324765681035164778650305380736 cert422 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889423649232467487932637976377781009508862904554069473949912324765681035164778650305380736 14751885471775437637024779853370151330454188118304307740546589658052349946048714354660785761 48889454731934743099597772687768290185811369183063494308182252353764236857633341933641351552 ⟨284, of_decide_eq_true rfl⟩ cert423 cert450 (by decide +kernel) checked423 checked450
/-- The coverage subtree at node 451; `checked451` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert451 : Certificate 307 501 3103 := (.reject ⟨1916, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked451 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979742587779448026687104278945020951716451761267262495877021281 48889423649232467487932637976377680575881096717661848101319141002103023397477667225753174400 cert451 = true := by
  decide +kernel
/-- The coverage subtree at node 421; `checked421` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert421 : Certificate 307 501 3103 := .split ⟨196, of_decide_eq_true rfl⟩ cert422 cert451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked421 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889423649232467487932637976377680575881096717661848101319141002103023397477667225753174400 cert421 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889423649232467487932637976377680575881096717661848101319141002103023397477667225753174400 14751854389073162025359645141979742587779448026687104278945020951716451761267262495877021281 48889423649232467487932637976377781009508862904554069473949912324765681035164778650305380736 ⟨196, of_decide_eq_true rfl⟩ cert422 cert451 (by decide +kernel) checked422 checked451
/-- The coverage subtree at node 452; `checked452` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert452 : Certificate 307 501 3103 := (.reject ⟨1866, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked452 : Certificate.checkMask projection candidates clauses 14751854389073162477672493725246030527475842029982022958150127229212247402711338602235477601 48889423649232467035619789393111292202556936527474708049483263401944570118346479694842511744 cert452 = true := by
  decide +kernel
/-- The coverage subtree at node 420; `checked420` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert420 : Certificate 307 501 3103 := .split ⟨248, of_decide_eq_true rfl⟩ cert421 cert452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked420 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889423649232467035619789393111292202556936527474708049483263401944570118346479694842511744 cert420 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889423649232467035619789393111292202556936527474708049483263401944570118346479694842511744 14751854389073162477672493725246030527475842029982022958150127229212247402711338602235477601 48889423649232467487932637976377680575881096717661848101319141002103023397477667225753174400 ⟨248, of_decide_eq_true rfl⟩ cert421 cert452 (by decide +kernel) checked421 checked452
/-- The coverage subtree at node 418; `checked418` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert418 : Certificate 307 501 3103 := .split ⟨185, of_decide_eq_true rfl⟩ cert419 cert420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked418 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438847144760243900247780499161449545313 48889423649232467035619789393111292202556936527474708049483263401944570118346479694842511744 cert418 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438847144760243900247780499161449545313 48889423649232467035619789393111292202556936527474708049483263401944570118346479694842511744 14751854389073162025359645141979642154151681839794882906314249629053794123580151071324814945 48889423649232467035619789393111292251596793835183151516950368270754463994146131604717781376 ⟨185, of_decide_eq_true rfl⟩ cert419 cert420 (by decide +kernel) checked419 checked420
/-- The coverage subtree at node 416; `checked416` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert416 : Certificate 307 501 3103 := .split ⟨84, of_decide_eq_true rfl⟩ cert417 cert418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked416 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438847144760224557434666665094654246497 48889423649232467035619789393111292202556936527474708049483263401944570118346479694842511744 cert416 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438847144760224557434666665094654246497 48889423649232467035619789393111292202556936527474708049483263401944570118346479694842511744 14751854389073162025359645141979642105111824532086439438847144760243900247780499161449545313 48889423649232467035619789393111292202556936527474708049483263401963912931460313761637810560 ⟨84, of_decide_eq_true rfl⟩ cert417 cert418 (by decide +kernel) checked417 checked418
/-- The coverage subtree at node 414; `checked414` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert414 : Certificate 307 501 3103 := .split ⟨117, of_decide_eq_true rfl⟩ cert415 cert416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked414 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 48889423649232467035619789393111292202556936527474708049483263401944570118346479694842511744 cert414 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 48889423649232467035619789393111292202556936527474708049483263401944570118346479694842511744 14751854389073162025359645141979642105111824532086439438847144760224557434666665094654246497 48889423649232467035619789393111292202556936527474708049649416901417684602459455577377554816 ⟨117, of_decide_eq_true rfl⟩ cert415 cert416 (by decide +kernel) checked415 checked416
/-- The coverage subtree at node 453; `checked453` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert453 : Certificate 307 501 3103 := (.reject ⟨1609, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked453 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111830378092988762292664075490773815685767835849375329 48889423649232467035619789393111292202556930681468158725871590587205239253214401071112339840 cert453 = true := by
  decide +kernel
/-- The coverage subtree at node 413; `checked413` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert413 : Certificate 307 501 3103 := .split ⟨162, of_decide_eq_true rfl⟩ cert414 cert453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked413 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 48889423649232467035619789393111292202556930681468158725871590587205239253214401071112339840 cert413 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 48889423649232467035619789393111292202556930681468158725871590587205239253214401071112339840 14751854389073162025359645141979642105111830378092988762292664075490773815685767835849375329 48889423649232467035619789393111292202556936527474708049483263401944570118346479694842511744 ⟨162, of_decide_eq_true rfl⟩ cert414 cert453 (by decide +kernel) checked414 checked453
/-- The coverage subtree at node 454; `checked454` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert454 : Certificate 307 501 3103 := (.reject ⟨1425, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked454 : Certificate.checkMask projection candidates clauses 47344430010424939405654776156529692681935318830741419448859238450421543746767076511053561441 16296848027880689655324658378561241625733436382813178715693343397535138457001013772177981824 cert454 = true := by
  decide +kernel
/-- The coverage subtree at node 412; `checked412` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert412 : Certificate 307 501 3103 := .split ⟨304, of_decide_eq_true rfl⟩ cert413 cert454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked412 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 16296848027880689655324658378561241625733436382813178715693343397535138457001013772177981824 cert412 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 16296848027880689655324658378561241625733436382813178715693343397535138457001013772177981824 47344430010424939405654776156529692681935318830741419448859238450421543746767076511053561441 48889423649232467035619789393111292202556930681468158725871590587205239253214401071112339840 ⟨304, of_decide_eq_true rfl⟩ cert413 cert454 (by decide +kernel) checked413 checked454
/-- The coverage subtree at node 455; `checked455` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert455 : Certificate 307 501 3103 := (.reject ⟨1129, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked455 : Certificate.checkMask projection candidates clauses 14751854389073176499370799806504070051484950618074921097429074465821947882751690201260408417 16296848027880675181313503714036813679360310296824697056945260192464633524803012783036776832 cert455 = true := by
  decide +kernel
/-- The coverage subtree at node 411; `checked411` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert411 : Certificate 307 501 3103 := .split ⟨253, of_decide_eq_true rfl⟩ cert412 cert455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked411 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 16296848027880675181313503714036813679360310296824697056945260192464633524803012783036776832 cert411 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 16296848027880675181313503714036813679360310296824697056945260192464633524803012783036776832 14751854389073176499370799806504070051484950618074921097429074465821947882751690201260408417 16296848027880689655324658378561241625733436382813178715693343397535138457001013772177981824 ⟨253, of_decide_eq_true rfl⟩ cert412 cert455 (by decide +kernel) checked412 checked455
/-- The coverage subtree at node 456; `checked456` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert456 : Certificate 307 501 3103 := (.reject ⟨36, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked456 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979648382213559918767203274470414468417859052909133676153716321 16296848027880675181313503714036807402258574910143933221155836984798217422447568319002263936 cert456 = true := by
  decide +kernel
/-- The coverage subtree at node 410; `checked410` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert410 : Certificate 307 501 3103 := .split ⟨192, of_decide_eq_true rfl⟩ cert411 cert456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked410 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 16296848027880675181313503714036807402258574910143933221155836984798217422447568319002263936 cert410 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 16296848027880675181313503714036807402258574910143933221155836984798217422447568319002263936 14751854389073162025359645141979648382213559918767203274470414468417859052909133676153716321 16296848027880675181313503714036813679360310296824697056945260192464633524803012783036776832 ⟨192, of_decide_eq_true rfl⟩ cert411 cert456 (by decide +kernel) checked411 checked456
/-- The coverage subtree at node 457; `checked457` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert457 : Certificate 307 501 3103 := (.reject ⟨1550, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked457 : Certificate.checkMask projection candidates clauses 14751854874740385081791912871845118810991551192688149201715871573704545385279760513421327969 16296847542213452124881235984171330696378848249542223458120956671845114987721497017700139392 cert457 = true := by
  decide +kernel
/-- The coverage subtree at node 409; `checked409` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert409 : Certificate 307 501 3103 := .split ⟨278, of_decide_eq_true rfl⟩ cert410 cert457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked409 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 16296847542213452124881235984171330696378848249542223458120956671845114987721497017700139392 cert409 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 16296847542213452124881235984171330696378848249542223458120956671845114987721497017700139392 14751854874740385081791912871845118810991551192688149201715871573704545385279760513421327969 16296848027880675181313503714036807402258574910143933221155836984798217422447568319002263936 ⟨278, of_decide_eq_true rfl⟩ cert410 cert457 (by decide +kernel) checked410 checked457
/-- The coverage subtree at node 458; `checked458` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert458 : Certificate 307 501 3103 := (.reject ⟨1399, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked458 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105303386474694675545975784639145231598506031602392153697 16296847542213452124881235984171330696187286306933987350826163293451326339769154627427189120 cert458 = true := by
  decide +kernel
/-- The coverage subtree at node 408; `checked408` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert408 : Certificate 307 501 3103 := .split ⟨177, of_decide_eq_true rfl⟩ cert409 cert458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked408 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 16296847542213452124881235984171330696187286306933987350826163293451326339769154627427189120 cert408 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 16296847542213452124881235984171330696187286306933987350826163293451326339769154627427189120 14751854389073162025359645141979642105303386474694675545975784639145231598506031602392153697 16296847542213452124881235984171330696378848249542223458120956671845114987721497017700139392 ⟨177, of_decide_eq_true rfl⟩ cert409 cert458 (by decide +kernel) checked409 checked458
/-- The coverage subtree at node 459; `checked459` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert459 : Certificate 307 501 3103 := (.reject ⟨465, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked459 : Certificate.checkMask projection candidates clauses 14751854389076867372215239260233196376632102545137744078190291758800705593241942432267681377 16296847542209746778025641865917776424667008293882682711316862795402063697080901407278711168 cert459 = true := by
  decide +kernel
/-- The coverage subtree at node 407; `checked407` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert407 : Certificate 307 501 3103 := .split ⟨261, of_decide_eq_true rfl⟩ cert408 cert459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked407 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 16296847542209746778025641865917776424667008293882682711316862795402063697080901407278711168 cert407 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 16296847542209746778025641865917776424667008293882682711316862795402063697080901407278711168 14751854389076867372215239260233196376632102545137744078190291758800705593241942432267681377 16296847542213452124881235984171330696187286306933987350826163293451326339769154627427189120 ⟨261, of_decide_eq_true rfl⟩ cert408 cert459 (by decide +kernel) checked408 checked459
/-- The coverage subtree at node 460; `checked460` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert460 : Certificate 307 501 3103 := (.reject ⟨390, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked460 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553691411142458977 16296847542209746778025641865917776424667008293882682711316862795402063697080899208255455616 cert460 = true := by
  decide +kernel
/-- The coverage subtree at node 406; `checked406` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert406 : Certificate 307 501 3103 := .split ⟨41, of_decide_eq_true rfl⟩ cert407 cert460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked406 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 16296847542209746778025641865917776424667008293882682711316862795402063697080899208255455616 cert406 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 16296847542209746778025641865917776424667008293882682711316862795402063697080899208255455616 14751854389073162025359645141979642105111824532086439438680991260751442950553691411142458977 16296847542209746778025641865917776424667008293882682711316862795402063697080901407278711168 ⟨41, of_decide_eq_true rfl⟩ cert407 cert460 (by decide +kernel) checked407 checked460
/-- The coverage subtree at node 461; `checked461` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert461 : Certificate 307 501 3103 := (.reject ⟨516, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked461 : Certificate.checkMask projection candidates clauses 31048142199749050715507210649254667393523571681413929443770114855586493348660382861586382433 559731533858087878076358642751136255261144555192706227739200567013298974205558788276608 cert461 = true := by
  decide +kernel
/-- The coverage subtree at node 405; `checked405` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert405 : Certificate 307 501 3103 := .split ⟨303, of_decide_eq_true rfl⟩ cert406 cert461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked405 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358642751136255261144555192706227739200567013298974205558788276608 cert405 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358642751136255261144555192706227739200567013298974205558788276608 31048142199749050715507210649254667393523571681413929443770114855586493348660382861586382433 16296847542209746778025641865917776424667008293882682711316862795402063697080899208255455616 ⟨303, of_decide_eq_true rfl⟩ cert406 cert461 (by decide +kernel) checked406 checked461
/-- The coverage subtree at node 462; `checked462` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert462 : Certificate 307 501 3103 := (.reject ⟨1322, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked462 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086526550966923020998089574453191744781336161 559731533858087878076358642751136255261144555105593941807440320366675074703026126143872 cert462 = true := by
  decide +kernel
/-- The coverage subtree at node 404; `checked404` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert404 : Certificate 307 501 3103 := .split ⟨136, of_decide_eq_true rfl⟩ cert405 cert462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked404 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358642751136255261144555105593941807440320366675074703026126143872 cert404 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358642751136255261144555105593941807440320366675074703026126143872 14751854389073162025359645141979642105111824532086526550966923020998089574453191744781336161 559731533858087878076358642751136255261144555192706227739200567013298974205558788276608 ⟨136, of_decide_eq_true rfl⟩ cert405 cert462 (by decide +kernel) checked405 checked462
/-- The coverage subtree at node 463; `checked463` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert463 : Certificate 307 501 3103 := (.reject ⟨1237, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked463 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439778963358181689906413928296643887414881 559731533858087878076358642751136255261144555105253659440519381903211700095594357932416 cert463 = true := by
  decide +kernel
/-- The coverage subtree at node 403; `checked403` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert403 : Certificate 307 501 3103 := .split ⟨128, of_decide_eq_true rfl⟩ cert404 cert463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked403 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358642751136255261144555105253659440519381903211700095594357932416 cert403 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358642751136255261144555105253659440519381903211700095594357932416 14751854389073162025359645141979642105111824532086439778963358181689906413928296643887414881 559731533858087878076358642751136255261144555105593941807440320366675074703026126143872 ⟨128, of_decide_eq_true rfl⟩ cert404 cert463 (by decide +kernel) checked404 checked463
/-- The coverage subtree at node 464; `checked464` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert464 : Certificate 307 501 3103 := (.reject ⟨1208, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked464 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439449314815227030769933784145694361960033 559731533858087878076358642751136255261144555105243025616553102576228469639112115175808 cert464 = true := by
  decide +kernel
/-- The coverage subtree at node 402; `checked402` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert402 : Certificate 307 501 3103 := .split ⟨123, of_decide_eq_true rfl⟩ cert403 cert464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked402 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358642751136255261144555105243025616553102576228469639112115175808 cert402 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358642751136255261144555105243025616553102576228469639112115175808 14751854389073162025359645141979642105111824532086439449314815227030769933784145694361960033 559731533858087878076358642751136255261144555105253659440519381903211700095594357932416 ⟨123, of_decide_eq_true rfl⟩ cert403 cert464 (by decide +kernel) checked403 checked464
/-- The coverage subtree at node 465; `checked465` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert465 : Certificate 307 501 3103 := (.reject ⟨1202, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked465 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439443997903243891106442168917453240581729 559731533858087878076358642751136255261144555105237708704569962912736854410870993797504 cert465 = true := by
  decide +kernel
/-- The coverage subtree at node 401; `checked401` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert401 : Certificate 307 501 3103 := .split ⟨122, of_decide_eq_true rfl⟩ cert402 cert465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked401 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358642751136255261144555105237708704569962912736854410870993797504 cert401 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358642751136255261144555105237708704569962912736854410870993797504 14751854389073162025359645141979642105111824532086439443997903243891106442168917453240581729 559731533858087878076358642751136255261144555105243025616553102576228469639112115175808 ⟨122, of_decide_eq_true rfl⟩ cert402 cert465 (by decide +kernel) checked402 checked465
/-- The coverage subtree at node 466; `checked466` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert466 : Certificate 307 501 3103 := (.reject ⟨1157, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked466 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439439013298259697671918779640977189289569 559731533858087878076358642751136255261144555105237376397571016683768628459105923711360 cert466 = true := by
  decide +kernel
/-- The coverage subtree at node 400; `checked400` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert400 : Certificate 307 501 3103 := .split ⟨118, of_decide_eq_true rfl⟩ cert401 cert466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked400 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358642751136255261144555105237376397571016683768628459105923711360 cert400 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358642751136255261144555105237376397571016683768628459105923711360 14751854389073162025359645141979642105111824532086439439013298259697671918779640977189289569 559731533858087878076358642751136255261144555105237708704569962912736854410870993797504 ⟨118, of_decide_eq_true rfl⟩ cert401 cert466 (by decide +kernel) checked401 checked466
/-- The coverage subtree at node 467; `checked467` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert467 : Certificate 307 501 3103 := (.reject ⟨392, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked467 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141981249043156083522361981400773332423353965153547472004954504801 559731533858087878076358641144198211002154279563275284056408414161565634676313088409984 cert467 = true := by
  decide +kernel
/-- The coverage subtree at node 399; `checked399` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert399 : Certificate 307 501 3103 := .split ⟨200, of_decide_eq_true rfl⟩ cert400 cert467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked399 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144198211002154279563275284056408414161565634676313088409984 cert399 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144198211002154279563275284056408414161565634676313088409984 14751854389073162025359645141981249043156083522361981400773332423353965153547472004954504801 559731533858087878076358642751136255261144555105237376397571016683768628459105923711360 ⟨200, of_decide_eq_true rfl⟩ cert400 cert467 (by decide +kernel) checked400 checked467
/-- The coverage subtree at node 468; `checked468` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert468 : Certificate 307 501 3103 := (.reject ⟨1052, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked468 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438681011543161046602224113159370489441 559731533858087878076358641144198211002154279563275284036126004557913964252365837123968 cert468 = true := by
  decide +kernel
/-- The coverage subtree at node 398; `checked398` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert398 : Certificate 307 501 3103 := .split ⟨104, of_decide_eq_true rfl⟩ cert399 cert468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked398 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144198211002154279563275284036126004557913964252365837123968 cert398 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144198211002154279563275284036126004557913964252365837123968 14751854389073162025359645141979642105111824532086439438681011543161046602224113159370489441 559731533858087878076358641144198211002154279563275284056408414161565634676313088409984 ⟨104, of_decide_eq_true rfl⟩ cert399 cert468 (by decide +kernel) checked399 checked468
/-- The coverage subtree at node 469; `checked469` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert469 : Certificate 307 501 3103 := (.reject ⟨1024, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked469 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680993796052643407012492205525614177 559731533858087878076358641144198211002154279563275284033590703357457505449372430713216 cert469 = true := by
  decide +kernel
/-- The coverage subtree at node 397; `checked397` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert397 : Certificate 307 501 3103 := .split ⟨101, of_decide_eq_true rfl⟩ cert398 cert469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked397 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144198211002154279563275284033590703357457505449372430713216 cert397 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144198211002154279563275284033590703357457505449372430713216 14751854389073162025359645141979642105111824532086439438680993796052643407012492205525614177 559731533858087878076358641144198211002154279563275284036126004557913964252365837123968 ⟨101, of_decide_eq_true rfl⟩ cert398 cert469 (by decide +kernel) checked398 checked469
/-- The coverage subtree at node 470; `checked470` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert470 : Certificate 307 501 3103 := (.reject ⟨1009, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked470 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991419207767979082364399207104097 559731533858087878076358641144198211002154279563275284033432247032428976774185342812544 cert470 = true := by
  decide +kernel
/-- The coverage subtree at node 396; `checked396` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert396 : Certificate 307 501 3103 := .split ⟨97, of_decide_eq_true rfl⟩ cert397 cert470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked396 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144198211002154279563275284033432247032428976774185342812544 cert396 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144198211002154279563275284033432247032428976774185342812544 14751854389073162025359645141979642105111824532086439438680991419207767979082364399207104097 559731533858087878076358641144198211002154279563275284033590703357457505449372430713216 ⟨97, of_decide_eq_true rfl⟩ cert397 cert470 (by decide +kernel) checked397 checked470
/-- The coverage subtree at node 471; `checked471` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert471 : Certificate 307 501 3103 := (.reject ⟨460, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked471 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991339979605464818026805663153761 559731533858087878076358641144198211002154279563275284033353018869914712436591798862208 cert471 = true := by
  decide +kernel
/-- The coverage subtree at node 395; `checked395` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert395 : Certificate 307 501 3103 := .split ⟨96, of_decide_eq_true rfl⟩ cert396 cert471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked395 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144198211002154279563275284033353018869914712436591798862208 cert395 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144198211002154279563275284033353018869914712436591798862208 14751854389073162025359645141979642105111824532086439438680991339979605464818026805663153761 559731533858087878076358641144198211002154279563275284033432247032428976774185342812544 ⟨96, of_decide_eq_true rfl⟩ cert396 cert471 (by decide +kernel) checked396 checked471
/-- The coverage subtree at node 472; `checked472` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert472 : Certificate 307 501 3103 := (.reject ⟨987, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked472 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991300365524207685858008891178593 559731533858087878076358641144198211002154279563275284033313404788657580267795026887040 cert472 = true := by
  decide +kernel
/-- The coverage subtree at node 394; `checked394` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert394 : Certificate 307 501 3103 := .split ⟨95, of_decide_eq_true rfl⟩ cert395 cert472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked394 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144198211002154279563275284033313404788657580267795026887040 cert394 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144198211002154279563275284033313404788657580267795026887040 14751854389073162025359645141979642105111824532086439438680991300365524207685858008891178593 559731533858087878076358641144198211002154279563275284033353018869914712436591798862208 ⟨95, of_decide_eq_true rfl⟩ cert395 cert472 (by decide +kernel) checked395 checked472
/-- The coverage subtree at node 473; `checked473` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert473 : Certificate 307 501 3103 := (.reject ⟨983, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked473 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991270654963264836731411312197217 559731533858087878076358641144198211002154279563275284033303501268343297225595833893248 cert473 = true := by
  decide +kernel
/-- The coverage subtree at node 393; `checked393` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert393 : Certificate 307 501 3103 := .split ⟨93, of_decide_eq_true rfl⟩ cert394 cert473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked393 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144198211002154279563275284033303501268343297225595833893248 cert393 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144198211002154279563275284033303501268343297225595833893248 14751854389073162025359645141979642105111824532086439438680991270654963264836731411312197217 559731533858087878076358641144198211002154279563275284033313404788657580267795026887040 ⟨93, of_decide_eq_true rfl⟩ cert394 cert473 (by decide +kernel) checked394 checked473
/-- The coverage subtree at node 474; `checked474` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert474 : Certificate 307 501 3103 := (.reject ⟨328, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked474 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642129631753185940661172414543695156389888453515167056838241 559731533858087878076358641144173691073500425341541550480869096321405397399640896258432 cert474 = true := by
  decide +kernel
/-- The coverage subtree at node 392; `checked392` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert392 : Certificate 307 501 3103 := .split ⟨184, of_decide_eq_true rfl⟩ cert393 cert474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked392 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144173691073500425341541550480869096321405397399640896258432 cert392 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144173691073500425341541550480869096321405397399640896258432 14751854389073162025359645141979642129631753185940661172414543695156389888453515167056838241 559731533858087878076358641144198211002154279563275284033303501268343297225595833893248 ⟨184, of_decide_eq_true rfl⟩ cert393 cert474 (by decide +kernel) checked393 checked474
/-- The coverage subtree at node 475; `checked475` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert475 : Certificate 307 501 3103 := (.reject ⟨907, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked475 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260790128576781357345709801057 559731533858087878076358641144173691073500425341541550480869057635779169731507305660800 cert475 = true := by
  decide +kernel
/-- The coverage subtree at node 391; `checked391` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert391 : Certificate 307 501 3103 := .split ⟨85, of_decide_eq_true rfl⟩ cert392 cert475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked391 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144173691073500425341541550480869057635779169731507305660800 cert391 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144173691073500425341541550480869057635779169731507305660800 14751854389073162025359645141979642105111824532086439438680991260790128576781357345709801057 559731533858087878076358641144173691073500425341541550480869096321405397399640896258432 ⟨85, of_decide_eq_true rfl⟩ cert392 cert475 (by decide +kernel) checked392 checked475
/-- The coverage subtree at node 476; `checked476` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert476 : Certificate 307 501 3103 := (.reject ⟨901, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked476 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439441339447252321274696361303332679892577 559731533858087878076358641144173691073500425341538892024877487804033362117386744971648 cert476 = true := by
  decide +kernel
/-- The coverage subtree at node 390; `checked390` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert390 : Certificate 307 501 3103 := .split ⟨121, of_decide_eq_true rfl⟩ cert391 cert476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked390 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144173691073500425341538892024877487804033362117386744971648 cert390 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878076358641144173691073500425341538892024877487804033362117386744971648 14751854389073162025359645141979642105111824532086439441339447252321274696361303332679892577 559731533858087878076358641144173691073500425341541550480869057635779169731507305660800 ⟨121, of_decide_eq_true rfl⟩ cert391 cert476 (by decide +kernel) checked391 checked476
/-- The coverage subtree at node 477; `checked477` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert477 : Certificate 307 501 3103 := (.reject ⟨795, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked477 : Certificate.checkMask projection candidates clauses 14751854389073162025359646826976308802026811698774882377407908363072969359339469281094844001 559731533858087878074673644477476776086333736898600165107775166277624576337317769331072 cert477 = true := by
  decide +kernel
/-- The coverage subtree at node 389; `checked389` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert389 : Certificate 307 501 3103 := .split ⟨220, of_decide_eq_true rfl⟩ cert390 cert477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked389 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878074673644477476776086333736898600165107775166277624576337317769331072 cert389 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878074673644477476776086333736898600165107775166277624576337317769331072 14751854389073162025359646826976308802026811698774882377407908363072969359339469281094844001 559731533858087878076358641144173691073500425341538892024877487804033362117386744971648 ⟨220, of_decide_eq_true rfl⟩ cert390 cert477 (by decide +kernel) checked390 checked477
/-- The coverage subtree at node 478; `checked478` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert478 : Certificate 307 501 3103 := (.reject ⟨748, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked478 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751447672920172081764417121 559731533858087878074673644477476776086333736898600165107775166272902209854448124117376 cert478 = true := by
  decide +kernel
/-- The coverage subtree at node 388; `checked388` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert388 : Certificate 307 501 3103 := .split ⟨72, of_decide_eq_true rfl⟩ cert389 cert478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked388 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878074673644477476776086333736898600165107775166272902209854448124117376 cert388 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878074673644477476776086333736898600165107775166272902209854448124117376 14751854389073162025359645141979642105111824532086439438680991260751447672920172081764417121 559731533858087878074673644477476776086333736898600165107775166277624576337317769331072 ⟨72, of_decide_eq_true rfl⟩ cert389 cert478 (by decide +kernel) checked389 checked478
/-- The coverage subtree at node 479; `checked479` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert479 : Certificate 307 501 3103 := (.reject ⟨660, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked479 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751443098127641801795616353 559731533858087878074673644477476776086333736898600165107775166272754635901858447704448 cert479 = true := by
  decide +kernel
/-- The coverage subtree at node 387; `checked387` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert387 : Certificate 307 501 3103 := .split ⟨67, of_decide_eq_true rfl⟩ cert388 cert479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked387 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878074673644477476776086333736898600165107775166272754635901858447704448 cert387 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878074673644477476776086333736898600165107775166272754635901858447704448 14751854389073162025359645141979642105111824532086439438680991260751443098127641801795616353 559731533858087878074673644477476776086333736898600165107775166272902209854448124117376 ⟨67, of_decide_eq_true rfl⟩ cert388 cert479 (by decide +kernel) checked388 checked479
/-- The coverage subtree at node 480; `checked480` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert480 : Certificate 307 501 3103 := (.reject ⟨596, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked480 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442951706610716726050401 559731533858087878074673644477476776086333736898600165107775166272753482980353840857472 cert480 = true := by
  decide +kernel
/-- The coverage subtree at node 386; `checked386` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert386 : Certificate 307 501 3103 := .split ⟨60, of_decide_eq_true rfl⟩ cert387 cert480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked386 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878074673644477476776086333736898600165107775166272753482980353840857472 cert386 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878074673644477476776086333736898600165107775166272753482980353840857472 14751854389073162025359645141979642105111824532086439438680991260751442951706610716726050401 559731533858087878074673644477476776086333736898600165107775166272754635901858447704448 ⟨60, of_decide_eq_true rfl⟩ cert387 cert480 (by decide +kernel) checked387 checked480
/-- The coverage subtree at node 481; `checked481` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert481 : Certificate 307 501 3103 := (.reject ⟨552, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked481 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979842972367356905870882183942533906076758225927912061223616097 559731533858087878074673644276609520553959952455854903565129840957478108757504736444800 cert481 = true := by
  decide +kernel
/-- The coverage subtree at node 385; `checked385` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert385 : Certificate 307 501 3103 := .split ⟨197, of_decide_eq_true rfl⟩ cert386 cert481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked385 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878074673644276609520553959952455854903565129840957478108757504736444800 cert385 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 559731533858087878074673644276609520553959952455854903565129840957478108757504736444800 14751854389073162025359645141979842972367356905870882183942533906076758225927912061223616097 559731533858087878074673644477476776086333736898600165107775166272753482980353840857472 ⟨197, of_decide_eq_true rfl⟩ cert386 cert481 (by decide +kernel) checked386 checked481
/-- The coverage subtree at node 482; `checked482` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert482 : Certificate 307 501 3103 := (.reject ⟨381, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked482 : Certificate.checkMask projection candidates clauses 14752351712309571812001800524227788925951924988237236786398431724728336110050701745494736481 62408297448301235919291396129788680453503801658507186124665864064318611744971360911744 cert482 = true := by
  decide +kernel
/-- The coverage subtree at node 384; `checked384` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert384 : Certificate 307 501 3103 := .split ⟨288, of_decide_eq_true rfl⟩ cert385 cert482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked384 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 62408297448301235919291396129788680453503801658507186124665864064318611744971360911744 cert384 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 62408297448301235919291396129788680453503801658507186124665864064318611744971360911744 14752351712309571812001800524227788925951924988237236786398431724728336110050701745494736481 559731533858087878074673644276609520553959952455854903565129840957478108757504736444800 ⟨288, of_decide_eq_true rfl⟩ cert385 cert482 (by decide +kernel) checked385 checked482
/-- The coverage subtree at node 483; `checked483` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert483 : Certificate 307 501 3103 := (.reject ⟨582, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked483 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260761114357110606245516852833 62408297448301235919291396129788680453503801658507186124665854392912054827937963262336 cert483 = true := by
  decide +kernel
/-- The coverage subtree at node 383; `checked383` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert383 : Certificate 307 501 3103 := .split ⟨83, of_decide_eq_true rfl⟩ cert384 cert483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked383 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 62408297448301235919291396129788680453503801658507186124665854392912054827937963262336 cert383 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 62408297448301235919291396129788680453503801658507186124665854392912054827937963262336 14751854389073162025359645141979642105111824532086439438680991260761114357110606245516852833 62408297448301235919291396129788680453503801658507186124665864064318611744971360911744 ⟨83, of_decide_eq_true rfl⟩ cert384 cert483 (by decide +kernel) checked384 checked483
/-- The coverage subtree at node 484; `checked484` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert484 : Certificate 307 501 3103 := (.reject ⟨446, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked484 : Certificate.checkMask projection candidates clauses 14751916554477713248689914564760660457716837089105289107145671318748554595490815778791145057 242892897077905649868615111436075440946782808838721444607857281267117701371291320704 cert484 = true := by
  decide +kernel
/-- The coverage subtree at node 382; `checked382` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert382 : Certificate 307 501 3103 := .split ⟨285, of_decide_eq_true rfl⟩ cert383 cert484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked382 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 242892897077905649868615111436075440946782808838721444607857281267117701371291320704 cert382 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 242892897077905649868615111436075440946782808838721444607857281267117701371291320704 14751916554477713248689914564760660457716837089105289107145671318748554595490815778791145057 62408297448301235919291396129788680453503801658507186124665854392912054827937963262336 ⟨285, of_decide_eq_true rfl⟩ cert383 cert484 (by decide +kernel) checked383 checked484
/-- The coverage subtree at node 485; `checked485` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert485 : Certificate 307 501 3103 := (.reject ⟨393, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked485 : Certificate.checkMask projection candidates clauses 14751854389073162025359645143625146662433030574241408621238341765734178816187269075467812449 242892897077905649866969606878754234904627839656164094102874545401484121507942711680 cert485 = true := by
  decide +kernel
/-- The coverage subtree at node 381; `checked381` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert381 : Certificate 307 501 3103 := .split ⟨210, of_decide_eq_true rfl⟩ cert382 cert485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked381 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 242892897077905649866969606878754234904627839656164094102874545401484121507942711680 cert381 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 242892897077905649866969606878754234904627839656164094102874545401484121507942711680 14751854389073162025359645143625146662433030574241408621238341765734178816187269075467812449 242892897077905649868615111436075440946782808838721444607857281267117701371291320704 ⟨210, of_decide_eq_true rfl⟩ cert382 cert485 (by decide +kernel) checked382 checked485
/-- The coverage subtree at node 486; `checked486` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert486 : Certificate 307 501 3103 := (.reject ⟨48, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked486 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203553 242892897077905649866969606878754234904627839656164094102874545401484121507942711552 cert486 = true := by
  decide +kernel
/-- The coverage subtree at node 380; `checked380` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert380 : Certificate 307 501 3103 := .split ⟨7, of_decide_eq_true rfl⟩ cert381 cert486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked380 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 242892897077905649866969606878754234904627839656164094102874545401484121507942711552 cert380 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 242892897077905649866969606878754234904627839656164094102874545401484121507942711552 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203553 242892897077905649866969606878754234904627839656164094102874545401484121507942711680 ⟨7, of_decide_eq_true rfl⟩ cert381 cert486 (by decide +kernel) checked381 checked486
/-- The coverage subtree at node 487; `checked487` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert487 : Certificate 307 501 3103 := (.reject ⟨165, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked487 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212120252001 242892897077905649866969606878754234904627839656164094102874545401484121507941662976 cert487 = true := by
  decide +kernel
/-- The coverage subtree at node 379; `checked379` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert379 : Certificate 307 501 3103 := .split ⟨20, of_decide_eq_true rfl⟩ cert380 cert487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked379 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 242892897077905649866969606878754234904627839656164094102874545401484121507941662976 cert379 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 242892897077905649866969606878754234904627839656164094102874545401484121507941662976 14751854389073162025359645141979642105111824532086439438680991260751442950553689212120252001 242892897077905649866969606878754234904627839656164094102874545401484121507942711552 ⟨20, of_decide_eq_true rfl⟩ cert380 cert487 (by decide +kernel) checked380 checked487
/-- The coverage subtree at node 488; `checked488` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert488 : Certificate 307 501 3103 := (.reject ⟨279, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked488 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212186312289 242892897077905649866969606878754234904627839656164094102874545401484121507874554112 cert488 = true := by
  decide +kernel
/-- The coverage subtree at node 378; `checked378` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert378 : Certificate 307 501 3103 := .split ⟨26, of_decide_eq_true rfl⟩ cert379 cert488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked378 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 242892897077905649866969606878754234904627839656164094102874545401484121507874554112 cert378 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 242892897077905649866969606878754234904627839656164094102874545401484121507874554112 14751854389073162025359645141979642105111824532086439438680991260751442950553689212186312289 242892897077905649866969606878754234904627839656164094102874545401484121507941662976 ⟨26, of_decide_eq_true rfl⟩ cert379 cert488 (by decide +kernel) checked379 checked488
/-- The coverage subtree at node 489; `checked489` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert489 : Certificate 307 501 3103 := (.reject ⟨194, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked489 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212123397729 242892897077905649866969606878754234904627839656164094102874545401484121507870359808 cert489 = true := by
  decide +kernel
/-- The coverage subtree at node 377; `checked377` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert377 : Certificate 307 501 3103 := .split ⟨22, of_decide_eq_true rfl⟩ cert378 cert489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked377 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 242892897077905649866969606878754234904627839656164094102874545401484121507870359808 cert377 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 242892897077905649866969606878754234904627839656164094102874545401484121507870359808 14751854389073162025359645141979642105111824532086439438680991260751442950553689212123397729 242892897077905649866969606878754234904627839656164094102874545401484121507874554112 ⟨22, of_decide_eq_true rfl⟩ cert378 cert489 (by decide +kernel) checked378 checked489
/-- The coverage subtree at node 490; `checked490` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert490 : Certificate 307 501 3103 := (.reject ⟨514, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked490 : Certificate.checkMask projection candidates clauses 14751854631906773553575779006912380458051687862387294320198431417227994167916724862770265697 59285549689516002036868525814371574326984774646653946397994184121085857219297536 cert490 = true := by
  decide +kernel
/-- The coverage subtree at node 376; `checked376` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert376 : Certificate 307 501 3103 := .split ⟨277, of_decide_eq_true rfl⟩ cert377 cert490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked376 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 59285549689516002036868525814371574326984774646653946397994184121085857219297536 cert376 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 59285549689516002036868525814371574326984774646653946397994184121085857219297536 14751854631906773553575779006912380458051687862387294320198431417227994167916724862770265697 242892897077905649866969606878754234904627839656164094102874545401484121507870359808 ⟨277, of_decide_eq_true rfl⟩ cert377 cert490 (by decide +kernel) checked377 checked490
/-- The coverage subtree at node 491; `checked491` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert491 : Certificate 307 501 3103 := (.reject ⟨511, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked491 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439459948639193310096917014602176604716641 59285549689516002036868525814371574326984753379006013839340217660172892733784320 cert491 = true := by
  decide +kernel
/-- The coverage subtree at node 375; `checked375` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert375 : Certificate 307 501 3103 := .split ⟨124, of_decide_eq_true rfl⟩ cert376 cert491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked375 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 59285549689516002036868525814371574326984753379006013839340217660172892733784320 cert375 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 59285549689516002036868525814371574326984753379006013839340217660172892733784320 14751854389073162025359645141979642105111824532086439459948639193310096917014602176604716641 59285549689516002036868525814371574326984774646653946397994184121085857219297536 ⟨124, of_decide_eq_true rfl⟩ cert376 cert491 (by decide +kernel) checked376 checked491
/-- The coverage subtree at node 373; `checked373` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert373 : Certificate 307 501 3103 := .split ⟨19, of_decide_eq_true rfl⟩ cert374 cert375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked373 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212118679137 59285549689516002036868525814371574326984753379006013839340217660172892733784320 cert373 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212118679137 59285549689516002036868525814371574326984753379006013839340217660172892733784320 14751854389073162025359645141979642105111824532086439438680991260751442950553689212119203425 59285549689516002036868525814371574326984753379006013839340217660172892734308608 ⟨19, of_decide_eq_true rfl⟩ cert374 cert375 (by decide +kernel) checked374 checked375
/-- The coverage subtree at node 371; `checked371` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert371 : Certificate 307 501 3103 := .split ⟨18, of_decide_eq_true rfl⟩ cert372 cert373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked371 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212118416993 59285549689516002036868525814371574326984753379006013839340217660172892733784320 cert371 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212118416993 59285549689516002036868525814371574326984753379006013839340217660172892733784320 14751854389073162025359645141979642105111824532086439438680991260751442950553689212118679137 59285549689516002036868525814371574326984753379006013839340217660172892734046464 ⟨18, of_decide_eq_true rfl⟩ cert372 cert373 (by decide +kernel) checked372 checked373
/-- The coverage subtree at node 492; `checked492` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert492 : Certificate 307 501 3103 := (.reject ⟨403, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked492 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751444131145309929529720417 59285549689516002036868525814371574326984753379006013839339037068552175322480896 cert492 = true := by
  decide +kernel
/-- The coverage subtree at node 370; `checked370` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert370 : Certificate 307 501 3103 := .split ⟨70, of_decide_eq_true rfl⟩ cert371 cert492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked370 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212118416993 59285549689516002036868525814371574326984753379006013839339037068552175322480896 cert370 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689212118416993 59285549689516002036868525814371574326984753379006013839339037068552175322480896 14751854389073162025359645141979642105111824532086439438680991260751444131145309929529720417 59285549689516002036868525814371574326984753379006013839340217660172892733784320 ⟨70, of_decide_eq_true rfl⟩ cert371 cert492 (by decide +kernel) checked371 checked492
/-- The coverage subtree at node 368; `checked368` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert368 : Certificate 307 501 3103 := .split ⟨31, of_decide_eq_true rfl⟩ cert369 cert370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked368 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689209970933345 59285549689516002036868525814371574326984753379006013839339037068552175322480896 cert368 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689209970933345 59285549689516002036868525814371574326984753379006013839339037068552175322480896 14751854389073162025359645141979642105111824532086439438680991260751442950553689212118416993 59285549689516002036868525814371574326984753379006013839339037068552177469964544 ⟨31, of_decide_eq_true rfl⟩ cert369 cert370 (by decide +kernel) checked369 checked370
/-- The coverage subtree at node 493; `checked493` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert493 : Certificate 307 501 3103 := (.reject ⟨202, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked493 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689209987710561 59285549689516002036868525814371574326984753379006013839339037068552175305703680 cert493 = true := by
  decide +kernel
/-- The coverage subtree at node 367; `checked367` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert367 : Certificate 307 501 3103 := .split ⟨24, of_decide_eq_true rfl⟩ cert368 cert493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked367 : Certificate.checkMask projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689209970933345 59285549689516002036868525814371574326984753379006013839339037068552175305703680 cert367 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359645141979642105111824532086439438680991260751442950553689209970933345 59285549689516002036868525814371574326984753379006013839339037068552175305703680 14751854389073162025359645141979642105111824532086439438680991260751442950553689209987710561 59285549689516002036868525814371574326984753379006013839339037068552175322480896 ⟨24, of_decide_eq_true rfl⟩ cert368 cert493 (by decide +kernel) checked368 checked493
/-- The coverage subtree at node 365; `checked365` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert365 : Certificate 307 501 3103 := .split ⟨224, of_decide_eq_true rfl⟩ cert366 cert367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked365 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352419050317623607020409981208106360684129 59285549689516002036868525814371574326984753379006013839339037068552175305703680 cert365 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359618182032974954472029865071352419050317623607020409981208106360684129 59285549689516002036868525814371574326984753379006013839339037068552175305703680 14751854389073162025359645141979642105111824532086439438680991260751442950553689209970933345 59285549689542961983535676454166241342071773009679650983761577641033278915952896 ⟨224, of_decide_eq_true rfl⟩ cert366 cert367 (by decide +kernel) checked366 checked367
/-- The coverage subtree at node 494; `checked494` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert494 : Certificate 307 501 3103 := (.reject ⟨170, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked494 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071395975193283503730343721930959372691750497 59285549689516002036868525814371574326941197236040133716015725118800908974637312 cert494 = true := by
  decide +kernel
/-- The coverage subtree at node 364; `checked364` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert364 : Certificate 307 501 3103 := .split ⟨135, of_decide_eq_true rfl⟩ cert365 cert494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked364 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352419050317623607020409981208106360684129 59285549689516002036868525814371574326941197236040133716015725118800908974637312 cert364 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359618182032974954472029865071352419050317623607020409981208106360684129 59285549689516002036868525814371574326941197236040133716015725118800908974637312 14751854389073162025359618182032974954472029865071395975193283503730343721930959372691750497 59285549689516002036868525814371574326984753379006013839339037068552175305703680 ⟨135, of_decide_eq_true rfl⟩ cert365 cert494 (by decide +kernel) checked365 checked494
/-- The coverage subtree at node 495; `checked495` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert495 : Certificate 307 501 3103 := (.reject ⟨159, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked495 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352419050317623607020409981208106360749665 59285549689516002036868525814371574326941197236040133716015725118800908974571776 cert495 = true := by
  decide +kernel
/-- The coverage subtree at node 363; `checked363` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert363 : Certificate 307 501 3103 := .split ⟨16, of_decide_eq_true rfl⟩ cert364 cert495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked363 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352419050317623607020409981208106360684129 59285549689516002036868525814371574326941197236040133716015725118800908974571776 cert363 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359618182032974954472029865071352419050317623607020409981208106360684129 59285549689516002036868525814371574326941197236040133716015725118800908974571776 14751854389073162025359618182032974954472029865071352419050317623607020409981208106360749665 59285549689516002036868525814371574326941197236040133716015725118800908974637312 ⟨16, of_decide_eq_true rfl⟩ cert364 cert495 (by decide +kernel) checked364 checked495
/-- The coverage subtree at node 496; `checked496` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert496 : Certificate 307 501 3103 := (.reject ⟨146, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked496 : Certificate.checkMask projection candidates clauses 14751854389073162025359624922019641742131978531825124173957986032893126045124328382263246433 59285549689509262050201738154422907573169442328371724429910089975680633072009472 cert496 = true := by
  decide +kernel
/-- The coverage subtree at node 362; `checked362` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert362 : Certificate 307 501 3103 := .split ⟨222, of_decide_eq_true rfl⟩ cert363 cert496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked362 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352419050317623607020409981208106360684129 59285549689509262050201738154422907573169442328371724429910089975680633072009472 cert362 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359618182032974954472029865071352419050317623607020409981208106360684129 59285549689509262050201738154422907573169442328371724429910089975680633072009472 14751854389073162025359624922019641742131978531825124173957986032893126045124328382263246433 59285549689516002036868525814371574326941197236040133716015725118800908974571776 ⟨222, of_decide_eq_true rfl⟩ cert363 cert496 (by decide +kernel) checked363 checked496
/-- The coverage subtree at node 497; `checked497` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert497 : Certificate 307 501 3103 := (.reject ⟨145, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked497 : Certificate.checkMask projection candidates clauses 14751854389073162025359621552026308348302004198448238296504151828250073227552768244311965281 59285549689505892056868344324448574196283564874537519786857272404120495120728320 cert497 = true := by
  decide +kernel
/-- The coverage subtree at node 361; `checked361` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert361 : Certificate 307 501 3103 := .split ⟨221, of_decide_eq_true rfl⟩ cert362 cert497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked361 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352419050317623607020409981208106360684129 59285549689505892056868344324448574196283564874537519786857272404120495120728320 cert361 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359618182032974954472029865071352419050317623607020409981208106360684129 59285549689505892056868344324448574196283564874537519786857272404120495120728320 14751854389073162025359621552026308348302004198448238296504151828250073227552768244311965281 59285549689509262050201738154422907573169442328371724429910089975680633072009472 ⟨221, of_decide_eq_true rfl⟩ cert362 cert497 (by decide +kernel) checked362 checked497
/-- The coverage subtree at node 359; `checked359` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert359 : Certificate 307 501 3103 := .split ⟨125, of_decide_eq_true rfl⟩ cert360 cert361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked359 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352376515021758489712477059382177389657697 59285549689505892056868344324448574196283564874537519786857272404120495120728320 cert359 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359618182032974954472029865071352376515021758489712477059382177389657697 59285549689505892056868344324448574196283564874537519786857272404120495120728320 14751854389073162025359618182032974954472029865071352419050317623607020409981208106360684129 59285549689505892056868344324448574196283607409833384904165205325946424091754752 ⟨125, of_decide_eq_true rfl⟩ cert360 cert361 (by decide +kernel) checked360 checked361
/-- The coverage subtree at node 498; `checked498` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert498 : Certificate 307 501 3103 := (.reject ⟨143, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked498 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472030230446761709240751309410920656130137091372793441 59285549689505892056868344324448208820874232148807968865649093333365581137592576 cert498 = true := by
  decide +kernel
/-- The coverage subtree at node 358; `checked358` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert358 : Certificate 307 501 3103 := .split ⟨158, of_decide_eq_true rfl⟩ cert359 cert498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked358 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352376515021758489712477059382177389657697 59285549689505892056868344324448208820874232148807968865649093333365581137592576 cert358 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359618182032974954472029865071352376515021758489712477059382177389657697 59285549689505892056868344324448208820874232148807968865649093333365581137592576 14751854389073162025359618182032974954472030230446761709240751309410920656130137091372793441 59285549689505892056868344324448574196283564874537519786857272404120495120728320 ⟨158, of_decide_eq_true rfl⟩ cert359 cert498 (by decide +kernel) checked359 checked498
/-- The coverage subtree at node 499; `checked499` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert499 : Certificate 307 501 3103 := (.reject ⟨142, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked499 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352376515021758489712477059382185979592289 59285549689505892056868344324448208820874232148807968865649093333365572547657984 cert499 = true := by
  decide +kernel
/-- The coverage subtree at node 357; `checked357` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert357 : Certificate 307 501 3103 := .split ⟨33, of_decide_eq_true rfl⟩ cert358 cert499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked357 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352376515021758489712477059382177389657697 59285549689505892056868344324448208820874232148807968865649093333365572547657984 cert357 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359618182032974954472029865071352376515021758489712477059382177389657697 59285549689505892056868344324448208820874232148807968865649093333365572547657984 14751854389073162025359618182032974954472029865071352376515021758489712477059382185979592289 59285549689505892056868344324448208820874232148807968865649093333365581137592576 ⟨33, of_decide_eq_true rfl⟩ cert358 cert499 (by decide +kernel) checked358 checked499
/-- The coverage subtree at node 500; `checked500` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert500 : Certificate 307 501 3103 := (.reject ⟨101, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked500 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352376515021758489712477059382177389674081 59285549689505892056868344324448208820874232148807968865649093333365572547641600 cert500 = true := by
  decide +kernel
/-- The coverage subtree at node 356; `checked356` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert356 : Certificate 307 501 3103 := .split ⟨14, of_decide_eq_true rfl⟩ cert357 cert500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked356 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352376515021758489712477059382177389657697 59285549689505892056868344324448208820874232148807968865649093333365572547641600 cert356 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359618182032974954472029865071352376515021758489712477059382177389657697 59285549689505892056868344324448208820874232148807968865649093333365572547641600 14751854389073162025359618182032974954472029865071352376515021758489712477059382177389674081 59285549689505892056868344324448208820874232148807968865649093333365572547657984 ⟨14, of_decide_eq_true rfl⟩ cert357 cert500 (by decide +kernel) checked357 checked500
/-- The coverage subtree at node 501; `checked501` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert501 : Certificate 307 501 3103 := (.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨2, of_decide_eq_true rfl⟩
(.reject ⟨209, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨214, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨216, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.reject ⟨223, of_decide_eq_true rfl⟩)
(.split ⟨173, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨228, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨231, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨257, of_decide_eq_true rfl⟩
(.reject ⟨234, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨259, of_decide_eq_true rfl⟩)
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨260, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨294, of_decide_eq_true rfl⟩)
(.split ⟨261, of_decide_eq_true rfl⟩
(.reject ⟨302, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨303, of_decide_eq_true rfl⟩)
(.split ⟨222, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.reject ⟨458, of_decide_eq_true rfl⟩)
(.split ⟨303, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨153, of_decide_eq_true rfl⟩
(.reject ⟨415, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨474, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨493, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨496, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨275, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨282, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨587, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨395, of_decide_eq_true rfl⟩)
(.split ⟨196, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨623, of_decide_eq_true rfl⟩)
(.split ⟨158, of_decide_eq_true rfl⟩
(.reject ⟨628, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨192, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨259, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨254, of_decide_eq_true rfl⟩
(.reject ⟨351, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨864, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨870, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨871, of_decide_eq_true rfl⟩)
(.split ⟨249, of_decide_eq_true rfl⟩
(.reject ⟨475, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.reject ⟨872, of_decide_eq_true rfl⟩)
(.split ⟨162, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨197, of_decide_eq_true rfl⟩
(.reject ⟨880, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨651, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨165, of_decide_eq_true rfl⟩)
(.split ⟨223, of_decide_eq_true rfl⟩
(.reject ⟨277, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨279, of_decide_eq_true rfl⟩)
(.split ⟨304, of_decide_eq_true rfl⟩
(.reject ⟨191, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨193, of_decide_eq_true rfl⟩)
(.split ⟨279, of_decide_eq_true rfl⟩
(.reject ⟨195, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨784, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨785, of_decide_eq_true rfl⟩)
(.split ⟨283, of_decide_eq_true rfl⟩
(.reject ⟨887, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨907, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨908, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨949, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨950, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨989, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨1029, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨1037, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨1053, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨288, of_decide_eq_true rfl⟩
(.reject ⟨1272, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨1284, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨1296, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.reject ⟨1461, of_decide_eq_true rfl⟩)
(.split ⟨227, of_decide_eq_true rfl⟩
(.reject ⟨1463, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1520, of_decide_eq_true rfl⟩)
(.split ⟨286, of_decide_eq_true rfl⟩
(.reject ⟨1531, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨1567, of_decide_eq_true rfl⟩)
(.split ⟨161, of_decide_eq_true rfl⟩
(.reject ⟨1651, of_decide_eq_true rfl⟩)
(.split ⟨160, of_decide_eq_true rfl⟩
(.reject ⟨1597, of_decide_eq_true rfl⟩)
(.split ⟨166, of_decide_eq_true rfl⟩
(.reject ⟨1652, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1648, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1659, of_decide_eq_true rfl⟩)
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨1694, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1711, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.reject ⟨1854, of_decide_eq_true rfl⟩)
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨1957, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨2439, of_decide_eq_true rfl⟩)
(.split ⟨220, of_decide_eq_true rfl⟩
(.reject ⟨2446, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨2452, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨2493, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨305, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨188, of_decide_eq_true rfl⟩
(.reject ⟨756, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨504, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.reject ⟨985, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.reject ⟨1667, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨1831, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨436, of_decide_eq_true rfl⟩)
(.reject ⟨2428, of_decide_eq_true rfl⟩))
(.reject ⟨2129, of_decide_eq_true rfl⟩))
(.reject ⟨2074, of_decide_eq_true rfl⟩))))
(.reject ⟨1310, of_decide_eq_true rfl⟩))
(.reject ⟨1207, of_decide_eq_true rfl⟩))
(.reject ⟨1199, of_decide_eq_true rfl⟩))))
(.reject ⟨1189, of_decide_eq_true rfl⟩))
(.reject ⟨789, of_decide_eq_true rfl⟩))
(.reject ⟨1095, of_decide_eq_true rfl⟩))))
(.reject ⟨717, of_decide_eq_true rfl⟩))
(.reject ⟨688, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨3, of_decide_eq_true rfl⟩))
(.reject ⟨481, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨7, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨482, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨19, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.reject ⟨542, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨500, of_decide_eq_true rfl⟩)
(.reject ⟨774, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨9, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨1780, of_decide_eq_true rfl⟩)))))))))))))))))))))))))
(.reject ⟨107, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))
(.reject ⟨749, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨361, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨287, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨226, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨162, of_decide_eq_true rfl⟩))
(.reject ⟨163, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked501 : Certificate.checkMask projection candidates clauses 14751854389132447575049124074089843298796478073892226608663829727277914760071433699765304929 77446810321314050171994368 cert501 = true := by
  decide +kernel
/-- The coverage subtree at node 355; `checked355` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert355 : Certificate 307 501 3103 := .split ⟨265, of_decide_eq_true rfl⟩ cert356 cert501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked355 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865071352376515021758489712477059382177389657697 77446810321314050171994368 cert355 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359618182032974954472029865071352376515021758489712477059382177389657697 77446810321314050171994368 14751854389132447575049124074089843298796478073892226608663829727277914760071433699765304929 59285549689505892056868344324448208820874232148807968865649093333365572547641600 ⟨265, of_decide_eq_true rfl⟩ cert356 cert501 (by decide +kernel) checked356 checked501
/-- The coverage subtree at node 353; `checked353` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert353 : Certificate 307 501 3103 := .split ⟨141, of_decide_eq_true rfl⟩ cert354 cert355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked353 : Certificate.checkMask projection candidates clauses 14751854389073162025359618182032974954472029865068564783365205430597020512275301132201410145 77446810321314050171994368 cert353 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162025359618182032974954472029865068564783365205430597020512275301132201410145 77446810321314050171994368 14751854389073162025359618182032974954472029865071352376515021758489712477059382177389657697 2787593149816327970138775105395095360241920 ⟨141, of_decide_eq_true rfl⟩ cert354 cert355 (by decide +kernel) checked354 checked355
/-- The coverage subtree at node 351; `checked351` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert351 : Certificate 307 501 3103 := .split ⟨239, of_decide_eq_true rfl⟩ cert352 cert353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked351 : Certificate.checkMask projection candidates clauses 14751854389073162024476194649643782789680381114697105525451463482159211033214498031555100257 77446810321314050171994368 cert351 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073162024476194649643782789680381114697105525451463482159211033214498031555100257 77446810321314050171994368 14751854389073162025359618182032974954472029865068564783365205430597020512275301132201410145 883423532389192164791648750371459257913741948515256289382117150818304256 ⟨239, of_decide_eq_true rfl⟩ cert352 cert353 (by decide +kernel) checked352 checked353
/-- The coverage subtree at node 349; `checked349` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert349 : Certificate 307 501 3103 := .split ⟨244, of_decide_eq_true rfl⟩ cert350 cert351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked349 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633516347621102810409272211721132149307703268798810873183841 77446810321314050171994368 cert349 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073161996206641613189633516347621102810409272211721132149307703268798810873183841 77446810321314050171994368 14751854389073162024476194649643782789680381114697105525451463482159211033214498031555100257 28269553036454149273332760011886696253239742350087350140267013270853910784 ⟨244, of_decide_eq_true rfl⟩ cert350 cert351 (by decide +kernel) checked350 checked351
/-- The coverage subtree at node 347; `checked347` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert347 : Certificate 307 501 3103 := .split ⟨5, of_decide_eq_true rfl⟩ cert348 cert349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked347 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633516347621102810409272211721132149307703268798810873183809 77446810321314050171994368 cert347 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073161996206641613189633516347621102810409272211721132149307703268798810873183809 77446810321314050171994368 14751854389073161996206641613189633516347621102810409272211721132149307703268798810873183841 77446810321314050171994400 ⟨5, of_decide_eq_true rfl⟩ cert348 cert349 (by decide +kernel) checked348 checked349
/-- The coverage subtree at node 345; `checked345` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert345 : Certificate 307 501 3103 := .split ⟨183, of_decide_eq_true rfl⟩ cert346 cert347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked345 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633504087656775883298405344944914946834234318885833404366401 77446810321314050171994368 cert345 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073161996206641613189633504087656775883298405344944914946834234318885833404366401 77446810321314050171994368 14751854389073161996206641613189633516347621102810409272211721132149307703268798810873183809 12259964326927110866866776217279920279271227027640811776 ⟨183, of_decide_eq_true rfl⟩ cert346 cert347 (by decide +kernel) checked346 checked347
/-- The coverage subtree at node 343; `checked343` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert343 : Certificate 307 501 3103 := .split ⟨56, of_decide_eq_true rfl⟩ cert344 cert345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked343 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633504087656775883298405344944914946834234246828239366438465 77446810321314050171994368 cert343 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073161996206641613189633504087656775883298405344944914946834234246828239366438465 77446810321314050171994368 14751854389073161996206641613189633504087656775883298405344944914946834234318885833404366401 77446810393371644209922304 ⟨56, of_decide_eq_true rfl⟩ cert344 cert345 (by decide +kernel) checked344 checked345
/-- The coverage subtree at node 341; `checked341` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert341 : Certificate 307 501 3103 := .split ⟨6, of_decide_eq_true rfl⟩ cert342 cert343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked341 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633504087656775883298405344944914946834234246828239366438401 77446810321314050171994368 cert341 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073161996206641613189633504087656775883298405344944914946834234246828239366438401 77446810321314050171994368 14751854389073161996206641613189633504087656775883298405344944914946834234246828239366438465 77446810321314050171994432 ⟨6, of_decide_eq_true rfl⟩ cert342 cert343 (by decide +kernel) checked342 checked343
/-- The coverage subtree at node 339; `checked339` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert339 : Certificate 307 501 3103 := .split ⟨178, of_decide_eq_true rfl⟩ cert340 cert341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked339 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633503704532890666826190755358158159256938342143458820537857 77446810321314050171994368 cert339 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073161996206641613189633503704532890666826190755358158159256938342143458820537857 77446810321314050171994368 14751854389073161996206641613189633504087656775883298405344944914946834234246828239366438401 383123885216472214589586756865024106225998830717894912 ⟨178, of_decide_eq_true rfl⟩ cert340 cert341 (by decide +kernel) checked340 checked341
/-- The coverage subtree at node 337; `checked337` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert337 : Certificate 307 501 3103 := .split ⟨171, of_decide_eq_true rfl⟩ cert338 cert339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked337 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633503701539735313572501578877011621853990717888108972523009 77446810321314050171994368 cert337 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073161996206641613189633503701539735313572501578877011621853990717888108972523009 77446810321314050171994368 14751854389073161996206641613189633503704532890666826190755358158159256938342143458820537857 2993155353253689176481146614849757945569400020009216 ⟨171, of_decide_eq_true rfl⟩ cert338 cert339 (by decide +kernel) checked338 checked339
/-- The coverage subtree at node 335; `checked335` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert335 : Certificate 307 501 3103 := .split ⟨165, of_decide_eq_true rfl⟩ cert336 cert337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked335 : Certificate.checkMask projection candidates clauses 14751854389073161996206641613189633503701492967261177912685494493707207069661259119131147777 77446810321314050171994368 cert335 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073161996206641613189633503701492967261177912685494493707207069661259119131147777 77446810321314050171994368 14751854389073161996206641613189633503701539735313572501578877011621853990717888108972523009 46768052394588893382517992093731377943040013369600 ⟨165, of_decide_eq_true rfl⟩ cert336 cert337 (by decide +kernel) checked336 checked337
/-- The coverage subtree at node 333; `checked333` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert333 : Certificate 307 501 3103 := .split ⟨240, of_decide_eq_true rfl⟩ cert334 cert335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked333 : Certificate.checkMask projection candidates clauses 14751854389073161994439794548411249174118195466518259396858010596831588111539652917838528001 77446810321314050171994368 cert333 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073161994439794548411249174118195466518259396858010596831588111539652917838528001 77446810321314050171994368 14751854389073161996206641613189633503701492967261177912685494493707207069661259119131147777 1766847064778384329583297500742918515827483896953065768442920251464614144 ⟨240, of_decide_eq_true rfl⟩ cert334 cert335 (by decide +kernel) checked334 checked335
/-- The coverage subtree at node 331; `checked331` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert331 : Certificate 307 501 3103 := .split ⟨80, of_decide_eq_true rfl⟩ cert332 cert333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked331 : Certificate.checkMask projection candidates clauses 14751854389073161994439794548411249174118195466518259396858010596830379185720038288663821825 77446810321314050171994368 cert331 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073161994439794548411249174118195466518259396858010596830379185720038288663821825 77446810321314050171994368 14751854389073161994439794548411249174118195466518259396858010596831588111539652917838528001 78655736140928679346700544 ⟨80, of_decide_eq_true rfl⟩ cert332 cert333 (by decide +kernel) checked332 checked333
/-- The coverage subtree at node 329; `checked329` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert329 : Certificate 307 501 3103 := .split ⟨252, of_decide_eq_true rfl⟩ cert330 cert331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked329 : Certificate.checkMask projection candidates clauses 14751854389073154757434217216149035200931632423524018567483968994295126719621037794093219329 77446810321314050171994368 cert329 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073154757434217216149035200931632423524018567483968994295126719621037794093219329 77446810321314050171994368 14751854389073161994439794548411249174118195466518259396858010596830379185720038288663821825 7237005577332262213973186563042994240829374041602612699276420314544742596864 ⟨252, of_decide_eq_true rfl⟩ cert330 cert331 (by decide +kernel) checked330 checked331
/-- The coverage subtree at node 327; `checked327` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert327 : Certificate 307 501 3103 := .split ⟨0, of_decide_eq_true rfl⟩ cert328 cert329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked327 : Certificate.checkMask projection candidates clauses 14751854389073154757434217216149035200931632423524018567483968994295126719621037794093219328 77446810321314050171994368 cert327 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14751854389073154757434217216149035200931632423524018567483968994295126719621037794093219328 77446810321314050171994368 14751854389073154757434217216149035200931632423524018567483968994295126719621037794093219329 77446810321314050171994369 ⟨0, of_decide_eq_true rfl⟩ cert328 cert329 (by decide +kernel) checked328 checked329
/-- The coverage subtree at node 325; `checked325` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert325 : Certificate 307 501 3103 := .split ⟨290, of_decide_eq_true rfl⟩ cert326 cert327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked325 : Certificate.checkMask projection candidates clauses 14749865096127515610865595687156447917571230598920829176614207138387554081632987660591087104 77446810321314050171994368 cert325 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096127515610865595687156447917571230598920829176614207138387554081632987660591087104 77446810321314050171994368 14751854389073154757434217216149035200931632423524018567483968994295126719621037794093219328 1989292945639146568621528992587283360401824603189390869761855985019448309364183674126592 ⟨290, of_decide_eq_true rfl⟩ cert326 cert327 (by decide +kernel) checked326 checked327
/-- The coverage subtree at node 323; `checked323` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert323 : Certificate 307 501 3103 := .split ⟨251, of_decide_eq_true rfl⟩ cert324 cert325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked323 : Certificate.checkMask projection candidates clauses 14749865096127511992362807021025340930977949077423708761927186337119927848583487413305785856 77446810321314050171994368 cert323 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096127511992362807021025340930977949077423708761927186337119927848583487413305785856 77446810321314050171994368 14749865096127515610865595687156447917571230598920829176614207138387554081632987660591087104 3618502788666131106986593281521497120414687020801345073043370814297457295616 ⟨251, of_decide_eq_true rfl⟩ cert324 cert325 (by decide +kernel) checked324 checked325
/-- The coverage subtree at node 321; `checked321` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert321 : Certificate 307 501 3103 := .split ⟨250, of_decide_eq_true rfl⟩ cert322 cert323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked321 : Certificate.checkMask projection candidates clauses 14749865096127510183111412687959787437681308316675148554583675936486114732058737289663135232 77446810321314050171994368 cert321 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096127510183111412687959787437681308316675148554583675936486114732058737289663135232 77446810321314050171994368 14749865096127511992362807021025340930977949077423708761927186337119927848583487413305785856 1809251394333065553493296640760748560207343510400711259926846064173814644992 ⟨250, of_decide_eq_true rfl⟩ cert322 cert323 (by decide +kernel) checked322 checked323
/-- The coverage subtree at node 319; `checked319` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert319 : Certificate 307 501 3103 := .split ⟨174, of_decide_eq_true rfl⟩ cert320 cert321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked319 : Certificate.checkMask projection candidates clauses 14749865096127510183111412687959787437657363073849119041171826764186891151064694490879016448 77446810321314050171994368 cert319 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096127510183111412687959787437657363073849119041171826764186891151064694490879016448 77446810321314050171994368 14749865096127510183111412687959787437681308316675148554583675936486114732058737289663135232 23945242826029513411849172376670391315356848956113152 ⟨174, of_decide_eq_true rfl⟩ cert320 cert321 (by decide +kernel) checked320 checked321
/-- The coverage subtree at node 317; `checked317` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert317 : Certificate 307 501 3103 := .split ⟨243, of_decide_eq_true rfl⟩ cert318 cert319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked317 : Certificate.checkMask projection candidates clauses 14749865096127510168976636169732712800990983067905770914551955589181939486091844880538058240 77446810321314050171994368 cert317 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096127510168976636169732712800990983067905770914551955589181939486091844880538058240 77446810321314050171994368 14749865096127510183111412687959787437657363073849119041171826764186891151064694490879016448 14134776518227074636666380005943348126619871175082398475294163660512952576 ⟨243, of_decide_eq_true rfl⟩ cert318 cert319 (by decide +kernel) checked318 checked319
/-- The coverage subtree at node 315; `checked315` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert315 : Certificate 307 501 3103 := .split ⟨54, of_decide_eq_true rfl⟩ cert316 cert317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked315 : Certificate.checkMask projection candidates clauses 14749865096127510168976636169732712800990983067905770914551955589181939486073830482028576256 77446810321314050171994368 cert315 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096127510168976636169732712800990983067905770914551955589181939486073830482028576256 77446810321314050171994368 14749865096127510168976636169732712800990983067905770914551955589181939486091844880538058240 77446810339328448681476352 ⟨54, of_decide_eq_true rfl⟩ cert316 cert317 (by decide +kernel) checked316 checked317
/-- The coverage subtree at node 313; `checked313` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert313 : Certificate 307 501 3103 := .split ⟨260, of_decide_eq_true rfl⟩ cert314 cert315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked313 : Certificate.checkMask projection candidates clauses 14749865096125657495548839110605935665230844061380118594797305340157308164729703871954337280 77446810321314050171994368 cert313 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096125657495548839110605935665230844061380118594797305340157308164729703871954337280 77446810321314050171994368 14749865096127510168976636169732712800990983067905770914551955589181939486073830482028576256 1852673427797059126777135760139006525652319754650249102078131665440660246233344 ⟨260, of_decide_eq_true rfl⟩ cert314 cert315 (by decide +kernel) checked314 checked315
/-- The coverage subtree at node 311; `checked311` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert311 : Certificate 307 501 3103 := .split ⟨231, of_decide_eq_true rfl⟩ cert312 cert313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked311 : Certificate.checkMask projection candidates clauses 14749865096125657495545388237432540383337126683448980082071079785671222971452122609842437632 77446810321314050171994368 cert311 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096125657495545388237432540383337126683448980082071079785671222971452122609842437632 77446810321314050171994368 14749865096125657495548839110605935665230844061380118594797305340157308164729703871954337280 3450873173395281893717377931138512726225554563532003598895312283894016 ⟨231, of_decide_eq_true rfl⟩ cert312 cert313 (by decide +kernel) checked312 checked313
/-- The coverage subtree at node 309; `checked309` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert309 : Certificate 307 501 3103 := .split ⟨140, of_decide_eq_true rfl⟩ cert310 cert311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked309 : Certificate.checkMask projection candidates clauses 14749865096125657495545388237432540383337126683447586285496171621724876989060082087248313856 77446810321314050171994368 cert309 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096125657495545388237432540383337126683447586285496171621724876989060082087248313856 77446810321314050171994368 14749865096125657495545388237432540383337126683448980082071079785671222971452122609842437632 1393796574908164023792792713354572766118144 ⟨140, of_decide_eq_true rfl⟩ cert310 cert311 (by decide +kernel) checked310 checked311
/-- The coverage subtree at node 307; `checked307` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert307 : Certificate 307 501 3103 := .split ⟨191, of_decide_eq_true rfl⟩ cert308 cert309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked307 : Certificate.checkMask projection candidates clauses 14749865096125657495545388237432537244786258990107204367601460017891668937882359855231057408 77446810321314050171994368 cert307 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096125657495545388237432537244786258990107204367601460017891668937882359855231057408 77446810321314050171994368 14749865096125657495545388237432540383337126683447586285496171621724876989060082087248313856 3138550867693340381917894711603910654861499036282189250816 ⟨191, of_decide_eq_true rfl⟩ cert308 cert309 (by decide +kernel) checked308 checked309
/-- The coverage subtree at node 305; `checked305` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert305 : Certificate 307 501 3103 := .split ⟨176, of_decide_eq_true rfl⟩ cert306 cert307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked305 : Certificate.checkMask projection candidates clauses 14749865096125657495545388237432537244690478018803086313954063328694774613906188660094582272 77446810321314050171994368 cert305 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096125657495545388237432537244690478018803086313954063328694774613906188660094582272 77446810321314050171994368 14749865096125657495545388237432537244786258990107204367601460017891668937882359855231057408 95780971304118053647396689274341134297485245308469504 ⟨176, of_decide_eq_true rfl⟩ cert306 cert307 (by decide +kernel) checked306 checked307
/-- The coverage subtree at node 303; `checked303` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert303 : Certificate 307 501 3103 := .split ⟨131, of_decide_eq_true rfl⟩ cert304 cert305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked303 : Certificate.checkMask projection candidates clauses 14749865096125657495545388237432537244690478018803083591695127961187066906909329205948890624 77446810321314050171994368 cert303 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096125657495545388237432537244690478018803083591695127961187066906909329205948890624 77446810321314050171994368 14749865096125657495545388237432537244690478018803086313954063328694774613906188660094582272 2722258935367585154517318173504317686016 ⟨131, of_decide_eq_true rfl⟩ cert304 cert305 (by decide +kernel) checked304 checked305
/-- The coverage subtree at node 301; `checked301` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert301 : Certificate 307 501 3103 := .split ⟨152, of_decide_eq_true rfl⟩ cert302 cert303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked301 : Certificate.checkMask projection candidates clauses 14749865096125657495545388237432537244690478013094092820871288436953923029111348660417904128 77446810321314050171994368 cert301 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096125657495545388237432537244690478013094092820871288436953923029111348660417904128 77446810321314050171994368 14749865096125657495545388237432537244690478018803083591695127961187066906909329205948890624 5708990770823839524310590688119294595702980864 ⟨152, of_decide_eq_true rfl⟩ cert302 cert303 (by decide +kernel) checked302 checked303
/-- The coverage subtree at node 299; `checked299` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert299 : Certificate 307 501 3103 := .split ⟨175, of_decide_eq_true rfl⟩ cert300 cert301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked299 : Certificate.checkMask projection candidates clauses 14749865096125657495545388237432537244642587527442033794047590092355475867123263062849666560 77446810321314050171994368 cert299 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096125657495545388237432537244642587527442033794047590092355475867123263062849666560 77446810321314050171994368 14749865096125657495545388237432537244690478013094092820871288436953923029111348660417904128 47890485652059026823698344675893972309399647740231936 ⟨175, of_decide_eq_true rfl⟩ cert300 cert301 (by decide +kernel) checked300 checked301
/-- The coverage subtree at node 297; `checked297` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert297 : Certificate 307 501 3103 := .split ⟨214, of_decide_eq_true rfl⟩ cert298 cert299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked297 : Certificate.checkMask projection candidates clauses 14749865096125657495545388211104464327503290852962526873129982012631702016985985249271922176 77446810321314050171994368 cert297 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096125657495545388211104464327503290852962526873129982012631702016985985249271922176 77446810321314050171994368 14749865096125657495545388237432537244642587527442033794047590092355475867123263062849666560 26328072917139296674479506920917608079801220660458591863749738752 ⟨214, of_decide_eq_true rfl⟩ cert298 cert299 (by decide +kernel) checked298 checked299
/-- The coverage subtree at node 295; `checked295` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert295 : Certificate 307 501 3103 := .split ⟨294, of_decide_eq_true rfl⟩ cert296 cert297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked295 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539809177183113237806592 77446810321314050171994368 cert295 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539809177183113237806592 77446810321314050171994368 14749865096125657495545388211104464327503290852962526873129982012631702016985985249271922176 31828687130226345097944463881396533766429193651030253916189694598609018130116186206109952 ⟨294, of_decide_eq_true rfl⟩ cert296 cert297 (by decide +kernel) checked296 checked297
/-- The coverage subtree at node 293; `checked293` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert293 : Certificate 307 501 3103 := .split ⟨66, of_decide_eq_true rfl⟩ cert294 cert295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked293 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539735390206818399600128 77446810321314050171994368 cert293 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539735390206818399600128 77446810321314050171994368 14718036408995431150447443747223067793736861659311496619213792318110539809177183113237806592 77446884108290345010200832 ⟨66, of_decide_eq_true rfl⟩ cert294 cert295 (by decide +kernel) checked294 checked295
/-- The coverage subtree at node 291; `checked291` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert291 : Certificate 307 501 3103 := .split ⟨65, of_decide_eq_true rfl⟩ cert292 cert293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked291 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980496896 77446810321314050171994368 cert291 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980496896 77446810321314050171994368 14718036408995431150447443747223067793736861659311496619213792318110539735390206818399600128 77446847214802197591097600 ⟨65, of_decide_eq_true rfl⟩ cert292 cert293 (by decide +kernel) checked292 checked293
/-- The coverage subtree at node 289; `checked289` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert289 : Certificate 307 501 3103 := .split ⟨13, of_decide_eq_true rfl⟩ cert290 cert291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked289 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980488704 77446810321314050171994368 cert289 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980488704 77446810321314050171994368 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980496896 77446810321314050172002560 ⟨13, of_decide_eq_true rfl⟩ cert290 cert291 (by decide +kernel) checked290 checked291
/-- The coverage subtree at node 287; `checked287` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert287 : Certificate 307 501 3103 := .split ⟨12, of_decide_eq_true rfl⟩ cert288 cert289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked287 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980484608 77446810321314050171994368 cert287 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980484608 77446810321314050171994368 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980488704 77446810321314050171998464 ⟨12, of_decide_eq_true rfl⟩ cert288 cert289 (by decide +kernel) checked288 checked289
/-- The coverage subtree at node 285; `checked285` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert285 : Certificate 307 501 3103 := .split ⟨11, of_decide_eq_true rfl⟩ cert286 cert287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked285 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980482560 77446810321314050171994368 cert285 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980482560 77446810321314050171994368 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980484608 77446810321314050171996416 ⟨11, of_decide_eq_true rfl⟩ cert286 cert287 (by decide +kernel) checked286 checked287
/-- The coverage subtree at node 283; `checked283` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert283 : Certificate 307 501 3103 := .split ⟨9, of_decide_eq_true rfl⟩ cert284 cert285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked283 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980482048 77446810321314050171994368 cert283 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980482048 77446810321314050171994368 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980482560 77446810321314050171994880 ⟨9, of_decide_eq_true rfl⟩ cert284 cert285 (by decide +kernel) checked284 checked285
/-- The coverage subtree at node 281; `checked281` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert281 : Certificate 307 501 3103 := .split ⟨10, of_decide_eq_true rfl⟩ cert282 cert283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked281 : Certificate.checkMask projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980481024 77446810321314050171994368 cert281 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980481024 77446810321314050171994368 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980482048 77446810321314050171995392 ⟨10, of_decide_eq_true rfl⟩ cert282 cert283 (by decide +kernel) checked282 checked283
/-- The coverage subtree at node 279; `checked279` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert279 : Certificate 307 501 3103 := .split ⟨295, of_decide_eq_true rfl⟩ cert280 cert281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked279 : Certificate.checkMask projection candidates clauses 14654379034734978460251554819460274726204003272009436111381412929068215282879114398912249856 77446810321314050171994368 cert279 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14654379034734978460251554819460274726204003272009436111381412929068215282879114398912249856 77446810321314050171994368 14718036408995431150447443747223067793736861659311496619213792318110539698496718670980481024 63657374260452690195888927762793067532858387302060507832379389119771225938918322240225536 ⟨295, of_decide_eq_true rfl⟩ cert280 cert281 (by decide +kernel) checked280 checked281
/-- The coverage subtree at node 277; `checked277` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert277 : Certificate 307 501 3103 := .split ⟨59, of_decide_eq_true rfl⟩ cert278 cert279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked277 : Certificate.checkMask projection candidates clauses 14654379034734978460251554819460274726204003272009436111381412929068215282302653646608826368 77446810321314050171994368 cert277 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14654379034734978460251554819460274726204003272009436111381412929068215282302653646608826368 77446810321314050171994368 14654379034734978460251554819460274726204003272009436111381412929068215282879114398912249856 77446810897774802475417856 ⟨59, of_decide_eq_true rfl⟩ cert278 cert279 (by decide +kernel) checked278 checked279
/-- The coverage subtree at node 275; `checked275` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert275 : Certificate 307 501 3103 := .split ⟨301, of_decide_eq_true rfl⟩ cert276 cert277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked275 : Certificate.checkMask projection candidates clauses 10580307082066006287714663442641518404101066484677563610109132030359452682775980234242031616 77446810321314050171994368 cert275 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10580307082066006287714663442641518404101066484677563610109132030359452682775980234242031616 77446810321314050171994368 14654379034734978460251554819460274726204003272009436111381412929068215282302653646608826368 4074071952668972172536891376818756322102936787331872501272280898786209409847987462538789120 ⟨301, of_decide_eq_true rfl⟩ cert276 cert277 (by decide +kernel) checked276 checked277
/-- The coverage subtree at node 273; `checked273` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert273 : Certificate 307 501 3103 := .split ⟨207, of_decide_eq_true rfl⟩ cert274 cert275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked273 : Certificate.checkMask projection candidates clauses 10580307082066006287714663442435830334435915729408192462289463217236610699571782751323455488 77446810321314050171994368 cert273 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10580307082066006287714663442435830334435915729408192462289463217236610699571782751323455488 77446810321314050171994368 10580307082066006287714663442641518404101066484677563610109132030359452682775980234242031616 205688069665150755269371147819668813200288793525511533090570496 ⟨207, of_decide_eq_true rfl⟩ cert274 cert275 (by decide +kernel) checked274 checked275
/-- The coverage subtree at node 271; `checked271` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert271 : Certificate 307 501 3103 := .split ⟨291, of_decide_eq_true rfl⟩ cert272 cert273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked271 : Certificate.checkMask projection candidates clauses 10576328496174727994577420384450655767715112080201813680549939505421465423595682484319191040 77446810321314050171994368 cert271 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496174727994577420384450655767715112080201813680549939505421465423595682484319191040 77446810321314050171994368 10580307082066006287714663442435830334435915729408192462289463217236610699571782751323455488 3978585891278293137243057985174566720803649206378781739523711892592086297414317176258816 ⟨291, of_decide_eq_true rfl⟩ cert272 cert273 (by decide +kernel) checked272 checked273
/-- The coverage subtree at node 269; `checked269` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert269 : Certificate 307 501 3103 := .split ⟨205, of_decide_eq_true rfl⟩ cert270 cert271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked269 : Certificate.checkMask projection candidates clauses 10576328496174727994577420384399233750298824391384470893595022302140754927794633113589547008 77446810321314050171994368 cert269 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496174727994577420384399233750298824391384470893595022302140754927794633113589547008 77446810321314050171994368 10576328496174727994577420384450655767715112080201813680549939505421465423595682484319191040 51422017416287688817342786954917203358157306122363420901638400 ⟨205, of_decide_eq_true rfl⟩ cert270 cert271 (by decide +kernel) checked270 checked271
/-- The coverage subtree at node 267; `checked267` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert267 : Certificate 307 501 3103 := .split ⟨92, of_decide_eq_true rfl⟩ cert268 cert269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked267 : Certificate.checkMask projection candidates clauses 10576328496174727994577420384399233750298824391384470893595022297188994770653112013993050112 77446810321314050171994368 cert267 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496174727994577420384399233750298824391384470893595022297188994770653112013993050112 77446810321314050171994368 10576328496174727994577420384399233750298824391384470893595022302140754927794633113589547008 5029206967462835149768491264 ⟨92, of_decide_eq_true rfl⟩ cert268 cert269 (by decide +kernel) checked268 checked269
/-- The coverage subtree at node 265; `checked265` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert265 : Certificate 307 501 3103 := .split ⟨55, of_decide_eq_true rfl⟩ cert266 cert267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked265 : Certificate.checkMask projection candidates clauses 10576328496174727994577420384399233750298824391384470893595022297188994770617083216974086144 77446810321314050171994368 cert265 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496174727994577420384399233750298824391384470893595022297188994770617083216974086144 77446810321314050171994368 10576328496174727994577420384399233750298824391384470893595022297188994770653112013993050112 77446810357342847190958336 ⟨55, of_decide_eq_true rfl⟩ cert266 cert267 (by decide +kernel) checked266 checked267
/-- The coverage subtree at node 263; `checked263` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert263 : Certificate 307 501 3103 := .split ⟨242, of_decide_eq_true rfl⟩ cert264 cert265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked263 : Certificate.checkMask projection candidates clauses 10576328496174727987510032125285696431965634388412796830285086709686518938130658411803607040 77446810321314050171994368 cert263 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496174727987510032125285696431965634388412796830285086709686518938130658411803607040 77446810321314050171994368 10576328496174727994577420384399233750298824391384470893595022297188994770617083216974086144 7067388259113537318333190002971674063309935587579922642807738855342473472 ⟨242, of_decide_eq_true rfl⟩ cert264 cert265 (by decide +kernel) checked264 checked265
/-- The coverage subtree at node 261; `checked261` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert261 : Certificate 307 501 3103 := .split ⟨132, of_decide_eq_true rfl⟩ cert262 cert263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked261 : Certificate.checkMask projection candidates clauses 10576328496174727987510032125285696431965634388412791385767215974671103524136939503512223744 77446810321314050171994368 cert261 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496174727987510032125285696431965634388412791385767215974671103524136939503512223744 77446810321314050171994368 10576328496174727987510032125285696431965634388412796830285086709686518938130658411803607040 5444517870735092862224315032958463377664 ⟨132, of_decide_eq_true rfl⟩ cert262 cert263 (by decide +kernel) checked262 checked263
/-- The coverage subtree at node 259; `checked259` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert259 : Certificate 307 501 3103 := .split ⟨234, of_decide_eq_true rfl⟩ cert260 cert261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked259 : Certificate.checkMask projection candidates clauses 10576328496174727987482425139898534176815895364963683283957411538782421977916289406617026560 77446810321314050171994368 cert259 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496174727987482425139898534176815895364963683283957411538782421977916289406617026560 77446810321314050171994368 10576328496174727987510032125285696431965634388412791385767215974671103524136939503512223744 27606985387162255149739023449108101809804435966128356541964147067191552 ⟨234, of_decide_eq_true rfl⟩ cert260 cert261 (by decide +kernel) checked260 checked261
/-- The coverage subtree at node 257; `checked257` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert257 : Certificate 307 501 3103 := .split ⟨129, of_decide_eq_true rfl⟩ cert258 cert259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked257 : Certificate.checkMask projection candidates clauses 10576328496174727987482425139898534176815895364963682603392677696905495051167074543080603648 77446810321314050171994368 cert257 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496174727987482425139898534176815895364963682603392677696905495051167074543080603648 77446810321314050171994368 10576328496174727987482425139898534176815895364963683283957411538782421977916289406617026560 680564733841954373737070528913708417280 ⟨129, of_decide_eq_true rfl⟩ cert258 cert259 (by decide +kernel) checked258 checked259
/-- The coverage subtree at node 255; `checked255` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert255 : Certificate 307 501 3103 := .split ⟨241, of_decide_eq_true rfl⟩ cert256 cert257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked255 : Certificate.checkMask projection candidates clauses 10576328496174727983948731010341765517649300363477845571737709903154257134923862140495364096 77446810321314050171994368 cert255 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496174727983948731010341765517649300363477845571737709903154257134923862140495364096 77446810321314050171994368 10576328496174727987482425139898534176815895364963682603392677696905495051167074543080603648 3533694129556768659166595001485837031654967793828684726564526452757233920 ⟨241, of_decide_eq_true rfl⟩ cert256 cert257 (by decide +kernel) checked256 checked257
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 307 501 3103 := .split ⟨225, of_decide_eq_true rfl⟩ cert254 cert255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 10576328496174727983948677090448431216369711029447671532476362628865412053778899933274865664 77446810321314050171994368 cert253 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496174727983948677090448431216369711029447671532476362628865412053778899933274865664 77446810321314050171994368 10576328496174727983948731010341765517649300363477845571737709903154257134923862140495364096 53919893334301279589334030174039261347274366291891466276257392492800 ⟨225, of_decide_eq_true rfl⟩ cert254 cert255 (by decide +kernel) checked254 checked255
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 307 501 3103 := .split ⟨266, of_decide_eq_true rfl⟩ cert252 cert253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 10576328496056156884569665306334694527720814611805923068178746691289007487754796888523571200 77446810321314050171994368 cert251 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496056156884569665306334694527720814611805923068178746691289007487754796888523571200 77446810321314050171994368 10576328496174727983948677090448431216369711029447671532476362628865412053778899933274865664 118571099379011784113736688648896417641748464297615937653851376345417094923288832 ⟨266, of_decide_eq_true rfl⟩ cert252 cert253 (by decide +kernel) checked252 checked253
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 307 501 3103 := .split ⟨182, of_decide_eq_true rfl⟩ cert250 cert251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 10576328496056156884569665306334694521590832448342367634745358582687770753279840399789162496 77446810321314050171994368 cert249 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496056156884569665306334694521590832448342367634745358582687770753279840399789162496 77446810321314050171994368 10576328496056156884569665306334694527720814611805923068178746691289007487754796888523571200 6129982163463555433433388108678683544796270538906403072 ⟨182, of_decide_eq_true rfl⟩ cert250 cert251 (by decide +kernel) checked250 checked251
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 307 501 3103 := .split ⟨64, of_decide_eq_true rfl⟩ cert248 cert249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 10576328496056156884569665306334694521590832448342367634745358582687770734833096326079610880 77446810321314050171994368 cert247 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496056156884569665306334694521590832448342367634745358582687770734833096326079610880 77446810321314050171994368 10576328496056156884569665306334694521590832448342367634745358582687770753279840399789162496 77446828768058123881545984 ⟨64, of_decide_eq_true rfl⟩ cert248 cert249 (by decide +kernel) checked248 checked249
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 307 501 3103 := .split ⟨229, of_decide_eq_true rfl⟩ cert246 cert247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 10576328496056156884568802588041345701117403103859583006563802194066249436513701010551635968 77446810321314050171994368 cert245 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496056156884568802588041345701117403103859583006563802194066249436513701010551635968 77446810321314050171994368 10576328496056156884569665306334694521590832448342367634745358582687770734833096326079610880 862718293348820473429344482784628181556388698968108640709365699969280 ⟨229, of_decide_eq_true rfl⟩ cert246 cert247 (by decide +kernel) checked246 checked247
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 307 501 3103 := .split ⟨63, of_decide_eq_true rfl⟩ cert244 cert245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 10576328496056156884568802588041345701117403103859583006563802194066249427290328973696860160 77446810321314050171994368 cert243 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496056156884568802588041345701117403103859583006563802194066249427290328973696860160 77446810321314050171994368 10576328496056156884568802588041345701117403103859583006563802194066249436513701010551635968 77446819544686087026770176 ⟨63, of_decide_eq_true rfl⟩ cert244 cert245 (by decide +kernel) checked244 checked245
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 307 501 3103 := .split ⟨296, of_decide_eq_true rfl⟩ cert242 cert243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600596055120429560397824 77446810321314050171994368 cert241 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600596055120429560397824 77446810321314050171994368 10576328496056156884568802588041345701117403103859583006563802194066249427290328973696860160 127314748520905380391777855525586135065716774604121015664758778162095641556522594308456704 ⟨296, of_decide_eq_true rfl⟩ cert242 cert243 (by decide +kernel) checked242 checked243
/-- The coverage subtree at node 502; `checked502` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert502 : Certificate 307 501 3103 := (.reject ⟨337, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked502 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600596055120498279874560 77446810321313981452517632 cert502 = true := by
  decide +kernel
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 307 501 3103 := .split ⟨36, of_decide_eq_true rfl⟩ cert241 cert502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600596055120429560397824 77446810321313981452517632 cert240 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600596055120429560397824 77446810321313981452517632 10449013747535251504177024732515759566051686329255461990899043415981600596055120498279874560 77446810321314050171994368 ⟨36, of_decide_eq_true rfl⟩ cert241 cert502 (by decide +kernel) checked241 checked502
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 307 501 3103 := .split ⟨61, of_decide_eq_true rfl⟩ cert239 cert240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600593749277420346703872 77446810321313981452517632 cert238 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600593749277420346703872 77446810321313981452517632 10449013747535251504177024732515759566051686329255461990899043415981600596055120429560397824 77446812627156990666211584 ⟨61, of_decide_eq_true rfl⟩ cert239 cert240 (by decide +kernel) checked239 checked240
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 307 501 3103 := .split ⟨68, of_decide_eq_true rfl⟩ cert237 cert238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600298601372240993878016 77446810321313981452517632 cert236 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600298601372240993878016 77446810321313981452517632 10449013747535251504177024732515759566051686329255461990899043415981600593749277420346703872 77447105469219160805343488 ⟨68, of_decide_eq_true rfl⟩ cert237 cert238 (by decide +kernel) checked237 checked238
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 307 501 3103 := .split ⟨57, of_decide_eq_true rfl⟩ cert235 cert236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600298457257052918022144 77446810321313981452517632 cert234 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504177024732515759566051686329255461990899043415981600298457257052918022144 77446810321313981452517632 10449013747535251504177024732515759566051686329255461990899043415981600298601372240993878016 77446810465429169528373504 ⟨57, of_decide_eq_true rfl⟩ cert235 cert236 (by decide +kernel) checked235 checked236
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 307 501 3103 := .split ⟨137, of_decide_eq_true rfl⟩ cert233 cert234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732515759566051686329255287766327179895488307050658251987593756672 77446810321313981452517632 cert232 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504177024732515759566051686329255287766327179895488307050658251987593756672 77446810321313981452517632 10449013747535251504177024732515759566051686329255461990899043415981600298457257052918022144 174224571863520570740058120319046776783104 ⟨137, of_decide_eq_true rfl⟩ cert233 cert234 (by decide +kernel) checked233 checked234
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 307 501 3103 := .split ⟨190, of_decide_eq_true rfl⟩ cert231 cert232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732515757996776252482585096807379824093571703025069390871585128448 77446810321313981452517632 cert230 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504177024732515757996776252482585096807379824093571703025069390871585128448 77446810321313981452517632 10449013747535251504177024732515759566051686329255287766327179895488307050658251987593756672 1569275433846670190958947355801994050835910175097461145856 ⟨190, of_decide_eq_true rfl⟩ cert231 cert232 (by decide +kernel) checked231 checked232
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 307 501 3103 := .split ⟨204, of_decide_eq_true rfl⟩ cert229 cert230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732490046988068108638176425413902365491931347777168866186220306432 77446810321313981452517632 cert228 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504177024732490046988068108638176425413902365491931347777168866186220306432 77446810321313981452517632 10449013747535251504177024732515757996776252482585096807379824093571703025069390871585128448 25711008708143844408671393477458601717802058221838666817339648 ⟨204, of_decide_eq_true rfl⟩ cert229 cert230 (by decide +kernel) checked229 checked230
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 307 501 3103 := .split ⟨34, of_decide_eq_true rfl⟩ cert227 cert228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732490046988068108638176425413902365491931347777168866169040437248 77446810321313981452517632 cert226 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504177024732490046988068108638176425413902365491931347777168866169040437248 77446810321313981452517632 10449013747535251504177024732490046988068108638176425413902365491931347777168866186220306432 77446810321313998632386816 ⟨34, of_decide_eq_true rfl⟩ cert227 cert228 (by decide +kernel) checked227 checked228
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 307 501 3103 := .split ⟨45, of_decide_eq_true rfl⟩ cert225 cert226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732490046988068108638176425413902365491931347777168830984668348416 77446810321313981452517632 cert224 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504177024732490046988068108638176425413902365491931347777168830984668348416 77446810321313981452517632 10449013747535251504177024732490046988068108638176425413902365491931347777168866169040437248 77446810321349165824606464 ⟨45, of_decide_eq_true rfl⟩ cert225 cert226 (by decide +kernel) checked225 checked226
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 307 501 3103 := .split ⟨126, of_decide_eq_true rfl⟩ cert223 cert224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 10449013747535251504177024732490046988068108638176425328831773761696731911325179126726295552 77446810321313981452517632 cert222 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504177024732490046988068108638176425328831773761696731911325179126726295552 77446810321313981452517632 10449013747535251504177024732490046988068108638176425413902365491931347777168830984668348416 85070591730312062676164965839394570496 ⟨126, of_decide_eq_true rfl⟩ cert223 cert224 (by decide +kernel) checked223 checked224
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 307 501 3103 := .split ⟨232, of_decide_eq_true rfl⟩ cert221 cert222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256424280673882314148303379322652724561524770016602502496256 77446810321313981452517632 cert220 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504170122986143256424280673882314148303379322652724561524770016602502496256 77446810321313981452517632 10449013747535251504177024732490046988068108638176425328831773761696731911325179126726295552 6901746346790563787434755862277025452451109049617196876476505676316928 ⟨232, of_decide_eq_true rfl⟩ cert221 cert222 (by decide +kernel) checked221 checked222
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 307 501 3103 := .split ⟨88, of_decide_eq_true rfl⟩ cert219 cert220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256424280673882314148303379322652415076514948671533777715200 77446810321313981452517632 cert218 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504170122986143256424280673882314148303379322652415076514948671533777715200 77446810321313981452517632 10449013747535251504170122986143256424280673882314148303379322652724561524770016602502496256 386931820142659050177298688 ⟨88, of_decide_eq_true rfl⟩ cert219 cert220 (by decide +kernel) checked219 checked220
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 307 501 3103 := .split ⟨87, of_decide_eq_true rfl⟩ cert217 cert218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256424280673882314148303379322652260334010037998999415324672 77446810321313981452517632 cert216 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504170122986143256424280673882314148303379322652260334010037998999415324672 77446810321313981452517632 10449013747535251504170122986143256424280673882314148303379322652415076514948671533777715200 232189315231986515814908160 ⟨87, of_decide_eq_true rfl⟩ cert217 cert218 (by decide +kernel) checked217 checked218
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 307 501 3103 := .split ⟨181, of_decide_eq_true rfl⟩ cert215 cert216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256421215682800582370586662628597959715642800520755048120320 77446810321313981452517632 cert214 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504170122986143256421215682800582370586662628597959715642800520755048120320 77446810321313981452517632 10449013747535251504170122986143256424280673882314148303379322652260334010037998999415324672 3064991081731777716716694054378065177558792225819721984 ⟨181, of_decide_eq_true rfl⟩ cert215 cert216 (by decide +kernel) checked215 checked216
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 307 501 3103 := .split ⟨155, of_decide_eq_true rfl⟩ cert213 cert214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256421215682754910444420071912404094564620416676390800228352 77446810321313981452517632 cert212 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504170122986143256421215682754910444420071912404094564620416676390800228352 77446810321313981452517632 10449013747535251504170122986143256421215682800582370586662628597959715642800520755048120320 45671926166590716193942597832705158345700409600 ⟨155, of_decide_eq_true rfl⟩ cert213 cert214 (by decide +kernel) checked213 checked214
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 307 501 3103 := .split ⟨98, of_decide_eq_true rfl⟩ cert211 cert212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256421215682754910444420071912087181914563359326016624427008 77446810321313981452517632 cert210 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504170122986143256421215682754910444420071912087181914563359326016624427008 77446810321313981452517632 10449013747535251504170122986143256421215682754910444420071912404094564620416676390800228352 316990096867378664355628318976 ⟨98, of_decide_eq_true rfl⟩ cert211 cert212 (by decide +kernel) checked211 checked212
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 307 501 3103 := .split ⟨102, of_decide_eq_true rfl⟩ cert209 cert210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256421215682754910444420071907016579513650441720029811605504 77446810321313981452517632 cert208 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504170122986143256421215682754910444420071907016579513650441720029811605504 77446810321313981452517632 10449013747535251504170122986143256421215682754910444420071912087181914563359326016624427008 5070679847723238919968265339136 ⟨102, of_decide_eq_true rfl⟩ cert209 cert210 (by decide +kernel) checked209 checked210
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 307 501 3103 := .split ⟨103, of_decide_eq_true rfl⟩ cert207 cert208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256421215682754910444420071896875374711824606508056185962496 77446810321313981452517632 cert206 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504170122986143256421215682754910444420071896875374711824606508056185962496 77446810321313981452517632 10449013747535251504170122986143256421215682754910444420071907016579513650441720029811605504 10141282248636156525955078160640 ⟨103, of_decide_eq_true rfl⟩ cert207 cert208 (by decide +kernel) checked207 checked208
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 307 501 3103 := .split ⟨21, of_decide_eq_true rfl⟩ cert205 cert206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 10449013747535251504170122986143256421215682754910444420071896875374711824606508056183865344 77446810321313981452517632 cert204 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747535251504170122986143256421215682754910444420071896875374711824606508056183865344 77446810321313981452517632 10449013747535251504170122986143256421215682754910444420071896875374711824606508056185962496 77446810321313981454614784 ⟨21, of_decide_eq_true rfl⟩ cert205 cert206 (by decide +kernel) checked205 checked206
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 307 501 3103 := .split ⟨300, of_decide_eq_true rfl⟩ cert203 cert204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426020330524843171350000467968 77446810321313981452517632 cert202 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426020330524843171350000467968 77446810321313981452517632 10449013747535251504170122986143256421215682754910444420071896875374711824606508056183865344 2037035976334486086268445688409378161051468393665936250636140449431828110084650687635915008 ⟨300, of_decide_eq_true rfl⟩ cert203 cert204 (by decide +kernel) checked203 checked204
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 307 501 3103 := .split ⟨79, of_decide_eq_true rfl⟩ cert201 cert202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364035413114880 77446810321313981452517632 cert200 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364035413114880 77446810321313981452517632 8411977771200765417901677297733878260164214361244508169435756426020330524843171350000467968 78051273231121296039870720 ⟨79, of_decide_eq_true rfl⟩ cert201 cert202 (by decide +kernel) checked201 checked202
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 307 501 3103 := .split ⟨23, of_decide_eq_true rfl⟩ cert199 cert200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364035404726272 77446810321313981452517632 cert198 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364035404726272 77446810321313981452517632 8411977771200765417901677297733878260164214361244508169435756426019726061933364035413114880 77446810321313981460906240 ⟨23, of_decide_eq_true rfl⟩ cert199 cert200 (by decide +kernel) checked199 checked200
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 307 501 3103 := .split ⟨29, of_decide_eq_true rfl⟩ cert197 cert198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364034867855360 77446810321313981452517632 cert196 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364034867855360 77446810321313981452517632 8411977771200765417901677297733878260164214361244508169435756426019726061933364035404726272 77446810321313981989388544 ⟨29, of_decide_eq_true rfl⟩ cert197 cert198 (by decide +kernel) checked197 checked198
/-- The coverage subtree at node 503; `checked503` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert503 : Certificate 307 501 3103 := (.reject ⟨285, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked503 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364035002073088 77446810321313981318299904 cert503 = true := by
  decide +kernel
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 307 501 3103 := .split ⟨27, of_decide_eq_true rfl⟩ cert196 cert503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364034867855360 77446810321313981318299904 cert195 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364034867855360 77446810321313981318299904 8411977771200765417901677297733878260164214361244508169435756426019726061933364035002073088 77446810321313981452517632 ⟨27, of_decide_eq_true rfl⟩ cert196 cert503 (by decide +kernel) checked196 checked503
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 307 501 3103 := .split ⟨32, of_decide_eq_true rfl⟩ cert194 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364030572888064 77446810321313981318299904 cert193 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364030572888064 77446810321313981318299904 8411977771200765417901677297733878260164214361244508169435756426019726061933364034867855360 77446810321313985613267200 ⟨32, of_decide_eq_true rfl⟩ cert194 cert195 (by decide +kernel) checked194 checked195
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 307 501 3103 := .split ⟨30, of_decide_eq_true rfl⟩ cert192 cert193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364029499146240 77446810321313981318299904 cert191 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297733878260164214361244508169435756426019726061933364029499146240 77446810321313981318299904 8411977771200765417901677297733878260164214361244508169435756426019726061933364030572888064 77446810321313982392041728 ⟨30, of_decide_eq_true rfl⟩ cert192 cert193 (by decide +kernel) checked192 checked193
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 307 501 3103 := .split ⟨106, of_decide_eq_true rfl⟩ cert190 cert191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297733878260164214361244508169435675296381311455251668240494002176 77446810321313981318299904 cert189 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297733878260164214361244508169435675296381311455251668240494002176 77446810321313981318299904 8411977771200765417901677297733878260164214361244508169435756426019726061933364029499146240 81129715861417003009770323443968 ⟨106, of_decide_eq_true rfl⟩ cert190 cert191 (by decide +kernel) checked190 checked191
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 307 501 3103 := .split ⟨206, of_decide_eq_true rfl⟩ cert188 cert189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297631034225331638983609822595525840889819890463649569499034714112 77446810321313981318299904 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297631034225331638983609822595525840889819890463649569499034714112 77446810321313981318299904 8411977771200765417901677297733878260164214361244508169435675296381311455251668240494002176 102844034832575377634685573909834406638867801923412722777587968 ⟨206, of_decide_eq_true rfl⟩ cert188 cert189 (by decide +kernel) checked188 checked189
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 307 501 3103 := .split ⟨151, of_decide_eq_true rfl⟩ cert186 cert187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297631034225331638980755327210113921127703318524750579226269220864 77446810321313981318299904 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297631034225331638980755327210113921127703318524750579226269220864 77446810321313981318299904 8411977771200765417901677297631034225331638983609822595525840889819890463649569499034714112 2854495385411919762194018749220304254083793152 ⟨151, of_decide_eq_true rfl⟩ cert186 cert187 (by decide +kernel) checked186 checked187
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 307 501 3103 := .split ⟨138, of_decide_eq_true rfl⟩ cert184 cert185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297631034225331638980754978760970194086716732029152569095620689920 77446810321313981318299904 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297631034225331638980754978760970194086716732029152569095620689920 77446810321313981318299904 8411977771200765417901677297631034225331638980755327210113921127703318524750579226269220864 348449143727041064033305919324111966830848 ⟨138, of_decide_eq_true rfl⟩ cert184 cert185 (by decide +kernel) checked184 checked185
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 307 501 3103 := .split ⟨52, of_decide_eq_true rfl⟩ cert182 cert183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297631034225331638980754978760970194086716732029148065495993319424 77446810321313981318299904 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297631034225331638980754978760970194086716732029148065495993319424 77446810321313981318299904 8411977771200765417901677297631034225331638980754978760970194086716732029152569095620689920 77446810325817580945670400 ⟨52, of_decide_eq_true rfl⟩ cert182 cert183 (by decide +kernel) checked182 checked183
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 307 501 3103 := .split ⟨42, of_decide_eq_true rfl⟩ cert180 cert181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297631034225331638980754978760970194086716732029148061097946808320 77446810321313981318299904 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297631034225331638980754978760970194086716732029148061097946808320 77446810321313981318299904 8411977771200765417901677297631034225331638980754978760970194086716732029148065495993319424 77446810321318379364811008 ⟨42, of_decide_eq_true rfl⟩ cert180 cert181 (by decide +kernel) checked180 checked181
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 307 501 3103 := .split ⟨108, of_decide_eq_true rfl⟩ cert178 cert179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297631034225331638980754978760969869568163073602421277941926232064 77446810321313981318299904 cert177 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297631034225331638980754978760969869568163073602421277941926232064 77446810321313981318299904 8411977771200765417901677297631034225331638980754978760970194086716732029148061097946808320 324518631105237048097137338876160 ⟨108, of_decide_eq_true rfl⟩ cert178 cert179 (by decide +kernel) checked178 checked179
/-- The coverage subtree at node 504; `checked504` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert504 : Certificate 307 501 3103 := (.reject ⟨398, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked504 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297631034225331638980754978760969869568163149160285003856249651200 77371252457588066994880768 cert504 = true := by
  decide +kernel
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 307 501 3103 := .split ⟨76, of_decide_eq_true rfl⟩ cert177 cert504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 8411977771200765417901677297631034225331638980754978760969869568163073602421277941926232064 77371252457588066994880768 cert176 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200765417901677297631034225331638980754978760969869568163073602421277941926232064 77371252457588066994880768 8411977771200765417901677297631034225331638980754978760969869568163149160285003856249651200 77446810321313981318299904 ⟨76, of_decide_eq_true rfl⟩ cert177 cert504 (by decide +kernel) checked177 checked504
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 307 501 3103 := .split ⟨255, of_decide_eq_true rfl⟩ cert175 cert176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 8411977771200707521857058639533322439839134636801052125977536747881053873629273985361412096 77371252457588066994880768 cert174 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771200707521857058639533322439839134636801052125977536747881053873629273985361412096 77371252457588066994880768 8411977771200765417901677297631034225331638980754978760969869568163073602421277941926232064 57896044618658097711785492504343953926634992332820359390981249592023559700736 ⟨255, of_decide_eq_true rfl⟩ cert175 cert176 (by decide +kernel) checked175 checked176
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 307 501 3103 := .split ⟨297, of_decide_eq_true rfl⟩ cert173 cert174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 8157348274158896761073502928482150169707701087592810094648019191711756211158856897088487424 77371252457588066994880768 cert172 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896761073502928482150169707701087592810094648019191711756211158856897088487424 77371252457588066994880768 8411977771200707521857058639533322439839134636801052125977536747881053873629273985361412096 254629497041810760783555711051172270131433549208242031329517556246668914928005155267805440 ⟨297, of_decide_eq_true rfl⟩ cert173 cert174 (by decide +kernel) checked173 checked174
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 307 501 3103 := .split ⟨237, of_decide_eq_true rfl⟩ cert171 cert172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 8157348274158896760852647045384852128509788899999945280169583704602303841393656121926909952 77371252457588066994880768 cert170 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760852647045384852128509788899999945280169583704602303841393656121926909952 77371252457588066994880768 8157348274158896761073502928482150169707701087592810094648019191711756211158856897088487424 220855883097298041197912187592864814478435487186823622222788842156458240 ⟨237, of_decide_eq_true rfl⟩ cert171 cert172 (by decide +kernel) checked171 checked172
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 307 501 3103 := .split ⟨189, of_decide_eq_true rfl⟩ cert169 cert170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 8157348274158896760852647045384851343872071976664849800695905803644001828599225563922595840 77371252457588066994880768 cert168 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760852647045384851343872071976664849800695905803644001828599225563922595840 77371252457588066994880768 8157348274158896760852647045384852128509788899999945280169583704602303841393656121926909952 784637716923335095479473677901035673265252018624999194880 ⟨189, of_decide_eq_true rfl⟩ cert169 cert170 (by decide +kernel) checked169 checked170
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 307 501 3103 := .split ⟨172, of_decide_eq_true rfl⟩ cert167 cert168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 8157348274158896760852647045384851343866085665958342422342943510569195933350714864226566144 77371252457588066994880768 cert166 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760852647045384851343866085665958342422342943510569195933350714864226566144 77371252457588066994880768 8157348274158896760852647045384851343872071976664849800695905803644001828599225563922595840 5986310706507378352962293152177147706098766690910464 ⟨172, of_decide_eq_true rfl⟩ cert167 cert168 (by decide +kernel) checked167 checked168
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 307 501 3103 := .split ⟨139, of_decide_eq_true rfl⟩ cert165 cert166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 8157348274158896760852647045384851343866085665957645524055489428596022942154694602929504256 77371252457588066994880768 cert164 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760852647045384851343866085665957645524055489428596022942154694602929504256 77371252457588066994880768 8157348274158896760852647045384851343866085665958342422342943510569195933350714864226566144 696898287454082050544243653608328291942656 ⟨139, of_decide_eq_true rfl⟩ cert165 cert166 (by decide +kernel) checked165 checked166
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 307 501 3103 := .split ⟨71, of_decide_eq_true rfl⟩ cert163 cert164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 8157348274158896760852647045384851343866085665957645524055489428596020580971453168106897408 77371252457588066994880768 cert162 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760852647045384851343866085665957645524055489428596020580971453168106897408 77371252457588066994880768 8157348274158896760852647045384851343866085665957645524055489428596022942154694602929504256 77373613640829501817487616 ⟨71, of_decide_eq_true rfl⟩ cert163 cert164 (by decide +kernel) checked163 checked164
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 307 501 3103 := .split ⟨217, of_decide_eq_true rfl⟩ cert161 cert162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 8157348274158896760852646834760268006751712270121590156714624790805829779873230659484942336 77371252457588066994880768 cert160 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760852646834760268006751712270121590156714624790805829779873230659484942336 77371252457588066994880768 8157348274158896760852647045384851343866085665957645524055489428596020580971453168106897408 210624583337114373395836055367340864637867562053555810575616835840 ⟨217, of_decide_eq_true rfl⟩ cert161 cert162 (by decide +kernel) checked161 checked162
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 307 501 3103 := .split ⟨43, of_decide_eq_true rfl⟩ cert159 cert160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 8157348274158896760852646834760268006751712270121590156714624790805829779873221863391920128 77371252457588066994880768 cert158 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760852646834760268006751712270121590156714624790805829779873221863391920128 77371252457588066994880768 8157348274158896760852646834760268006751712270121590156714624790805829779873230659484942336 77371252457596863087902976 ⟨43, of_decide_eq_true rfl⟩ cert159 cert160 (by decide +kernel) checked159 checked160
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 307 501 3103 := .split ⟨238, of_decide_eq_true rfl⟩ cert157 cert158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068565671924355887894935860527757753816586925040342820313068765184 77371252457588066994880768 cert156 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760410935068565671924355887894935860527757753816586925040342820313068765184 77371252457588066994880768 8157348274158896760852646834760268006751712270121590156714624790805829779873221863391920128 441711766194596082395824375185729628956870974296275991987989617318035712 ⟨238, of_decide_eq_true rfl⟩ cert157 cert158 (by decide +kernel) checked157 checked158
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 307 501 3103 := .split ⟨91, of_decide_eq_true rfl⟩ cert155 cert156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068565671924355887894935860527757753814111044961772059763270516736 77371252457588066994880768 cert154 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760410935068565671924355887894935860527757753814111044961772059763270516736 77371252457588066994880768 8157348274158896760410935068565671924355887894935860527757753816586925040342820313068765184 2553251331028348616793129216 ⟨91, of_decide_eq_true rfl⟩ cert155 cert156 (by decide +kernel) checked155 checked156
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 307 501 3103 := .split ⟨201, of_decide_eq_true rfl⟩ cert153 cert154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068562458048267369914384776603573071488906000555784494177599913984 77371252457588066994880768 cert152 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760410935068562458048267369914384776603573071488906000555784494177599913984 77371252457588066994880768 8157348274158896760410935068565671924355887894935860527757753814111044961772059763270516736 3213876088517980551083924184682325282415658445153652665483520 ⟨201, of_decide_eq_true rfl⟩ cert153 cert154 (by decide +kernel) checked153 checked154
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 307 501 3103 := .split ⟨15, of_decide_eq_true rfl⟩ cert151 cert152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068562458048267369914384776603573071488906000555784494177599881216 77371252457588066994880768 cert150 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760410935068562458048267369914384776603573071488906000555784494177599881216 77371252457588066994880768 8157348274158896760410935068562458048267369914384776603573071488906000555784494177599913984 77371252457588066994913536 ⟨15, of_decide_eq_true rfl⟩ cert151 cert152 (by decide +kernel) checked151 checked152
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 307 501 3103 := .split ⟨50, of_decide_eq_true rfl⟩ cert149 cert150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068562458048267369914384776603573071488906000555783368277693038592 77371252457588066994880768 cert148 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760410935068562458048267369914384776603573071488906000555783368277693038592 77371252457588066994880768 8157348274158896760410935068562458048267369914384776603573071488906000555784494177599881216 77371252458713966901723392 ⟨50, of_decide_eq_true rfl⟩ cert149 cert150 (by decide +kernel) checked149 checked150
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 307 501 3103 := .split ⟨164, of_decide_eq_true rfl⟩ cert147 cert148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068562458048267346530358579309126380229948677095255053782772350976 77371252457588066994880768 cert146 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760410935068562458048267346530358579309126380229948677095255053782772350976 77371252457588066994880768 8157348274158896760410935068562458048267369914384776603573071488906000555783368277693038592 23384026197294446691259034694712985902561915568384 ⟨164, of_decide_eq_true rfl⟩ cert147 cert148 (by decide +kernel) checked147 checked148
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 307 501 3103 := .split ⟨148, of_decide_eq_true rfl⟩ cert145 cert146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068562458048267346530001767385949890259684105602892679998676664320 77371252457588066994880768 cert144 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760410935068562458048267346530001767385949890259684105602892679998676664320 77371252457588066994880768 8157348274158896760410935068562458048267346530358579309126380229948677095255053782772350976 356811923176489970341942744819961851090567424 ⟨148, of_decide_eq_true rfl⟩ cert145 cert146 (by decide +kernel) checked145 checked146
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 307 501 3103 := .split ⟨144, of_decide_eq_true rfl⟩ cert143 cert144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068562458048267346529979466640751359636542569884620031637170683904 77371252457588066994880768 cert142 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760410935068562458048267346529979466640751359636542569884620031637170683904 77371252457588066994880768 8157348274158896760410935068562458048267346530001767385949890259684105602892679998676664320 22300745198530623218906970730236428500861184 ⟨144, of_decide_eq_true rfl⟩ cert143 cert144 (by decide +kernel) checked143 checked144
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 307 501 3103 := .split ⟨142, of_decide_eq_true rfl⟩ cert141 cert142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 8157348274158896760410935068562458048267346529973891454451726980757185955051869546794188800 77371252457588066994880768 cert140 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760410935068562458048267346529973891454451726980757185955051869546794188800 77371252457588066994880768 8157348274158896760410935068562458048267346529979466640751359636542569884620031637170683904 5575186299632655862755182025750157371375872 ⟨142, of_decide_eq_true rfl⟩ cert141 cert142 (by decide +kernel) checked141 checked142
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 307 501 3103 := .split ⟨226, of_decide_eq_true rfl⟩ cert139 cert140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 8157348274158896760410827228775789445708167861913543375929032432179495792761945132353191936 77371252457588066994880768 cert138 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274158896760410827228775789445708167861913543375929032432179495792761945132353191936 77371252457588066994880768 8157348274158896760410935068562458048267346529973891454451726980757185955051869546794188800 107839786668602559178668060348078522694548655061414747512481435877632 ⟨226, of_decide_eq_true rfl⟩ cert139 cert140 (by decide +kernel) checked139 checked140
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 307 501 3103 := .split ⟨267, of_decide_eq_true rfl⟩ cert137 cert138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 8157348273921754561652803660548316068410375026630046447333800557026686660713739042850603008 77371252457588066994880768 cert136 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348273921754561652803660548316068410375026630046447333800557026686660713739042850603008 77371252457588066994880768 8157348274158896760410827228775789445708167861913543375929032432179495792761945132353191936 237142198758023568227473377297792835283496928595231875230180384505794156497469696 ⟨267, of_decide_eq_true rfl⟩ cert137 cert138 (by decide +kernel) checked137 checked138
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 307 501 3103 := .split ⟨246, of_decide_eq_true rfl⟩ cert135 cert136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 8157348273921754448574591514731718975079334979083261434374831156987073340930942160122937344 77371252457588066994880768 cert134 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348273921754448574591514731718975079334979083261434374831156987073340930942160122937344 77371252457588066994880768 8157348273921754561652803660548316068410375026630046447333800557026686660713739042850603008 113078212145816597093331040047546785012958969400116984572240384949722546432 ⟨246, of_decide_eq_true rfl⟩ cert135 cert136 (by decide +kernel) checked135 checked136
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 307 501 3103 := .split ⟨268, of_decide_eq_true rfl⟩ cert133 cert134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 8157348273447470051058544378276772220483749308516267577184367406681455076834529981117759488 77371252457588066994880768 cert132 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348273447470051058544378276772220483749308516267577184367406681455076834529981117759488 77371252457588066994880768 8157348273921754448574591514731718975079334979083261434374831156987073340930942160122937344 474284397516047136454946754595585670566993857190463750382989516554000246000058624 ⟨268, of_decide_eq_true rfl⟩ cert133 cert134 (by decide +kernel) checked133 checked134
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 307 501 3103 := .split ⟨78, of_decide_eq_true rfl⟩ cert131 cert132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 8157348273447470051058544378276772220483749308516267577184367406681152845379626323824082944 77371252457588066994880768 cert130 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348273447470051058544378276772220483749308516267577184367406681152845379626323824082944 77371252457588066994880768 8157348273447470051058544378276772220483749308516267577184367406681455076834529981117759488 77673483912491724288557312 ⟨78, of_decide_eq_true rfl⟩ cert131 cert132 (by decide +kernel) checked131 checked132
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 307 501 3103 := .split ⟨146, of_decide_eq_true rfl⟩ cert129 cert130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 8157348273447470051058544378276772220483749308427064596390244914115009972289032877800161280 77371252457588066994880768 cert128 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348273447470051058544378276772220483749308427064596390244914115009972289032877800161280 77371252457588066994880768 8157348273447470051058544378276772220483749308516267577184367406681152845379626323824082944 89202980794122492643514125548181513018802432 ⟨146, of_decide_eq_true rfl⟩ cert129 cert130 (by decide +kernel) checked129 checked130
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 307 501 3103 := .split ⟨35, of_decide_eq_true rfl⟩ cert127 cert128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 8157348273447470051058544378276772220483749308427064596390244914115009972289032843440422912 77371252457588066994880768 cert126 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348273447470051058544378276772220483749308427064596390244914115009972289032843440422912 77371252457588066994880768 8157348273447470051058544378276772220483749308427064596390244914115009972289032877800161280 77371252457588101354619136 ⟨35, of_decide_eq_true rfl⟩ cert127 cert128 (by decide +kernel) checked127 checked128
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 307 501 3103 := .split ⟨292, of_decide_eq_true rfl⟩ cert125 cert126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 8149391101664913464784058262306423087042142010014307032911197490484719420336832309431894016 77371252457588066994880768 cert124 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8149391101664913464784058262306423087042142010014307032911197490484719420336832309431894016 77371252457588066994880768 8157348273447470051058544378276772220483749308427064596390244914115009972289032843440422912 7957171782556586274486115970349133441607298412757563479047423707661804409788601003409664 ⟨292, of_decide_eq_true rfl⟩ cert125 cert126 (by decide +kernel) checked125 checked126
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 307 501 3103 := .split ⟨287, of_decide_eq_true rfl⟩ cert123 cert124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 8149142440046708571462980571182349676622091781938908359052477258496272840588326042744127488 77371252457588066994880768 cert122 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8149142440046708571462980571182349676622091781938908359052477258496272840588326042744127488 77371252457588066994880768 8149391101664913464784058262306423087042142010014307032911197490484719420336832309431894016 248661618204893321077691124073410420050228075398673858720232065817832206094333682647296 ⟨287, of_decide_eq_true rfl⟩ cert123 cert124 (by decide +kernel) checked123 checked124
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 307 501 3103 := .split ⟨147, of_decide_eq_true rfl⟩ cert121 cert122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 8149142440046708571462980571182349676622091781760502397464232273363987094407139150696284160 77371252457588066994880768 cert120 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8149142440046708571462980571182349676622091781760502397464232273363987094407139150696284160 77371252457588066994880768 8149142440046708571462980571182349676622091781938908359052477258496272840588326042744127488 178405961588244985209656998638774959042724096 ⟨147, of_decide_eq_true rfl⟩ cert121 cert122 (by decide +kernel) checked121 checked122
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 307 501 3103 := .split ⟨37, of_decide_eq_true rfl⟩ cert119 cert120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 8149142440046708571462980571182349676622091781760502397464232273363987094407139013257330688 77371252457588066994880768 cert118 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8149142440046708571462980571182349676622091781760502397464232273363987094407139013257330688 77371252457588066994880768 8149142440046708571462980571182349676622091781760502397464232273363987094407139150696284160 77371252457588204433834240 ⟨37, of_decide_eq_true rfl⟩ cert119 cert120 (by decide +kernel) checked119 checked120
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 307 501 3103 := .split ⟨258, of_decide_eq_true rfl⟩ cert117 cert118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 8149142440046245403106031306400655392682057030129089317525569711107829264071107360738770944 77371252457588066994880768 cert116 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8149142440046245403106031306400655392682057030129089317525569711107829264071107360738770944 77371252457588066994880768 8149142440046708571462980571182349676622091781760502397464232273363987094407139013257330688 463168356949264781694283940034751631413079938662562333529082793619719513440512 ⟨258, of_decide_eq_true rfl⟩ cert117 cert118 (by decide +kernel) checked117 checked118
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 307 501 3103 := .split ⟨112, of_decide_eq_true rfl⟩ cert115 cert116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 8149142440046245403106031306400655392682057030129089317520377414249294436442576864409550848 77371252457588066994880768 cert114 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8149142440046245403106031306400655392682057030129089317520377414249294436442576864409550848 77371252457588066994880768 8149142440046245403106031306400655392682057030129089317525569711107829264071107360738770944 5192296935906080086118563324100864 ⟨112, of_decide_eq_true rfl⟩ cert115 cert116 (by decide +kernel) checked115 checked116
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 307 501 3103 := .split ⟨289, of_decide_eq_true rfl⟩ cert113 cert114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 8148147793573425829821720541904361751001856117827494622085496486295508117448551797658484736 77371252457588066994880768 cert112 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148147793573425829821720541904361751001856117827494622085496486295508117448551797658484736 77371252457588066994880768 8149142440046245403106031306400655392682057030129089317520377414249294436442576864409550848 994646472819573284310764496293641680200912301594695434880928031157571451613133745946880 ⟨289, of_decide_eq_true rfl⟩ cert113 cert114 (by decide +kernel) checked113 checked114
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 307 501 3103 := .split ⟨111, of_decide_eq_true rfl⟩ cert111 cert112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 8148147793573425829821720541904361751001856117827494622082900337866240703634286549493874688 77371252457588066994880768 cert110 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148147793573425829821720541904361751001856117827494622082900337866240703634286549493874688 77371252457588066994880768 8148147793573425829821720541904361751001856117827494622085496486295508117448551797658484736 2596148506638666271853315159490816 ⟨111, of_decide_eq_true rfl⟩ cert111 cert112 (by decide +kernel) checked111 checked112
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 307 501 3103 := .split ⟨209, of_decide_eq_true rfl⟩ cert109 cert110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 8148147793573425829821720541081609472341253096750010030804225085374872770817496617819570176 77371252457588066994880768 cert108 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148147793573425829821720541081609472341253096750010030804225085374872770817496617819570176 77371252457588066994880768 8148147793573425829821720541904361751001856117827494622082900337866240703634286549493874688 822752278660603021077484591278675252568739185274377998669185280 ⟨209, of_decide_eq_true rfl⟩ cert109 cert110 (by decide +kernel) checked109 checked110
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 307 501 3103 := .split ⟨143, of_decide_eq_true rfl⟩ cert107 cert108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 8148147793573425829821720541081609472341253096738859658204959773804104911681172437066579968 77371252457588066994880768 cert106 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148147793573425829821720541081609472341253096738859658204959773804104911681172437066579968 77371252457588066994880768 8148147793573425829821720541081609472341253096750010030804225085374872770817496617819570176 11150372599265311648139111593912247747870976 ⟨143, of_decide_eq_true rfl⟩ cert107 cert108 (by decide +kernel) checked107 checked108
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 307 501 3103 := .split ⟨145, of_decide_eq_true rfl⟩ cert105 cert106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 8148147793573425829821720541081609472341253096694258167807898527521033475135875714054619136 77371252457588066994880768 cert104 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148147793573425829821720541081609472341253096694258167807898527521033475135875714054619136 77371252457588066994880768 8148147793573425829821720541081609472341253096738859658204959773804104911681172437066579968 44601490397061246360442689002884790006841600 ⟨145, of_decide_eq_true rfl⟩ cert105 cert106 (by decide +kernel) checked105 checked106
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 307 501 3103 := .split ⟨69, of_decide_eq_true rfl⟩ cert103 cert104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 8148147793573425829821720541081609472341253096694258167807898527521032884840065355348967424 77371252457588066994880768 cert102 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148147793573425829821720541081609472341253096694258167807898527521032884840065355348967424 77371252457588066994880768 8148147793573425829821720541081609472341253096694258167807898527521033475135875714054619136 77371842753398425700532480 ⟨69, of_decide_eq_true rfl⟩ cert103 cert104 (by decide +kernel) checked103 checked104
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 307 501 3103 := .split ⟨230, of_decide_eq_true rfl⟩ cert101 cert102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 8148147793573425829819995104494911831394394407728688911444785750277990288201274724293017600 77371252457588066994880768 cert100 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148147793573425829819995104494911831394394407728688911444785750277990288201274724293017600 77371252457588066994880768 8148147793573425829821720541081609472341253096694258167807898527521032884840065355348967424 1725436586697640946858688965569256363112777320413849096378698050830592 ⟨230, of_decide_eq_true rfl⟩ cert101 cert102 (by decide +kernel) checked101 checked102
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 307 501 3103 := .split ⟨302, of_decide_eq_true rfl⟩ cert99 cert100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 3888235481484746212350857399187188520833064943908900223952860465089147927899559428096 77371252457588066994880768 cert98 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888235481484746212350857399187188520833064943908900223952860465089147927899559428096 77371252457588066994880768 8148147793573425829819995104494911831394394407728688911444785750277990288201274724293017600 8148143905337944345073782753637512644205873574663745002544561797494896451510934891728470272 ⟨302, of_decide_eq_true rfl⟩ cert99 cert100 (by decide +kernel) checked99 checked100
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 307 501 3103 := .split ⟨211, of_decide_eq_true rfl⟩ cert97 cert98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 3888235481484746212347566390072546108748755005543785522942894993357880768172862210048 77371252457588066994880768 cert96 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888235481484746212347566390072546108748755005543785522942894993357880768172862210048 77371252457588066994880768 3888235481484746212350857399187188520833064943908900223952860465089147927899559428096 3291009114642412084309938365114701010042842983724747793692098816 ⟨211, of_decide_eq_true rfl⟩ cert97 cert98 (by decide +kernel) checked97 checked98
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 307 501 3103 := .split ⟨213, of_decide_eq_true rfl⟩ cert95 cert96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 3888235481484746212334402353613976460411515252083326718903033106432812129266073337856 77371252457588066994880768 cert94 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888235481484746212334402353613976460411515252083326718903033106432812129266073337856 77371252457588066994880768 3888235481484746212347566390072546108748755005543785522942894993357880768172862210048 13164036458569648337239753460458804039939258177526226973783752960 ⟨213, of_decide_eq_true rfl⟩ cert95 cert96 (by decide +kernel) checked95 checked96
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 307 501 3103 := .split ⟨113, of_decide_eq_true rfl⟩ cert93 cert94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 3888235481484746212334402353613976460411515252083316334309316036777555068273414897664 77371252457588066994880768 cert92 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888235481484746212334402353613976460411515252083316334309316036777555068273414897664 77371252457588066994880768 3888235481484746212334402353613976460411515252083326718903033106432812129266073337856 10384593794440907714649059653320960 ⟨113, of_decide_eq_true rfl⟩ cert93 cert94 (by decide +kernel) checked93 checked94
/-- The coverage subtree at node 505; `checked505` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert505 : Certificate 307 501 3103 := (.reject ⟨83, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked505 : Certificate.checkMask projection candidates clauses 3888235481484746212334402353613976460411515252083316334309316036777555068273414897920 77371252457588066994880512 cert505 = true := by
  decide +kernel
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 307 501 3103 := .split ⟨8, of_decide_eq_true rfl⟩ cert92 cert505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 3888235481484746212334402353613976460411515252083316334309316036777555068273414897664 77371252457588066994880512 cert91 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888235481484746212334402353613976460411515252083316334309316036777555068273414897664 77371252457588066994880512 3888235481484746212334402353613976460411515252083316334309316036777555068273414897920 77371252457588066994880768 ⟨8, of_decide_eq_true rfl⟩ cert92 cert505 (by decide +kernel) checked92 checked505
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 307 501 3103 := .split ⟨212, of_decide_eq_true rfl⟩ cert90 cert91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 3888235481484746212327820335384691636242895375353086932289385093315020748820020461568 77371252457588066994880512 cert89 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888235481484746212327820335384691636242895375353086932289385093315020748820020461568 77371252457588066994880512 3888235481484746212334402353613976460411515252083316334309316036777555068273414897664 6582018229284824168619876730229402020008314714991907520389316608 ⟨212, of_decide_eq_true rfl⟩ cert90 cert91 (by decide +kernel) checked90 checked91
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 307 501 3103 := .split ⟨114, of_decide_eq_true rfl⟩ cert88 cert89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 3888235481484746212327820335384691636242895375353066163101950954004506626834703581184 77371252457588066994880512 cert87 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888235481484746212327820335384691636242895375353066163101950954004506626834703581184 77371252457588066994880512 3888235481484746212327820335384691636242895375353086932289385093315020748820020461568 20769187511510562971710052311760896 ⟨114, of_decide_eq_true rfl⟩ cert88 cert89 (by decide +kernel) checked88 checked89
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 307 501 3103 := .split ⟨75, of_decide_eq_true rfl⟩ cert86 cert87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 3888235481484746212327820335384691636242895375353066163101950916225574763877541871616 77371252457588066994880512 cert85 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888235481484746212327820335384691636242895375353066163101950916225574763877541871616 77371252457588066994880512 3888235481484746212327820335384691636242895375353066163101950954004506626834703581184 77409031389451024156590080 ⟨75, of_decide_eq_true rfl⟩ cert86 cert87 (by decide +kernel) checked86 checked87
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 307 501 3103 := .split ⟨281, of_decide_eq_true rfl⟩ cert84 cert85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 2897697033288070488896521737653822958081697248787120598326096747766193467124875264 77371252457588066994880512 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2897697033288070488896521737653822958081697248787120598326096747766193467124875264 77371252457588066994880512 3888235481484746212327820335384691636242895375353066163101950916225574763877541871616 3885337784451458141838923813647037813284813678104279042503702190730266158477411876864 ⟨281, of_decide_eq_true rfl⟩ cert84 cert85 (by decide +kernel) checked84 checked85
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 307 501 3103 := .split ⟨218, of_decide_eq_true rfl⟩ cert82 cert83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 2897697033288070067647355063425076166409586514105391322745715145569748449880965120 77371252457588066994880512 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2897697033288070067647355063425076166409586514105391322745715145569748449880965120 77371252457588066994880512 2897697033288070488896521737653822958081697248787120598326096747766193467124875264 421249166674228746791672110734681729275657752854654033084238790656 ⟨218, of_decide_eq_true rfl⟩ cert82 cert83 (by decide +kernel) checked82 checked83
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 307 501 3103 := .split ⟨219, of_decide_eq_true rfl⟩ cert80 cert81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 2897697033288069225149021714967582583065365044741932771584951941176858415393144832 77371252457588066994880512 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2897697033288069225149021714967582583065365044741932771584951941176858415393144832 77371252457588066994880512 2897697033288070067647355063425076166409586514105391322745715145569748449880965120 842498333348457493583344221469363458551238134456850478101482700800 ⟨219, of_decide_eq_true rfl⟩ cert80 cert81 (by decide +kernel) checked80 checked81
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 307 501 3103 := .split ⟨48, of_decide_eq_true rfl⟩ cert78 cert79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 2897697033288069225149021714967582583065365044741932771584951941176576940416434176 77371252457588066994880512 cert77 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2897697033288069225149021714967582583065365044741932771584951941176576940416434176 77371252457588066994880512 2897697033288069225149021714967582583065365044741932771584951941176858415393144832 77371252457869541971591168 ⟨48, of_decide_eq_true rfl⟩ cert78 cert79 (by decide +kernel) checked78 checked79
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 307 501 3103 := .split ⟨81, of_decide_eq_true rfl⟩ cert76 cert77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 2897697033288069225149021714967582583065365044741932771582534089537347682067021824 77371252457588066994880512 cert75 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2897697033288069225149021714967582583065365044741932771582534089537347682067021824 77371252457588066994880512 2897697033288069225149021714967582583065365044741932771584951941176576940416434176 79789104096817325344292864 ⟨81, of_decide_eq_true rfl⟩ cert76 cert77 (by decide +kernel) checked76 checked77
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 307 501 3103 := .split ⟨236, of_decide_eq_true rfl⟩ cert74 cert75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 2897697033177641283600372694368626489268932637502715028027807904654747294486233088 77371252457588066994880512 cert73 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2897697033177641283600372694368626489268932637502715028027807904654747294486233088 77371252457588066994880512 2897697033288069225149021714967582583065365044741932771582534089537347682067021824 110427941548649020598956093796432407239217743632097437340188454575669248 ⟨236, of_decide_eq_true rfl⟩ cert74 cert75 (by decide +kernel) checked74 checked75
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 307 501 3103 := .split ⟨109, of_decide_eq_true rfl⟩ cert72 cert73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 2897697033177641283600372694368626489268932637502065990920491051201180982445080576 77371252457588066994880512 cert71 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2897697033177641283600372694368626489268932637502065990920491051201180982445080576 77371252457588066994880512 2897697033177641283600372694368626489268932637502715028027807904654747294486233088 649037184688105911154379036033024 ⟨109, of_decide_eq_true rfl⟩ cert72 cert73 (by decide +kernel) checked72 checked73
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 307 501 3103 := .split ⟨264, of_decide_eq_true rfl⟩ cert70 cert71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 2868054258332888337571938522206402384858495521427662006526389909695155221257256960 77371252457588066994880512 cert69 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2868054258332888337571938522206402384858495521427662006526389909695155221257256960 77371252457588066994880512 2897697033177641283600372694368626489268932637502065990920491051201180982445080576 29642774844752946028434172162224104410437116074403984471472393963613828182704128 ⟨264, of_decide_eq_true rfl⟩ cert70 cert71 (by decide +kernel) checked70 checked71
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 307 501 3103 := .split ⟨256, of_decide_eq_true rfl⟩ cert68 cert69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 2867938466243651021376514951221393696950642251442996365962350452111147308127617024 77371252457588066994880512 cert67 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651021376514951221393696950642251442996365962350452111147308127617024 77371252457588066994880512 2868054258332888337571938522206402384858495521427662006526389909695155221257256960 115792089237316195423570985008687907853269984665640641410710041595980124520448 ⟨256, of_decide_eq_true rfl⟩ cert68 cert69 (by decide +kernel) checked68 checked69
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 307 501 3103 := .split ⟨110, of_decide_eq_true rfl⟩ cert66 cert67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 2867938466243651021376514951221393696950642251441698291747716745204014684045312000 77371252457588066994880512 cert65 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651021376514951221393696950642251441698291747716745204014684045312000 77371252457588066994880512 2867938466243651021376514951221393696950642251442996365962350452111147308127617024 1298074292004959364720691077185536 ⟨110, of_decide_eq_true rfl⟩ cert66 cert67 (by decide +kernel) checked66 checked67
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 307 501 3103 := .split ⟨208, of_decide_eq_true rfl⟩ cert64 cert65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795619718208159744 77371252457588066994880512 cert63 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795619718208159744 77371252457588066994880512 2867938466243651021376514951221393696950642251441698291747716745204014684045312000 411376139330301510538742295639337626323055218865983032832032768 ⟨208, of_decide_eq_true rfl⟩ cert64 cert65 (by decide +kernel) checked64 checked65
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 307 501 3103 := .split ⟨39, of_decide_eq_true rfl⟩ cert62 cert63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795619168452345856 77371252457588066994880512 cert61 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795619168452345856 77371252457588066994880512 2867938466243651020965138811891092186411899955802360665502032778795619718208159744 77371252457588616750694400 ⟨39, of_decide_eq_true rfl⟩ cert62 cert63 (by decide +kernel) checked62 checked63
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 307 501 3103 := .split ⟨40, of_decide_eq_true rfl⟩ cert60 cert61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795618068940718080 77371252457588066994880512 cert59 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795618068940718080 77371252457588066994880512 2867938466243651020965138811891092186411899955802360665502032778795619168452345856 77371252457589166506508288 ⟨40, of_decide_eq_true rfl⟩ cert60 cert61 (by decide +kernel) checked60 checked61
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 307 501 3103 := .split ⟨127, of_decide_eq_true rfl⟩ cert58 cert59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899785661177205032801047108314353056612352 77371252457588066994880512 cert57 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138811891092186411899785661177205032801047108314353056612352 77371252457588066994880512 2867938466243651020965138811891092186411899955802360665502032778795618068940718080 170141183460546602984144891782878986240 ⟨127, of_decide_eq_true rfl⟩ cert58 cert59 (by decide +kernel) checked58 checked59
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 307 501 3103 := .split ⟨186, of_decide_eq_true rfl⟩ cert56 cert57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 2867938466243651020965138713811377570995012850726967467413013295509010533306073088 77371252457588066994880512 cert55 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138713811377570995012850726967467413013295509010533306073088 77371252457588066994880512 2867938466243651020965138811891092186411899785661177205032801047108314353056612352 98079714615416886934934209737697159004056891886745419776 ⟨186, of_decide_eq_true rfl⟩ cert56 cert57 (by decide +kernel) checked56 checked57
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 307 501 3103 := .split ⟨46, of_decide_eq_true rfl⟩ cert54 cert55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 2867938466243651020965138713811377570995012850726967467413013295508940164561895424 77371252457588066994880512 cert53 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138713811377570995012850726967467413013295508940164561895424 77371252457588066994880512 2867938466243651020965138713811377570995012850726967467413013295509010533306073088 77371252457658435739058176 ⟨46, of_decide_eq_true rfl⟩ cert54 cert55 (by decide +kernel) checked54 checked55
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 307 501 3103 := .split ⟨187, of_decide_eq_true rfl⟩ cert52 cert53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310332525060816896 77371252457588066994880512 cert51 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310332525060816896 77371252457588066994880512 2867938466243651020965138713811377570995012850726967467413013295508940164561895424 196159429230833773869868419475316946755656195706495959040 ⟨187, of_decide_eq_true rfl⟩ cert52 cert53 (by decide +kernel) checked52 checked53
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 307 501 3103 := .split ⟨38, of_decide_eq_true rfl⟩ cert50 cert51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310332250182909952 77371252457588066994880512 cert49 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310332250182909952 77371252457588066994880512 2867938466243651020965138517651948340161238980858547992173437792310332525060816896 77371252457588341872787456 ⟨38, of_decide_eq_true rfl⟩ cert50 cert51 (by decide +kernel) checked50 checked51
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 307 501 3103 := .split ⟨47, of_decide_eq_true rfl⟩ cert48 cert49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310191512694554624 77371252457588066994880512 cert47 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310191512694554624 77371252457588066994880512 2867938466243651020965138517651948340161238980858547992173437792310332250182909952 77371252457728804483235840 ⟨47, of_decide_eq_true rfl⟩ cert48 cert49 (by decide +kernel) checked48 checked49
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 307 501 3103 := .split ⟨130, of_decide_eq_true rfl⟩ cert46 cert47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161237619729080308419583938811761785621708800 77371252457588066994880512 cert45 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138517651948340161237619729080308419583938811761785621708800 77371252457588066994880512 2867938466243651020965138517651948340161238980858547992173437792310191512694554624 1361129467683831225105956017794067726336 ⟨130, of_decide_eq_true rfl⟩ cert46 cert47 (by decide +kernel) checked46 checked47
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 307 501 3103 := .split ⟨198, of_decide_eq_true rfl⟩ cert44 cert45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 2867938466243651020964736783140883592592352129205995017768953388063316087412883456 77371252457588066994880512 cert43 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020964736783140883592592352129205995017768953388063316087412883456 77371252457588066994880512 2867938466243651020965138517651948340161237619729080308419583938811761785621708800 401734511064747568885490523085290728001803206033765203705856 ⟨198, of_decide_eq_true rfl⟩ cert44 cert45 (by decide +kernel) checked44 checked45
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 307 501 3103 := .split ⟨262, of_decide_eq_true rfl⟩ cert42 cert43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 2860527772532462784457628240100327566489742850187394021670428102686809647115927552 77371252457588066994880512 cert41 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457628240100327566489742850187394021670428102686809647115927552 77371252457588066994880512 2867938466243651020964736783140883592592352129205995017768953388063316087412883456 7410693711188236507108543040556026102609279018600996175896537834094507291836416 ⟨262, of_decide_eq_true rfl⟩ cert42 cert43 (by decide +kernel) checked42 checked43
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 307 501 3103 := .split ⟨179, of_decide_eq_true rfl⟩ cert40 cert41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 2860527772532462784457628239334079796056798421008220508095273510877440086024126464 77371252457588066994880512 cert39 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457628239334079796056798421008220508095273510877440086024126464 77371252457588066994880512 2860527772532462784457628240100327566489742850187394021670428102686809647115927552 766247770432944429179173513652525844266957628086681600 ⟨179, of_decide_eq_true rfl⟩ cert40 cert41 (by decide +kernel) checked40 checked41
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 307 501 3103 := .split ⟨180, of_decide_eq_true rfl⟩ cert38 cert39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944964327258700963840524288 77371252457588066994880512 cert37 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457628237801584255190909562649873480944964327258700963840524288 77371252457588066994880512 2860527772532462784457628239334079796056798421008220508095273510877440086024126464 1532495540865888858358347027227680436076327189178482688 ⟨180, of_decide_eq_true rfl⟩ cert38 cert39 (by decide +kernel) checked38 checked39
/-- The coverage subtree at node 506; `checked506` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert506 : Certificate 307 501 3103 := (.reject ⟨915, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked506 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873481022335579714037231021719552 2251799813685248 cert506 = true := by
  decide +kernel
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 307 501 3103 := .split ⟨86, of_decide_eq_true rfl⟩ cert37 cert506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944964327258700963840524288 2251799813685248 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457628237801584255190909562649873480944964327258700963840524288 2251799813685248 2860527772532462784457628237801584255190909562649873481022335579714037231021719552 77371252457588066994880512 ⟨86, of_decide_eq_true rfl⟩ cert37 cert506 (by decide +kernel) checked37 checked506
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 307 501 3103 := .split ⟨73, of_decide_eq_true rfl⟩ cert35 cert36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944954882525735224550096896 2251799813685248 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457628237801584255190909562649873480944954882525735224550096896 2251799813685248 2860527772532462784457628237801584255190909562649873480944964327258700963840524288 9444735217539104112640 ⟨73, of_decide_eq_true rfl⟩ cert35 cert36 (by decide +kernel) checked35 checked36
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 307 501 3103 := .split ⟨74, of_decide_eq_true rfl⟩ cert33 cert34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944935993059803745969242112 2251799813685248 cert32 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457628237801584255190909562649873480944935993059803745969242112 2251799813685248 2860527772532462784457628237801584255190909562649873480944954882525735224550096896 18889468183278394540032 ⟨74, of_decide_eq_true rfl⟩ cert33 cert34 (by decide +kernel) checked33 checked34
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 307 501 3103 := .split ⟨49, of_decide_eq_true rfl⟩ cert31 cert32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944935993059240796015820800 2251799813685248 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457628237801584255190909562649873480944935993059240796015820800 2251799813685248 2860527772532462784457628237801584255190909562649873480944935993059803745969242112 2814749767106560 ⟨49, of_decide_eq_true rfl⟩ cert31 cert32 (by decide +kernel) checked31 checked32
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 307 501 3103 := .split ⟨195, of_decide_eq_true rfl⟩ cert29 cert30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 2860527772532462784457578020987701161744798876334487819613607174215685083739717632 2251799813685248 cert28 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457578020987701161744798876334487819613607174215685083739717632 2251799813685248 2860527772532462784457628237801584255190909562649873480944935993059240796015820800 50216813883093446110686315385661331328818845807512089788416 ⟨195, of_decide_eq_true rfl⟩ cert29 cert30 (by decide +kernel) checked29 checked30
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 307 501 3103 := .split ⟨202, of_decide_eq_true rfl⟩ cert27 cert28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 2860527772532462784451150268810665200642631027965123169203518362240553912398512128 2251799813685248 cert26 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784451150268810665200642631027965123169203518362240553912398512128 2251799813685248 2860527772532462784457578020987701161744798876334487819613607174215685083739717632 6427752177035961102167848369364650410088811977382971154890752 ⟨202, of_decide_eq_true rfl⟩ cert27 cert28 (by decide +kernel) checked27 checked28
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 307 501 3103 := .split ⟨269, of_decide_eq_true rfl⟩ cert25 cert26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 1911958977500368511541256759619493859508643313584195668592281834047729554388156416 2251799813685248 cert24 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1911958977500368511541256759619493859508643313584195668592281834047729554388156416 2251799813685248 2860527772532462784451150268810665200642631027965123169203518362240553912398512128 948568795032094272909893509191171341133987714380927500611236528195076157824040960 ⟨269, of_decide_eq_true rfl⟩ cert25 cert26 (by decide +kernel) checked25 checked26
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 307 501 3103 := .split ⟨193, of_decide_eq_true rfl⟩ cert23 cert24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 1911958977500368511541244205416023086147115642005349253259449629336840626319130624 2251799813685248 cert22 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1911958977500368511541244205416023086147115642005349253259449629336840626319130624 2251799813685248 1911958977500368511541256759619493859508643313584195668592281834047729554388156416 12554203470773361527671578846415332832204713140727882711040 ⟨193, of_decide_eq_true rfl⟩ cert23 cert24 (by decide +kernel) checked23 checked24
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 307 501 3103 := .split ⟨159, of_decide_eq_true rfl⟩ cert21 cert22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 1911958977500368511541244205416022355396296976553890151417033271195330798352859136 2251799813685248 cert20 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1911958977500368511541244205416022355396296976553890151417033271195330798352859136 2251799813685248 1911958977500368511541244205416023086147115642005349253259449629336840626319130624 730750818665451459101842416358143761627779956736 ⟨159, of_decide_eq_true rfl⟩ cert21 cert22 (by decide +kernel) checked21 checked22
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 307 501 3103 := .split ⟨154, of_decide_eq_true rfl⟩ cert19 cert20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 1911958977500368511541244205416022332560333893258532054484457760003408616228913152 2251799813685248 cert18 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1911958977500368511541244205416022332560333893258532054484457760003408616228913152 2251799813685248 1911958977500368511541244205416022355396296976553890151417033271195330798352859136 22835963083295358096932575511194173981937631232 ⟨154, of_decide_eq_true rfl⟩ cert19 cert20 (by decide +kernel) checked19 checked20
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 307 501 3103 := .split ⟨270, of_decide_eq_true rfl⟩ cert17 cert18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 14821387436179965721457187033679650292358464496677053261984703617759900208201728 2251799813685248 cert16 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14821387436179965721457187033679650292358464496677053261984703617759900208201728 2251799813685248 1911958977500368511541244205416022332560333893258532054484457760003408616228913152 1897137590064188545819787018382342682267975428761855001222473056387900515834396672 ⟨270, of_decide_eq_true rfl⟩ cert17 cert18 (by decide +kernel) checked17 checked18
/-- The coverage subtree at node 507; `checked507` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert507 : Certificate 307 501 3103 := (.reject ⟨527, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked507 : Certificate.checkMask projection candidates clauses 14821387436179965721457187033679650292358464496677053261984703620011700021886976 0 cert507 = true := by
  decide +kernel
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 307 501 3103 := .split ⟨51, of_decide_eq_true rfl⟩ cert16 cert507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 14821387436179965721457187033679650292358464496677053261984703617759900208201728 0 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14821387436179965721457187033679650292358464496677053261984703617759900208201728 0 14821387436179965721457187033679650292358464496677053261984703620011700021886976 2251799813685248 ⟨51, of_decide_eq_true rfl⟩ cert16 cert507 (by decide +kernel) checked16 checked507
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 307 501 3103 := .split ⟨263, of_decide_eq_true rfl⟩ cert14 cert15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 13803492707240100952567598087139906459475061064934132864747019614289920 0 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13803492707240100952567598087139906459475061064934132864747019614289920 0 14821387436179965721457187033679650292358464496677053261984703617759900208201728 14821387422376473014217086081112052205218558037201992197050570753012880593911808 ⟨263, of_decide_eq_true rfl⟩ cert14 cert15 (by decide +kernel) checked14 checked15
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 307 501 3103 := .split ⟨233, of_decide_eq_true rfl⟩ cert12 cert13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 13658973377698086362585855554572843120593359754421971166691328 0 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13658973377698086362585855554572843120593359754421971166691328 0 13803492707240100952567598087139906459475061064934132864747019614289920 13803492693581127574869511724554050904902217944340773110325048447598592 ⟨233, of_decide_eq_true rfl⟩ cert12 cert13 (by decide +kernel) checked12 checked13
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 307 501 3103 := .split ⟨203, of_decide_eq_true rfl⟩ cert10 cert11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 803469023626164158250158815843542300415735804159628484280320 0 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 803469023626164158250158815843542300415735804159628484280320 0 13658973377698086362585855554572843120593359754421971166691328 12855504354071922204335696738729300820177623950262342682411008 ⟨203, of_decide_eq_true rfl⟩ cert10 cert11 (by decide +kernel) checked10 checked11
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 307 501 3103 := .split ⟨199, of_decide_eq_true rfl⟩ cert8 cert9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 1496669020479177769672960999154634307268232066629632 0 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1496669020479177769672960999154634307268232066629632 0 803469023626164158250158815843542300415735804159628484280320 803469022129495137770981046170581301261101496891396417650688 ⟨199, of_decide_eq_true rfl⟩ cert8 cert9 (by decide +kernel) checked8 checked9
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 307 501 3103 := .split ⟨170, of_decide_eq_true rfl⟩ cert6 cert7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 91343852333181432387730453160495140557142622208 0 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 91343852333181432387730453160495140557142622208 0 1496669020479177769672960999154634307268232066629632 1496577676626844588240573268701473812127674924007424 ⟨170, of_decide_eq_true rfl⟩ cert6 cert7 (by decide +kernel) checked6 checked7
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 307 501 3103 := .split ⟨156, of_decide_eq_true rfl⟩ cert4 cert5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 151115727451828646838272 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 151115727451828646838272 0 91343852333181432387730453160495140557142622208 91343852333181432387730302044767688728495783936 ⟨156, of_decide_eq_true rfl⟩ cert4 cert5 (by decide +kernel) checked4 checked5
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 307 501 3103 := .split ⟨77, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 151115727451828646838272 151115727451828646838272 ⟨77, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 307) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates
