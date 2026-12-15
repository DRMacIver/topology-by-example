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
noncomputable def commonClauses (i : Fin 1871) : List (Literal 307) := (if i.val < 935 then (if i.val < 467 then (if i.val < 233 then (if i.val < 116 then (if i.val < 58 then (if i.val < 29 then (if i.val < 14 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then [(⟨0, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else (if i.val < 2 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 5 then (if i.val < 4 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 6 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 10 then (if i.val < 8 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else (if i.val < 9 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 12 then (if i.val < 11 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 13 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 21 then (if i.val < 17 then (if i.val < 15 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 16 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)])) else (if i.val < 19 then (if i.val < 18 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)]) else (if i.val < 20 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 25 then (if i.val < 23 then (if i.val < 22 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]) else (if i.val < 24 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 27 then (if i.val < 26 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)]) else (if i.val < 28 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 43 then (if i.val < 36 then (if i.val < 32 then (if i.val < 30 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 31 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 34 then (if i.val < 33 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 35 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 39 then (if i.val < 37 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 38 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false)])) else (if i.val < 41 then (if i.val < 40 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)]) else (if i.val < 42 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true), (⟨95, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 50 then (if i.val < 46 then (if i.val < 44 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else (if i.val < 45 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨9, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])) else (if i.val < 48 then (if i.val < 47 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 49 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 54 then (if i.val < 52 then (if i.val < 51 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 53 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 56 then (if i.val < 55 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 57 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 87 then (if i.val < 72 then (if i.val < 65 then (if i.val < 61 then (if i.val < 59 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 60 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 63 then (if i.val < 62 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)]) else (if i.val < 64 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 68 then (if i.val < 66 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 67 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 70 then (if i.val < 69 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]) else (if i.val < 71 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 79 then (if i.val < 75 then (if i.val < 73 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 74 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 77 then (if i.val < 76 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 78 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 83 then (if i.val < 81 then (if i.val < 80 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)]) else (if i.val < 82 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 85 then (if i.val < 84 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 86 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 101 then (if i.val < 94 then (if i.val < 90 then (if i.val < 88 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 89 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)])) else (if i.val < 92 then (if i.val < 91 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 93 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 97 then (if i.val < 95 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else (if i.val < 96 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 99 then (if i.val < 98 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 100 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨222, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨222, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 108 then (if i.val < 104 then (if i.val < 102 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 103 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 106 then (if i.val < 105 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)]) else (if i.val < 107 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 112 then (if i.val < 110 then (if i.val < 109 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)]) else (if i.val < 111 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 114 then (if i.val < 113 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 115 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 174 then (if i.val < 145 then (if i.val < 130 then (if i.val < 123 then (if i.val < 119 then (if i.val < 117 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)] else (if i.val < 118 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 121 then (if i.val < 120 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)]) else (if i.val < 122 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 126 then (if i.val < 124 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false)] else (if i.val < 125 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 128 then (if i.val < 127 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 129 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 137 then (if i.val < 133 then (if i.val < 131 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 132 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])) else (if i.val < 135 then (if i.val < 134 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]) else (if i.val < 136 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false)] else [(⟨37, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 141 then (if i.val < 139 then (if i.val < 138 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)]) else (if i.val < 140 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 143 then (if i.val < 142 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 144 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 159 then (if i.val < 152 then (if i.val < 148 then (if i.val < 146 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 147 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 150 then (if i.val < 149 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 151 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 155 then (if i.val < 153 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 154 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)])) else (if i.val < 157 then (if i.val < 156 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]) else (if i.val < 158 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 166 then (if i.val < 162 then (if i.val < 160 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 161 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])) else (if i.val < 164 then (if i.val < 163 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 165 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 170 then (if i.val < 168 then (if i.val < 167 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 169 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 172 then (if i.val < 171 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 173 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 203 then (if i.val < 188 then (if i.val < 181 then (if i.val < 177 then (if i.val < 175 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 176 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)])) else (if i.val < 179 then (if i.val < 178 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 180 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true), (⟨300, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 184 then (if i.val < 182 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else (if i.val < 183 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)])) else (if i.val < 186 then (if i.val < 185 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 187 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 195 then (if i.val < 191 then (if i.val < 189 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 190 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)])) else (if i.val < 193 then (if i.val < 192 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]) else (if i.val < 194 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 199 then (if i.val < 197 then (if i.val < 196 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 198 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)])) else (if i.val < 201 then (if i.val < 200 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 202 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 218 then (if i.val < 210 then (if i.val < 206 then (if i.val < 204 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 205 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 208 then (if i.val < 207 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 209 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 214 then (if i.val < 212 then (if i.val < 211 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]) else (if i.val < 213 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 216 then (if i.val < 215 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, false)]) else (if i.val < 217 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 225 then (if i.val < 221 then (if i.val < 219 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 220 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 223 then (if i.val < 222 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 224 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 229 then (if i.val < 227 then (if i.val < 226 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 228 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 231 then (if i.val < 230 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]) else (if i.val < 232 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 350 then (if i.val < 291 then (if i.val < 262 then (if i.val < 247 then (if i.val < 240 then (if i.val < 236 then (if i.val < 234 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else (if i.val < 235 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)])) else (if i.val < 238 then (if i.val < 237 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)]) else (if i.val < 239 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 243 then (if i.val < 241 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 242 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 245 then (if i.val < 244 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]) else (if i.val < 246 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 254 then (if i.val < 250 then (if i.val < 248 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 249 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 252 then (if i.val < 251 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 253 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 258 then (if i.val < 256 then (if i.val < 255 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 257 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)])) else (if i.val < 260 then (if i.val < 259 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 261 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 276 then (if i.val < 269 then (if i.val < 265 then (if i.val < 263 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 264 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 267 then (if i.val < 266 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 268 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 272 then (if i.val < 270 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 271 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false)])) else (if i.val < 274 then (if i.val < 273 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false)]) else (if i.val < 275 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 283 then (if i.val < 279 then (if i.val < 277 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false)] else (if i.val < 278 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false)])) else (if i.val < 281 then (if i.val < 280 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false)]) else (if i.val < 282 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 287 then (if i.val < 285 then (if i.val < 284 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 286 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)])) else (if i.val < 289 then (if i.val < 288 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]) else (if i.val < 290 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 320 then (if i.val < 305 then (if i.val < 298 then (if i.val < 294 then (if i.val < 292 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else (if i.val < 293 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 296 then (if i.val < 295 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]) else (if i.val < 297 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 301 then (if i.val < 299 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 300 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])) else (if i.val < 303 then (if i.val < 302 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 304 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 312 then (if i.val < 308 then (if i.val < 306 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 307 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 310 then (if i.val < 309 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 311 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 316 then (if i.val < 314 then (if i.val < 313 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 315 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 318 then (if i.val < 317 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)]) else (if i.val < 319 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 335 then (if i.val < 327 then (if i.val < 323 then (if i.val < 321 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 322 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 325 then (if i.val < 324 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 326 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 331 then (if i.val < 329 then (if i.val < 328 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 330 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 333 then (if i.val < 332 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 334 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 342 then (if i.val < 338 then (if i.val < 336 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 337 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 340 then (if i.val < 339 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)]) else (if i.val < 341 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 346 then (if i.val < 344 then (if i.val < 343 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 345 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 348 then (if i.val < 347 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)]) else (if i.val < 349 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 408 then (if i.val < 379 then (if i.val < 364 then (if i.val < 357 then (if i.val < 353 then (if i.val < 351 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else (if i.val < 352 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 355 then (if i.val < 354 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 356 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 360 then (if i.val < 358 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 359 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, false)])) else (if i.val < 362 then (if i.val < 361 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 363 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 371 then (if i.val < 367 then (if i.val < 365 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 366 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 369 then (if i.val < 368 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 370 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 375 then (if i.val < 373 then (if i.val < 372 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)]) else (if i.val < 374 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 377 then (if i.val < 376 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 378 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 393 then (if i.val < 386 then (if i.val < 382 then (if i.val < 380 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 381 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 384 then (if i.val < 383 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 385 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 389 then (if i.val < 387 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 388 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)])) else (if i.val < 391 then (if i.val < 390 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 392 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 400 then (if i.val < 396 then (if i.val < 394 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 395 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 398 then (if i.val < 397 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false)]) else (if i.val < 399 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 404 then (if i.val < 402 then (if i.val < 401 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)]) else (if i.val < 403 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)])) else (if i.val < 406 then (if i.val < 405 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 407 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 437 then (if i.val < 422 then (if i.val < 415 then (if i.val < 411 then (if i.val < 409 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 410 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 413 then (if i.val < 412 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false)]) else (if i.val < 414 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 418 then (if i.val < 416 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, false)] else (if i.val < 417 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 420 then (if i.val < 419 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 421 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 429 then (if i.val < 425 then (if i.val < 423 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 424 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 427 then (if i.val < 426 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)]) else (if i.val < 428 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 433 then (if i.val < 431 then (if i.val < 430 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 432 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 435 then (if i.val < 434 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]) else (if i.val < 436 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 452 then (if i.val < 444 then (if i.val < 440 then (if i.val < 438 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 439 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)])) else (if i.val < 442 then (if i.val < 441 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 443 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 448 then (if i.val < 446 then (if i.val < 445 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]) else (if i.val < 447 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])) else (if i.val < 450 then (if i.val < 449 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 451 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨102, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 459 then (if i.val < 455 then (if i.val < 453 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 454 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨280, of_decide_eq_true rfl⟩, true)])) else (if i.val < 457 then (if i.val < 456 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 458 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 463 then (if i.val < 461 then (if i.val < 460 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 462 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 465 then (if i.val < 464 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 466 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 701 then (if i.val < 584 then (if i.val < 525 then (if i.val < 496 then (if i.val < 481 then (if i.val < 474 then (if i.val < 470 then (if i.val < 468 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 469 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 472 then (if i.val < 471 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]) else (if i.val < 473 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 477 then (if i.val < 475 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 476 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)])) else (if i.val < 479 then (if i.val < 478 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 480 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 488 then (if i.val < 484 then (if i.val < 482 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 483 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 486 then (if i.val < 485 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 487 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 492 then (if i.val < 490 then (if i.val < 489 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]) else (if i.val < 491 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 494 then (if i.val < 493 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)]) else (if i.val < 495 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 510 then (if i.val < 503 then (if i.val < 499 then (if i.val < 497 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 498 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 501 then (if i.val < 500 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 502 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 506 then (if i.val < 504 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 505 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 508 then (if i.val < 507 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 509 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 517 then (if i.val < 513 then (if i.val < 511 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)] else (if i.val < 512 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)])) else (if i.val < 515 then (if i.val < 514 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 516 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 521 then (if i.val < 519 then (if i.val < 518 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 520 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)])) else (if i.val < 523 then (if i.val < 522 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 524 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 554 then (if i.val < 539 then (if i.val < 532 then (if i.val < 528 then (if i.val < 526 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else (if i.val < 527 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 530 then (if i.val < 529 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)]) else (if i.val < 531 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 535 then (if i.val < 533 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 534 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨43, of_decide_eq_true rfl⟩, false)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 537 then (if i.val < 536 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]) else (if i.val < 538 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 546 then (if i.val < 542 then (if i.val < 540 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 541 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 544 then (if i.val < 543 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)]) else (if i.val < 545 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 550 then (if i.val < 548 then (if i.val < 547 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 549 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 552 then (if i.val < 551 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 553 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 569 then (if i.val < 561 then (if i.val < 557 then (if i.val < 555 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 556 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 559 then (if i.val < 558 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)]) else (if i.val < 560 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 565 then (if i.val < 563 then (if i.val < 562 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]) else (if i.val < 564 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])) else (if i.val < 567 then (if i.val < 566 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 568 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 576 then (if i.val < 572 then (if i.val < 570 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 571 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 574 then (if i.val < 573 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 575 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 580 then (if i.val < 578 then (if i.val < 577 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 579 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 582 then (if i.val < 581 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 583 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 642 then (if i.val < 613 then (if i.val < 598 then (if i.val < 591 then (if i.val < 587 then (if i.val < 585 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 586 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)])) else (if i.val < 589 then (if i.val < 588 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)]) else (if i.val < 590 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 594 then (if i.val < 592 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 593 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])) else (if i.val < 596 then (if i.val < 595 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 597 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 605 then (if i.val < 601 then (if i.val < 599 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 600 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 603 then (if i.val < 602 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 604 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 609 then (if i.val < 607 then (if i.val < 606 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)]) else (if i.val < 608 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 611 then (if i.val < 610 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 612 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 627 then (if i.val < 620 then (if i.val < 616 then (if i.val < 614 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else (if i.val < 615 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 618 then (if i.val < 617 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 619 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 623 then (if i.val < 621 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 622 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 625 then (if i.val < 624 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 626 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 634 then (if i.val < 630 then (if i.val < 628 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 629 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])) else (if i.val < 632 then (if i.val < 631 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 633 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 638 then (if i.val < 636 then (if i.val < 635 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]) else (if i.val < 637 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])) else (if i.val < 640 then (if i.val < 639 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 641 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 671 then (if i.val < 656 then (if i.val < 649 then (if i.val < 645 then (if i.val < 643 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else (if i.val < 644 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 647 then (if i.val < 646 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 648 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 652 then (if i.val < 650 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 651 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)])) else (if i.val < 654 then (if i.val < 653 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 655 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 663 then (if i.val < 659 then (if i.val < 657 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 658 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)])) else (if i.val < 661 then (if i.val < 660 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 662 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 667 then (if i.val < 665 then (if i.val < 664 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 666 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])) else (if i.val < 669 then (if i.val < 668 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 670 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 686 then (if i.val < 678 then (if i.val < 674 then (if i.val < 672 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 673 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 676 then (if i.val < 675 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 677 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 682 then (if i.val < 680 then (if i.val < 679 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 681 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 684 then (if i.val < 683 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 685 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 693 then (if i.val < 689 then (if i.val < 687 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 688 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 691 then (if i.val < 690 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)]) else (if i.val < 692 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 697 then (if i.val < 695 then (if i.val < 694 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]) else (if i.val < 696 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 699 then (if i.val < 698 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]) else (if i.val < 700 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 818 then (if i.val < 759 then (if i.val < 730 then (if i.val < 715 then (if i.val < 708 then (if i.val < 704 then (if i.val < 702 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 703 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)])) else (if i.val < 706 then (if i.val < 705 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]) else (if i.val < 707 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 711 then (if i.val < 709 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else (if i.val < 710 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 713 then (if i.val < 712 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 714 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 722 then (if i.val < 718 then (if i.val < 716 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 717 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])) else (if i.val < 720 then (if i.val < 719 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)]) else (if i.val < 721 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 726 then (if i.val < 724 then (if i.val < 723 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 725 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 728 then (if i.val < 727 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 729 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 744 then (if i.val < 737 then (if i.val < 733 then (if i.val < 731 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 732 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)])) else (if i.val < 735 then (if i.val < 734 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 736 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 740 then (if i.val < 738 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 739 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 742 then (if i.val < 741 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 743 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 751 then (if i.val < 747 then (if i.val < 745 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 746 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 749 then (if i.val < 748 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 750 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 755 then (if i.val < 753 then (if i.val < 752 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)]) else (if i.val < 754 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 757 then (if i.val < 756 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]) else (if i.val < 758 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 788 then (if i.val < 773 then (if i.val < 766 then (if i.val < 762 then (if i.val < 760 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 761 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)])) else (if i.val < 764 then (if i.val < 763 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)]) else (if i.val < 765 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 769 then (if i.val < 767 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 768 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, false)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 771 then (if i.val < 770 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, true), (⟨18, of_decide_eq_true rfl⟩, true)]) else (if i.val < 772 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 780 then (if i.val < 776 then (if i.val < 774 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false)] else (if i.val < 775 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 778 then (if i.val < 777 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 779 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 784 then (if i.val < 782 then (if i.val < 781 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 783 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 786 then (if i.val < 785 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)]) else (if i.val < 787 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 803 then (if i.val < 795 then (if i.val < 791 then (if i.val < 789 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else (if i.val < 790 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])) else (if i.val < 793 then (if i.val < 792 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 794 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 799 then (if i.val < 797 then (if i.val < 796 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)]) else (if i.val < 798 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 801 then (if i.val < 800 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 802 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 810 then (if i.val < 806 then (if i.val < 804 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 805 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])) else (if i.val < 808 then (if i.val < 807 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]) else (if i.val < 809 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 814 then (if i.val < 812 then (if i.val < 811 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)]) else (if i.val < 813 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 816 then (if i.val < 815 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]) else (if i.val < 817 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 876 then (if i.val < 847 then (if i.val < 832 then (if i.val < 825 then (if i.val < 821 then (if i.val < 819 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 820 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 823 then (if i.val < 822 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 824 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 828 then (if i.val < 826 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else (if i.val < 827 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])) else (if i.val < 830 then (if i.val < 829 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 831 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 839 then (if i.val < 835 then (if i.val < 833 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 834 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 837 then (if i.val < 836 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)]) else (if i.val < 838 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 843 then (if i.val < 841 then (if i.val < 840 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 842 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 845 then (if i.val < 844 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 846 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 861 then (if i.val < 854 then (if i.val < 850 then (if i.val < 848 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 849 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 852 then (if i.val < 851 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 853 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 857 then (if i.val < 855 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 856 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 859 then (if i.val < 858 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 860 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 868 then (if i.val < 864 then (if i.val < 862 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 863 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)])) else (if i.val < 866 then (if i.val < 865 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 867 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨157, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 872 then (if i.val < 870 then (if i.val < 869 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)]) else (if i.val < 871 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)])) else (if i.val < 874 then (if i.val < 873 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]) else (if i.val < 875 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 905 then (if i.val < 890 then (if i.val < 883 then (if i.val < 879 then (if i.val < 877 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 878 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)])) else (if i.val < 881 then (if i.val < 880 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 882 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨164, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 886 then (if i.val < 884 then [(⟨164, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 885 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨165, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)])) else (if i.val < 888 then (if i.val < 887 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)]) else (if i.val < 889 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else [(⟨167, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 897 then (if i.val < 893 then (if i.val < 891 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 892 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)])) else (if i.val < 895 then (if i.val < 894 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)]) else (if i.val < 896 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨171, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 901 then (if i.val < 899 then (if i.val < 898 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨172, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)]) else (if i.val < 900 then [(⟨172, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨173, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 903 then (if i.val < 902 then [(⟨173, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨174, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)]) else (if i.val < 904 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else [(⟨175, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 920 then (if i.val < 912 then (if i.val < 908 then (if i.val < 906 then [(⟨176, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else (if i.val < 907 then [(⟨176, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨177, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)])) else (if i.val < 910 then (if i.val < 909 then [(⟨177, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 911 then [(⟨178, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 916 then (if i.val < 914 then (if i.val < 913 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]) else (if i.val < 915 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])) else (if i.val < 918 then (if i.val < 917 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 919 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 927 then (if i.val < 923 then (if i.val < 921 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 922 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)])) else (if i.val < 925 then (if i.val < 924 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]) else (if i.val < 926 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 931 then (if i.val < 929 then (if i.val < 928 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 930 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)])) else (if i.val < 933 then (if i.val < 932 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)]) else (if i.val < 934 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)])))))))))) else (if i.val < 1403 then (if i.val < 1169 then (if i.val < 1052 then (if i.val < 993 then (if i.val < 964 then (if i.val < 949 then (if i.val < 942 then (if i.val < 938 then (if i.val < 936 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 937 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 940 then (if i.val < 939 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 941 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 945 then (if i.val < 943 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 944 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 947 then (if i.val < 946 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 948 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 956 then (if i.val < 952 then (if i.val < 950 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 951 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 954 then (if i.val < 953 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 955 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 960 then (if i.val < 958 then (if i.val < 957 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 959 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 962 then (if i.val < 961 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)]) else (if i.val < 963 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 978 then (if i.val < 971 then (if i.val < 967 then (if i.val < 965 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 966 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)])) else (if i.val < 969 then (if i.val < 968 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 970 then [(⟨286, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 974 then (if i.val < 972 then [(⟨224, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 973 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])) else (if i.val < 976 then (if i.val < 975 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)]) else (if i.val < 977 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨186, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 985 then (if i.val < 981 then (if i.val < 979 then [(⟨186, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 980 then [(⟨186, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 983 then (if i.val < 982 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]) else (if i.val < 984 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 989 then (if i.val < 987 then (if i.val < 986 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)]) else (if i.val < 988 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 991 then (if i.val < 990 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)]) else (if i.val < 992 then [(⟨121, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1022 then (if i.val < 1007 then (if i.val < 1000 then (if i.val < 996 then (if i.val < 994 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨235, of_decide_eq_true rfl⟩, true)] else (if i.val < 995 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 998 then (if i.val < 997 then [(⟨265, of_decide_eq_true rfl⟩, true), (⟨185, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 999 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1003 then (if i.val < 1001 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1002 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1005 then (if i.val < 1004 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨189, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1006 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨192, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1014 then (if i.val < 1010 then (if i.val < 1008 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 1009 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1012 then (if i.val < 1011 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1013 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1018 then (if i.val < 1016 then (if i.val < 1015 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1017 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1020 then (if i.val < 1019 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1021 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1037 then (if i.val < 1029 then (if i.val < 1025 then (if i.val < 1023 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 1024 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1027 then (if i.val < 1026 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1028 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1033 then (if i.val < 1031 then (if i.val < 1030 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1032 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1035 then (if i.val < 1034 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1036 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1044 then (if i.val < 1040 then (if i.val < 1038 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 1039 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1042 then (if i.val < 1041 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1043 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1048 then (if i.val < 1046 then (if i.val < 1045 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1047 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1050 then (if i.val < 1049 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1051 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1110 then (if i.val < 1081 then (if i.val < 1066 then (if i.val < 1059 then (if i.val < 1055 then (if i.val < 1053 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 1054 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true), (⟨282, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1057 then (if i.val < 1056 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1058 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1062 then (if i.val < 1060 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 1061 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨202, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1064 then (if i.val < 1063 then [(⟨202, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1065 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1073 then (if i.val < 1069 then (if i.val < 1067 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else (if i.val < 1068 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨204, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1071 then (if i.val < 1070 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1072 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨205, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1077 then (if i.val < 1075 then (if i.val < 1074 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1076 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1079 then (if i.val < 1078 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1080 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1095 then (if i.val < 1088 then (if i.val < 1084 then (if i.val < 1082 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 1083 then [(⟨208, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1086 then (if i.val < 1085 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨211, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1087 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨213, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1091 then (if i.val < 1089 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 1090 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1093 then (if i.val < 1092 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1094 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1102 then (if i.val < 1098 then (if i.val < 1096 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 1097 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1100 then (if i.val < 1099 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1101 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1106 then (if i.val < 1104 then (if i.val < 1103 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1105 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1108 then (if i.val < 1107 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1109 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1139 then (if i.val < 1124 then (if i.val < 1117 then (if i.val < 1113 then (if i.val < 1111 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else (if i.val < 1112 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1115 then (if i.val < 1114 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1116 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1120 then (if i.val < 1118 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1119 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1122 then (if i.val < 1121 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1123 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1131 then (if i.val < 1127 then (if i.val < 1125 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1126 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1129 then (if i.val < 1128 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1130 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1135 then (if i.val < 1133 then (if i.val < 1132 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1134 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1137 then (if i.val < 1136 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1138 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1154 then (if i.val < 1146 then (if i.val < 1142 then (if i.val < 1140 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 1141 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1144 then (if i.val < 1143 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨221, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1145 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1150 then (if i.val < 1148 then (if i.val < 1147 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1149 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1152 then (if i.val < 1151 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1153 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, false)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨121, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 1161 then (if i.val < 1157 then (if i.val < 1155 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else (if i.val < 1156 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1159 then (if i.val < 1158 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1160 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1165 then (if i.val < 1163 then (if i.val < 1162 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1164 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1167 then (if i.val < 1166 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1168 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1286 then (if i.val < 1227 then (if i.val < 1198 then (if i.val < 1183 then (if i.val < 1176 then (if i.val < 1172 then (if i.val < 1170 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1171 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1174 then (if i.val < 1173 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1175 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1179 then (if i.val < 1177 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 1178 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1181 then (if i.val < 1180 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1182 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1190 then (if i.val < 1186 then (if i.val < 1184 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 1185 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1188 then (if i.val < 1187 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1189 then [(⟨226, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨226, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1194 then (if i.val < 1192 then (if i.val < 1191 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1193 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1196 then (if i.val < 1195 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1197 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1212 then (if i.val < 1205 then (if i.val < 1201 then (if i.val < 1199 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 1200 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1203 then (if i.val < 1202 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1204 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1208 then (if i.val < 1206 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 1207 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1210 then (if i.val < 1209 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1211 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1219 then (if i.val < 1215 then (if i.val < 1213 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1214 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1217 then (if i.val < 1216 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1218 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1223 then (if i.val < 1221 then (if i.val < 1220 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1222 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1225 then (if i.val < 1224 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1226 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1256 then (if i.val < 1241 then (if i.val < 1234 then (if i.val < 1230 then (if i.val < 1228 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else (if i.val < 1229 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1232 then (if i.val < 1231 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1233 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1237 then (if i.val < 1235 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 1236 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1239 then (if i.val < 1238 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1240 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1248 then (if i.val < 1244 then (if i.val < 1242 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else (if i.val < 1243 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1246 then (if i.val < 1245 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1247 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1252 then (if i.val < 1250 then (if i.val < 1249 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1251 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1254 then (if i.val < 1253 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1255 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1271 then (if i.val < 1263 then (if i.val < 1259 then (if i.val < 1257 then [(⟨239, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 1258 then [(⟨239, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨240, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1261 then (if i.val < 1260 then [(⟨240, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨240, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1262 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1267 then (if i.val < 1265 then (if i.val < 1264 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1266 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1269 then (if i.val < 1268 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1270 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1278 then (if i.val < 1274 then (if i.val < 1272 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)] else (if i.val < 1273 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1276 then (if i.val < 1275 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1277 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1282 then (if i.val < 1280 then (if i.val < 1279 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1281 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1284 then (if i.val < 1283 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1285 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1344 then (if i.val < 1315 then (if i.val < 1300 then (if i.val < 1293 then (if i.val < 1289 then (if i.val < 1287 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else (if i.val < 1288 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨247, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1291 then (if i.val < 1290 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨247, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1292 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨248, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1296 then (if i.val < 1294 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else (if i.val < 1295 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨248, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1298 then (if i.val < 1297 then [(⟨249, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨249, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1299 then [(⟨249, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨250, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1307 then (if i.val < 1303 then (if i.val < 1301 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else (if i.val < 1302 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else [(⟨252, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1305 then (if i.val < 1304 then [(⟨253, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)] else [(⟨253, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1306 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1311 then (if i.val < 1309 then (if i.val < 1308 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true), (⟨278, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1310 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1313 then (if i.val < 1312 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨256, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1314 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1329 then (if i.val < 1322 then (if i.val < 1318 then (if i.val < 1316 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 1317 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1320 then (if i.val < 1319 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else [(⟨258, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1321 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1325 then (if i.val < 1323 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 1324 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1327 then (if i.val < 1326 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1328 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1336 then (if i.val < 1332 then (if i.val < 1330 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 1331 then [(⟨264, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1334 then (if i.val < 1333 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1335 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1340 then (if i.val < 1338 then (if i.val < 1337 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1339 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1342 then (if i.val < 1341 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1343 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1373 then (if i.val < 1358 then (if i.val < 1351 then (if i.val < 1347 then (if i.val < 1345 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 1346 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1349 then (if i.val < 1348 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1350 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1354 then (if i.val < 1352 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else (if i.val < 1353 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1356 then (if i.val < 1355 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1357 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1365 then (if i.val < 1361 then (if i.val < 1359 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else (if i.val < 1360 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1363 then (if i.val < 1362 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1364 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1369 then (if i.val < 1367 then (if i.val < 1366 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1368 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1371 then (if i.val < 1370 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1372 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1388 then (if i.val < 1380 then (if i.val < 1376 then (if i.val < 1374 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 1375 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1378 then (if i.val < 1377 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1379 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1384 then (if i.val < 1382 then (if i.val < 1381 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1383 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1386 then (if i.val < 1385 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1387 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1395 then (if i.val < 1391 then (if i.val < 1389 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 1390 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1393 then (if i.val < 1392 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1394 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1399 then (if i.val < 1397 then (if i.val < 1396 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1398 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1401 then (if i.val < 1400 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1402 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1637 then (if i.val < 1520 then (if i.val < 1461 then (if i.val < 1432 then (if i.val < 1417 then (if i.val < 1410 then (if i.val < 1406 then (if i.val < 1404 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 1405 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1408 then (if i.val < 1407 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1409 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1413 then (if i.val < 1411 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 1412 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1415 then (if i.val < 1414 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1416 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1424 then (if i.val < 1420 then (if i.val < 1418 then [(⟨271, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 1419 then [(⟨271, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨271, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1422 then (if i.val < 1421 then [(⟨273, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1423 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1428 then (if i.val < 1426 then (if i.val < 1425 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1427 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1430 then (if i.val < 1429 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1431 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1446 then (if i.val < 1439 then (if i.val < 1435 then (if i.val < 1433 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else (if i.val < 1434 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1437 then (if i.val < 1436 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1438 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1442 then (if i.val < 1440 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 1441 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1444 then (if i.val < 1443 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1445 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else [(⟨281, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1453 then (if i.val < 1449 then (if i.val < 1447 then [(⟨281, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 1448 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1451 then (if i.val < 1450 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1452 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1457 then (if i.val < 1455 then (if i.val < 1454 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1456 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1459 then (if i.val < 1458 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1460 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1490 then (if i.val < 1475 then (if i.val < 1468 then (if i.val < 1464 then (if i.val < 1462 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 1463 then [(⟨283, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨283, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1466 then (if i.val < 1465 then [(⟨284, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨284, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1467 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1471 then (if i.val < 1469 then [(⟨286, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 1470 then [(⟨287, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1473 then (if i.val < 1472 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1474 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1482 then (if i.val < 1478 then (if i.val < 1476 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1477 then [(⟨289, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨291, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1480 then (if i.val < 1479 then [(⟨291, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨291, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1481 then [(⟨292, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨294, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1486 then (if i.val < 1484 then (if i.val < 1483 then [(⟨295, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1485 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1488 then (if i.val < 1487 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1489 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1505 then (if i.val < 1497 then (if i.val < 1493 then (if i.val < 1491 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1492 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1495 then (if i.val < 1494 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1496 then [(⟨298, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨298, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1501 then (if i.val < 1499 then (if i.val < 1498 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1500 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨301, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1503 then (if i.val < 1502 then [(⟨301, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨302, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1504 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1512 then (if i.val < 1508 then (if i.val < 1506 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 1507 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1510 then (if i.val < 1509 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1511 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1516 then (if i.val < 1514 then (if i.val < 1513 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1515 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1518 then (if i.val < 1517 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1519 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1578 then (if i.val < 1549 then (if i.val < 1534 then (if i.val < 1527 then (if i.val < 1523 then (if i.val < 1521 then [(⟨304, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 1522 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1525 then (if i.val < 1524 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1526 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1530 then (if i.val < 1528 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false)] else (if i.val < 1529 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1532 then (if i.val < 1531 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1533 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1541 then (if i.val < 1537 then (if i.val < 1535 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 1536 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1539 then (if i.val < 1538 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1540 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1545 then (if i.val < 1543 then (if i.val < 1542 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1544 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1547 then (if i.val < 1546 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1548 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1563 then (if i.val < 1556 then (if i.val < 1552 then (if i.val < 1550 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)] else (if i.val < 1551 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1554 then (if i.val < 1553 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1555 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1559 then (if i.val < 1557 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 1558 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1561 then (if i.val < 1560 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1562 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1570 then (if i.val < 1566 then (if i.val < 1564 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else (if i.val < 1565 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1568 then (if i.val < 1567 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1569 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1574 then (if i.val < 1572 then (if i.val < 1571 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1573 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1576 then (if i.val < 1575 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1577 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1607 then (if i.val < 1592 then (if i.val < 1585 then (if i.val < 1581 then (if i.val < 1579 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else (if i.val < 1580 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1583 then (if i.val < 1582 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1584 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1588 then (if i.val < 1586 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 1587 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1590 then (if i.val < 1589 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1591 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1599 then (if i.val < 1595 then (if i.val < 1593 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)] else (if i.val < 1594 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1597 then (if i.val < 1596 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1598 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1603 then (if i.val < 1601 then (if i.val < 1600 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1602 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1605 then (if i.val < 1604 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1606 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1622 then (if i.val < 1614 then (if i.val < 1610 then (if i.val < 1608 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 1609 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1612 then (if i.val < 1611 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1613 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1618 then (if i.val < 1616 then (if i.val < 1615 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1617 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1620 then (if i.val < 1619 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1621 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1629 then (if i.val < 1625 then (if i.val < 1623 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else (if i.val < 1624 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1627 then (if i.val < 1626 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1628 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1633 then (if i.val < 1631 then (if i.val < 1630 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1632 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1635 then (if i.val < 1634 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1636 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1754 then (if i.val < 1695 then (if i.val < 1666 then (if i.val < 1651 then (if i.val < 1644 then (if i.val < 1640 then (if i.val < 1638 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else (if i.val < 1639 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1642 then (if i.val < 1641 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1643 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1647 then (if i.val < 1645 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else (if i.val < 1646 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1649 then (if i.val < 1648 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1650 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1658 then (if i.val < 1654 then (if i.val < 1652 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1653 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1656 then (if i.val < 1655 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1657 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1662 then (if i.val < 1660 then (if i.val < 1659 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1661 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1664 then (if i.val < 1663 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1665 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1680 then (if i.val < 1673 then (if i.val < 1669 then (if i.val < 1667 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 1668 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1671 then (if i.val < 1670 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1672 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1676 then (if i.val < 1674 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else (if i.val < 1675 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1678 then (if i.val < 1677 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1679 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1687 then (if i.val < 1683 then (if i.val < 1681 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else (if i.val < 1682 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1685 then (if i.val < 1684 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1686 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1691 then (if i.val < 1689 then (if i.val < 1688 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1690 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1693 then (if i.val < 1692 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1694 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1724 then (if i.val < 1709 then (if i.val < 1702 then (if i.val < 1698 then (if i.val < 1696 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else (if i.val < 1697 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1700 then (if i.val < 1699 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1701 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1705 then (if i.val < 1703 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 1704 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1707 then (if i.val < 1706 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1708 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1716 then (if i.val < 1712 then (if i.val < 1710 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else (if i.val < 1711 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1714 then (if i.val < 1713 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1715 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1720 then (if i.val < 1718 then (if i.val < 1717 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1719 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1722 then (if i.val < 1721 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1723 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1739 then (if i.val < 1731 then (if i.val < 1727 then (if i.val < 1725 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 1726 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1729 then (if i.val < 1728 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1730 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1735 then (if i.val < 1733 then (if i.val < 1732 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1734 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1737 then (if i.val < 1736 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1738 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1746 then (if i.val < 1742 then (if i.val < 1740 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else (if i.val < 1741 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1744 then (if i.val < 1743 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1745 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1750 then (if i.val < 1748 then (if i.val < 1747 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1749 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1752 then (if i.val < 1751 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1753 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1812 then (if i.val < 1783 then (if i.val < 1768 then (if i.val < 1761 then (if i.val < 1757 then (if i.val < 1755 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 1756 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1759 then (if i.val < 1758 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1760 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1764 then (if i.val < 1762 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else (if i.val < 1763 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1766 then (if i.val < 1765 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1767 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1775 then (if i.val < 1771 then (if i.val < 1769 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else (if i.val < 1770 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1773 then (if i.val < 1772 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1774 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1779 then (if i.val < 1777 then (if i.val < 1776 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1778 then [(⟨225, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1781 then (if i.val < 1780 then [(⟨152, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1782 then [(⟨270, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1797 then (if i.val < 1790 then (if i.val < 1786 then (if i.val < 1784 then [(⟨237, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1785 then [(⟨71, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1788 then (if i.val < 1787 then [(⟨297, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1789 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨289, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1793 then (if i.val < 1791 then [(⟨219, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1792 then [(⟨48, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1795 then (if i.val < 1794 then [(⟨47, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1796 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1804 then (if i.val < 1800 then (if i.val < 1798 then [(⟨156, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1799 then [(⟨170, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1802 then (if i.val < 1801 then [(⟨279, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1803 then [(⟨151, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1808 then (if i.val < 1806 then (if i.val < 1805 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1807 then [(⟨230, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨206, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1810 then (if i.val < 1809 then [(⟨172, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨239, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1811 then [(⟨199, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1841 then (if i.val < 1826 then (if i.val < 1819 then (if i.val < 1815 then (if i.val < 1813 then [(⟨135, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1814 then [(⟨282, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1817 then (if i.val < 1816 then [(⟨278, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1818 then [(⟨222, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1822 then (if i.val < 1820 then [(⟨224, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1821 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1824 then (if i.val < 1823 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1825 then [(⟨106, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1833 then (if i.val < 1829 then (if i.val < 1827 then [(⟨232, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 1828 then [(⟨152, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1831 then (if i.val < 1830 then [(⟨270, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1832 then [(⟨237, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1837 then (if i.val < 1835 then (if i.val < 1834 then [(⟨234, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1836 then [(⟨268, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1839 then (if i.val < 1838 then [(⟨289, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1840 then [(⟨48, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1856 then (if i.val < 1848 then (if i.val < 1844 then (if i.val < 1842 then [(⟨47, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 1843 then [(⟨203, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1846 then (if i.val < 1845 then [(⟨201, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1847 then [(⟨170, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1852 then (if i.val < 1850 then (if i.val < 1849 then [(⟨279, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1851 then [(⟨151, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1854 then (if i.val < 1853 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1855 then [(⟨230, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨206, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1863 then (if i.val < 1859 then (if i.val < 1857 then [(⟨172, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 1858 then [(⟨239, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1861 then (if i.val < 1860 then [(⟨74, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1862 then [(⟨282, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1867 then (if i.val < 1865 then (if i.val < 1864 then [(⟨278, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1866 then [(⟨222, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1869 then (if i.val < 1868 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1870 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨306, of_decide_eq_true rfl⟩, true)])))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 1874) : List (Literal 307) := if h : i.val < 1871 then commonClauses ⟨i.val, h⟩ else (if i.val < 1872 then [(⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 1873 then [(⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true)]))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 307 501 1874 := (.reject ⟨1871, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 151115727451828646838272 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 307 501 1874 := (.reject ⟨442, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 151115727451828646838272 91343852333181432387730302044767688728495783936 cert4 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 307 501 1874 := (.reject ⟨443, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 91343852333181432387730453160495140557142622208 1496577676626844588240573268701473812127674924007424 cert6 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 307 501 1874 := (.reject ⟨444, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 1496669020479177769672960999154634307268232066629632 803469022129495137770981046170581301261101496891396417650688 cert8 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 307 501 1874 := (.reject ⟨445, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 803469023626164158250158815843542300415735804159628484280320 12855504354071922204335696738729300820177623950262342682411008 cert10 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 307 501 1874 := (.reject ⟨446, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 13658973377698086362585855554572843120593359754421971166691328 13803492693581127574869511724554050904902217944340773110325048447598592 cert12 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 307 501 1874 := (.reject ⟨447, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 13803492707240100952567598087139906459475061064934132864747019614289920 14821387422376473014217086081112052205218558037201992197050570753012880593911808 cert14 = true := by
  decide +kernel
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 307 501 1874 := (.reject ⟨448, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 14821387436179965721457187033679650292358464496677053261984703617759900208201728 1897137590064188545819787018382342682267975428761855001222473056387900515834396672 cert17 = true := by
  decide +kernel
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 307 501 1874 := (.reject ⟨678, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 1911958977500368511541244205416022332560333893258532054484457760003408616228913152 22835963083295358096932575511194173981937631232 cert19 = true := by
  decide +kernel
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 307 501 1874 := (.reject ⟨843, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 1911958977500368511541244205416022355396296976553890151417033271195330798352859136 730750818665451459101842416358143761627779956736 cert21 = true := by
  decide +kernel
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 307 501 1874 := (.reject ⟨855, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 1911958977500368511541244205416023086147115642005349253259449629336840626319130624 12554203470773361527671578846415332832204713140727882711040 cert23 = true := by
  decide +kernel
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 307 501 1874 := (.reject ⟨874, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 1911958977500368511541256759619493859508643313584195668592281834047729554388156416 948568795032094272909893509191171341133987714380927500611236528195076157824040960 cert25 = true := by
  decide +kernel
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 307 501 1874 := (.reject ⟨233, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 2860527772532462784451150268810665200642631027965123169203518362240553912398512128 6427752177035961102167848369364650410088811977382971154890752 cert27 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 307 501 1874 := (.reject ⟨894, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 2860527772532462784457578020987701161744798876334487819613607174215685083739717632 50216813883093446110686315385661331328818845807512089788416 cert29 = true := by
  decide +kernel
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 307 501 1874 := (.reject ⟨1007, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944935993059240796015820800 2814749767106560 cert31 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 307 501 1874 := (.reject ⟨1035, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944935993059803745969242112 18889468183278394540032 cert33 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 307 501 1874 := (.reject ⟨399, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944954882525735224550096896 9444735217539104112640 cert35 = true := by
  decide +kernel
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 307 501 1874 := (.reject ⟨1036, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944964327258700963840524288 1532495540865888858358347027227680436076327189178482688 cert38 = true := by
  decide +kernel
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 307 501 1874 := (.reject ⟨913, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 2860527772532462784457628239334079796056798421008220508095273510877440086024126464 766247770432944429179173513652525844266957628086681600 cert40 = true := by
  decide +kernel
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 307 501 1874 := (.reject ⟨914, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 2860527772532462784457628240100327566489742850187394021670428102686809647115927552 7410693711188236507108543040556026102609279018600996175896537834094507291836416 cert42 = true := by
  decide +kernel
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 307 501 1874 := (.reject ⟨1037, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 2867938466243651020964736783140883592592352129205995017768953388063316087412883456 401734511064747568885490523085290728001803206033765203705856 cert44 = true := by
  decide +kernel
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 307 501 1874 := (.reject ⟨1038, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161237619729080308419583938811761785621708800 1361129467683831225105956017794067726336 cert46 = true := by
  decide +kernel
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 307 501 1874 := (.reject ⟨701, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310191512694554624 77371252457728804483235840 cert48 = true := by
  decide +kernel
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 307 501 1874 := (.reject ⟨220, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310332250182909952 77371252457588341872787456 cert50 = true := by
  decide +kernel
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 307 501 1874 := (.reject ⟨221, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310332525060816896 196159429230833773869868419475316946755656195706495959040 cert52 = true := by
  decide +kernel
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 307 501 1874 := (.reject ⟨230, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 2867938466243651020965138713811377570995012850726967467413013295508940164561895424 77371252457658435739058176 cert54 = true := by
  decide +kernel
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 307 501 1874 := (.reject ⟨232, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 2867938466243651020965138713811377570995012850726967467413013295509010533306073088 98079714615416886934934209737697159004056891886745419776 cert56 = true := by
  decide +kernel
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 307 501 1874 := (.reject ⟨702, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899785661177205032801047108314353056612352 170141183460546602984144891782878986240 cert58 = true := by
  decide +kernel
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 307 501 1874 := (.reject ⟨681, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795618068940718080 77371252457589166506508288 cert60 = true := by
  decide +kernel
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 307 501 1874 := (.reject ⟨138, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795619168452345856 77371252457588616750694400 cert62 = true := by
  decide +kernel
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 307 501 1874 := (.reject ⟨981, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795619718208159744 411376139330301510538742295639337626323055218865983032832032768 cert64 = true := by
  decide +kernel
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 307 501 1874 := (.reject ⟨985, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 2867938466243651021376514951221393696950642251441698291747716745204014684045312000 1298074292004959364720691077185536 cert66 = true := by
  decide +kernel
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 307 501 1874 := (.reject ⟨642, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 2867938466243651021376514951221393696950642251442996365962350452111147308127617024 115792089237316195423570985008687907853269984665640641410710041595980124520448 cert68 = true := by
  decide +kernel
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 307 501 1874 := (.reject ⟨643, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 2868054258332888337571938522206402384858495521427662006526389909695155221257256960 649037184688105911154379036033024 cert70 = true := by
  decide +kernel
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 307 501 1874 := (.reject ⟨986, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 2868054258332888337571938522206402384858495521428311043633706763148721533298409472 110427941548649020598956093796432407239217743632097437340188454575669248 cert72 = true := by
  decide +kernel
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 307 501 1874 := (.reject ⟨1057, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 2868054258443316279120587542805358478654927928667528787188432948031321920879198208 77409031389451024156590080 cert74 = true := by
  decide +kernel
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 307 501 1874 := (.reject ⟨1058, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 2868054258443316279120587542805358478654927928667528787188470726963184878040907776 20769187511510562971710052311760896 cert76 = true := by
  decide +kernel
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 307 501 1874 := (.reject ⟨649, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 2868054258443316279120587542805358478654927928688297974622610037477306863357788160 6582018229284824168619876730229402020008314714991907520389316608 cert78 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 307 501 1874 := (.reject ⟨652, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 2868054258443316285702605772090182647274804658917699994553553500011626316752224256 10384593794440907714649059653320704 cert80 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 307 501 1874 := (.reject ⟨988, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 2868054258443316285702605772090182647274804658928084588270623155268687309410664448 77371252457869541971591168 cert82 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 307 501 1874 := (.reject ⟨225, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 2868054258443316285702605772090182647274804658928084588270623155268968784387375104 842498333348457493583344221469363458551238134456850478101482700800 cert84 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 307 501 1874 := (.reject ⟨235, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 2868054258443317128200939120547676230619026128291543139431386359661858818875195392 421249166674228746791672110734681729275657752854654033084238790656 cert86 = true := by
  decide +kernel
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 307 501 1874 := (.reject ⟨238, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 2868054258443317549450105794776423022291136862973272415011767961858303836119105536 3885337784451458141838923813647037813284813678104279042503702190730266158477411876864 cert88 = true := by
  decide +kernel
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 307 501 1874 := (.reject ⟨1115, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 3888205838709901459388373919441814236307104814967252314918636587439666874246536101888 13164036458569648337239753460458804039939258177526226973783752704 cert90 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 307 501 1874 := (.reject ⟨1116, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 3888205838709901459401537955900383884644344568427711118958498474364735513153324974080 1725436586697640946858688965569256363112777320413849096378698050830336 cert92 = true := by
  decide +kernel
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 307 501 1874 := (.reject ⟨1117, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 3888205838709903184838124653541330743333310137684074231735741516961374303784380923904 8148143905337944345073782753637512644205873574663745002544561797494896451510934891728470016 cert94 = true := by
  decide +kernel
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 307 501 1874 := (.reject ⟨1215, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 8148147793543783054976967591762166185536616907973882686618793533159042160427650609114513408 77371842753398425700532224 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 307 501 1874 := (.reject ⟨1216, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 8148147793543783054976967591762166185536616907973882686618793533159042750723460967820165120 44601490397061246360442689002884790006841344 cert98 = true := by
  decide +kernel
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 307 501 1874 := (.reject ⟨789, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 8148147793543783054976967591762166185536616908018484177015854779442114187268757690832125952 11150372599265311648139111593912247747870720 cert100 = true := by
  decide +kernel
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 307 501 1874 := (.reject ⟨1217, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 8148147793543783054976967591762166185536616908029634549615120091012882046405081871585116160 822752278660603021077484591278675252568739185274377998669185024 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 307 501 1874 := (.reject ⟨1325, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 8148147793543783054976967592584918464197219929107119140893795343504249979221871803259420672 2596148506638666271853315159490560 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 307 501 1874 := (.reject ⟨645, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 8148147793543783054976967592584918464197219929107119140896391491933517393036137051424030720 994646472819573284310764496293641680200912301594695434880928031157571451613133745946624 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 307 501 1874 := (.reject ⟨1326, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 8149142440016602628261278357081212105877420841408713836331272419887303712030162118175096832 5192296935906080086118563324100608 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 307 501 1874 := (.reject ⟨1327, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 8149142440016602628261278357081212105877420841408713836336464716745838539658692614504316928 463168356949264781694283940034751631413079938662562333529082793619719513440256 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 307 501 1874 := (.reject ⟨1319, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 8149142440017065796618227621862906389817455593040126916275127279001996369994724267022876672 178405961588244985209656998638774959042723840 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 307 501 1874 := (.reject ⟨794, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 8149142440017065796618227621862906389817455593218532877863372264134282116175911159070720000 248661618204893321077691124073410420050228075398673858720232065817832206094333682647040 cert114 = true := by
  decide +kernel
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 307 501 1874 := (.reject ⟨797, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 8149391101635270689939305312986979800237505821293931551722092496122728695924417425758486528 7957171782556586274486115970349133441607298412757563479047423707661804409788601003409408 cert116 = true := by
  decide +kernel
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 307 501 1874 := (.reject ⟨790, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 8157348273417827276213791428957328933679113119706689115201139919753019247876617959767015424 77371252457588101354618880 cert118 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 307 501 1874 := (.reject ⟨1220, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 8157348273417827276213791428957328933679113119706689115201139919753019247876617994126753792 77371252457588204433833984 cert120 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 307 501 1874 := (.reject ⟨1383, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 8157348273417827276213791428957328933679113119706689115201139919753019247876618131565707264 77673483912491724288557056 cert122 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 307 501 1874 := (.reject ⟨458, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 8157348273417827276213791428957328933679113119706689115201139919753321479331521788859383808 474284397516047136454946754595585670566993857190463750382989516554000246000058368 cert124 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 307 501 1874 := (.reject ⟨1385, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 8157348273892111673729838565412275688274698790273682972391603670058939743427933967864561664 237142198758023568227473377297792835283496928595231875230180384505794156497469440 cert126 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 307 501 1874 := (.reject ⟨1396, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 8157348274129253872487862133639749065572491625557179900986835545211748875476140057367150592 107839786668602559178668060348078522694548655061414747512481435877376 cert128 = true := by
  decide +kernel
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 307 501 1874 := (.reject ⟨1402, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 8157348274129253872487969973426417668131670293617527979509530093789439037766064471808147456 5575186299632655862755182025750157371375616 cert130 = true := by
  decide +kernel
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 307 501 1874 := (.reject ⟨782, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 8157348274129253872487969973426417668131670293623103165809162749574822967334226562184642560 22300745198530623218906970730236428500860928 cert132 = true := by
  decide +kernel
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 307 501 1874 := (.reject ⟨786, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 8157348274129253872487969973426417668131670293645403911007693372716358685606874923690622976 89202980794122492643514125548181513018802176 cert134 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 307 501 1874 := (.reject ⟨1403, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 8157348274129253872487969973426417668131670293734606891801815865282501558697468369714544640 356811923176489970341942744819961851090567168 cert136 = true := by
  decide +kernel
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 307 501 1874 := (.reject ⟨1405, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 8157348274129253872487969973426417668131670294091418814978305835547073051059842153810231296 23384026197294446691259034694712985902561915568128 cert138 = true := by
  decide +kernel
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 307 501 1874 := (.reject ⟨882, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 8157348274129253872487969973426417668131693678117616109424997094504396511588156648730918912 3291009114642412084309938365114701010042842983724747793692098560 cert140 = true := by
  decide +kernel
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 307 501 1874 := (.reject ⟨1085, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 8157348274129253872487969976717426782774105762427554474539698104469868242855316375428136960 113078212145816597093331040047546785012958969400116984572240384949722546176 cert142 = true := by
  decide +kernel
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 307 501 1874 := (.reject ⟨1872, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 8157348274129253985566182122534023876105145809974339487498667504509481562638113258155802624 77371252458713966901723136 cert144 = true := by
  decide +kernel
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 307 501 1874 := (.reject ⟨255, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 8157348274129253985566182122534023876105145809974339487498667504509481562639239158062645248 77371252457588066994913280 cert146 = true := by
  decide +kernel
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 307 501 1874 := (.reject ⟨65, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 8157348274129253985566182122534023876105145809974339487498667504509481562639239158062678016 3213876088517980551083924184682325282415658445153652665483264 cert148 = true := by
  decide +kernel
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 307 501 1874 := (.reject ⟨69, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 8157348274129253985566182122537237752193663790525423411683349829714525968626804743733280768 2553251331028348616793128960 cert150 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 307 501 1874 := (.reject ⟨1050, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 8157348274129253985566182122537237752193663790525423411683349832190406047197565293531529216 441711766194596082395824375185729628956870974296275991987989617318035456 cert152 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 307 501 1874 := (.reject ⟨1873, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 8157348274129253986007893888731833834589488165711153040640220806409310786727966843854684160 77371252457596863087902720 cert154 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 307 501 1874 := (.reject ⟨150, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 8157348274129253986007893888731833834589488165711153040640220806409310786727975639947706368 210624583337114373395836055367340864637867562053555810575616835584 cert156 = true := by
  decide +kernel
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 307 501 1874 := (.reject ⟨152, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 8157348274129253986007894099356417171703861561547208407981085444199501587826198148569661440 77373613640829501817487360 cert158 = true := by
  decide +kernel
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 307 501 1874 := (.reject ⟨153, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 8157348274129253986007894099356417171703861561547208407981085444199503949009439583392268288 696898287454082050544243653608328291942400 cert160 = true := by
  decide +kernel
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 307 501 1874 := (.reject ⟨154, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 8157348274129253986007894099356417171703861561547905306268539526172676940205459844689330176 5986310706507378352962293152177147706098766690910208 cert162 = true := by
  decide +kernel
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 307 501 1874 := (.reject ⟨155, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 8157348274129253986007894099356417171709847872254412684621501819247482835453970544385359872 784637716923335095479473677901035673265252018624999194624 cert164 = true := by
  decide +kernel
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 307 501 1874 := (.reject ⟨157, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 8157348274129253986007894099356417956347564795589508164095179720205784848248401102389673984 220855883097298041197912187592864814478435487186823622222788842156457984 cert166 = true := by
  decide +kernel
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 307 501 1874 := (.reject ⟨158, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 8157348274129253986228749982453715997545476983182372978573615207315237218013601877551251456 254629497041810760783555711051172270131433549208242031329517556246668914928005155267805184 cert168 = true := by
  decide +kernel
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 307 501 1874 := (.reject ⟨181, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693504888267676910532390615009903132763484534880484018965824176128 324518631029679184371223015456768 cert170 = true := by
  decide +kernel
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 307 501 1874 := (.reject ⟨191, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693504888267676910532390615009903457282038193307210802121844752384 77371252457592465041391616 cert172 = true := by
  decide +kernel
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 307 501 1874 := (.reject ⟨231, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693504888267676910532390615009903457282038193307210806519891263488 77371252462091666622251008 cert174 = true := by
  decide +kernel
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 307 501 1874 := (.reject ⟨387, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693504888267676910532390615009903457282038193307215310119518633984 2854495385411919762193943191356578339760373760 cert176 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 307 501 1874 := (.reject ⟨388, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693504888267676910535245110395315377044154765246114300392284127232 102844034832575377634685573909834406638792244059686808454168576 cert178 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 307 501 1874 := (.reject ⟨390, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693607732302509485912879795969225211450716186237716399133743415296 81129715785859139283856000024576 cert180 = true := by
  decide +kernel
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 307 501 1874 := (.reject ⟨70, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094922748559360 77371252457588068068622336 cert182 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 307 501 1874 := (.reject ⟨79, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094923822301184 77371252457588071289847808 cert184 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 307 501 1874 := (.reject ⟨118, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094928117268480 77371252457588067531751424 cert186 = true := by
  decide +kernel
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 307 501 1874 := (.reject ⟨117, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094928654139392 77371252457588067003269120 cert188 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 307 501 1874 := (.reject ⟨119, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094928662528000 77975715367395381582233600 cert190 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 307 501 1874 := (.reject ⟨179, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580355205307307902243249881088 2037035976334486086268445688409378161051468393665936250636140449431752552220924773178277888 cert192 = true := by
  decide +kernel
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 307 501 1874 := (.reject ⟨392, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110463560954306545732219861433029709586607071238949433278464 77371252457588066996977664 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 307 501 1874 := (.reject ⟨424, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110463560954306545732219861433029709586607071238949435375616 10141282173078292800040620523520 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 307 501 1874 := (.reject ⟨425, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110463560954306545732219861443170914388432906450923061018624 5070679772165375194053807702016 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 307 501 1874 := (.reject ⟨429, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110463560954306545732219861448241516789345824056909873840128 316990021309514938441170681856 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 307 501 1874 := (.reject ⟨430, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110463560954306545732219861448558429439402881407284049641472 45671926166590716193942522274841432431242772480 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 307 501 1874 := (.reject ⟨431, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110463560954352217658386452164752294590425265251648297533440 3064991081731777716716694054377989619695066311362084864 cert204 = true := by
  decide +kernel
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 307 501 1874 := (.reject ⟨165, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110466625945433949436103168858806595208792502729892664737792 232113757368260601357271040 cert206 = true := by
  decide +kernel
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 307 501 1874 := (.reject ⟨166, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110466625945433949436103168858806749951297413402427027128320 386856262278933135719661568 cert208 = true := by
  decide +kernel
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 307 501 1874 := (.reject ⟨432, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110466625945433949436103168858807059436307234747495751909376 6901746346790563787434755862277025452451109049541639012750591218679808 cert210 = true := by
  decide +kernel
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 307 501 1874 := (.reject ⟨456, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 10449013747505550833287653128363901030413380189811713128621309916031606693789910019975708672 77371252457623251366969344 cert212 = true := by
  decide +kernel
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 307 501 1874 := (.reject ⟨211, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 10449013747505550833287653128363901030413380189811713128621309916031606693789945204347797504 77371252457588084174749696 cert214 = true := by
  decide +kernel
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 307 501 1874 := (.reject ⟨128, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 10449013747505550833287653128363901030413380189811713128621309916031606693789945221527666688 57896044618658097711785492504343953926634992332820359390981249592023559700480 cert216 = true := by
  decide +kernel
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 307 501 1874 := (.reject ⟨212, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 10449013747505608729332271786461612815905884533765639763613642736313626422581949178092486656 79789104096817325344292864 cert218 = true := by
  decide +kernel
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 307 501 1874 := (.reject ⟨234, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 10449013747505608729332271786461612815905884533765639763613642736316044274221178436441899008 25711008708143844408671393477458601717726500358112752359702528 cert220 = true := by
  decide +kernel
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 307 501 1874 := (.reject ⟨516, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 10449013747505608729332271786487323824614028378174311157091101337956399522121703121806721024 77371252601703255070736384 cert222 = true := by
  decide +kernel
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 307 501 1874 := (.reject ⟨137, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 10449013747505608729332271786487323824614028378174311157091101337956399522265818309882576896 77371254763431076208574464 cert224 = true := by
  decide +kernel
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 307 501 1874 := (.reject ⟨317, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 10449013747505608729332271786487323824614028378174311157091101337956399524571661319096270848 127314748520905380391777855525586135065716774604121015664758778162020083692796679850819584 cert227 = true := by
  decide +kernel
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 307 501 1874 := (.reject ⟨329, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 10576328496026514109724049642012909959679745152778432172755860116041048355806869863232733184 77371547605493315067183104 cert229 = true := by
  decide +kernel
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 307 501 1874 := (.reject ⟨525, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 10576328496026514109724049642012909959679745152778432172755860116041048650954775042585559040 77371252493616932733321216 cert231 = true := by
  decide +kernel
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 307 501 1874 := (.reject ⟨299, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 10576328496026514109724049642012909959679745152778432172755860116041048650990803839604523008 5029131409599109235310854144 cert233 = true := by
  decide +kernel
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 307 501 1874 := (.reject ⟨301, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 10576328496026514109724049642012909959679745152778432172755860120992808808132324939201019904 51422017416287688817342786954917203358081748258637506444001280 cert235 = true := by
  decide +kernel
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 307 501 1874 := (.reject ⟨548, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 10576328496026514109724049642064331977096032841595774959710777324273519303933374309930663936 3978585891278293137243057985174566720803649206378781739523711892516528433688402718621696 cert237 = true := by
  decide +kernel
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 307 501 1874 := (.reject ⟨610, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934928384 77371252457588135714358272 cert239 = true := by
  decide +kernel
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 307 501 1874 := (.reject ⟨46, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934929408 77371252457588135714357760 cert241 = true := by
  decide +kernel
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 307 501 1874 := (.reject ⟨45, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934929920 77371252457588135714359296 cert243 = true := by
  decide +kernel
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 307 501 1874 := (.reject ⟨47, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934931968 77371252457588135714361344 cert245 = true := by
  decide +kernel
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 307 501 1874 := (.reject ⟨48, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934936064 77371252457588135714365440 cert247 = true := by
  decide +kernel
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 307 501 1874 := (.reject ⟨611, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934944256 77371289351076283133460480 cert249 = true := by
  decide +kernel
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 307 501 1874 := (.reject ⟨614, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664616802962724354047488 31828687130226345097944463881396533766429193651030253916189694598533460266390271748472832 cert251 = true := by
  decide +kernel
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 307 501 1874 := (.reject ⟨615, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 10612135769048018747959237163930903077583265684453183995366490730609826824611764860388163072 4074071952668972172536891376818756322102936787331872501272280898786133851984261548081152000 cert253 = true := by
  decide +kernel
/-- The coverage subtree at node 255; `checked255` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert255 : Certificate 307 501 1874 := (.reject ⟨635, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked255 : Certificate.checkMask projection candidates clauses 14686207721716990920496128540749659399686202471785056496638771629318589424138438272754957824 26328072917139296674479506920917608079801145102594865949292101632 cert255 = true := by
  decide +kernel
/-- The coverage subtree at node 257; `checked257` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert257 : Certificate 307 501 1874 := (.reject ⟨776, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked257 : Certificate.checkMask projection candidates clauses 14686207721716990920496128567077732316825499146264563417556379709042363274275716086332702208 1393796574908164023717234849628658308481024 cert257 = true := by
  decide +kernel
/-- The coverage subtree at node 259; `checked259` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert259 : Certificate 307 501 1874 := (.reject ⟨777, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked259 : Certificate.checkMask projection candidates clauses 14686207721716990920496128567077732316825499146265957214131287872988709256667756608926825984 85070591730311987118301239993656410112 cert259 = true := by
  decide +kernel
/-- The coverage subtree at node 261; `checked261` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert261 : Certificate 307 501 1874 := (.reject ⟨845, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked261 : Certificate.checkMask projection candidates clauses 14686207721716990920496128567077732316825499146265957299201879603223325122511408466868878848 77371252475602534223839232 cert261 = true := by
  decide +kernel
/-- The coverage subtree at node 263; `checked263` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert263 : Certificate 307 501 1874 := (.reject ⟨915, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked263 : Certificate.checkMask projection candidates clauses 14686207721716990920496128567077732316825499146265957299201879603223325122529422865378360832 78580178277202764889063424 cert263 = true := by
  decide +kernel
/-- The coverage subtree at node 265; `checked265` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert265 : Certificate 307 501 1874 := (.reject ⟨461, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked265 : Certificate.checkMask projection candidates clauses 14686207721716990920496128567077732316825499146265957299201879603224534048349037494553067008 862718293348820473429344482784628181556388698892550776983451242332160 cert265 = true := by
  decide +kernel
/-- The coverage subtree at node 267; `checked267` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert267 : Certificate 307 501 1874 := (.reject ⟨918, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked267 : Certificate.checkMask projection candidates clauses 14686207721716990920496991285371081137298928490748741927383435991846055346668432810081041920 46768052394588893382517992018173514217125555732480 cert267 = true := by
  decide +kernel
/-- The coverage subtree at node 269; `checked269` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert269 : Certificate 307 501 1874 := (.reject ⟨886, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked269 : Certificate.checkMask projection candidates clauses 14686207721716990920496991285371081137298975258801136516276818509760702267725061799922417152 2993155353253689176481146614774200081843485562372096 cert269 = true := by
  decide +kernel
/-- The coverage subtree at node 271; `checked271` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert271 : Certificate 307 501 1874 := (.reject ⟨919, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked271 : Certificate.checkMask projection candidates clauses 14686207721716990920496991285371081137301968414154390205453299656298105215349317149770432000 6129982163463555433433388108678607986932544624448765952 cert271 = true := by
  decide +kernel
/-- The coverage subtree at node 273; `checked273` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert273 : Certificate 307 501 1874 := (.reject ⟨922, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked273 : Certificate.checkMask projection candidates clauses 14686207721716990920496991285371081143431950577617945638886687764899341949824273638504840704 205688069665150755269371147819668813200213235661785618632933376 cert273 = true := by
  decide +kernel
/-- The coverage subtree at node 275; `checked275` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert275 : Certificate 307 501 1874 := (.reject ⟨924, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked275 : Certificate.checkMask projection candidates clauses 14686207721716990920496991285576769213097101332887316786706356578022183933028471121423416832 1766847064778384329583297500742918515827483896952990210579194337006977024 cert275 = true := by
  decide +kernel
/-- The coverage subtree at node 277; `checked277` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert277 : Certificate 307 501 1874 := (.reject ⟨318, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked277 : Certificate.checkMask projection candidates clauses 14686207721716990922263838350355153542680398833630235302533840474897802891150077322716036608 53919893334301279589334030174039261347274366216333602550342934855680 cert277 = true := by
  decide +kernel
/-- The coverage subtree at node 279; `checked279` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert279 : Certificate 307 501 1874 := (.reject ⟨563, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked279 : Certificate.checkMask projection candidates clauses 14686207721716990922263892270248487843959988167660409341795187749186647972295039529936535040 77371253034048888017780736 cert279 = true := by
  decide +kernel
/-- The coverage subtree at node 281; `checked281` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert281 : Certificate 307 501 1874 := (.reject ⟨326, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked281 : Certificate.checkMask projection candidates clauses 14686207721716990922263892270248487843959988167660409341795187749186647972871500282239958528 63657374260452690195888927762793067532858387302060507832379389119695668075192407782588416 cert281 = true := by
  decide +kernel
/-- The coverage subtree at node 283; `checked283` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert283 : Certificate 307 501 1874 := (.reject ⟨1032, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked283 : Certificate.checkMask projection candidates clauses 14749865095977443612459781198011280911492846554962469849627567138228972388489104554308189696 5708990770823839524310515130255568681245343744 cert283 = true := by
  decide +kernel
/-- The coverage subtree at node 285; `checked285` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert285 : Certificate 307 501 1874 := (.reject ⟨650, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked285 : Certificate.checkMask projection candidates clauses 14749865095977443612459781198011280911492846560671460620451406662462116266287085099839176192 680564733841954298179206802999250780160 cert285 = true := by
  decide +kernel
/-- The coverage subtree at node 287; `checked287` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert287 : Certificate 307 501 1874 := (.reject ⟨697, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked287 : Certificate.checkMask projection candidates clauses 14749865095977443612459781198011280911492846560671461301016140504339043193036299963375599104 2722258935367585078959454447589860048896 cert287 = true := by
  decide +kernel
/-- The coverage subtree at node 289; `checked289` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert289 : Certificate 307 501 1874 := (.reject ⟨1043, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked289 : Certificate.checkMask projection candidates clauses 14749865095977443612459781198011280911492846560671464023275075871846750900033159417521290752 1852673427797059126777135760139006525652319754650249102002573801714745788596224 cert289 = true := by
  decide +kernel
/-- The coverage subtree at node 291; `checked291` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert291 : Certificate 307 501 1874 := (.reject ⟨1090, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked291 : Certificate.checkMask projection candidates clauses 14749865095979296285887578257138058047252985567197116343029726120871382221377286027595529728 27606985387162255149739023449108101809804435966052798678238232609554432 cert291 = true := by
  decide +kernel
/-- The coverage subtree at node 293; `checked293` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert293 : Certificate 307 501 1874 := (.reject ⟨1107, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked293 : Certificate.checkMask projection candidates clauses 14749865095979296285915185242525220302402724590646224444839530556760063767597936124490726912 12259964326927110866866776217279844721407501113183174656 cert293 = true := by
  decide +kernel
/-- The coverage subtree at node 295; `checked295` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert295 : Certificate 307 501 1874 := (.reject ⟨1173, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked295 : Certificate.checkMask projection candidates clauses 14749865095979296285915185242525220314662688917573335311706306773962537236547849101959544320 77371261680960172569133056 cert295 = true := by
  decide +kernel
/-- The coverage subtree at node 297; `checked297` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert297 : Certificate 307 501 1874 := (.reject ⟨352, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked297 : Certificate.checkMask projection candidates clauses 14749865095979296285915185242525220314662688917573335311706306773962537245771221138814320128 77371270904332209423908864 cert297 = true := by
  decide +kernel
/-- The coverage subtree at node 299; `checked299` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert299 : Certificate 307 501 1874 := (.reject ⟨353, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked299 : Certificate.checkMask projection candidates clauses 14749865095979296285915185242525220314662688917573335311706306773962537264217965212523871744 3533694129556768659166595001485837031654967793828609168700800538299596800 cert299 = true := by
  decide +kernel
/-- The coverage subtree at node 301; `checked301` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert301 : Certificate 307 501 1874 := (.reject ⟨357, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked301 : Certificate.checkMask projection candidates clauses 14749865095979296289448879372081988973829283919059172343361274567713775180461177615109111296 5444517870735092786666451307044005740544 cert301 = true := by
  decide +kernel
/-- The coverage subtree at node 303; `checked303` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert303 : Certificate 307 501 1874 := (.reject ⟨358, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked303 : Certificate.checkMask projection candidates clauses 14749865095979296289448879372081988973829283919059177787879145302729190594454896523400494592 7067388259113537318333190002971674063309935587579847084944012940884836352 cert303 = true := by
  decide +kernel
/-- The coverage subtree at node 305; `checked305` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert305 : Certificate 307 501 1874 := (.reject ⟨1105, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked305 : Certificate.checkMask projection candidates clauses 14749865095979296296516267631195526292162473922030851851189080890231666426941321328570973696 77371252457588135714357312 cert305 = true := by
  decide +kernel
/-- The coverage subtree at node 307; `checked307` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert307 : Certificate 307 501 1874 := (.reject ⟨1106, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked307 : Certificate.checkMask projection candidates clauses 14749865095979296296516267631195526292162473922030851851189080890231666426941321328570973760 77371252529645729752285184 cert307 = true := by
  decide +kernel
/-- The coverage subtree at node 309; `checked309` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert309 : Certificate 307 501 1874 := (.reject ⟨1110, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked309 : Certificate.checkMask projection candidates clauses 14749865095979296296516267631195526292162473922030851851189080890231666427013378922608901696 77371252457588135714357280 cert309 = true := by
  decide +kernel
/-- The coverage subtree at node 311; `checked311` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert311 : Certificate 307 501 1874 := (.reject ⟨1111, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked311 : Certificate.checkMask projection candidates clauses 14749865095979296296516267631195526292162473922030851851189080890231666427013378922608901728 28269553036454149273332760011886696253239742350087274582403287356396273664 cert311 = true := by
  decide +kernel
/-- The coverage subtree at node 313; `checked313` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert313 : Certificate 307 501 1874 := (.reject ⟨1174, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked313 : Certificate.checkMask projection candidates clauses 14749865095979296324785820667649675565495233933917548104428823240241569756959078143290818144 77371326244564430552563712 cert313 = true := by
  decide +kernel
/-- The coverage subtree at node 315; `checked315` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert315 : Certificate 307 501 1874 := (.reject ⟨1191, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked315 : Certificate.checkMask projection candidates clauses 14749865095979296324785820667649675565495233933917548104428823240241569830746054438129024608 118571099379011784113736688648896417641748464297615937653775818481691180465651712 cert315 = true := by
  decide +kernel
/-- The coverage subtree at node 317; `checked317` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert317 : Certificate 307 501 1874 := (.reject ⟨1240, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked317 : Certificate.checkMask projection candidates clauses 14749865096097867424164832451763412254144130351559296568726439177817974396770157482880319072 14134776518227074636666380005943348126619871175082322917430437746055315456 cert317 = true := by
  decide +kernel
/-- The coverage subtree at node 319; `checked319` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert319 : Certificate 307 501 1874 := (.reject ⟨1254, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked319 : Certificate.checkMask projection candidates clauses 14749865096097867438299608969990486890810510357502644695346310352822926061743007093221277280 883423532389192164791648750371459257913741948515180731518391236360667136 cert319 = true := by
  decide +kernel
/-- The coverage subtree at node 321; `checked321` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert321 : Certificate 307 501 1874 := (.reject ⟨1264, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked321 : Certificate.checkMask projection candidates clauses 14749865096097867439183032502379679055602159107874103953260052301260735540803810193867587168 95780971304118053647396689274265576433759330850832384 cert321 = true := by
  decide +kernel
/-- The coverage subtree at node 323; `checked323` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert323 : Certificate 307 501 1874 := (.reject ⟨905, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked323 : Certificate.checkMask projection candidates clauses 14749865096097867439183032502379679055697940079178222006907448990457629864779981389004062304 77371252457588135714357249 cert323 = true := by
  decide +kernel
/-- The coverage subtree at node 325; `checked325` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert325 : Certificate 307 501 1874 := (.reject ⟨0, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked325 : Certificate.checkMask projection candidates clauses 14749865096097867439183032502379679055697940079178222006907448990457629864779981389004062305 7237005577332262213973186563042994240829374041602612623718556588630284959744 cert325 = true := by
  decide +kernel
/-- The coverage subtree at node 327; `checked327` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert327 : Certificate 307 501 1874 := (.reject ⟨1302, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked327 : Certificate.checkMask projection candidates clauses 14749865096097874676188609834641893028884503122172462836281490592992882330878981883574664801 383123885216472214589586756864948548362272916260257792 cert327 = true := by
  decide +kernel
/-- The coverage subtree at node 329; `checked329` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert329 : Certificate 307 501 1874 := (.reject ⟨1328, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked329 : Certificate.checkMask projection candidates clauses 14749865096097874676188609834641893029267627007388935050871077349780459626783666664120565345 3450873173395281893717377931138512726225554563456445735169397826256896 cert329 = true := by
  decide +kernel
/-- The coverage subtree at node 334; `checked334` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert334 : Certificate 307 501 1874 := (.reject ⟨67, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked334 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073563597302904266544820061247926232464993 59285549689505892056868344324448208820874274684103833982881468391465595650981888 cert334 = true := by
  decide +kernel
/-- The coverage subtree at node 340; `checked340` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert340 : Certificate 307 501 1874 := (.reject ⟨90, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked340 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203491425 59285549689539591990202282624191542589776562830115895419425023134992312523899136 cert340 = true := by
  decide +kernel
/-- The coverage subtree at node 343; `checked343` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert343 : Certificate 307 501 1874 := (.reject ⟨120, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked343 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554958813740641 59285549689512632043535131984396875574689543199442258275002482562511211077910784 cert343 = true := by
  decide +kernel
/-- The coverage subtree at node 372; `checked372` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert372 : Certificate 307 501 1874 := (.reject ⟨770, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked372 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 16296785376808900901550963191395371987188111407033078771039113899742745360243197515721425280 cert372 = true := by
  decide +kernel
/-- The coverage subtree at node 374; `checked374` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert374 : Certificate 307 501 1874 := (.reject ⟨77, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked374 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961486433 16296785376808900901550963191395371987188111407033078771039113899742745360243197515721687424 cert374 = true := by
  decide +kernel
/-- The coverage subtree at node 380; `checked380` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert380 : Certificate 307 501 1874 := (.reject ⟨991, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked380 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960962010721 16296785862476123957983230921260848717587772932870968924144949012780676590185762376469528960 cert380 = true := by
  decide +kernel
/-- The coverage subtree at node 382; `checked382` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert382 : Certificate 307 501 1874 := (.reject ⟨996, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked382 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406547618106669389027757309537 16296785862476123957983230921260848766627630240579412391612053881571227652871580219549499776 cert382 = true := by
  decide +kernel
/-- The coverage subtree at node 404; `checked404` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert404 : Certificate 307 501 1874 := (.reject ⟨1799, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked404 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 114074568092595132173486975328665678556956594560116193098759469037448894215754172739909403008 cert404 = true := by
  decide +kernel
/-- The coverage subtree at node 406; `checked406` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert406 : Certificate 307 501 1874 := (.reject ⟨176, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked406 : Certificate.checkMask projection candidates clauses 79935016338801429436782349696862056664487984957353564113586871654697713574895815535501295201 48889416849891577412896713299565577403309605962806233078569128157581807107440374024575730048 cert406 = true := by
  decide +kernel
/-- The coverage subtree at node 408; `checked408` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert408 : Certificate 307 501 1874 := (.reject ⟨1847, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked408 : Certificate.checkMask projection candidates clauses 79935016338801429436782349696862056664487984957353564113753025154170828059008791418036338273 179259719335298686934077237357765779710603583157426153119115963416789095808180947337778119040 cert408 = true := by
  decide +kernel
/-- The coverage subtree at node 410; `checked410` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert410 : Certificate 307 501 1874 := (.split ⟨25, of_decide_eq_true rfl⟩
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
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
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
(.reject ⟨454, of_decide_eq_true rfl⟩))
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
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
(.reject ⟨454, of_decide_eq_true rfl⟩))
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
(.reject ⟨454, of_decide_eq_true rfl⟩))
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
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
(.reject ⟨454, of_decide_eq_true rfl⟩))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨270, of_decide_eq_true rfl⟩)
(.accept ⟨279, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨288, of_decide_eq_true rfl⟩)
(.accept ⟨297, of_decide_eq_true rfl⟩)))))))
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.reject ⟨407, of_decide_eq_true rfl⟩))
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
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
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.reject ⟨455, of_decide_eq_true rfl⟩)))
(.reject ⟨1047, of_decide_eq_true rfl⟩))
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨314, of_decide_eq_true rfl⟩)
(.accept ⟨323, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨411, of_decide_eq_true rfl⟩)
(.accept ⟨420, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨326, of_decide_eq_true rfl⟩)
(.accept ⟨327, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨426, of_decide_eq_true rfl⟩)
(.accept ⟨427, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨315, of_decide_eq_true rfl⟩)
(.accept ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨412, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨328, of_decide_eq_true rfl⟩)
(.accept ⟨329, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨428, of_decide_eq_true rfl⟩)
(.accept ⟨429, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨334, of_decide_eq_true rfl⟩)
(.accept ⟨434, of_decide_eq_true rfl⟩))))))
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.reject ⟨452, of_decide_eq_true rfl⟩))
(.reject ⟨407, of_decide_eq_true rfl⟩))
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨342, of_decide_eq_true rfl⟩)
(.accept ⟨351, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨360, of_decide_eq_true rfl⟩)
(.accept ⟨369, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨372, of_decide_eq_true rfl⟩)
(.accept ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨382, of_decide_eq_true rfl⟩)
(.accept ⟨383, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨352, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨361, of_decide_eq_true rfl⟩)
(.accept ⟨370, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨374, of_decide_eq_true rfl⟩)
(.accept ⟨375, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨384, of_decide_eq_true rfl⟩)
(.accept ⟨385, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨380, of_decide_eq_true rfl⟩)
(.accept ⟨390, of_decide_eq_true rfl⟩))))))
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨392, of_decide_eq_true rfl⟩)
(.accept ⟨393, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.accept ⟨402, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨394, of_decide_eq_true rfl⟩)
(.accept ⟨395, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.accept ⟨403, of_decide_eq_true rfl⟩)))
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩)))))))
(.reject ⟨455, of_decide_eq_true rfl⟩)))
(.reject ⟨453, of_decide_eq_true rfl⟩)))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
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
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨6, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨7, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨305, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨79, of_decide_eq_true rfl⟩)
(.accept ⟨306, of_decide_eq_true rfl⟩))
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩))))))
(.reject ⟨407, of_decide_eq_true rfl⟩))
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
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨6, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨7, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.accept ⟨242, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨160, of_decide_eq_true rfl⟩)
(.accept ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩))))))
(.reject ⟨455, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1094, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.accept ⟨423, of_decide_eq_true rfl⟩)
(.accept ⟨424, of_decide_eq_true rfl⟩))
(.reject ⟨455, of_decide_eq_true rfl⟩))
(.reject ⟨454, of_decide_eq_true rfl⟩)))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨405, of_decide_eq_true rfl⟩)))
(.reject ⟨1096, of_decide_eq_true rfl⟩))))
(.reject ⟨426, of_decide_eq_true rfl⟩)))
(.reject ⟨1243, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨416, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨422, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨423, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨186, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨411, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨399, of_decide_eq_true rfl⟩)
(.accept ⟨400, of_decide_eq_true rfl⟩)))))
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨454, of_decide_eq_true rfl⟩))
(.reject ⟨427, of_decide_eq_true rfl⟩)))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨418, of_decide_eq_true rfl⟩)))))
(.reject ⟨969, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1267, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1269, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1273, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1274, of_decide_eq_true rfl⟩)
(.split ⟨286, of_decide_eq_true rfl⟩
(.reject ⟨1275, of_decide_eq_true rfl⟩)
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨1276, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1498, of_decide_eq_true rfl⟩)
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨452, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨461, of_decide_eq_true rfl⟩)
(.accept ⟨470, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨476, of_decide_eq_true rfl⟩)
(.accept ⟨477, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨486, of_decide_eq_true rfl⟩)
(.accept ⟨487, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨444, of_decide_eq_true rfl⟩)
(.accept ⟨453, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨462, of_decide_eq_true rfl⟩)
(.accept ⟨471, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨479, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨488, of_decide_eq_true rfl⟩)
(.accept ⟨489, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩))))))
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.accept ⟨473, of_decide_eq_true rfl⟩)
(.accept ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨1096, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨1243, of_decide_eq_true rfl⟩))
(.reject ⟨416, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩)))
(.reject ⟨208, of_decide_eq_true rfl⟩))
(.reject ⟨254, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨6, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨7, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.reject ⟨290, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨291, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨292, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨421, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1047, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1094, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.reject ⟨1275, of_decide_eq_true rfl⟩)
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨1276, of_decide_eq_true rfl⟩)
(.split ⟨227, of_decide_eq_true rfl⟩
(.reject ⟨1495, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1498, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.accept ⟨496, of_decide_eq_true rfl⟩)
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.accept ⟨497, of_decide_eq_true rfl⟩)
(.accept ⟨499, of_decide_eq_true rfl⟩))
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1096, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨1306, of_decide_eq_true rfl⟩))
(.reject ⟨1098, of_decide_eq_true rfl⟩))
(.reject ⟨1010, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked410 : Certificate.checkMask projection candidates clauses 210305318824208538957962873755062258971781962151973484154466013912851231243862340613773770337 48889416849891577412896713299565577403309605962806254856474457598170354279302273775206220160 cert410 = true := by
  decide +kernel
/-- The coverage subtree at node 411; `checked411` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert411 : Certificate 307 501 1874 := (.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨259, of_decide_eq_true rfl⟩
(.reject ⟨439, of_decide_eq_true rfl⟩)
(.split ⟨254, of_decide_eq_true rfl⟩
(.reject ⟨144, of_decide_eq_true rfl⟩)
(.split ⟨276, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨190, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨216, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨718, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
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
(.reject ⟨454, of_decide_eq_true rfl⟩))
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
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
(.reject ⟨454, of_decide_eq_true rfl⟩))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨271, of_decide_eq_true rfl⟩)
(.accept ⟨280, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨289, of_decide_eq_true rfl⟩)
(.accept ⟨298, of_decide_eq_true rfl⟩)))))))
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨74, of_decide_eq_true rfl⟩)
(.accept ⟨77, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨301, of_decide_eq_true rfl⟩)
(.accept ⟨304, of_decide_eq_true rfl⟩)))
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.reject ⟨1096, of_decide_eq_true rfl⟩)))))
(.reject ⟨407, of_decide_eq_true rfl⟩))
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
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
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨155, of_decide_eq_true rfl⟩)
(.accept ⟨158, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨238, of_decide_eq_true rfl⟩)
(.accept ⟨241, of_decide_eq_true rfl⟩)))
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.reject ⟨1096, of_decide_eq_true rfl⟩)))))
(.reject ⟨455, of_decide_eq_true rfl⟩)))
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨6, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨7, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨307, of_decide_eq_true rfl⟩))
(.reject ⟨407, of_decide_eq_true rfl⟩))
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨455, of_decide_eq_true rfl⟩)))
(.reject ⟨1096, of_decide_eq_true rfl⟩))))))))
(.reject ⟨1047, of_decide_eq_true rfl⟩))
(.reject ⟨15, of_decide_eq_true rfl⟩))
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨316, of_decide_eq_true rfl⟩)
(.accept ⟨325, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨413, of_decide_eq_true rfl⟩)
(.accept ⟨422, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨330, of_decide_eq_true rfl⟩)
(.accept ⟨331, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨430, of_decide_eq_true rfl⟩)
(.accept ⟨431, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨335, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨11, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨332, of_decide_eq_true rfl⟩)
(.accept ⟨432, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩)))
(.reject ⟨9, of_decide_eq_true rfl⟩)))
(.reject ⟨452, of_decide_eq_true rfl⟩))
(.reject ⟨407, of_decide_eq_true rfl⟩))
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨353, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨362, of_decide_eq_true rfl⟩)
(.accept ⟨371, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨376, of_decide_eq_true rfl⟩)
(.accept ⟨377, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨386, of_decide_eq_true rfl⟩)
(.accept ⟨387, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨381, of_decide_eq_true rfl⟩)
(.accept ⟨391, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨11, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨378, of_decide_eq_true rfl⟩)
(.accept ⟨388, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩)))
(.reject ⟨9, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨396, of_decide_eq_true rfl⟩)
(.accept ⟨397, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨398, of_decide_eq_true rfl⟩)
(.reject ⟨9, of_decide_eq_true rfl⟩)))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.accept ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩)))))))
(.reject ⟨455, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1094, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨425, of_decide_eq_true rfl⟩)
(.reject ⟨1096, of_decide_eq_true rfl⟩))
(.reject ⟨455, of_decide_eq_true rfl⟩))
(.reject ⟨454, of_decide_eq_true rfl⟩)))))
(.reject ⟨406, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨426, of_decide_eq_true rfl⟩)))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩)))
(.reject ⟨1243, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨413, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨411, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨414, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨416, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨401, of_decide_eq_true rfl⟩)
(.reject ⟨454, of_decide_eq_true rfl⟩))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩)))))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1100, of_decide_eq_true rfl⟩))
(.reject ⟨969, of_decide_eq_true rfl⟩))
(.reject ⟨290, of_decide_eq_true rfl⟩))
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1267, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1269, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1273, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1274, of_decide_eq_true rfl⟩)
(.split ⟨286, of_decide_eq_true rfl⟩
(.reject ⟨1275, of_decide_eq_true rfl⟩)
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨1276, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1498, of_decide_eq_true rfl⟩)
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
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨454, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨472, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨480, of_decide_eq_true rfl⟩)
(.accept ⟨481, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨490, of_decide_eq_true rfl⟩)
(.accept ⟨491, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨11, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨482, of_decide_eq_true rfl⟩)
(.accept ⟨492, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩)))
(.reject ⟨9, of_decide_eq_true rfl⟩)))
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.accept ⟨475, of_decide_eq_true rfl⟩)
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨1096, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))))
(.reject ⟨1100, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨6, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨8, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨291, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨292, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨498, of_decide_eq_true rfl⟩)
(.reject ⟨1096, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))))))))))))))))))
(.reject ⟨1243, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩)))))
(.reject ⟨567, of_decide_eq_true rfl⟩))))
(.reject ⟨167, of_decide_eq_true rfl⟩))))
(.reject ⟨208, of_decide_eq_true rfl⟩))
(.reject ⟨254, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨189, of_decide_eq_true rfl⟩))
(.reject ⟨188, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked411 : Certificate.checkMask projection candidates clauses 210305318824208538957962873755062258971781962151973505932537496852912892899837216246939303521 48889416849891577412896713299565577403309605962806233078402974658108692623327398142040686976 cert411 = true := by
  decide +kernel
/-- The coverage subtree at node 409; `checked409` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert409 : Certificate 307 501 1874 := .split ⟨134, of_decide_eq_true rfl⟩ cert410 cert411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked409 : Certificate.checkMask projection candidates clauses 210305318824208538957962873755062258971781962151973484154466013912851231243862340613773770337 48889416849891577412896713299565577403309605962806233078402974658108692623327398142040686976 cert409 = true := by
  exact Certificate.checkMask_split projection candidates clauses 210305318824208538957962873755062258971781962151973484154466013912851231243862340613773770337 48889416849891577412896713299565577403309605962806233078402974658108692623327398142040686976 210305318824208538957962873755062258971781962151973505932537496852912892899837216246939303521 48889416849891577412896713299565577403309605962806254856474457598170354279302273775206220160 ⟨134, of_decide_eq_true rfl⟩ cert410 cert411 (by decide +kernel) checked410 checked411
/-- The coverage subtree at node 407; `checked407` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert407 : Certificate 307 501 1874 := .split ⟨306, of_decide_eq_true rfl⟩ cert408 cert409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked407 : Certificate.checkMask projection candidates clauses 79935016338801429436782349696862056664487984957353564113753025154170828059008791418036338273 48889416849891577412896713299565577403309605962806233078402974658108692623327398142040686976 cert407 = true := by
  exact Certificate.checkMask_split projection candidates clauses 79935016338801429436782349696862056664487984957353564113753025154170828059008791418036338273 48889416849891577412896713299565577403309605962806233078402974658108692623327398142040686976 210305318824208538957962873755062258971781962151973484154466013912851231243862340613773770337 179259719335298686934077237357765779710603583157426153119115963416789095808180947337778119040 ⟨306, of_decide_eq_true rfl⟩ cert408 cert409 (by decide +kernel) checked408 checked409
/-- The coverage subtree at node 405; `checked405` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert405 : Certificate 307 501 1874 := .split ⟨117, of_decide_eq_true rfl⟩ cert406 cert407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked405 : Certificate.checkMask projection candidates clauses 79935016338801429436782349696862056664487984957353564113586871654697713574895815535501295201 48889416849891577412896713299565577403309605962806233078402974658108692623327398142040686976 cert405 = true := by
  exact Certificate.checkMask_split projection candidates clauses 79935016338801429436782349696862056664487984957353564113586871654697713574895815535501295201 48889416849891577412896713299565577403309605962806233078402974658108692623327398142040686976 79935016338801429436782349696862056664487984957353564113753025154170828059008791418036338273 48889416849891577412896713299565577403309605962806233078569128157581807107440374024575730048 ⟨117, of_decide_eq_true rfl⟩ cert406 cert407 (by decide +kernel) checked406 checked407
/-- The coverage subtree at node 403; `checked403` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert403 : Certificate 307 501 1874 := .split ⟨305, of_decide_eq_true rfl⟩ cert404 cert405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked403 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 48889416849891577412896713299565577403309605962806233078402974658108692623327398142040686976 cert403 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 48889416849891577412896713299565577403309605962806233078402974658108692623327398142040686976 79935016338801429436782349696862056664487984957353564113586871654697713574895815535501295201 114074568092595132173486975328665678556956594560116193098759469037448894215754172739909403008 ⟨305, of_decide_eq_true rfl⟩ cert404 cert405 (by decide +kernel) checked404 checked405
/-- The coverage subtree at node 412; `checked412` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert412 : Certificate 307 501 1874 := (.reject ⟨92, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked412 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937636773473 48889416849891577412896713299565577403309605962806233078402974658108692623327398142036492672 cert412 = true := by
  decide +kernel
/-- The coverage subtree at node 402; `checked402` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert402 : Certificate 307 501 1874 := .split ⟨22, of_decide_eq_true rfl⟩ cert403 cert412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked402 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 48889416849891577412896713299565577403309605962806233078402974658108692623327398142036492672 cert402 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 48889416849891577412896713299565577403309605962806233078402974658108692623327398142036492672 14749865096097874676192087667761955510840996360043604093230377275357511982469040937636773473 48889416849891577412896713299565577403309605962806233078402974658108692623327398142040686976 ⟨22, of_decide_eq_true rfl⟩ cert403 cert412 (by decide +kernel) checked403 checked412
/-- The coverage subtree at node 413; `checked413` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert413 : Certificate 307 501 1874 := (.reject ⟨1520, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked413 : Certificate.checkMask projection candidates clauses 47342440717449652056487218682312006087664490658698584103408624465027612778682428236566937185 16296841228539800032601582285015526826486111664151253068224727468438591827114010843102134656 cert413 = true := by
  decide +kernel
/-- The coverage subtree at node 401; `checked401` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert401 : Certificate 307 501 1874 := .split ⟨304, of_decide_eq_true rfl⟩ cert402 cert413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked401 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296841228539800032601582285015526826486111664151253068224727468438591827114010843102134656 cert401 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296841228539800032601582285015526826486111664151253068224727468438591827114010843102134656 47342440717449652056487218682312006087664490658698584103408624465027612778682428236566937185 48889416849891577412896713299565577403309605962806233078402974658108692623327398142036492672 ⟨304, of_decide_eq_true rfl⟩ cert402 cert413 (by decide +kernel) checked402 checked413
/-- The coverage subtree at node 414; `checked414` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert414 : Certificate 307 501 1874 := (.reject ⟨1463, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked414 : Certificate.checkMask projection candidates clauses 14749880637449012482024655023457210098992249499298316510346547289856789893703322579300564577 16296825687188662226769014929320272238334858524896540651108557453939313915879729201434149248 cert414 = true := by
  decide +kernel
/-- The coverage subtree at node 400; `checked400` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert400 : Certificate 307 501 1874 := .split ⟨283, of_decide_eq_true rfl⟩ cert401 cert414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked400 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296825687188662226769014929320272238334858524896540651108557453939313915879729201434149248 cert400 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296825687188662226769014929320272238334858524896540651108557453939313915879729201434149248 14749880637449012482024655023457210098992249499298316510346547289856789893703322579300564577 16296841228539800032601582285015526826486111664151253068224727468438591827114010843102134656 ⟨283, of_decide_eq_true rfl⟩ cert401 cert414 (by decide +kernel) checked401 checked414
/-- The coverage subtree at node 415; `checked415` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert415 : Certificate 307 501 1874 := (.reject ⟨1465, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked415 : Certificate.checkMask projection candidates clauses 14749896178800150287857222379152464687143502638553028927462717304356067804937604220968549985 16296794604486386615103880217929763062032352246387115816876217424940758093411165918098178432 cert415 = true := by
  decide +kernel
/-- The coverage subtree at node 399; `checked399` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert399 : Certificate 307 501 1874 := .split ⟨284, of_decide_eq_true rfl⟩ cert400 cert415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked399 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296794604486386615103880217929763062032352246387115816876217424940758093411165918098178432 cert399 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296794604486386615103880217929763062032352246387115816876217424940758093411165918098178432 14749896178800150287857222379152464687143502638553028927462717304356067804937604220968549985 16296825687188662226769014929320272238334858524896540651108557453939313915879729201434149248 ⟨284, of_decide_eq_true rfl⟩ cert400 cert415 (by decide +kernel) checked400 checked415
/-- The coverage subtree at node 416; `checked416` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert416 : Certificate 307 501 1874 := (.reject ⟨669, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked416 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604098547289258497175474084269178753957473 16296794604486386615103880217929763062032352246387115811559305441801094601795937676976800128 cert416 = true := by
  decide +kernel
/-- The coverage subtree at node 398; `checked398` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert398 : Certificate 307 501 1874 := .split ⟨122, of_decide_eq_true rfl⟩ cert399 cert416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked398 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296794604486386615103880217929763062032352246387115811559305441801094601795937676976800128 cert398 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296794604486386615103880217929763062032352246387115811559305441801094601795937676976800128 14749865096097874676192087667761955510840996360043604098547289258497175474084269178753957473 16296794604486386615103880217929763062032352246387115816876217424940758093411165918098178432 ⟨122, of_decide_eq_true rfl⟩ cert399 cert416 (by decide +kernel) checked399 checked416
/-- The coverage subtree at node 417; `checked417` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert417 : Certificate 307 501 1874 := (.reject ⟨1458, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked417 : Certificate.checkMask projection candidates clauses 14749872866773443579108371345609582804916622929670960301788462282607150938086181758466571873 16296786833810817712187596540082135767956725676759759603001220434551455646178796856142807424 cert417 = true := by
  decide +kernel
/-- The coverage subtree at node 397; `checked397` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert397 : Certificate 307 501 1874 := .split ⟨282, of_decide_eq_true rfl⟩ cert398 cert417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked397 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296786833810817712187596540082135767956725676759759603001220434551455646178796856142807424 cert397 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296786833810817712187596540082135767956725676759759603001220434551455646178796856142807424 14749872866773443579108371345609582804916622929670960301788462282607150938086181758466571873 16296794604486386615103880217929763062032352246387115811559305441801094601795937676976800128 ⟨282, of_decide_eq_true rfl⟩ cert398 cert417 (by decide +kernel) checked398 checked417
/-- The coverage subtree at node 418; `checked418` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert418 : Certificate 307 501 1874 := (.reject ⟨1443, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked418 : Certificate.checkMask projection candidates clauses 14749866067432320789056623127492908922600449681247023619300137901263716851921183540236828257 16296785862476371599323061080351182356197272355556340076931459808645250776726654253538558336 cert418 = true := by
  decide +kernel
/-- The coverage subtree at node 396; `checked396` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert396 : Certificate 307 501 1874 := .split ⟨279, of_decide_eq_true rfl⟩ cert397 cert418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked396 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476371599323061080351182356197272355556340076931459808645250776726654253538558336 cert396 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476371599323061080351182356197272355556340076931459808645250776726654253538558336 14749866067432320789056623127492908922600449681247023619300137901263716851921183540236828257 16296786833810817712187596540082135767956725676759759603001220434551455646178796856142807424 ⟨279, of_decide_eq_true rfl⟩ cert397 cert418 (by decide +kernel) checked397 checked418
/-- The coverage subtree at node 419; `checked419` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert419 : Certificate 307 501 1874 := (.reject ⟨1366, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked419 : Certificate.checkMask projection candidates clauses 14749865096097874676192101147735289086160893693551147603045714093929723252755281489437703777 16296785862476371599323047600377848780877375022048796567116122990073039506440413701733433728 cert419 = true := by
  decide +kernel
/-- The coverage subtree at node 395; `checked395` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert395 : Certificate 307 501 1874 := .split ⟨223, of_decide_eq_true rfl⟩ cert396 cert419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked395 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476371599323047600377848780877375022048796567116122990073039506440413701733433728 cert395 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476371599323047600377848780877375022048796567116122990073039506440413701733433728 14749865096097874676192101147735289086160893693551147603045714093929723252755281489437703777 16296785862476371599323061080351182356197272355556340076931459808645250776726654253538558336 ⟨223, of_decide_eq_true rfl⟩ cert396 cert419 (by decide +kernel) checked396 checked419
/-- The coverage subtree at node 420; `checked420` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert420 : Certificate 307 501 1874 := (.reject ⟨1364, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked420 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937699688033 16296785862476371599323047600377848780877375022048796567116122990073039506440413701666324864 cert420 = true := by
  decide +kernel
/-- The coverage subtree at node 394; `checked394` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert394 : Certificate 307 501 1874 := .split ⟨26, of_decide_eq_true rfl⟩ cert395 cert420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked394 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476371599323047600377848780877375022048796567116122990073039506440413701666324864 cert394 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476371599323047600377848780877375022048796567116122990073039506440413701666324864 14749865096097874676192087667761955510840996360043604093230377275357511982469040937699688033 16296785862476371599323047600377848780877375022048796567116122990073039506440413701733433728 ⟨26, of_decide_eq_true rfl⟩ cert395 cert420 (by decide +kernel) checked395 checked420
/-- The coverage subtree at node 421; `checked421` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert421 : Certificate 307 501 1874 := (.reject ⟨908, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked421 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955511032558302651840200525170653751300630421383327905529441 16296785862476371599323047600377848780685813079440560459821329611679250858488071311393374592 cert421 = true := by
  decide +kernel
/-- The coverage subtree at node 393; `checked393` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert393 : Certificate 307 501 1874 := .split ⟨177, of_decide_eq_true rfl⟩ cert394 cert421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked393 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476371599323047600377848780685813079440560459821329611679250858488071311393374592 cert393 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476371599323047600377848780685813079440560459821329611679250858488071311393374592 14749865096097874676192087667761955511032558302651840200525170653751300630421383327905529441 16296785862476371599323047600377848780877375022048796567116122990073039506440413701666324864 ⟨177, of_decide_eq_true rfl⟩ cert394 cert421 (by decide +kernel) checked394 checked421
/-- The coverage subtree at node 422; `checked422` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert422 : Certificate 307 501 1874 := (.reject ⟨1303, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked422 : Certificate.checkMask projection candidates clauses 14749865096097889150203242332286383457214122446032085751978460480428016914667041926773784161 16296785862476357125311892935853420834312686993452078801073246406608745926290070322252169600 cert422 = true := by
  decide +kernel
/-- The coverage subtree at node 392; `checked392` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert392 : Certificate 307 501 1874 := .split ⟨253, of_decide_eq_true rfl⟩ cert393 cert422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked392 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476357125311892935853420834312686993452078801073246406608745926290070322252169600 cert392 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476357125311892935853420834312686993452078801073246406608745926290070322252169600 14749865096097889150203242332286383457214122446032085751978460480428016914667041926773784161 16296785862476371599323047600377848780685813079440560459821329611679250858488071311393374592 ⟨253, of_decide_eq_true rfl⟩ cert393 cert422 (by decide +kernel) checked393 checked422
/-- The coverage subtree at node 423; `checked423` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert423 : Certificate 307 501 1874 := (.reject ⟨263, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked423 : Certificate.checkMask projection candidates clauses 14749865096097874676192091037755288904670970693420489970684211480000564800040601075583860321 16296785862476357125311889565860087440482712660075192923619412201965693108718510184300888448 cert423 = true := by
  decide +kernel
/-- The coverage subtree at node 391; `checked391` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert391 : Certificate 307 501 1874 := .split ⟨221, of_decide_eq_true rfl⟩ cert392 cert423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked391 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476357125311889565860087440482712660075192923619412201965693108718510184300888448 cert391 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476357125311889565860087440482712660075192923619412201965693108718510184300888448 14749865096097874676192091037755288904670970693420489970684211480000564800040601075583860321 16296785862476357125311892935853420834312686993452078801073246406608745926290070322252169600 ⟨221, of_decide_eq_true rfl⟩ cert392 cert423 (by decide +kernel) checked392 checked423
/-- The coverage subtree at node 424; `checked424` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert424 : Certificate 307 501 1874 := (.reject ⟨1313, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked424 : Certificate.checkMask projection candidates clauses 14749865096098106260370562300152802652811013735859310633199708556485590897637056763891859041 16296785862476125541133414933469240298512695284259486383650080920837614193550494358041608576 cert424 = true := by
  decide +kernel
/-- The coverage subtree at node 390; `checked390` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert390 : Certificate 307 501 1874 := .split ⟨257, of_decide_eq_true rfl⟩ cert391 cert424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked390 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476125541133414933469240298512695284259486383650080920837614193550494358041608576 cert390 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476125541133414933469240298512695284259486383650080920837614193550494358041608576 14749865096098106260370562300152802652811013735859310633199708556485590897637056763891859041 16296785862476357125311889565860087440482712660075192923619412201965693108718510184300888448 ⟨257, of_decide_eq_true rfl⟩ cert391 cert424 (by decide +kernel) checked391 checked424
/-- The coverage subtree at node 425; `checked425` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert425 : Certificate 307 501 1874 := (.reject ⟨1297, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked425 : Certificate.checkMask projection candidates clauses 14749865096097875580817784834294732257489316740417884196902132475674418540731415999453904481 16296785862476124636507717766936463551864374903885206279978325720520707635288119296220283264 cert425 = true := by
  decide +kernel
/-- The coverage subtree at node 389; `checked389` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert389 : Certificate 307 501 1874 := .split ⟨249, of_decide_eq_true rfl⟩ cert390 cert425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked389 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476124636507717766936463551864374903885206279978325720520707635288119296220283264 cert389 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476124636507717766936463551864374903885206279978325720520707635288119296220283264 14749865096097875580817784834294732257489316740417884196902132475674418540731415999453904481 16296785862476125541133414933469240298512695284259486383650080920837614193550494358041608576 ⟨249, of_decide_eq_true rfl⟩ cert390 cert425 (by decide +kernel) checked390 checked425
/-- The coverage subtree at node 426; `checked426` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert426 : Certificate 307 501 1874 := (.reject ⟨1293, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked426 : Certificate.checkMask projection candidates clauses 14749865096097875128504936251028343884165156550230744145066254875515965261600228468543241825 16296785862476124184194869183670075178540214713698066228142448120362254356156931765309620608 cert426 = true := by
  decide +kernel
/-- The coverage subtree at node 388; `checked388` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert388 : Certificate 307 501 1874 := .split ⟨248, of_decide_eq_true rfl⟩ cert389 cert426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked388 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476124184194869183670075178540214713698066228142448120362254356156931765309620608 cert388 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476124184194869183670075178540214713698066228142448120362254356156931765309620608 14749865096097875128504936251028343884165156550230744145066254875515965261600228468543241825 16296785862476124636507717766936463551864374903885206279978325720520707635288119296220283264 ⟨248, of_decide_eq_true rfl⟩ cert389 cert426 (by decide +kernel) checked389 checked426
/-- The coverage subtree at node 427; `checked427` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert427 : Certificate 307 501 1874 := (.reject ⟨1289, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked427 : Certificate.checkMask projection candidates clauses 14749865096097874902348511959395149697503076455137174119148316075436738622034634703087910497 16296785862476123958038444892036880991878134618604496202224509320283027716591337999854289280 cert427 = true := by
  decide +kernel
/-- The coverage subtree at node 387; `checked387` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert387 : Certificate 307 501 1874 := .split ⟨247, of_decide_eq_true rfl⟩ cert388 cert427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked387 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476123958038444892036880991878134618604496202224509320283027716591337999854289280 cert387 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476123958038444892036880991878134618604496202224509320283027716591337999854289280 14749865096097874902348511959395149697503076455137174119148316075436738622034634703087910497 16296785862476124184194869183670075178540214713698066228142448120362254356156931765309620608 ⟨247, of_decide_eq_true rfl⟩ cert388 cert427 (by decide +kernel) checked388 checked427
/-- The coverage subtree at node 428; `checked428` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert428 : Certificate 307 501 1874 := (.reject ⟨1242, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked428 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955903159854821711151832967216225836662988866256216634736225 16296785862476123958038444892036880599559276156936948462487670369803876710194122720852132224 cert428 = true := by
  decide +kernel
/-- The coverage subtree at node 386; `checked386` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert386 : Certificate 307 501 1874 := .split ⟨188, of_decide_eq_true rfl⟩ cert387 cert428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked386 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476123958038444892036880599559276156936948462487670369803876710194122720852132224 cert386 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476123958038444892036880599559276156936948462487670369803876710194122720852132224 14749865096097874676192087667761955903159854821711151832967216225836662988866256216634736225 16296785862476123958038444892036880991878134618604496202224509320283027716591337999854289280 ⟨188, of_decide_eq_true rfl⟩ cert387 cert428 (by decide +kernel) checked387 checked428
/-- The coverage subtree at node 429; `checked429` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert429 : Certificate 307 501 1874 := (.reject ⟨1219, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked429 : Certificate.checkMask projection candidates clauses 14749865096097874676247301638536280021140474406941820296849986147134875074910341131422973537 16296785862476123957983230921262556089259798110038732258868061498026513617752822527061737856 cert429 = true := by
  decide +kernel
/-- The coverage subtree at node 385; `checked385` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert385 : Certificate 307 501 1874 := .split ⟨235, of_decide_eq_true rfl⟩ cert386 cert429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked385 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476123957983230921262556089259798110038732258868061498026513617752822527061737856 cert385 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476123957983230921262556089259798110038732258868061498026513617752822527061737856 14749865096097874676247301638536280021140474406941820296849986147134875074910341131422973537 16296785862476123958038444892036880599559276156936948462487670369803876710194122720852132224 ⟨235, of_decide_eq_true rfl⟩ cert386 cert429 (by decide +kernel) checked386 checked429
/-- The coverage subtree at node 430; `checked430` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert430 : Certificate 307 501 1874 := (.reject ⟨1044, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked430 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667763562448885255350319146055322718437960034185462823730467880545 16296785862476123957983230921260949151215539119763190296775720335423991414759039734226436480 cert430 = true := by
  decide +kernel
/-- The coverage subtree at node 384; `checked384` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert384 : Certificate 307 501 1874 := .split ⟨200, of_decide_eq_true rfl⟩ cert385 cert430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked384 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476123957983230921260949151215539119763190296775720335423991414759039734226436480 cert384 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476123957983230921260949151215539119763190296775720335423991414759039734226436480 14749865096097874676192087667763562448885255350319146055322718437960034185462823730467880545 16296785862476123957983230921262556089259798110038732258868061498026513617752822527061737856 ⟨200, of_decide_eq_true rfl⟩ cert385 cert430 (by decide +kernel) checked385 checked430
/-- The coverage subtree at node 431; `checked431` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert431 : Certificate 307 501 1874 := (.reject ⟨1017, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked431 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667762055944468762546935825465861148598020169620156152362184785505 16296785862476123957983230921260848717587772932870968924144949012761333777071928309674230144 cert431 = true := by
  decide +kernel
/-- The coverage subtree at node 383; `checked383` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert383 : Certificate 307 501 1874 := .split ⟨196, of_decide_eq_true rfl⟩ cert384 cert431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked383 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476123957983230921260848717587772932870968924144949012761333777071928309674230144 cert383 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476123957983230921260848717587772932870968924144949012761333777071928309674230144 14749865096097874676192087667762055944468762546935825465861148598020169620156152362184785505 16296785862476123957983230921260949151215539119763190296775720335423991414759039734226436480 ⟨196, of_decide_eq_true rfl⟩ cert384 cert431 (by decide +kernel) checked384 checked431
/-- The coverage subtree at node 381; `checked381` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert381 : Certificate 307 501 1874 := .split ⟨185, of_decide_eq_true rfl⟩ cert382 cert383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked381 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406547618106669389027757309537 16296785862476123957983230921260848717587772932870968924144949012761333777071928309674230144 cert381 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406547618106669389027757309537 16296785862476123957983230921260848717587772932870968924144949012761333777071928309674230144 14749865096097874676192087667761955510840996360043604093230377275357511982469040937632579169 16296785862476123957983230921260848766627630240579412391612053881571227652871580219549499776 ⟨185, of_decide_eq_true rfl⟩ cert382 cert383 (by decide +kernel) checked382 checked383
/-- The coverage subtree at node 379; `checked379` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert379 : Certificate 307 501 1874 := .split ⟨84, of_decide_eq_true rfl⟩ cert380 cert381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked379 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960962010721 16296785862476123957983230921260848717587772932870968924144949012761333777071928309674230144 cert379 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960962010721 16296785862476123957983230921260848717587772932870968924144949012761333777071928309674230144 14749865096097874676192087667761955461801139052335160625763272406547618106669389027757309537 16296785862476123957983230921260848717587772932870968924144949012780676590185762376469528960 ⟨84, of_decide_eq_true rfl⟩ cert380 cert381 (by decide +kernel) checked380 checked381
/-- The coverage subtree at node 432; `checked432` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert432 : Certificate 307 501 1874 := (.reject ⟨940, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked432 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955486321067706189382359496824840933222231455380915899645537 16296785862476123957983230921260848693067844279016747190411396578356386839172102354736595328 cert432 = true := by
  decide +kernel
/-- The coverage subtree at node 378; `checked378` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert378 : Certificate 307 501 1874 := .split ⟨184, of_decide_eq_true rfl⟩ cert379 cert432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked378 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960962010721 16296785862476123957983230921260848693067844279016747190411396578356386839172102354736595328 cert378 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960962010721 16296785862476123957983230921260848693067844279016747190411396578356386839172102354736595328 14749865096097874676192087667761955486321067706189382359496824840933222231455380915899645537 16296785862476123957983230921260848717587772932870968924144949012761333777071928309674230144 ⟨184, of_decide_eq_true rfl⟩ cert379 cert432 (by decide +kernel) checked379 checked432
/-- The coverage subtree at node 433; `checked433` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert433 : Certificate 307 501 1874 := (.reject ⟨877, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked433 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801144898341709949374945221267606158687633584692182625 16296785862476123957983230921260848693067838433010197866799723763617055974040023731006423424 cert433 = true := by
  decide +kernel
/-- The coverage subtree at node 377; `checked377` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert377 : Certificate 307 501 1874 := .split ⟨162, of_decide_eq_true rfl⟩ cert378 cert433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked377 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960962010721 16296785862476123957983230921260848693067838433010197866799723763617055974040023731006423424 cert377 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960962010721 16296785862476123957983230921260848693067838433010197866799723763617055974040023731006423424 14749865096097874676192087667761955461801144898341709949374945221267606158687633584692182625 16296785862476123957983230921260848693067844279016747190411396578356386839172102354736595328 ⟨162, of_decide_eq_true rfl⟩ cert378 cert433 (by decide +kernel) checked378 checked433
/-- The coverage subtree at node 434; `checked434` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert434 : Certificate 307 501 1874 := (.reject ⟨870, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked434 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139417710569958489001957449483472626309874945146465 16296785862476123957983230921260848693067838067634788534073994212695847794969268817023287680 cert434 = true := by
  decide +kernel
/-- The coverage subtree at node 376; `checked376` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert376 : Certificate 307 501 1874 := .split ⟨158, of_decide_eq_true rfl⟩ cert377 cert434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked376 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960962010721 16296785862476123957983230921260848693067838067634788534073994212695847794969268817023287680 cert376 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960962010721 16296785862476123957983230921260848693067838067634788534073994212695847794969268817023287680 14749865096097874676192087667761955461801139417710569958489001957449483472626309874945146465 16296785862476123957983230921260848693067838433010197866799723763617055974040023731006423424 ⟨158, of_decide_eq_true rfl⟩ cert377 cert434 (by decide +kernel) checked377 checked434
/-- The coverage subtree at node 435; `checked435` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert435 : Certificate 307 501 1874 := (.reject ⟨851, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked435 : Certificate.checkMask projection candidates clauses 14749865581765097732624355397627432167680865712936870388798152719481377728281626262264135265 16296785376808900901550963191395371987188111407033078771039113899742745360243197515721163136 cert435 = true := by
  decide +kernel
/-- The coverage subtree at node 375; `checked375` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert375 : Certificate 307 501 1874 := .split ⟨278, of_decide_eq_true rfl⟩ cert376 cert435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked375 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960962010721 16296785376808900901550963191395371987188111407033078771039113899742745360243197515721163136 cert375 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960962010721 16296785376808900901550963191395371987188111407033078771039113899742745360243197515721163136 14749865581765097732624355397627432167680865712936870388798152719481377728281626262264135265 16296785862476123957983230921260848693067838067634788534073994212695847794969268817023287680 ⟨278, of_decide_eq_true rfl⟩ cert376 cert435 (by decide +kernel) checked376 checked435
/-- The coverage subtree at node 373; `checked373` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert373 : Certificate 307 501 1874 := .split ⟨19, of_decide_eq_true rfl⟩ cert374 cert375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked373 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961486433 16296785376808900901550963191395371987188111407033078771039113899742745360243197515721163136 cert373 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961486433 16296785376808900901550963191395371987188111407033078771039113899742745360243197515721163136 14749865096097874676192087667761955461801139052335160625763272406528275293555554960962010721 16296785376808900901550963191395371987188111407033078771039113899742745360243197515721687424 ⟨19, of_decide_eq_true rfl⟩ cert374 cert375 (by decide +kernel) checked374 checked375
/-- The coverage subtree at node 371; `checked371` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert371 : Certificate 307 501 1874 := .split ⟨18, of_decide_eq_true rfl⟩ cert372 cert373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked371 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 16296785376808900901550963191395371987188111407033078771039113899742745360243197515721163136 cert371 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 16296785376808900901550963191395371987188111407033078771039113899742745360243197515721163136 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961486433 16296785376808900901550963191395371987188111407033078771039113899742745360243197515721425280 ⟨18, of_decide_eq_true rfl⟩ cert372 cert373 (by decide +kernel) checked372 checked373
/-- The coverage subtree at node 436; `checked436` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert436 : Certificate 307 501 1874 := (.reject ⟨227, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked436 : Certificate.checkMask projection candidates clauses 14749865096101580023047681786015509733321417065386465265272572904577537936243808181109702241 16296785376805195554695369073141817715667833393981774131529813401693482717554944295572685184 cert436 = true := by
  decide +kernel
/-- The coverage subtree at node 370; `checked370` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert370 : Certificate 307 501 1874 := .split ⟨261, of_decide_eq_true rfl⟩ cert371 cert436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked370 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 16296785376805195554695369073141817715667833393981774131529813401693482717554944295572685184 cert370 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 16296785376805195554695369073141817715667833393981774131529813401693482717554944295572685184 14749865096101580023047681786015509733321417065386465265272572904577537936243808181109702241 16296785376808900901550963191395371987188111407033078771039113899742745360243197515721163136 ⟨261, of_decide_eq_true rfl⟩ cert371 cert436 (by decide +kernel) checked371 checked436
/-- The coverage subtree at node 437; `checked437` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert437 : Certificate 307 501 1874 := (.reject ⟨81, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked437 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960962272865 16296785376805195554695369073141817715667833393981774131529813401693482717554944295571636608 cert437 = true := by
  decide +kernel
/-- The coverage subtree at node 369; `checked369` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert369 : Certificate 307 501 1874 := .split ⟨20, of_decide_eq_true rfl⟩ cert370 cert437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked369 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 16296785376805195554695369073141817715667833393981774131529813401693482717554944295571636608 cert369 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 16296785376805195554695369073141817715667833393981774131529813401693482717554944295571636608 14749865096097874676192087667761955461801139052335160625763272406528275293555554960962272865 16296785376805195554695369073141817715667833393981774131529813401693482717554944295572685184 ⟨20, of_decide_eq_true rfl⟩ cert370 cert437 (by decide +kernel) checked370 checked437
/-- The coverage subtree at node 438; `checked438` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert438 : Certificate 307 501 1874 := (.reject ⟨171, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked438 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555557159984479841 16296785376805195554695369073141817715667833393981774131529813401693482717554942096548381056 cert438 = true := by
  decide +kernel
/-- The coverage subtree at node 368; `checked368` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert368 : Certificate 307 501 1874 := .split ⟨41, of_decide_eq_true rfl⟩ cert369 cert438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked368 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 16296785376805195554695369073141817715667833393981774131529813401693482717554942096548381056 cert368 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 16296785376805195554695369073141817715667833393981774131529813401693482717554942096548381056 14749865096097874676192087667761955461801139052335160625763272406528275293555557159984479841 16296785376805195554695369073141817715667833393981774131529813401693482717554944295571636608 ⟨41, of_decide_eq_true rfl⟩ cert369 cert438 (by decide +kernel) checked369 checked438
/-- The coverage subtree at node 439; `checked439` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert439 : Certificate 307 501 1874 := (.reject ⟨270, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked439 : Certificate.checkMask projection candidates clauses 31046152906773763366339653175036980750212886201662650630852396001363325691662248610428403297 497566129306864547803565866792427256086244654284126440689806858432319448248447081202048 cert439 = true := by
  decide +kernel
/-- The coverage subtree at node 367; `checked367` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert367 : Certificate 307 501 1874 := .split ⟨303, of_decide_eq_true rfl⟩ cert368 cert439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked367 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654284126440689806858432319448248447081202048 cert367 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654284126440689806858432319448248447081202048 31046152906773763366339653175036980750212886201662650630852396001363325691662248610428403297 16296785376805195554695369073141817715667833393981774131529813401693482717554942096548381056 ⟨303, of_decide_eq_true rfl⟩ cert368 cert439 (by decide +kernel) checked368 checked439
/-- The coverage subtree at node 440; `checked440` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert440 : Certificate 307 501 1874 := (.reject ⟨752, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked440 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335247738049204166774921917455057493623357025 497566129306864547803565866792427256086244654197014154758046611785695548745914419069312 cert440 = true := by
  decide +kernel
/-- The coverage subtree at node 366; `checked366` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert366 : Certificate 307 501 1874 := .split ⟨136, of_decide_eq_true rfl⟩ cert367 cert440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked366 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654197014154758046611785695548745914419069312 cert366 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654197014154758046611785695548745914419069312 14749865096097874676192087667761955461801139052335247738049204166774921917455057493623357025 497566129306864547803565866792427256086244654284126440689806858432319448248447081202048 ⟨136, of_decide_eq_true rfl⟩ cert367 cert440 (by decide +kernel) checked367 checked440
/-- The coverage subtree at node 441; `checked441` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert441 : Certificate 307 501 1874 := (.reject ⟨687, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked441 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160966045639327466738756930162392729435745 497566129306864547803565866792427256086244654196673872391125673322232174138482650857856 cert441 = true := by
  decide +kernel
/-- The coverage subtree at node 365; `checked365` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert365 : Certificate 307 501 1874 := .split ⟨128, of_decide_eq_true rfl⟩ cert366 cert441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked365 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196673872391125673322232174138482650857856 cert365 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196673872391125673322232174138482650857856 14749865096097874676192087667761955461801139052335160966045639327466738756930162392729435745 497566129306864547803565866792427256086244654197014154758046611785695548745914419069312 ⟨128, of_decide_eq_true rfl⟩ cert366 cert441 (by decide +kernel) checked366 checked441
/-- The coverage subtree at node 442; `checked442` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert442 : Certificate 307 501 1874 := (.reject ⟨672, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked442 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160636397096372807602276786011443203980897 497566129306864547803565866792427256086244654196663238567159393995248943682000408101248 cert442 = true := by
  decide +kernel
/-- The coverage subtree at node 364; `checked364` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert364 : Certificate 307 501 1874 := .split ⟨123, of_decide_eq_true rfl⟩ cert365 cert442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked364 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196663238567159393995248943682000408101248 cert364 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196663238567159393995248943682000408101248 14749865096097874676192087667761955461801139052335160636397096372807602276786011443203980897 497566129306864547803565866792427256086244654196673872391125673322232174138482650857856 ⟨123, of_decide_eq_true rfl⟩ cert365 cert442 (by decide +kernel) checked365 checked442
/-- The coverage subtree at node 443; `checked443` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert443 : Certificate 307 501 1874 := (.reject ⟨661, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked443 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160626095579405474504261781506726031310433 497566129306864547803565866792427256086244654196662906260160447766280717730235338015104 cert443 = true := by
  decide +kernel
/-- The coverage subtree at node 363; `checked363` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert363 : Certificate 307 501 1874 := .split ⟨118, of_decide_eq_true rfl⟩ cert364 cert443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked363 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906260160447766280717730235338015104 cert363 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906260160447766280717730235338015104 14749865096097874676192087667761955461801139052335160626095579405474504261781506726031310433 497566129306864547803565866792427256086244654196663238567159393995248943682000408101248 ⟨118, of_decide_eq_true rfl⟩ cert364 cert443 (by decide +kernel) checked364 checked443
/-- The coverage subtree at node 444; `checked444` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert444 : Certificate 307 501 1874 := (.reject ⟨598, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked444 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763292688937878945225978908212510305 497566129306864547803565866792427256086244654196662906239878038162629047306288086729088 cert444 = true := by
  decide +kernel
/-- The coverage subtree at node 362; `checked362` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert362 : Certificate 307 501 1874 := .split ⟨104, of_decide_eq_true rfl⟩ cert363 cert444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked362 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906239878038162629047306288086729088 cert362 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906239878038162629047306288086729088 14749865096097874676192087667761955461801139052335160625763292688937878945225978908212510305 497566129306864547803565866792427256086244654196662906260160447766280717730235338015104 ⟨104, of_decide_eq_true rfl⟩ cert363 cert444 (by decide +kernel) checked363 checked444
/-- The coverage subtree at node 445; `checked445` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert445 : Certificate 307 501 1874 := (.reject ⟨571, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked445 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763274941829475750014357954367635041 497566129306864547803565866792427256086244654196662906237342736962172588503294680318336 cert445 = true := by
  decide +kernel
/-- The coverage subtree at node 361; `checked361` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert361 : Certificate 307 501 1874 := .split ⟨101, of_decide_eq_true rfl⟩ cert362 cert445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked361 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906237342736962172588503294680318336 cert361 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906237342736962172588503294680318336 14749865096097874676192087667761955461801139052335160625763274941829475750014357954367635041 497566129306864547803565866792427256086244654196662906239878038162629047306288086729088 ⟨101, of_decide_eq_true rfl⟩ cert362 cert445 (by decide +kernel) checked362 checked445
/-- The coverage subtree at node 446; `checked446` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert446 : Certificate 307 501 1874 := (.reject ⟨562, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked446 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272564984600322084230148049124961 497566129306864547803565866792427256086244654196662906237184280637144059828107592417664 cert446 = true := by
  decide +kernel
/-- The coverage subtree at node 360; `checked360` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert360 : Certificate 307 501 1874 := .split ⟨97, of_decide_eq_true rfl⟩ cert361 cert446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked360 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906237184280637144059828107592417664 cert360 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906237184280637144059828107592417664 14749865096097874676192087667761955461801139052335160625763272564984600322084230148049124961 497566129306864547803565866792427256086244654196662906237342736962172588503294680318336 ⟨97, of_decide_eq_true rfl⟩ cert361 cert446 (by decide +kernel) checked361 checked446
/-- The coverage subtree at node 447; `checked447` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert447 : Certificate 307 501 1874 := (.reject ⟨224, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked447 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272485756437807819892554505174625 497566129306864547803565866792427256086244654196662906237105052474629795490514048467328 cert447 = true := by
  decide +kernel
/-- The coverage subtree at node 359; `checked359` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert359 : Certificate 307 501 1874 := .split ⟨96, of_decide_eq_true rfl⟩ cert360 cert447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked359 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906237105052474629795490514048467328 cert359 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906237105052474629795490514048467328 14749865096097874676192087667761955461801139052335160625763272485756437807819892554505174625 497566129306864547803565866792427256086244654196662906237184280637144059828107592417664 ⟨96, of_decide_eq_true rfl⟩ cert360 cert447 (by decide +kernel) checked360 checked447
/-- The coverage subtree at node 448; `checked448` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert448 : Certificate 307 501 1874 := (.reject ⟨551, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked448 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272446142356550687723757733199457 497566129306864547803565866792427256086244654196662906237065438393372663321717276492160 cert448 = true := by
  decide +kernel
/-- The coverage subtree at node 358; `checked358` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert358 : Certificate 307 501 1874 := .split ⟨95, of_decide_eq_true rfl⟩ cert359 cert448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked358 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906237065438393372663321717276492160 cert358 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906237065438393372663321717276492160 14749865096097874676192087667761955461801139052335160625763272446142356550687723757733199457 497566129306864547803565866792427256086244654196662906237105052474629795490514048467328 ⟨95, of_decide_eq_true rfl⟩ cert359 cert448 (by decide +kernel) checked359 checked448
/-- The coverage subtree at node 449; `checked449` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert449 : Certificate 307 501 1874 := (.reject ⟨549, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked449 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272416431795607838597160154218081 497566129306864547803565866792427256086244654196662906237055534873058380279518083498368 cert449 = true := by
  decide +kernel
/-- The coverage subtree at node 357; `checked357` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert357 : Certificate 307 501 1874 := .split ⟨93, of_decide_eq_true rfl⟩ cert358 cert449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked357 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906237055534873058380279518083498368 cert357 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906237055534873058380279518083498368 14749865096097874676192087667761955461801139052335160625763272416431795607838597160154218081 497566129306864547803565866792427256086244654196662906237065438393372663321717276492160 ⟨93, of_decide_eq_true rfl⟩ cert358 cert449 (by decide +kernel) checked358 checked449
/-- The coverage subtree at node 450; `checked450` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert450 : Certificate 307 501 1874 := (.reject ⟨510, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked450 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406566960919783223094551821921 497566129306864547803565866792427256086244654196662906237055496187432152611384492900736 cert450 = true := by
  decide +kernel
/-- The coverage subtree at node 356; `checked356` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert356 : Certificate 307 501 1874 := .split ⟨85, of_decide_eq_true rfl⟩ cert357 cert450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked356 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906237055496187432152611384492900736 cert356 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196662906237055496187432152611384492900736 14749865096097874676192087667761955461801139052335160625763272406566960919783223094551821921 497566129306864547803565866792427256086244654196662906237055534873058380279518083498368 ⟨85, of_decide_eq_true rfl⟩ cert357 cert450 (by decide +kernel) checked357 checked450
/-- The coverage subtree at node 451; `checked451` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert451 : Certificate 307 501 1874 := (.reject ⟨502, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked451 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160628421728398098107039363169081521913441 497566129306864547803565866792427256086244654196660247781063926355686344997263932211584 cert451 = true := by
  decide +kernel
/-- The coverage subtree at node 355; `checked355` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert355 : Certificate 307 501 1874 := .split ⟨121, of_decide_eq_true rfl⟩ cert356 cert451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked355 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196660247781063926355686344997263932211584 cert355 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547803565866792427256086244654196660247781063926355686344997263932211584 14749865096097874676192087667761955461801139052335160628421728398098107039363169081521913441 497566129306864547803565866792427256086244654196662906237055496187432152611384492900736 ⟨121, of_decide_eq_true rfl⟩ cert356 cert451 (by decide +kernel) checked356 checked451
/-- The coverage subtree at node 452; `checked452` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert452 : Certificate 307 501 1874 := (.reject ⟨433, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked452 : Certificate.checkMask projection candidates clauses 14749865096097874676192089352758622158716126219023603564490189508849801702341335029936864865 497566129306864547801880870125730341099077965753721520863961604829277559217194956571008 cert452 = true := by
  decide +kernel
/-- The coverage subtree at node 354; `checked354` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert354 : Certificate 307 501 1874 := .split ⟨220, of_decide_eq_true rfl⟩ cert355 cert452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked354 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547801880870125730341099077965753721520863961604829277559217194956571008 cert354 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547801880870125730341099077965753721520863961604829277559217194956571008 14749865096097874676192089352758622158716126219023603564490189508849801702341335029936864865 497566129306864547803565866792427256086244654196660247781063926355686344997263932211584 ⟨220, of_decide_eq_true rfl⟩ cert355 cert452 (by decide +kernel) checked355 checked452
/-- The coverage subtree at node 453; `checked453` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert453 : Certificate 307 501 1874 := (.reject ⟨396, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked453 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528280015922037830606437985 497566129306864547801880870125730341099077965753721520863961604824555192734325311357312 cert453 = true := by
  decide +kernel
/-- The coverage subtree at node 353; `checked353` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert353 : Certificate 307 501 1874 := .split ⟨72, of_decide_eq_true rfl⟩ cert354 cert453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked353 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547801880870125730341099077965753721520863961604824555192734325311357312 cert353 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547801880870125730341099077965753721520863961604824555192734325311357312 14749865096097874676192087667761955461801139052335160625763272406528280015922037830606437985 497566129306864547801880870125730341099077965753721520863961604829277559217194956571008 ⟨72, of_decide_eq_true rfl⟩ cert354 cert453 (by decide +kernel) checked354 checked453
/-- The coverage subtree at node 454; `checked454` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert454 : Certificate 307 501 1874 := (.reject ⟨328, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked454 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275294708476465568071265 497566129306864547801880870125730341099077965753721520863961604824554039812820704510336 cert454 = true := by
  decide +kernel
/-- The coverage subtree at node 352; `checked352` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert352 : Certificate 307 501 1874 := .split ⟨60, of_decide_eq_true rfl⟩ cert353 cert454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked352 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547801880870125730341099077965753721520863961604824554039812820704510336 cert352 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547801880870125730341099077965753721520863961604824554039812820704510336 14749865096097874676192087667761955461801139052335160625763272406528275294708476465568071265 497566129306864547801880870125730341099077965753721520863961604824555192734325311357312 ⟨60, of_decide_eq_true rfl⟩ cert353 cert454 (by decide +kernel) checked353 checked454
/-- The coverage subtree at node 455; `checked455` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert455 : Certificate 307 501 1874 := (.reject ⟨296, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked455 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667762156329056671426119603371024815051853590568929777810065636961 497566129306864547801880869924863085566704181310976259321316279509278665589971600097664 cert455 = true := by
  decide +kernel
/-- The coverage subtree at node 351; `checked351` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert351 : Certificate 307 501 1874 := .split ⟨197, of_decide_eq_true rfl⟩ cert352 cert455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked351 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547801880869924863085566704181310976259321316279509278665589971600097664 cert351 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 497566129306864547801880869924863085566704181310976259321316279509278665589971600097664 14749865096097874676192087667762156329056671426119603371024815051853590568929777810065636961 497566129306864547801880870125730341099077965753721520863961604824554039812820704510336 ⟨197, of_decide_eq_true rfl⟩ cert352 cert455 (by decide +kernel) checked352 checked455
/-- The coverage subtree at node 456; `checked456` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert456 : Certificate 307 501 1874 := (.reject ⟨168, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked456 : Certificate.checkMask projection candidates clauses 14750362419334284462834243050010102282641239508485957973480712870505168453052567494336757345 242892897077905646498621778042245466248030513628541880852302616119168577438224564608 cert456 = true := by
  decide +kernel
/-- The coverage subtree at node 350; `checked350` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert350 : Certificate 307 501 1874 := .split ⟨288, of_decide_eq_true rfl⟩ cert351 cert456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked350 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 242892897077905646498621778042245466248030513628541880852302616119168577438224564608 cert350 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 242892897077905646498621778042245466248030513628541880852302616119168577438224564608 14750362419334284462834243050010102282641239508485957973480712870505168453052567494336757345 497566129306864547801880869924863085566704181310976259321316279509278665589971600097664 ⟨288, of_decide_eq_true rfl⟩ cert351 cert456 (by decide +kernel) checked351 checked456
/-- The coverage subtree at node 457; `checked457` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert457 : Certificate 307 501 1874 := (.reject ⟨30, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked457 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224417 242892897077905646498621778042245466248030513628541880852302616119168577438224564480 cert457 = true := by
  decide +kernel
/-- The coverage subtree at node 349; `checked349` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert349 : Certificate 307 501 1874 := .split ⟨7, of_decide_eq_true rfl⟩ cert350 cert457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked349 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 242892897077905646498621778042245466248030513628541880852302616119168577438224564480 cert349 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 242892897077905646498621778042245466248030513628541880852302616119168577438224564480 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224417 242892897077905646498621778042245466248030513628541880852302616119168577438224564608 ⟨7, of_decide_eq_true rfl⟩ cert350 cert457 (by decide +kernel) checked350 checked457
/-- The coverage subtree at node 458; `checked458` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert458 : Certificate 307 501 1874 := (.reject ⟨316, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked458 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406537946700112471994358873697 242892897077905646498621778042245466248030513628541880852292944712611660404826915072 cert458 = true := by
  decide +kernel
/-- The coverage subtree at node 348; `checked348` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert348 : Certificate 307 501 1874 := .split ⟨83, of_decide_eq_true rfl⟩ cert349 cert458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked348 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 242892897077905646498621778042245466248030513628541880852292944712611660404826915072 cert348 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 242892897077905646498621778042245466248030513628541880852292944712611660404826915072 14749865096097874676192087667761955461801139052335160625763272406537946700112471994358873697 242892897077905646498621778042245466248030513628541880852302616119168577438224564480 ⟨83, of_decide_eq_true rfl⟩ cert349 cert458 (by decide +kernel) checked349 checked458
/-- The coverage subtree at node 459; `checked459` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert459 : Certificate 307 501 1874 := (.reject ⟨173, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked459 : Certificate.checkMask projection candidates clauses 14749865096097874676192087669407460019122345094490129808320622911511011159189134824309833313 242892897077905646496976273484924260205875544445984530347310208846978080541478306048 cert459 = true := by
  decide +kernel
/-- The coverage subtree at node 347; `checked347` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert347 : Certificate 307 501 1874 := .split ⟨210, of_decide_eq_true rfl⟩ cert348 cert459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked347 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 242892897077905646496976273484924260205875544445984530347310208846978080541478306048 cert347 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 242892897077905646496976273484924260205875544445984530347310208846978080541478306048 14749865096097874676192087669407460019122345094490129808320622911511011159189134824309833313 242892897077905646498621778042245466248030513628541880852292944712611660404826915072 ⟨210, of_decide_eq_true rfl⟩ cert348 cert459 (by decide +kernel) checked348 checked459
/-- The coverage subtree at node 460; `checked460` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert460 : Certificate 307 501 1874 := (.reject ⟨269, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked460 : Certificate.checkMask projection candidates clauses 14749865338931486204408221532694693814741002382636015507280712563004826510918590611612286561 59285549689512632043535131984396875574689564467090190833657629615044890827243776 cert460 = true := by
  decide +kernel
/-- The coverage subtree at node 346; `checked346` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert346 : Certificate 307 501 1874 := .split ⟨277, of_decide_eq_true rfl⟩ cert347 cert460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked346 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 59285549689512632043535131984396875574689564467090190833657629615044890827243776 cert346 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 59285549689512632043535131984396875574689564467090190833657629615044890827243776 14749865338931486204408221532694693814741002382636015507280712563004826510918590611612286561 242892897077905646496976273484924260205875544445984530347310208846978080541478306048 ⟨277, of_decide_eq_true rfl⟩ cert347 cert460 (by decide +kernel) checked347 checked460
/-- The coverage subtree at node 461; `checked461` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert461 : Certificate 307 501 1874 := (.reject ⟨266, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked461 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160647030920339086929260016467925446737505 59285549689512632043535131984396875574689543199442258275003663154131926341730560 cert461 = true := by
  decide +kernel
/-- The coverage subtree at node 345; `checked345` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert345 : Certificate 307 501 1874 := .split ⟨124, of_decide_eq_true rfl⟩ cert346 cert461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked345 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 59285549689512632043535131984396875574689543199442258275003663154131926341730560 cert345 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 59285549689512632043535131984396875574689543199442258275003663154131926341730560 14749865096097874676192087667761955461801139052335160647030920339086929260016467925446737505 59285549689512632043535131984396875574689564467090190833657629615044890827243776 ⟨124, of_decide_eq_true rfl⟩ cert346 cert461 (by decide +kernel) checked346 checked461
/-- The coverage subtree at node 462; `checked462` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert462 : Certificate 307 501 1874 := (.reject ⟨182, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked462 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528276474147175678372527713 59285549689512632043535131984396875574689543199442258275002482562511208930427136 cert462 = true := by
  decide +kernel
/-- The coverage subtree at node 344; `checked344` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert344 : Certificate 307 501 1874 := .split ⟨70, of_decide_eq_true rfl⟩ cert345 cert462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked344 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 59285549689512632043535131984396875574689543199442258275002482562511208930427136 cert344 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 59285549689512632043535131984396875574689543199442258275002482562511208930427136 14749865096097874676192087667761955461801139052335160625763272406528276474147175678372527713 59285549689512632043535131984396875574689543199442258275003663154131926341730560 ⟨70, of_decide_eq_true rfl⟩ cert345 cert462 (by decide +kernel) checked345 checked462
/-- The coverage subtree at node 342; `checked342` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert342 : Certificate 307 501 1874 := .split ⟨31, of_decide_eq_true rfl⟩ cert343 cert344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked342 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554958813740641 59285549689512632043535131984396875574689543199442258275002482562511208930427136 cert342 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554958813740641 59285549689512632043535131984396875574689543199442258275002482562511208930427136 14749865096097874676192087667761955461801139052335160625763272406528275293555554960961224289 59285549689512632043535131984396875574689543199442258275002482562511211077910784 ⟨31, of_decide_eq_true rfl⟩ cert343 cert344 (by decide +kernel) checked343 checked344
/-- The coverage subtree at node 463; `checked463` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert463 : Certificate 307 501 1874 := (.reject ⟨93, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked463 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554958830517857 59285549689512632043535131984396875574689543199442258275002482562511208913649920 cert463 = true := by
  decide +kernel
/-- The coverage subtree at node 341; `checked341` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert341 : Certificate 307 501 1874 := .split ⟨24, of_decide_eq_true rfl⟩ cert342 cert463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked341 : Certificate.checkMask projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554958813740641 59285549689512632043535131984396875574689543199442258275002482562511208913649920 cert341 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192087667761955461801139052335160625763272406528275293555554958813740641 59285549689512632043535131984396875574689543199442258275002482562511208913649920 14749865096097874676192087667761955461801139052335160625763272406528275293555554958830517857 59285549689512632043535131984396875574689543199442258275002482562511208930427136 ⟨24, of_decide_eq_true rfl⟩ cert342 cert463 (by decide +kernel) checked342 checked463
/-- The coverage subtree at node 339; `checked339` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert339 : Certificate 307 501 1874 := .split ⟨224, of_decide_eq_true rfl⟩ cert340 cert341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked339 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203491425 59285549689512632043535131984396875574689543199442258275002482562511208913649920 cert339 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203491425 59285549689512632043535131984396875574689543199442258275002482562511208913649920 14749865096097874676192087667761955461801139052335160625763272406528275293555554958813740641 59285549689539591990202282624191542589776562830115895419425023134992312523899136 ⟨224, of_decide_eq_true rfl⟩ cert340 cert341 (by decide +kernel) checked340 checked341
/-- The coverage subtree at node 464; `checked464` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert464 : Certificate 307 501 1874 := (.reject ⟨85, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked464 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320117162275564649507176064932825121534557793 59285549689512632043535131984396875574645987056476378151679170612759942582583552 cert464 = true := by
  decide +kernel
/-- The coverage subtree at node 338; `checked338` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert338 : Certificate 307 501 1874 := .split ⟨135, of_decide_eq_true rfl⟩ cert339 cert464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked338 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203491425 59285549689512632043535131984396875574645987056476378151679170612759942582583552 cert338 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203491425 59285549689512632043535131984396875574645987056476378151679170612759942582583552 14749865096097874676192060707815288311161344385320117162275564649507176064932825121534557793 59285549689512632043535131984396875574689543199442258275002482562511208913649920 ⟨135, of_decide_eq_true rfl⟩ cert339 cert464 (by decide +kernel) checked339 checked464
/-- The coverage subtree at node 465; `checked465` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert465 : Certificate 307 501 1874 := (.reject ⟨75, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked465 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203556961 59285549689512632043535131984396875574645987056476378151679170612759942582518016 cert465 = true := by
  decide +kernel
/-- The coverage subtree at node 337; `checked337` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert337 : Certificate 307 501 1874 := .split ⟨16, of_decide_eq_true rfl⟩ cert338 cert465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked337 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203491425 59285549689512632043535131984396875574645987056476378151679170612759942582518016 cert337 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203491425 59285549689512632043535131984396875574645987056476378151679170612759942582518016 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203556961 59285549689512632043535131984396875574645987056476378151679170612759942582583552 ⟨16, of_decide_eq_true rfl⟩ cert338 cert465 (by decide +kernel) checked338 checked465
/-- The coverage subtree at node 466; `checked466` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert466 : Certificate 307 501 1874 := (.reject ⟨39, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked466 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203491681 59285549689512632043535131984396875574645987056476378151679170612759942582517760 cert466 = true := by
  decide +kernel
/-- The coverage subtree at node 336; `checked336` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert336 : Certificate 307 501 1874 := .split ⟨8, of_decide_eq_true rfl⟩ cert337 cert466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked336 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203491425 59285549689512632043535131984396875574645987056476378151679170612759942582517760 cert336 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203491425 59285549689512632043535131984396875574645987056476378151679170612759942582517760 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203491681 59285549689512632043535131984396875574645987056476378151679170612759942582518016 ⟨8, of_decide_eq_true rfl⟩ cert337 cert466 (by decide +kernel) checked337 checked466
/-- The coverage subtree at node 467; `checked467` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert467 : Certificate 307 501 1874 := (.reject ⟨68, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked467 : Certificate.checkMask projection candidates clauses 14749865096097874676192067447801955098821293052073845361040267178669958388126194131106053729 59285549689505892056868344324448208820874232148807968865573535469639666679955456 cert467 = true := by
  decide +kernel
/-- The coverage subtree at node 335; `checked335` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert335 : Certificate 307 501 1874 := .split ⟨222, of_decide_eq_true rfl⟩ cert336 cert467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked335 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203491425 59285549689505892056868344324448208820874232148807968865573535469639666679955456 cert335 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203491425 59285549689505892056868344324448208820874232148807968865573535469639666679955456 14749865096097874676192067447801955098821293052073845361040267178669958388126194131106053729 59285549689512632043535131984396875574645987056476378151679170612759942582517760 ⟨222, of_decide_eq_true rfl⟩ cert336 cert467 (by decide +kernel) checked336 checked467
/-- The coverage subtree at node 333; `checked333` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert333 : Certificate 307 501 1874 := .split ⟨125, of_decide_eq_true rfl⟩ cert334 cert335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked333 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073563597302904266544820061247926232464993 59285549689505892056868344324448208820874232148807968865573535469639666679955456 cert333 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192060707815288311161344385320073563597302904266544820061247926232464993 59285549689505892056868344324448208820874232148807968865573535469639666679955456 14749865096097874676192060707815288311161344385320073606132598769383852752983073855203491425 59285549689505892056868344324448208820874274684103833982881468391465595650981888 ⟨125, of_decide_eq_true rfl⟩ cert334 cert335 (by decide +kernel) checked334 checked335
/-- The coverage subtree at node 468; `checked468` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert468 : Certificate 307 501 1874 := (.reject ⟨66, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked468 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073563597302904266544820061247934822399585 59285549689505892056868344324448208820874232148807968865573535469639658090020864 cert468 = true := by
  decide +kernel
/-- The coverage subtree at node 332; `checked332` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert332 : Certificate 307 501 1874 := .split ⟨33, of_decide_eq_true rfl⟩ cert333 cert468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked332 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073563597302904266544820061247926232464993 59285549689505892056868344324448208820874232148807968865573535469639658090020864 cert332 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192060707815288311161344385320073563597302904266544820061247926232464993 59285549689505892056868344324448208820874232148807968865573535469639658090020864 14749865096097874676192060707815288311161344385320073563597302904266544820061247934822399585 59285549689505892056868344324448208820874232148807968865573535469639666679955456 ⟨33, of_decide_eq_true rfl⟩ cert333 cert468 (by decide +kernel) checked333 checked468
/-- The coverage subtree at node 469; `checked469` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert469 : Certificate 307 501 1874 := (.reject ⟨50, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked469 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073563597302904266544820061247926232481377 59285549689505892056868344324448208820874232148807968865573535469639658090004480 cert469 = true := by
  decide +kernel
/-- The coverage subtree at node 331; `checked331` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert331 : Certificate 307 501 1874 := .split ⟨14, of_decide_eq_true rfl⟩ cert332 cert469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked331 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073563597302904266544820061247926232464993 59285549689505892056868344324448208820874232148807968865573535469639658090004480 cert331 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192060707815288311161344385320073563597302904266544820061247926232464993 59285549689505892056868344324448208820874232148807968865573535469639658090004480 14749865096097874676192060707815288311161344385320073563597302904266544820061247926232481377 59285549689505892056868344324448208820874232148807968865573535469639658090020864 ⟨14, of_decide_eq_true rfl⟩ cert332 cert469 (by decide +kernel) checked332 checked469
/-- The coverage subtree at node 470; `checked470` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert470 : Certificate 307 501 1874 := (.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨770, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨571, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨22, of_decide_eq_true rfl⟩)
(.split ⟨197, of_decide_eq_true rfl⟩
(.reject ⟨26, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.reject ⟨27, of_decide_eq_true rfl⟩)
(.split ⟨303, of_decide_eq_true rfl⟩
(.reject ⟨28, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨80, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨223, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨175, of_decide_eq_true rfl⟩)
(.split ⟨153, of_decide_eq_true rfl⟩
(.reject ⟨194, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨254, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨270, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨316, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.reject ⟨182, of_decide_eq_true rfl⟩)
(.split ⟨257, of_decide_eq_true rfl⟩
(.reject ⟨142, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨341, of_decide_eq_true rfl⟩)
(.split ⟨158, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨475, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨146, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨110, of_decide_eq_true rfl⟩)
(.split ⟨259, of_decide_eq_true rfl⟩
(.reject ⟨439, of_decide_eq_true rfl⟩)
(.split ⟨254, of_decide_eq_true rfl⟩
(.reject ⟨144, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨477, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨478, of_decide_eq_true rfl⟩)
(.split ⟨249, of_decide_eq_true rfl⟩
(.reject ⟨237, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.reject ⟨479, of_decide_eq_true rfl⟩)
(.split ⟨162, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨492, of_decide_eq_true rfl⟩)
(.split ⟨283, of_decide_eq_true rfl⟩
(.reject ⟨493, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨416, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨422, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨423, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨552, of_decide_eq_true rfl⟩)
(.split ⟨304, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨555, of_decide_eq_true rfl⟩)
(.split ⟨279, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨572, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨576, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨327, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨580, of_decide_eq_true rfl⟩)
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨584, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨730, of_decide_eq_true rfl⟩)
(.split ⟨282, of_decide_eq_true rfl⟩
(.reject ⟨690, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨824, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨829, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.reject ⟨830, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨908, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨1065, of_decide_eq_true rfl⟩)
(.split ⟨221, of_decide_eq_true rfl⟩
(.reject ⟨1303, of_decide_eq_true rfl⟩)
(.split ⟨2, of_decide_eq_true rfl⟩
(.reject ⟨1337, of_decide_eq_true rfl⟩)
(.split ⟨288, of_decide_eq_true rfl⟩
(.reject ⟨708, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨1340, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1344, of_decide_eq_true rfl⟩)
(.split ⟨220, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨1392, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1432, of_decide_eq_true rfl⟩)
(.split ⟨284, of_decide_eq_true rfl⟩
(.reject ⟨1463, of_decide_eq_true rfl⟩)
(.split ⟨261, of_decide_eq_true rfl⟩
(.reject ⟨1465, of_decide_eq_true rfl⟩)
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨1511, of_decide_eq_true rfl⟩)
(.split ⟨264, of_decide_eq_true rfl⟩
(.reject ⟨1467, of_decide_eq_true rfl⟩)
(.split ⟨286, of_decide_eq_true rfl⟩
(.reject ⟨1761, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨305, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨188, of_decide_eq_true rfl⟩
(.reject ⟨400, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨969, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨991, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨436, of_decide_eq_true rfl⟩)
(.reject ⟨1333, of_decide_eq_true rfl⟩)))
(.reject ⟨1153, of_decide_eq_true rfl⟩))
(.reject ⟨1141, of_decide_eq_true rfl⟩))
(.reject ⟨1100, of_decide_eq_true rfl⟩)))
(.reject ⟨742, of_decide_eq_true rfl⟩))
(.reject ⟨671, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.reject ⟨241, of_decide_eq_true rfl⟩))
(.reject ⟨633, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩))))
(.reject ⟨375, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨83, of_decide_eq_true rfl⟩))
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.reject ⟨290, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨291, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨292, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨410, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨421, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨244, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨246, of_decide_eq_true rfl⟩)
(.accept ⟨500, of_decide_eq_true rfl⟩))))))
(.reject ⟨412, of_decide_eq_true rfl⟩))))))))))))))))))))))))
(.reject ⟨962, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨558, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))))
(.reject ⟨123, of_decide_eq_true rfl⟩)))))
(.reject ⟨116, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨37, of_decide_eq_true rfl⟩))))))))
(.reject ⟨397, of_decide_eq_true rfl⟩)))
(.reject ⟨403, of_decide_eq_true rfl⟩))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked470 : Certificate.checkMask projection candidates clauses 14749865096157160225881566599872156655485792594140947795746110873054747103073299448608112225 77371252457588135714357248 cert470 = true := by
  decide +kernel
/-- The coverage subtree at node 330; `checked330` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert330 : Certificate 307 501 1874 := .split ⟨265, of_decide_eq_true rfl⟩ cert331 cert470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked330 : Certificate.checkMask projection candidates clauses 14749865096097874676192060707815288311161344385320073563597302904266544820061247926232464993 77371252457588135714357248 cert330 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676192060707815288311161344385320073563597302904266544820061247926232464993 77371252457588135714357248 14749865096157160225881566599872156655485792594140947795746110873054747103073299448608112225 59285549689505892056868344324448208820874232148807968865573535469639658090004480 ⟨265, of_decide_eq_true rfl⟩ cert331 cert470 (by decide +kernel) checked331 checked470
/-- The coverage subtree at node 328; `checked328` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert328 : Certificate 307 501 1874 := .split ⟨231, of_decide_eq_true rfl⟩ cert329 cert330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked328 : Certificate.checkMask projection candidates clauses 14749865096097874676188609834641893029267627007388935050871077349780459626783666664120565345 77371252457588135714357248 cert328 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676188609834641893029267627007388935050871077349780459626783666664120565345 77371252457588135714357248 14749865096097874676192060707815288311161344385320073563597302904266544820061247926232464993 3450873173395281893717377931138512726225554563456445735169397826256896 ⟨231, of_decide_eq_true rfl⟩ cert329 cert330 (by decide +kernel) checked329 checked330
/-- The coverage subtree at node 326; `checked326` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert326 : Certificate 307 501 1874 := .split ⟨178, of_decide_eq_true rfl⟩ cert327 cert328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked326 : Certificate.checkMask projection candidates clauses 14749865096097874676188609834641893028884503122172462836281490592992882330878981883574664801 77371252457588135714357248 cert326 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097874676188609834641893028884503122172462836281490592992882330878981883574664801 77371252457588135714357248 14749865096097874676188609834641893029267627007388935050871077349780459626783666664120565345 383123885216472214589586756864948548362272916260257792 ⟨178, of_decide_eq_true rfl⟩ cert327 cert328 (by decide +kernel) checked327 checked328
/-- The coverage subtree at node 324; `checked324` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert324 : Certificate 307 501 1874 := .split ⟨252, of_decide_eq_true rfl⟩ cert325 cert326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked324 : Certificate.checkMask projection candidates clauses 14749865096097867439183032502379679055697940079178222006907448990457629864779981389004062305 77371252457588135714357248 cert324 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097867439183032502379679055697940079178222006907448990457629864779981389004062305 77371252457588135714357248 14749865096097874676188609834641893028884503122172462836281490592992882330878981883574664801 7237005577332262213973186563042994240829374041602612623718556588630284959744 ⟨252, of_decide_eq_true rfl⟩ cert325 cert326 (by decide +kernel) checked325 checked326
/-- The coverage subtree at node 322; `checked322` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert322 : Certificate 307 501 1874 := .split ⟨0, of_decide_eq_true rfl⟩ cert323 cert324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked322 : Certificate.checkMask projection candidates clauses 14749865096097867439183032502379679055697940079178222006907448990457629864779981389004062304 77371252457588135714357248 cert322 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097867439183032502379679055697940079178222006907448990457629864779981389004062304 77371252457588135714357248 14749865096097867439183032502379679055697940079178222006907448990457629864779981389004062305 77371252457588135714357249 ⟨0, of_decide_eq_true rfl⟩ cert323 cert324 (by decide +kernel) checked323 checked324
/-- The coverage subtree at node 320; `checked320` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert320 : Certificate 307 501 1874 := .split ⟨176, of_decide_eq_true rfl⟩ cert321 cert322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked320 : Certificate.checkMask projection candidates clauses 14749865096097867439183032502379679055602159107874103953260052301260735540803810193867587168 77371252457588135714357248 cert320 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097867439183032502379679055602159107874103953260052301260735540803810193867587168 77371252457588135714357248 14749865096097867439183032502379679055697940079178222006907448990457629864779981389004062304 95780971304118053647396689274265576433759330850832384 ⟨176, of_decide_eq_true rfl⟩ cert321 cert322 (by decide +kernel) checked321 checked322
/-- The coverage subtree at node 318; `checked318` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert318 : Certificate 307 501 1874 := .split ⟨239, of_decide_eq_true rfl⟩ cert319 cert320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked318 : Certificate.checkMask projection candidates clauses 14749865096097867438299608969990486890810510357502644695346310352822926061743007093221277280 77371252457588135714357248 cert318 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097867438299608969990486890810510357502644695346310352822926061743007093221277280 77371252457588135714357248 14749865096097867439183032502379679055602159107874103953260052301260735540803810193867587168 883423532389192164791648750371459257913741948515180731518391236360667136 ⟨239, of_decide_eq_true rfl⟩ cert319 cert320 (by decide +kernel) checked319 checked320
/-- The coverage subtree at node 316; `checked316` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert316 : Certificate 307 501 1874 := .split ⟨243, of_decide_eq_true rfl⟩ cert317 cert318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked316 : Certificate.checkMask projection candidates clauses 14749865096097867424164832451763412254144130351559296568726439177817974396770157482880319072 77371252457588135714357248 cert316 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865096097867424164832451763412254144130351559296568726439177817974396770157482880319072 77371252457588135714357248 14749865096097867438299608969990486890810510357502644695346310352822926061743007093221277280 14134776518227074636666380005943348126619871175082322917430437746055315456 ⟨243, of_decide_eq_true rfl⟩ cert317 cert318 (by decide +kernel) checked317 checked318
/-- The coverage subtree at node 314; `checked314` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert314 : Certificate 307 501 1874 := .split ⟨266, of_decide_eq_true rfl⟩ cert315 cert316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked314 : Certificate.checkMask projection candidates clauses 14749865095979296324785820667649675565495233933917548104428823240241569830746054438129024608 77371252457588135714357248 cert314 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095979296324785820667649675565495233933917548104428823240241569830746054438129024608 77371252457588135714357248 14749865096097867424164832451763412254144130351559296568726439177817974396770157482880319072 118571099379011784113736688648896417641748464297615937653775818481691180465651712 ⟨266, of_decide_eq_true rfl⟩ cert315 cert316 (by decide +kernel) checked315 checked316
/-- The coverage subtree at node 312; `checked312` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert312 : Certificate 307 501 1874 := .split ⟨66, of_decide_eq_true rfl⟩ cert313 cert314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked312 : Certificate.checkMask projection candidates clauses 14749865095979296324785820667649675565495233933917548104428823240241569756959078143290818144 77371252457588135714357248 cert312 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095979296324785820667649675565495233933917548104428823240241569756959078143290818144 77371252457588135714357248 14749865095979296324785820667649675565495233933917548104428823240241569830746054438129024608 77371326244564430552563712 ⟨66, of_decide_eq_true rfl⟩ cert313 cert314 (by decide +kernel) checked313 checked314
/-- The coverage subtree at node 310; `checked310` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert310 : Certificate 307 501 1874 := .split ⟨244, of_decide_eq_true rfl⟩ cert311 cert312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked310 : Certificate.checkMask projection candidates clauses 14749865095979296296516267631195526292162473922030851851189080890231666427013378922608901728 77371252457588135714357248 cert310 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095979296296516267631195526292162473922030851851189080890231666427013378922608901728 77371252457588135714357248 14749865095979296324785820667649675565495233933917548104428823240241569756959078143290818144 28269553036454149273332760011886696253239742350087274582403287356396273664 ⟨244, of_decide_eq_true rfl⟩ cert311 cert312 (by decide +kernel) checked311 checked312
/-- The coverage subtree at node 308; `checked308` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert308 : Certificate 307 501 1874 := .split ⟨5, of_decide_eq_true rfl⟩ cert309 cert310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked308 : Certificate.checkMask projection candidates clauses 14749865095979296296516267631195526292162473922030851851189080890231666427013378922608901696 77371252457588135714357248 cert308 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095979296296516267631195526292162473922030851851189080890231666427013378922608901696 77371252457588135714357248 14749865095979296296516267631195526292162473922030851851189080890231666427013378922608901728 77371252457588135714357280 ⟨5, of_decide_eq_true rfl⟩ cert309 cert310 (by decide +kernel) checked309 checked310
/-- The coverage subtree at node 306; `checked306` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert306 : Certificate 307 501 1874 := .split ⟨56, of_decide_eq_true rfl⟩ cert307 cert308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked306 : Certificate.checkMask projection candidates clauses 14749865095979296296516267631195526292162473922030851851189080890231666426941321328570973760 77371252457588135714357248 cert306 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095979296296516267631195526292162473922030851851189080890231666426941321328570973760 77371252457588135714357248 14749865095979296296516267631195526292162473922030851851189080890231666427013378922608901696 77371252529645729752285184 ⟨56, of_decide_eq_true rfl⟩ cert307 cert308 (by decide +kernel) checked307 checked308
/-- The coverage subtree at node 304; `checked304` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert304 : Certificate 307 501 1874 := .split ⟨6, of_decide_eq_true rfl⟩ cert305 cert306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked304 : Certificate.checkMask projection candidates clauses 14749865095979296296516267631195526292162473922030851851189080890231666426941321328570973696 77371252457588135714357248 cert304 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095979296296516267631195526292162473922030851851189080890231666426941321328570973696 77371252457588135714357248 14749865095979296296516267631195526292162473922030851851189080890231666426941321328570973760 77371252457588135714357312 ⟨6, of_decide_eq_true rfl⟩ cert305 cert306 (by decide +kernel) checked305 checked306
/-- The coverage subtree at node 302; `checked302` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert302 : Certificate 307 501 1874 := .split ⟨242, of_decide_eq_true rfl⟩ cert303 cert304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked302 : Certificate.checkMask projection candidates clauses 14749865095979296289448879372081988973829283919059177787879145302729190594454896523400494592 77371252457588135714357248 cert302 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095979296289448879372081988973829283919059177787879145302729190594454896523400494592 77371252457588135714357248 14749865095979296296516267631195526292162473922030851851189080890231666426941321328570973696 7067388259113537318333190002971674063309935587579847084944012940884836352 ⟨242, of_decide_eq_true rfl⟩ cert303 cert304 (by decide +kernel) checked303 checked304
/-- The coverage subtree at node 300; `checked300` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert300 : Certificate 307 501 1874 := .split ⟨132, of_decide_eq_true rfl⟩ cert301 cert302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked300 : Certificate.checkMask projection candidates clauses 14749865095979296289448879372081988973829283919059172343361274567713775180461177615109111296 77371252457588135714357248 cert300 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095979296289448879372081988973829283919059172343361274567713775180461177615109111296 77371252457588135714357248 14749865095979296289448879372081988973829283919059177787879145302729190594454896523400494592 5444517870735092786666451307044005740544 ⟨132, of_decide_eq_true rfl⟩ cert301 cert302 (by decide +kernel) checked301 checked302
/-- The coverage subtree at node 298; `checked298` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert298 : Certificate 307 501 1874 := .split ⟨241, of_decide_eq_true rfl⟩ cert299 cert300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked298 : Certificate.checkMask projection candidates clauses 14749865095979296285915185242525220314662688917573335311706306773962537264217965212523871744 77371252457588135714357248 cert298 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095979296285915185242525220314662688917573335311706306773962537264217965212523871744 77371252457588135714357248 14749865095979296289448879372081988973829283919059172343361274567713775180461177615109111296 3533694129556768659166595001485837031654967793828609168700800538299596800 ⟨241, of_decide_eq_true rfl⟩ cert299 cert300 (by decide +kernel) checked299 checked300
/-- The coverage subtree at node 296; `checked296` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert296 : Certificate 307 501 1874 := .split ⟨64, of_decide_eq_true rfl⟩ cert297 cert298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked296 : Certificate.checkMask projection candidates clauses 14749865095979296285915185242525220314662688917573335311706306773962537245771221138814320128 77371252457588135714357248 cert296 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095979296285915185242525220314662688917573335311706306773962537245771221138814320128 77371252457588135714357248 14749865095979296285915185242525220314662688917573335311706306773962537264217965212523871744 77371270904332209423908864 ⟨64, of_decide_eq_true rfl⟩ cert297 cert298 (by decide +kernel) checked297 checked298
/-- The coverage subtree at node 294; `checked294` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert294 : Certificate 307 501 1874 := .split ⟨63, of_decide_eq_true rfl⟩ cert295 cert296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked294 : Certificate.checkMask projection candidates clauses 14749865095979296285915185242525220314662688917573335311706306773962537236547849101959544320 77371252457588135714357248 cert294 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095979296285915185242525220314662688917573335311706306773962537236547849101959544320 77371252457588135714357248 14749865095979296285915185242525220314662688917573335311706306773962537245771221138814320128 77371261680960172569133056 ⟨63, of_decide_eq_true rfl⟩ cert295 cert296 (by decide +kernel) checked295 checked296
/-- The coverage subtree at node 292; `checked292` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert292 : Certificate 307 501 1874 := .split ⟨183, of_decide_eq_true rfl⟩ cert293 cert294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked292 : Certificate.checkMask projection candidates clauses 14749865095979296285915185242525220302402724590646224444839530556760063767597936124490726912 77371252457588135714357248 cert292 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095979296285915185242525220302402724590646224444839530556760063767597936124490726912 77371252457588135714357248 14749865095979296285915185242525220314662688917573335311706306773962537236547849101959544320 12259964326927110866866776217279844721407501113183174656 ⟨183, of_decide_eq_true rfl⟩ cert293 cert294 (by decide +kernel) checked293 checked294
/-- The coverage subtree at node 290; `checked290` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert290 : Certificate 307 501 1874 := .split ⟨234, of_decide_eq_true rfl⟩ cert291 cert292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked290 : Certificate.checkMask projection candidates clauses 14749865095979296285887578257138058047252985567197116343029726120871382221377286027595529728 77371252457588135714357248 cert290 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095979296285887578257138058047252985567197116343029726120871382221377286027595529728 77371252457588135714357248 14749865095979296285915185242525220302402724590646224444839530556760063767597936124490726912 27606985387162255149739023449108101809804435966052798678238232609554432 ⟨234, of_decide_eq_true rfl⟩ cert291 cert292 (by decide +kernel) checked291 checked292
/-- The coverage subtree at node 288; `checked288` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert288 : Certificate 307 501 1874 := .split ⟨260, of_decide_eq_true rfl⟩ cert289 cert290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked288 : Certificate.checkMask projection candidates clauses 14749865095977443612459781198011280911492846560671464023275075871846750900033159417521290752 77371252457588135714357248 cert288 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095977443612459781198011280911492846560671464023275075871846750900033159417521290752 77371252457588135714357248 14749865095979296285887578257138058047252985567197116343029726120871382221377286027595529728 1852673427797059126777135760139006525652319754650249102002573801714745788596224 ⟨260, of_decide_eq_true rfl⟩ cert289 cert290 (by decide +kernel) checked289 checked290
/-- The coverage subtree at node 286; `checked286` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert286 : Certificate 307 501 1874 := .split ⟨131, of_decide_eq_true rfl⟩ cert287 cert288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked286 : Certificate.checkMask projection candidates clauses 14749865095977443612459781198011280911492846560671461301016140504339043193036299963375599104 77371252457588135714357248 cert286 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095977443612459781198011280911492846560671461301016140504339043193036299963375599104 77371252457588135714357248 14749865095977443612459781198011280911492846560671464023275075871846750900033159417521290752 2722258935367585078959454447589860048896 ⟨131, of_decide_eq_true rfl⟩ cert287 cert288 (by decide +kernel) checked287 checked288
/-- The coverage subtree at node 284; `checked284` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert284 : Certificate 307 501 1874 := .split ⟨129, of_decide_eq_true rfl⟩ cert285 cert286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked284 : Certificate.checkMask projection candidates clauses 14749865095977443612459781198011280911492846560671460620451406662462116266287085099839176192 77371252457588135714357248 cert284 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095977443612459781198011280911492846560671460620451406662462116266287085099839176192 77371252457588135714357248 14749865095977443612459781198011280911492846560671461301016140504339043193036299963375599104 680564733841954298179206802999250780160 ⟨129, of_decide_eq_true rfl⟩ cert285 cert286 (by decide +kernel) checked285 checked286
/-- The coverage subtree at node 282; `checked282` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert282 : Certificate 307 501 1874 := .split ⟨152, of_decide_eq_true rfl⟩ cert283 cert284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked282 : Certificate.checkMask projection candidates clauses 14749865095977443612459781198011280911492846554962469849627567138228972388489104554308189696 77371252457588135714357248 cert282 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14749865095977443612459781198011280911492846554962469849627567138228972388489104554308189696 77371252457588135714357248 14749865095977443612459781198011280911492846560671460620451406662462116266287085099839176192 5708990770823839524310515130255568681245343744 ⟨152, of_decide_eq_true rfl⟩ cert283 cert284 (by decide +kernel) checked283 checked284
/-- The coverage subtree at node 280; `checked280` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert280 : Certificate 307 501 1874 := .split ⟨295, of_decide_eq_true rfl⟩ cert281 cert282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked280 : Certificate.checkMask projection candidates clauses 14686207721716990922263892270248487843959988167660409341795187749186647972871500282239958528 77371252457588135714357248 cert280 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14686207721716990922263892270248487843959988167660409341795187749186647972871500282239958528 77371252457588135714357248 14749865095977443612459781198011280911492846554962469849627567138228972388489104554308189696 63657374260452690195888927762793067532858387302060507832379389119695668075192407782588416 ⟨295, of_decide_eq_true rfl⟩ cert281 cert282 (by decide +kernel) checked281 checked282
/-- The coverage subtree at node 278; `checked278` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert278 : Certificate 307 501 1874 := .split ⟨59, of_decide_eq_true rfl⟩ cert279 cert280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked278 : Certificate.checkMask projection candidates clauses 14686207721716990922263892270248487843959988167660409341795187749186647972295039529936535040 77371252457588135714357248 cert278 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14686207721716990922263892270248487843959988167660409341795187749186647972295039529936535040 77371252457588135714357248 14686207721716990922263892270248487843959988167660409341795187749186647972871500282239958528 77371253034048888017780736 ⟨59, of_decide_eq_true rfl⟩ cert279 cert280 (by decide +kernel) checked279 checked280
/-- The coverage subtree at node 276; `checked276` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert276 : Certificate 307 501 1874 := .split ⟨225, of_decide_eq_true rfl⟩ cert277 cert278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked276 : Certificate.checkMask projection candidates clauses 14686207721716990922263838350355153542680398833630235302533840474897802891150077322716036608 77371252457588135714357248 cert276 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14686207721716990922263838350355153542680398833630235302533840474897802891150077322716036608 77371252457588135714357248 14686207721716990922263892270248487843959988167660409341795187749186647972295039529936535040 53919893334301279589334030174039261347274366216333602550342934855680 ⟨225, of_decide_eq_true rfl⟩ cert277 cert278 (by decide +kernel) checked277 checked278
/-- The coverage subtree at node 274; `checked274` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert274 : Certificate 307 501 1874 := .split ⟨240, of_decide_eq_true rfl⟩ cert275 cert276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked274 : Certificate.checkMask projection candidates clauses 14686207721716990920496991285576769213097101332887316786706356578022183933028471121423416832 77371252457588135714357248 cert274 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14686207721716990920496991285576769213097101332887316786706356578022183933028471121423416832 77371252457588135714357248 14686207721716990922263838350355153542680398833630235302533840474897802891150077322716036608 1766847064778384329583297500742918515827483896952990210579194337006977024 ⟨240, of_decide_eq_true rfl⟩ cert275 cert276 (by decide +kernel) checked275 checked276
/-- The coverage subtree at node 272; `checked272` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert272 : Certificate 307 501 1874 := .split ⟨207, of_decide_eq_true rfl⟩ cert273 cert274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked272 : Certificate.checkMask projection candidates clauses 14686207721716990920496991285371081143431950577617945638886687764899341949824273638504840704 77371252457588135714357248 cert272 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14686207721716990920496991285371081143431950577617945638886687764899341949824273638504840704 77371252457588135714357248 14686207721716990920496991285576769213097101332887316786706356578022183933028471121423416832 205688069665150755269371147819668813200213235661785618632933376 ⟨207, of_decide_eq_true rfl⟩ cert273 cert274 (by decide +kernel) checked273 checked274
/-- The coverage subtree at node 270; `checked270` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert270 : Certificate 307 501 1874 := .split ⟨182, of_decide_eq_true rfl⟩ cert271 cert272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked270 : Certificate.checkMask projection candidates clauses 14686207721716990920496991285371081137301968414154390205453299656298105215349317149770432000 77371252457588135714357248 cert270 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14686207721716990920496991285371081137301968414154390205453299656298105215349317149770432000 77371252457588135714357248 14686207721716990920496991285371081143431950577617945638886687764899341949824273638504840704 6129982163463555433433388108678607986932544624448765952 ⟨182, of_decide_eq_true rfl⟩ cert271 cert272 (by decide +kernel) checked271 checked272
/-- The coverage subtree at node 268; `checked268` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert268 : Certificate 307 501 1874 := .split ⟨171, of_decide_eq_true rfl⟩ cert269 cert270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked268 : Certificate.checkMask projection candidates clauses 14686207721716990920496991285371081137298975258801136516276818509760702267725061799922417152 77371252457588135714357248 cert268 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14686207721716990920496991285371081137298975258801136516276818509760702267725061799922417152 77371252457588135714357248 14686207721716990920496991285371081137301968414154390205453299656298105215349317149770432000 2993155353253689176481146614774200081843485562372096 ⟨171, of_decide_eq_true rfl⟩ cert269 cert270 (by decide +kernel) checked269 checked270
/-- The coverage subtree at node 266; `checked266` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert266 : Certificate 307 501 1874 := .split ⟨165, of_decide_eq_true rfl⟩ cert267 cert268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked266 : Certificate.checkMask projection candidates clauses 14686207721716990920496991285371081137298928490748741927383435991846055346668432810081041920 77371252457588135714357248 cert266 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14686207721716990920496991285371081137298928490748741927383435991846055346668432810081041920 77371252457588135714357248 14686207721716990920496991285371081137298975258801136516276818509760702267725061799922417152 46768052394588893382517992018173514217125555732480 ⟨165, of_decide_eq_true rfl⟩ cert267 cert268 (by decide +kernel) checked267 checked268
/-- The coverage subtree at node 264; `checked264` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert264 : Certificate 307 501 1874 := .split ⟨229, of_decide_eq_true rfl⟩ cert265 cert266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked264 : Certificate.checkMask projection candidates clauses 14686207721716990920496128567077732316825499146265957299201879603224534048349037494553067008 77371252457588135714357248 cert264 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14686207721716990920496128567077732316825499146265957299201879603224534048349037494553067008 77371252457588135714357248 14686207721716990920496991285371081137298928490748741927383435991846055346668432810081041920 862718293348820473429344482784628181556388698892550776983451242332160 ⟨229, of_decide_eq_true rfl⟩ cert265 cert266 (by decide +kernel) checked265 checked266
/-- The coverage subtree at node 262; `checked262` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert262 : Certificate 307 501 1874 := .split ⟨80, of_decide_eq_true rfl⟩ cert263 cert264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked262 : Certificate.checkMask projection candidates clauses 14686207721716990920496128567077732316825499146265957299201879603223325122529422865378360832 77371252457588135714357248 cert262 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14686207721716990920496128567077732316825499146265957299201879603223325122529422865378360832 77371252457588135714357248 14686207721716990920496128567077732316825499146265957299201879603224534048349037494553067008 78580178277202764889063424 ⟨80, of_decide_eq_true rfl⟩ cert263 cert264 (by decide +kernel) checked263 checked264
/-- The coverage subtree at node 260; `checked260` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert260 : Certificate 307 501 1874 := .split ⟨54, of_decide_eq_true rfl⟩ cert261 cert262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked260 : Certificate.checkMask projection candidates clauses 14686207721716990920496128567077732316825499146265957299201879603223325122511408466868878848 77371252457588135714357248 cert260 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14686207721716990920496128567077732316825499146265957299201879603223325122511408466868878848 77371252457588135714357248 14686207721716990920496128567077732316825499146265957299201879603223325122529422865378360832 77371252475602534223839232 ⟨54, of_decide_eq_true rfl⟩ cert261 cert262 (by decide +kernel) checked261 checked262
/-- The coverage subtree at node 258; `checked258` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert258 : Certificate 307 501 1874 := .split ⟨126, of_decide_eq_true rfl⟩ cert259 cert260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked258 : Certificate.checkMask projection candidates clauses 14686207721716990920496128567077732316825499146265957214131287872988709256667756608926825984 77371252457588135714357248 cert258 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14686207721716990920496128567077732316825499146265957214131287872988709256667756608926825984 77371252457588135714357248 14686207721716990920496128567077732316825499146265957299201879603223325122511408466868878848 85070591730311987118301239993656410112 ⟨126, of_decide_eq_true rfl⟩ cert259 cert260 (by decide +kernel) checked259 checked260
/-- The coverage subtree at node 256; `checked256` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert256 : Certificate 307 501 1874 := .split ⟨140, of_decide_eq_true rfl⟩ cert257 cert258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked256 : Certificate.checkMask projection candidates clauses 14686207721716990920496128567077732316825499146264563417556379709042363274275716086332702208 77371252457588135714357248 cert256 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14686207721716990920496128567077732316825499146264563417556379709042363274275716086332702208 77371252457588135714357248 14686207721716990920496128567077732316825499146265957214131287872988709256667756608926825984 1393796574908164023717234849628658308481024 ⟨140, of_decide_eq_true rfl⟩ cert257 cert258 (by decide +kernel) checked257 checked258
/-- The coverage subtree at node 254; `checked254` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert254 : Certificate 307 501 1874 := .split ⟨214, of_decide_eq_true rfl⟩ cert255 cert256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked254 : Certificate.checkMask projection candidates clauses 14686207721716990920496128540749659399686202471785056496638771629318589424138438272754957824 77371252457588135714357248 cert254 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14686207721716990920496128540749659399686202471785056496638771629318589424138438272754957824 77371252457588135714357248 14686207721716990920496128567077732316825499146264563417556379709042363274275716086332702208 26328072917139296674479506920917608079801145102594865949292101632 ⟨214, of_decide_eq_true rfl⟩ cert255 cert256 (by decide +kernel) checked255 checked256
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 307 501 1874 := .split ⟨301, of_decide_eq_true rfl⟩ cert253 cert254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 10612135769048018747959237163930903077583265684453183995366490730609826824611764860388163072 77371252457588135714357248 cert252 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10612135769048018747959237163930903077583265684453183995366490730609826824611764860388163072 77371252457588135714357248 14686207721716990920496128540749659399686202471785056496638771629318589424138438272754957824 4074071952668972172536891376818756322102936787331872501272280898786133851984261548081152000 ⟨301, of_decide_eq_true rfl⟩ cert253 cert254 (by decide +kernel) checked253 checked254
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 307 501 1874 := .split ⟨294, of_decide_eq_true rfl⟩ cert251 cert252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664616802962724354047488 77371252457588135714357248 cert250 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664616802962724354047488 77371252457588135714357248 10612135769048018747959237163930903077583265684453183995366490730609826824611764860388163072 31828687130226345097944463881396533766429193651030253916189694598533460266390271748472832 ⟨294, of_decide_eq_true rfl⟩ cert251 cert252 (by decide +kernel) checked251 checked252
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 307 501 1874 := .split ⟨65, of_decide_eq_true rfl⟩ cert249 cert250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934944256 77371252457588135714357248 cert248 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934944256 77371252457588135714357248 10580307081917792402861292700049506543816836490802153741450301036088664616802962724354047488 77371289351076283133460480 ⟨65, of_decide_eq_true rfl⟩ cert249 cert250 (by decide +kernel) checked249 checked250
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 307 501 1874 := .split ⟨13, of_decide_eq_true rfl⟩ cert247 cert248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934936064 77371252457588135714357248 cert246 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934936064 77371252457588135714357248 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934944256 77371252457588135714365440 ⟨13, of_decide_eq_true rfl⟩ cert247 cert248 (by decide +kernel) checked247 checked248
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 307 501 1874 := .split ⟨12, of_decide_eq_true rfl⟩ cert245 cert246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934931968 77371252457588135714357248 cert244 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934931968 77371252457588135714357248 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934936064 77371252457588135714361344 ⟨12, of_decide_eq_true rfl⟩ cert245 cert246 (by decide +kernel) checked245 checked246
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 307 501 1874 := .split ⟨11, of_decide_eq_true rfl⟩ cert243 cert244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934929920 77371252457588135714357248 cert242 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934929920 77371252457588135714357248 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934931968 77371252457588135714359296 ⟨11, of_decide_eq_true rfl⟩ cert243 cert244 (by decide +kernel) checked243 checked244
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 307 501 1874 := .split ⟨9, of_decide_eq_true rfl⟩ cert241 cert242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934929408 77371252457588135714357248 cert240 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934929408 77371252457588135714357248 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934929920 77371252457588135714357760 ⟨9, of_decide_eq_true rfl⟩ cert241 cert242 (by decide +kernel) checked241 checked242
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 307 501 1874 := .split ⟨10, of_decide_eq_true rfl⟩ cert239 cert240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934928384 77371252457588135714357248 cert238 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934928384 77371252457588135714357248 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934929408 77371252457588135714358272 ⟨10, of_decide_eq_true rfl⟩ cert239 cert240 (by decide +kernel) checked239 checked240
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 307 501 1874 := .split ⟨291, of_decide_eq_true rfl⟩ cert237 cert238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 10576328496026514109724049642064331977096032841595774959710777324273519303933374309930663936 77371252457588135714357248 cert236 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496026514109724049642064331977096032841595774959710777324273519303933374309930663936 77371252457588135714357248 10580307081917792402861292700049506543816836490802153741450301036088664579909474576934928384 3978585891278293137243057985174566720803649206378781739523711892516528433688402718621696 ⟨291, of_decide_eq_true rfl⟩ cert237 cert238 (by decide +kernel) checked237 checked238
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 307 501 1874 := .split ⟨205, of_decide_eq_true rfl⟩ cert235 cert236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 10576328496026514109724049642012909959679745152778432172755860120992808808132324939201019904 77371252457588135714357248 cert234 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496026514109724049642012909959679745152778432172755860120992808808132324939201019904 77371252457588135714357248 10576328496026514109724049642064331977096032841595774959710777324273519303933374309930663936 51422017416287688817342786954917203358081748258637506444001280 ⟨205, of_decide_eq_true rfl⟩ cert235 cert236 (by decide +kernel) checked235 checked236
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 307 501 1874 := .split ⟨92, of_decide_eq_true rfl⟩ cert233 cert234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 10576328496026514109724049642012909959679745152778432172755860116041048650990803839604523008 77371252457588135714357248 cert232 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496026514109724049642012909959679745152778432172755860116041048650990803839604523008 77371252457588135714357248 10576328496026514109724049642012909959679745152778432172755860120992808808132324939201019904 5029131409599109235310854144 ⟨92, of_decide_eq_true rfl⟩ cert233 cert234 (by decide +kernel) checked233 checked234
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 307 501 1874 := .split ⟨55, of_decide_eq_true rfl⟩ cert231 cert232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 10576328496026514109724049642012909959679745152778432172755860116041048650954775042585559040 77371252457588135714357248 cert230 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496026514109724049642012909959679745152778432172755860116041048650954775042585559040 77371252457588135714357248 10576328496026514109724049642012909959679745152778432172755860116041048650990803839604523008 77371252493616932733321216 ⟨55, of_decide_eq_true rfl⟩ cert231 cert232 (by decide +kernel) checked231 checked232
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 307 501 1874 := .split ⟨68, of_decide_eq_true rfl⟩ cert229 cert230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 10576328496026514109724049642012909959679745152778432172755860116041048355806869863232733184 77371252457588135714357248 cert228 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10576328496026514109724049642012909959679745152778432172755860116041048355806869863232733184 77371252457588135714357248 10576328496026514109724049642012909959679745152778432172755860116041048650954775042585559040 77371547605493315067183104 ⟨68, of_decide_eq_true rfl⟩ cert229 cert230 (by decide +kernel) checked229 checked230
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 307 501 1874 := .split ⟨296, of_decide_eq_true rfl⟩ cert227 cert228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 10449013747505608729332271786487323824614028378174311157091101337956399524571661319096270848 77371252457588135714357248 cert226 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505608729332271786487323824614028378174311157091101337956399524571661319096270848 77371252457588135714357248 10576328496026514109724049642012909959679745152778432172755860116041048355806869863232733184 127314748520905380391777855525586135065716774604121015664758778162020083692796679850819584 ⟨296, of_decide_eq_true rfl⟩ cert227 cert228 (by decide +kernel) checked227 checked228
/-- The coverage subtree at node 471; `checked471` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert471 : Certificate 307 501 1874 := (.reject ⟨135, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked471 : Certificate.checkMask projection candidates clauses 10449013747505608729332271786487323824614028378174311157091101337956399524571661387815747584 77371252457588066994880512 cert471 = true := by
  decide +kernel
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 307 501 1874 := .split ⟨36, of_decide_eq_true rfl⟩ cert226 cert471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 10449013747505608729332271786487323824614028378174311157091101337956399524571661319096270848 77371252457588066994880512 cert225 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505608729332271786487323824614028378174311157091101337956399524571661319096270848 77371252457588066994880512 10449013747505608729332271786487323824614028378174311157091101337956399524571661387815747584 77371252457588135714357248 ⟨36, of_decide_eq_true rfl⟩ cert226 cert471 (by decide +kernel) checked226 checked471
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 307 501 1874 := .split ⟨61, of_decide_eq_true rfl⟩ cert224 cert225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 10449013747505608729332271786487323824614028378174311157091101337956399522265818309882576896 77371252457588066994880512 cert223 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505608729332271786487323824614028378174311157091101337956399522265818309882576896 77371252457588066994880512 10449013747505608729332271786487323824614028378174311157091101337956399524571661319096270848 77371254763431076208574464 ⟨61, of_decide_eq_true rfl⟩ cert224 cert225 (by decide +kernel) checked224 checked225
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 307 501 1874 := .split ⟨57, of_decide_eq_true rfl⟩ cert222 cert223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 10449013747505608729332271786487323824614028378174311157091101337956399522121703121806721024 77371252457588066994880512 cert221 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505608729332271786487323824614028378174311157091101337956399522121703121806721024 77371252457588066994880512 10449013747505608729332271786487323824614028378174311157091101337956399522265818309882576896 77371252601703255070736384 ⟨57, of_decide_eq_true rfl⟩ cert222 cert223 (by decide +kernel) checked222 checked223
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 307 501 1874 := .split ⟨204, of_decide_eq_true rfl⟩ cert220 cert221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 10449013747505608729332271786461612815905884533765639763613642736316044274221178436441899008 77371252457588066994880512 cert219 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505608729332271786461612815905884533765639763613642736316044274221178436441899008 77371252457588066994880512 10449013747505608729332271786487323824614028378174311157091101337956399522121703121806721024 25711008708143844408671393477458601717726500358112752359702528 ⟨204, of_decide_eq_true rfl⟩ cert220 cert221 (by decide +kernel) checked220 checked221
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 307 501 1874 := .split ⟨81, of_decide_eq_true rfl⟩ cert218 cert219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 10449013747505608729332271786461612815905884533765639763613642736313626422581949178092486656 77371252457588066994880512 cert217 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505608729332271786461612815905884533765639763613642736313626422581949178092486656 77371252457588066994880512 10449013747505608729332271786461612815905884533765639763613642736316044274221178436441899008 79789104096817325344292864 ⟨81, of_decide_eq_true rfl⟩ cert218 cert219 (by decide +kernel) checked218 checked219
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 307 501 1874 := .split ⟨255, of_decide_eq_true rfl⟩ cert216 cert217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 10449013747505550833287653128363901030413380189811713128621309916031606693789945221527666688 77371252457588066994880512 cert215 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505550833287653128363901030413380189811713128621309916031606693789945221527666688 77371252457588066994880512 10449013747505608729332271786461612815905884533765639763613642736313626422581949178092486656 57896044618658097711785492504343953926634992332820359390981249592023559700480 ⟨255, of_decide_eq_true rfl⟩ cert216 cert217 (by decide +kernel) checked216 checked217
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 307 501 1874 := .split ⟨34, of_decide_eq_true rfl⟩ cert214 cert215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 10449013747505550833287653128363901030413380189811713128621309916031606693789945204347797504 77371252457588066994880512 cert213 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505550833287653128363901030413380189811713128621309916031606693789945204347797504 77371252457588066994880512 10449013747505550833287653128363901030413380189811713128621309916031606693789945221527666688 77371252457588084174749696 ⟨34, of_decide_eq_true rfl⟩ cert214 cert215 (by decide +kernel) checked214 checked215
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 307 501 1874 := .split ⟨45, of_decide_eq_true rfl⟩ cert212 cert213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 10449013747505550833287653128363901030413380189811713128621309916031606693789910019975708672 77371252457588066994880512 cert211 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505550833287653128363901030413380189811713128621309916031606693789910019975708672 77371252457588066994880512 10449013747505550833287653128363901030413380189811713128621309916031606693789945204347797504 77371252457623251366969344 ⟨45, of_decide_eq_true rfl⟩ cert212 cert213 (by decide +kernel) checked212 checked213
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 307 501 1874 := .split ⟨232, of_decide_eq_true rfl⟩ cert210 cert211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110466625945433949436103168858807059436307234747495751909376 77371252457588066994880512 cert209 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505550833280751382017110466625945433949436103168858807059436307234747495751909376 77371252457588066994880512 10449013747505550833287653128363901030413380189811713128621309916031606693789910019975708672 6901746346790563787434755862277025452451109049541639012750591218679808 ⟨232, of_decide_eq_true rfl⟩ cert210 cert211 (by decide +kernel) checked210 checked211
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 307 501 1874 := .split ⟨88, of_decide_eq_true rfl⟩ cert208 cert209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110466625945433949436103168858806749951297413402427027128320 77371252457588066994880512 cert207 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505550833280751382017110466625945433949436103168858806749951297413402427027128320 77371252457588066994880512 10449013747505550833280751382017110466625945433949436103168858807059436307234747495751909376 386856262278933135719661568 ⟨88, of_decide_eq_true rfl⟩ cert208 cert209 (by decide +kernel) checked208 checked209
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 307 501 1874 := .split ⟨87, of_decide_eq_true rfl⟩ cert206 cert207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110466625945433949436103168858806595208792502729892664737792 77371252457588066994880512 cert205 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505550833280751382017110466625945433949436103168858806595208792502729892664737792 77371252457588066994880512 10449013747505550833280751382017110466625945433949436103168858806749951297413402427027128320 232113757368260601357271040 ⟨87, of_decide_eq_true rfl⟩ cert206 cert207 (by decide +kernel) checked206 checked207
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 307 501 1874 := .split ⟨181, of_decide_eq_true rfl⟩ cert204 cert205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110463560954352217658386452164752294590425265251648297533440 77371252457588066994880512 cert203 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505550833280751382017110463560954352217658386452164752294590425265251648297533440 77371252457588066994880512 10449013747505550833280751382017110466625945433949436103168858806595208792502729892664737792 3064991081731777716716694054377989619695066311362084864 ⟨181, of_decide_eq_true rfl⟩ cert204 cert205 (by decide +kernel) checked204 checked205
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 307 501 1874 := .split ⟨155, of_decide_eq_true rfl⟩ cert202 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110463560954306545732219861448558429439402881407284049641472 77371252457588066994880512 cert201 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505550833280751382017110463560954306545732219861448558429439402881407284049641472 77371252457588066994880512 10449013747505550833280751382017110463560954352217658386452164752294590425265251648297533440 45671926166590716193942522274841432431242772480 ⟨155, of_decide_eq_true rfl⟩ cert202 cert203 (by decide +kernel) checked202 checked203
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 307 501 1874 := .split ⟨98, of_decide_eq_true rfl⟩ cert200 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110463560954306545732219861448241516789345824056909873840128 77371252457588066994880512 cert199 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505550833280751382017110463560954306545732219861448241516789345824056909873840128 77371252457588066994880512 10449013747505550833280751382017110463560954306545732219861448558429439402881407284049641472 316990021309514938441170681856 ⟨98, of_decide_eq_true rfl⟩ cert200 cert201 (by decide +kernel) checked200 checked201
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 307 501 1874 := .split ⟨102, of_decide_eq_true rfl⟩ cert198 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110463560954306545732219861443170914388432906450923061018624 77371252457588066994880512 cert197 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505550833280751382017110463560954306545732219861443170914388432906450923061018624 77371252457588066994880512 10449013747505550833280751382017110463560954306545732219861448241516789345824056909873840128 5070679772165375194053807702016 ⟨102, of_decide_eq_true rfl⟩ cert198 cert199 (by decide +kernel) checked198 checked199
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 307 501 1874 := .split ⟨103, of_decide_eq_true rfl⟩ cert196 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110463560954306545732219861433029709586607071238949435375616 77371252457588066994880512 cert195 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505550833280751382017110463560954306545732219861433029709586607071238949435375616 77371252457588066994880512 10449013747505550833280751382017110463560954306545732219861443170914388432906450923061018624 10141282173078292800040620523520 ⟨103, of_decide_eq_true rfl⟩ cert196 cert197 (by decide +kernel) checked196 checked197
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 307 501 1874 := .split ⟨21, of_decide_eq_true rfl⟩ cert194 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 10449013747505550833280751382017110463560954306545732219861433029709586607071238949433278464 77371252457588066994880512 cert193 = true := by
  exact Certificate.checkMask_split projection candidates clauses 10449013747505550833280751382017110463560954306545732219861433029709586607071238949433278464 77371252457588066994880512 10449013747505550833280751382017110463560954306545732219861433029709586607071238949435375616 77371252457588066996977664 ⟨21, of_decide_eq_true rfl⟩ cert194 cert195 (by decide +kernel) checked194 checked195
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 307 501 1874 := .split ⟨300, of_decide_eq_true rfl⟩ cert192 cert193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580355205307307902243249881088 77371252457588066994880512 cert191 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580355205307307902243249881088 77371252457588066994880512 10449013747505550833280751382017110463560954306545732219861433029709586607071238949433278464 2037035976334486086268445688409378161051468393665936250636140449431752552220924773178277888 ⟨300, of_decide_eq_true rfl⟩ cert192 cert193 (by decide +kernel) checked192 checked193
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 307 501 1874 := .split ⟨79, of_decide_eq_true rfl⟩ cert190 cert191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094928662528000 77371252457588066994880512 cert189 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094928662528000 77371252457588066994880512 8411977771171064747012305693607732302509485912879795969225292580355205307307902243249881088 77975715367395381582233600 ⟨79, of_decide_eq_true rfl⟩ cert190 cert191 (by decide +kernel) checked190 checked191
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 307 501 1874 := .split ⟨23, of_decide_eq_true rfl⟩ cert188 cert189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094928654139392 77371252457588066994880512 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094928654139392 77371252457588066994880512 8411977771171064747012305693607732302509485912879795969225292580354600844398094928662528000 77371252457588067003269120 ⟨23, of_decide_eq_true rfl⟩ cert188 cert189 (by decide +kernel) checked188 checked189
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 307 501 1874 := .split ⟨29, of_decide_eq_true rfl⟩ cert186 cert187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094928117268480 77371252457588066994880512 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094928117268480 77371252457588066994880512 8411977771171064747012305693607732302509485912879795969225292580354600844398094928654139392 77371252457588067531751424 ⟨29, of_decide_eq_true rfl⟩ cert186 cert187 (by decide +kernel) checked186 checked187
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 307 501 1874 := .split ⟨32, of_decide_eq_true rfl⟩ cert184 cert185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094923822301184 77371252457588066994880512 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094923822301184 77371252457588066994880512 8411977771171064747012305693607732302509485912879795969225292580354600844398094928117268480 77371252457588071289847808 ⟨32, of_decide_eq_true rfl⟩ cert184 cert185 (by decide +kernel) checked184 checked185
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 307 501 1874 := .split ⟨30, of_decide_eq_true rfl⟩ cert182 cert183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094922748559360 77371252457588066994880512 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771171064747012305693607732302509485912879795969225292580354600844398094922748559360 77371252457588066994880512 8411977771171064747012305693607732302509485912879795969225292580354600844398094923822301184 77371252457588068068622336 ⟨30, of_decide_eq_true rfl⟩ cert182 cert183 (by decide +kernel) checked182 checked183
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 307 501 1874 := .split ⟨106, of_decide_eq_true rfl⟩ cert180 cert181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693607732302509485912879795969225211450716186237716399133743415296 77371252457588066994880512 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771171064747012305693607732302509485912879795969225211450716186237716399133743415296 77371252457588066994880512 8411977771171064747012305693607732302509485912879795969225292580354600844398094922748559360 81129715785859139283856000024576 ⟨106, of_decide_eq_true rfl⟩ cert180 cert181 (by decide +kernel) checked180 checked181
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 307 501 1874 := .split ⟨206, of_decide_eq_true rfl⟩ cert178 cert179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693504888267676910535245110395315377044154765246114300392284127232 77371252457588066994880512 cert177 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771171064747012305693504888267676910535245110395315377044154765246114300392284127232 77371252457588066994880512 8411977771171064747012305693607732302509485912879795969225211450716186237716399133743415296 102844034832575377634685573909834406638792244059686808454168576 ⟨206, of_decide_eq_true rfl⟩ cert178 cert179 (by decide +kernel) checked178 checked179
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 307 501 1874 := .split ⟨151, of_decide_eq_true rfl⟩ cert176 cert177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693504888267676910532390615009903457282038193307215310119518633984 77371252457588066994880512 cert175 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771171064747012305693504888267676910532390615009903457282038193307215310119518633984 77371252457588066994880512 8411977771171064747012305693504888267676910535245110395315377044154765246114300392284127232 2854495385411919762193943191356578339760373760 ⟨151, of_decide_eq_true rfl⟩ cert176 cert177 (by decide +kernel) checked176 checked177
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 307 501 1874 := .split ⟨52, of_decide_eq_true rfl⟩ cert174 cert175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693504888267676910532390615009903457282038193307210806519891263488 77371252457588066994880512 cert173 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771171064747012305693504888267676910532390615009903457282038193307210806519891263488 77371252457588066994880512 8411977771171064747012305693504888267676910532390615009903457282038193307215310119518633984 77371252462091666622251008 ⟨52, of_decide_eq_true rfl⟩ cert174 cert175 (by decide +kernel) checked174 checked175
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 307 501 1874 := .split ⟨42, of_decide_eq_true rfl⟩ cert172 cert173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693504888267676910532390615009903457282038193307210802121844752384 77371252457588066994880512 cert171 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771171064747012305693504888267676910532390615009903457282038193307210802121844752384 77371252457588066994880512 8411977771171064747012305693504888267676910532390615009903457282038193307210806519891263488 77371252457592465041391616 ⟨42, of_decide_eq_true rfl⟩ cert172 cert173 (by decide +kernel) checked172 checked173
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 307 501 1874 := .split ⟨108, of_decide_eq_true rfl⟩ cert170 cert171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 8411977771171064747012305693504888267676910532390615009903132763484534880484018965824176128 77371252457588066994880512 cert169 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8411977771171064747012305693504888267676910532390615009903132763484534880484018965824176128 77371252457588066994880512 8411977771171064747012305693504888267676910532390615009903457282038193307210802121844752384 324518631029679184371223015456768 ⟨108, of_decide_eq_true rfl⟩ cert170 cert171 (by decide +kernel) checked170 checked171
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 307 501 1874 := .split ⟨297, of_decide_eq_true rfl⟩ cert168 cert169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 8157348274129253986228749982453715997545476983182372978573615207315237218013601877551251456 77371252457588066994880512 cert167 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253986228749982453715997545476983182372978573615207315237218013601877551251456 77371252457588066994880512 8411977771171064747012305693504888267676910532390615009903132763484534880484018965824176128 254629497041810760783555711051172270131433549208242031329517556246668914928005155267805184 ⟨297, of_decide_eq_true rfl⟩ cert168 cert169 (by decide +kernel) checked168 checked169
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 307 501 1874 := .split ⟨237, of_decide_eq_true rfl⟩ cert166 cert167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 8157348274129253986007894099356417956347564795589508164095179720205784848248401102389673984 77371252457588066994880512 cert165 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253986007894099356417956347564795589508164095179720205784848248401102389673984 77371252457588066994880512 8157348274129253986228749982453715997545476983182372978573615207315237218013601877551251456 220855883097298041197912187592864814478435487186823622222788842156457984 ⟨237, of_decide_eq_true rfl⟩ cert166 cert167 (by decide +kernel) checked166 checked167
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 307 501 1874 := .split ⟨189, of_decide_eq_true rfl⟩ cert164 cert165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 8157348274129253986007894099356417171709847872254412684621501819247482835453970544385359872 77371252457588066994880512 cert163 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253986007894099356417171709847872254412684621501819247482835453970544385359872 77371252457588066994880512 8157348274129253986007894099356417956347564795589508164095179720205784848248401102389673984 784637716923335095479473677901035673265252018624999194624 ⟨189, of_decide_eq_true rfl⟩ cert164 cert165 (by decide +kernel) checked164 checked165
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 307 501 1874 := .split ⟨172, of_decide_eq_true rfl⟩ cert162 cert163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 8157348274129253986007894099356417171703861561547905306268539526172676940205459844689330176 77371252457588066994880512 cert161 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253986007894099356417171703861561547905306268539526172676940205459844689330176 77371252457588066994880512 8157348274129253986007894099356417171709847872254412684621501819247482835453970544385359872 5986310706507378352962293152177147706098766690910208 ⟨172, of_decide_eq_true rfl⟩ cert162 cert163 (by decide +kernel) checked162 checked163
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 307 501 1874 := .split ⟨139, of_decide_eq_true rfl⟩ cert160 cert161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 8157348274129253986007894099356417171703861561547208407981085444199503949009439583392268288 77371252457588066994880512 cert159 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253986007894099356417171703861561547208407981085444199503949009439583392268288 77371252457588066994880512 8157348274129253986007894099356417171703861561547905306268539526172676940205459844689330176 696898287454082050544243653608328291942400 ⟨139, of_decide_eq_true rfl⟩ cert160 cert161 (by decide +kernel) checked160 checked161
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 307 501 1874 := .split ⟨71, of_decide_eq_true rfl⟩ cert158 cert159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 8157348274129253986007894099356417171703861561547208407981085444199501587826198148569661440 77371252457588066994880512 cert157 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253986007894099356417171703861561547208407981085444199501587826198148569661440 77371252457588066994880512 8157348274129253986007894099356417171703861561547208407981085444199503949009439583392268288 77373613640829501817487360 ⟨71, of_decide_eq_true rfl⟩ cert158 cert159 (by decide +kernel) checked158 checked159
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 307 501 1874 := .split ⟨217, of_decide_eq_true rfl⟩ cert156 cert157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 8157348274129253986007893888731833834589488165711153040640220806409310786727975639947706368 77371252457588066994880512 cert155 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253986007893888731833834589488165711153040640220806409310786727975639947706368 77371252457588066994880512 8157348274129253986007894099356417171703861561547208407981085444199501587826198148569661440 210624583337114373395836055367340864637867562053555810575616835584 ⟨217, of_decide_eq_true rfl⟩ cert156 cert157 (by decide +kernel) checked156 checked157
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 307 501 1874 := .split ⟨43, of_decide_eq_true rfl⟩ cert154 cert155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 8157348274129253986007893888731833834589488165711153040640220806409310786727966843854684160 77371252457588066994880512 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253986007893888731833834589488165711153040640220806409310786727966843854684160 77371252457588066994880512 8157348274129253986007893888731833834589488165711153040640220806409310786727975639947706368 77371252457596863087902720 ⟨43, of_decide_eq_true rfl⟩ cert154 cert155 (by decide +kernel) checked154 checked155
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 307 501 1874 := .split ⟨238, of_decide_eq_true rfl⟩ cert152 cert153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 8157348274129253985566182122537237752193663790525423411683349832190406047197565293531529216 77371252457588066994880512 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253985566182122537237752193663790525423411683349832190406047197565293531529216 77371252457588066994880512 8157348274129253986007893888731833834589488165711153040640220806409310786727966843854684160 441711766194596082395824375185729628956870974296275991987989617318035456 ⟨238, of_decide_eq_true rfl⟩ cert152 cert153 (by decide +kernel) checked152 checked153
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 307 501 1874 := .split ⟨91, of_decide_eq_true rfl⟩ cert150 cert151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 8157348274129253985566182122537237752193663790525423411683349829714525968626804743733280768 77371252457588066994880512 cert149 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253985566182122537237752193663790525423411683349829714525968626804743733280768 77371252457588066994880512 8157348274129253985566182122537237752193663790525423411683349832190406047197565293531529216 2553251331028348616793128960 ⟨91, of_decide_eq_true rfl⟩ cert150 cert151 (by decide +kernel) checked150 checked151
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 307 501 1874 := .split ⟨201, of_decide_eq_true rfl⟩ cert148 cert149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 8157348274129253985566182122534023876105145809974339487498667504509481562639239158062678016 77371252457588066994880512 cert147 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253985566182122534023876105145809974339487498667504509481562639239158062678016 77371252457588066994880512 8157348274129253985566182122537237752193663790525423411683349829714525968626804743733280768 3213876088517980551083924184682325282415658445153652665483264 ⟨201, of_decide_eq_true rfl⟩ cert148 cert149 (by decide +kernel) checked148 checked149
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 307 501 1874 := .split ⟨15, of_decide_eq_true rfl⟩ cert146 cert147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 8157348274129253985566182122534023876105145809974339487498667504509481562639239158062645248 77371252457588066994880512 cert145 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253985566182122534023876105145809974339487498667504509481562639239158062645248 77371252457588066994880512 8157348274129253985566182122534023876105145809974339487498667504509481562639239158062678016 77371252457588066994913280 ⟨15, of_decide_eq_true rfl⟩ cert146 cert147 (by decide +kernel) checked146 checked147
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 307 501 1874 := .split ⟨50, of_decide_eq_true rfl⟩ cert144 cert145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 8157348274129253985566182122534023876105145809974339487498667504509481562638113258155802624 77371252457588066994880512 cert143 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253985566182122534023876105145809974339487498667504509481562638113258155802624 77371252457588066994880512 8157348274129253985566182122534023876105145809974339487498667504509481562639239158062645248 77371252458713966901723136 ⟨50, of_decide_eq_true rfl⟩ cert144 cert145 (by decide +kernel) checked144 checked145
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 307 501 1874 := .split ⟨246, of_decide_eq_true rfl⟩ cert142 cert143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 8157348274129253872487969976717426782774105762427554474539698104469868242855316375428136960 77371252457588066994880512 cert141 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253872487969976717426782774105762427554474539698104469868242855316375428136960 77371252457588066994880512 8157348274129253985566182122534023876105145809974339487498667504509481562638113258155802624 113078212145816597093331040047546785012958969400116984572240384949722546176 ⟨246, of_decide_eq_true rfl⟩ cert142 cert143 (by decide +kernel) checked142 checked143
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 307 501 1874 := .split ⟨211, of_decide_eq_true rfl⟩ cert140 cert141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 8157348274129253872487969973426417668131693678117616109424997094504396511588156648730918912 77371252457588066994880512 cert139 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253872487969973426417668131693678117616109424997094504396511588156648730918912 77371252457588066994880512 8157348274129253872487969976717426782774105762427554474539698104469868242855316375428136960 3291009114642412084309938365114701010042842983724747793692098560 ⟨211, of_decide_eq_true rfl⟩ cert140 cert141 (by decide +kernel) checked140 checked141
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 307 501 1874 := .split ⟨164, of_decide_eq_true rfl⟩ cert138 cert139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 8157348274129253872487969973426417668131670294091418814978305835547073051059842153810231296 77371252457588066994880512 cert137 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253872487969973426417668131670294091418814978305835547073051059842153810231296 77371252457588066994880512 8157348274129253872487969973426417668131693678117616109424997094504396511588156648730918912 23384026197294446691259034694712985902561915568128 ⟨164, of_decide_eq_true rfl⟩ cert138 cert139 (by decide +kernel) checked138 checked139
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 307 501 1874 := .split ⟨148, of_decide_eq_true rfl⟩ cert136 cert137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 8157348274129253872487969973426417668131670293734606891801815865282501558697468369714544640 77371252457588066994880512 cert135 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253872487969973426417668131670293734606891801815865282501558697468369714544640 77371252457588066994880512 8157348274129253872487969973426417668131670294091418814978305835547073051059842153810231296 356811923176489970341942744819961851090567168 ⟨148, of_decide_eq_true rfl⟩ cert136 cert137 (by decide +kernel) checked136 checked137
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 307 501 1874 := .split ⟨146, of_decide_eq_true rfl⟩ cert134 cert135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 8157348274129253872487969973426417668131670293645403911007693372716358685606874923690622976 77371252457588066994880512 cert133 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253872487969973426417668131670293645403911007693372716358685606874923690622976 77371252457588066994880512 8157348274129253872487969973426417668131670293734606891801815865282501558697468369714544640 89202980794122492643514125548181513018802176 ⟨146, of_decide_eq_true rfl⟩ cert134 cert135 (by decide +kernel) checked134 checked135
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 307 501 1874 := .split ⟨144, of_decide_eq_true rfl⟩ cert132 cert133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 8157348274129253872487969973426417668131670293623103165809162749574822967334226562184642560 77371252457588066994880512 cert131 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253872487969973426417668131670293623103165809162749574822967334226562184642560 77371252457588066994880512 8157348274129253872487969973426417668131670293645403911007693372716358685606874923690622976 22300745198530623218906970730236428500860928 ⟨144, of_decide_eq_true rfl⟩ cert132 cert133 (by decide +kernel) checked132 checked133
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 307 501 1874 := .split ⟨142, of_decide_eq_true rfl⟩ cert130 cert131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 8157348274129253872487969973426417668131670293617527979509530093789439037766064471808147456 77371252457588066994880512 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253872487969973426417668131670293617527979509530093789439037766064471808147456 77371252457588066994880512 8157348274129253872487969973426417668131670293623103165809162749574822967334226562184642560 5575186299632655862755182025750157371375616 ⟨142, of_decide_eq_true rfl⟩ cert130 cert131 (by decide +kernel) checked130 checked131
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 307 501 1874 := .split ⟨226, of_decide_eq_true rfl⟩ cert128 cert129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 8157348274129253872487862133639749065572491625557179900986835545211748875476140057367150592 77371252457588066994880512 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348274129253872487862133639749065572491625557179900986835545211748875476140057367150592 77371252457588066994880512 8157348274129253872487969973426417668131670293617527979509530093789439037766064471808147456 107839786668602559178668060348078522694548655061414747512481435877376 ⟨226, of_decide_eq_true rfl⟩ cert128 cert129 (by decide +kernel) checked128 checked129
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 307 501 1874 := .split ⟨267, of_decide_eq_true rfl⟩ cert126 cert127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 8157348273892111673729838565412275688274698790273682972391603670058939743427933967864561664 77371252457588066994880512 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348273892111673729838565412275688274698790273682972391603670058939743427933967864561664 77371252457588066994880512 8157348274129253872487862133639749065572491625557179900986835545211748875476140057367150592 237142198758023568227473377297792835283496928595231875230180384505794156497469440 ⟨267, of_decide_eq_true rfl⟩ cert126 cert127 (by decide +kernel) checked126 checked127
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 307 501 1874 := .split ⟨268, of_decide_eq_true rfl⟩ cert124 cert125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 8157348273417827276213791428957328933679113119706689115201139919753321479331521788859383808 77371252457588066994880512 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348273417827276213791428957328933679113119706689115201139919753321479331521788859383808 77371252457588066994880512 8157348273892111673729838565412275688274698790273682972391603670058939743427933967864561664 474284397516047136454946754595585670566993857190463750382989516554000246000058368 ⟨268, of_decide_eq_true rfl⟩ cert124 cert125 (by decide +kernel) checked124 checked125
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 307 501 1874 := .split ⟨78, of_decide_eq_true rfl⟩ cert122 cert123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 8157348273417827276213791428957328933679113119706689115201139919753019247876618131565707264 77371252457588066994880512 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348273417827276213791428957328933679113119706689115201139919753019247876618131565707264 77371252457588066994880512 8157348273417827276213791428957328933679113119706689115201139919753321479331521788859383808 77673483912491724288557056 ⟨78, of_decide_eq_true rfl⟩ cert122 cert123 (by decide +kernel) checked122 checked123
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 307 501 1874 := .split ⟨37, of_decide_eq_true rfl⟩ cert120 cert121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 8157348273417827276213791428957328933679113119706689115201139919753019247876617994126753792 77371252457588066994880512 cert119 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348273417827276213791428957328933679113119706689115201139919753019247876617994126753792 77371252457588066994880512 8157348273417827276213791428957328933679113119706689115201139919753019247876618131565707264 77371252457588204433833984 ⟨37, of_decide_eq_true rfl⟩ cert120 cert121 (by decide +kernel) checked120 checked121
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 307 501 1874 := .split ⟨35, of_decide_eq_true rfl⟩ cert118 cert119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 8157348273417827276213791428957328933679113119706689115201139919753019247876617959767015424 77371252457588066994880512 cert117 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8157348273417827276213791428957328933679113119706689115201139919753019247876617959767015424 77371252457588066994880512 8157348273417827276213791428957328933679113119706689115201139919753019247876617994126753792 77371252457588101354618880 ⟨35, of_decide_eq_true rfl⟩ cert118 cert119 (by decide +kernel) checked118 checked119
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 307 501 1874 := .split ⟨292, of_decide_eq_true rfl⟩ cert116 cert117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 8149391101635270689939305312986979800237505821293931551722092496122728695924417425758486528 77371252457588066994880512 cert115 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8149391101635270689939305312986979800237505821293931551722092496122728695924417425758486528 77371252457588066994880512 8157348273417827276213791428957328933679113119706689115201139919753019247876617959767015424 7957171782556586274486115970349133441607298412757563479047423707661804409788601003409408 ⟨292, of_decide_eq_true rfl⟩ cert116 cert117 (by decide +kernel) checked116 checked117
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 307 501 1874 := .split ⟨287, of_decide_eq_true rfl⟩ cert114 cert115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 8149142440017065796618227621862906389817455593218532877863372264134282116175911159070720000 77371252457588066994880512 cert113 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8149142440017065796618227621862906389817455593218532877863372264134282116175911159070720000 77371252457588066994880512 8149391101635270689939305312986979800237505821293931551722092496122728695924417425758486528 248661618204893321077691124073410420050228075398673858720232065817832206094333682647040 ⟨287, of_decide_eq_true rfl⟩ cert114 cert115 (by decide +kernel) checked114 checked115
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 307 501 1874 := .split ⟨147, of_decide_eq_true rfl⟩ cert112 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 8149142440017065796618227621862906389817455593040126916275127279001996369994724267022876672 77371252457588066994880512 cert111 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8149142440017065796618227621862906389817455593040126916275127279001996369994724267022876672 77371252457588066994880512 8149142440017065796618227621862906389817455593218532877863372264134282116175911159070720000 178405961588244985209656998638774959042723840 ⟨147, of_decide_eq_true rfl⟩ cert112 cert113 (by decide +kernel) checked112 checked113
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 307 501 1874 := .split ⟨258, of_decide_eq_true rfl⟩ cert110 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 8149142440016602628261278357081212105877420841408713836336464716745838539658692614504316928 77371252457588066994880512 cert109 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8149142440016602628261278357081212105877420841408713836336464716745838539658692614504316928 77371252457588066994880512 8149142440017065796618227621862906389817455593040126916275127279001996369994724267022876672 463168356949264781694283940034751631413079938662562333529082793619719513440256 ⟨258, of_decide_eq_true rfl⟩ cert110 cert111 (by decide +kernel) checked110 checked111
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 307 501 1874 := .split ⟨112, of_decide_eq_true rfl⟩ cert108 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 8149142440016602628261278357081212105877420841408713836331272419887303712030162118175096832 77371252457588066994880512 cert107 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8149142440016602628261278357081212105877420841408713836331272419887303712030162118175096832 77371252457588066994880512 8149142440016602628261278357081212105877420841408713836336464716745838539658692614504316928 5192296935906080086118563324100608 ⟨112, of_decide_eq_true rfl⟩ cert108 cert109 (by decide +kernel) checked108 checked109
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 307 501 1874 := .split ⟨289, of_decide_eq_true rfl⟩ cert106 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 8148147793543783054976967592584918464197219929107119140896391491933517393036137051424030720 77371252457588066994880512 cert105 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148147793543783054976967592584918464197219929107119140896391491933517393036137051424030720 77371252457588066994880512 8149142440016602628261278357081212105877420841408713836331272419887303712030162118175096832 994646472819573284310764496293641680200912301594695434880928031157571451613133745946624 ⟨289, of_decide_eq_true rfl⟩ cert106 cert107 (by decide +kernel) checked106 checked107
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 307 501 1874 := .split ⟨111, of_decide_eq_true rfl⟩ cert104 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 8148147793543783054976967592584918464197219929107119140893795343504249979221871803259420672 77371252457588066994880512 cert103 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148147793543783054976967592584918464197219929107119140893795343504249979221871803259420672 77371252457588066994880512 8148147793543783054976967592584918464197219929107119140896391491933517393036137051424030720 2596148506638666271853315159490560 ⟨111, of_decide_eq_true rfl⟩ cert104 cert105 (by decide +kernel) checked104 checked105
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 307 501 1874 := .split ⟨209, of_decide_eq_true rfl⟩ cert102 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 8148147793543783054976967591762166185536616908029634549615120091012882046405081871585116160 77371252457588066994880512 cert101 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148147793543783054976967591762166185536616908029634549615120091012882046405081871585116160 77371252457588066994880512 8148147793543783054976967592584918464197219929107119140893795343504249979221871803259420672 822752278660603021077484591278675252568739185274377998669185024 ⟨209, of_decide_eq_true rfl⟩ cert102 cert103 (by decide +kernel) checked102 checked103
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 307 501 1874 := .split ⟨143, of_decide_eq_true rfl⟩ cert100 cert101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 8148147793543783054976967591762166185536616908018484177015854779442114187268757690832125952 77371252457588066994880512 cert99 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148147793543783054976967591762166185536616908018484177015854779442114187268757690832125952 77371252457588066994880512 8148147793543783054976967591762166185536616908029634549615120091012882046405081871585116160 11150372599265311648139111593912247747870720 ⟨143, of_decide_eq_true rfl⟩ cert100 cert101 (by decide +kernel) checked100 checked101
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 307 501 1874 := .split ⟨145, of_decide_eq_true rfl⟩ cert98 cert99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 8148147793543783054976967591762166185536616907973882686618793533159042750723460967820165120 77371252457588066994880512 cert97 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148147793543783054976967591762166185536616907973882686618793533159042750723460967820165120 77371252457588066994880512 8148147793543783054976967591762166185536616908018484177015854779442114187268757690832125952 44601490397061246360442689002884790006841344 ⟨145, of_decide_eq_true rfl⟩ cert98 cert99 (by decide +kernel) checked98 checked99
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 307 501 1874 := .split ⟨69, of_decide_eq_true rfl⟩ cert96 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 8148147793543783054976967591762166185536616907973882686618793533159042160427650609114513408 77371252457588066994880512 cert95 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148147793543783054976967591762166185536616907973882686618793533159042160427650609114513408 77371252457588066994880512 8148147793543783054976967591762166185536616907973882686618793533159042750723460967820165120 77371842753398425700532224 ⟨69, of_decide_eq_true rfl⟩ cert96 cert97 (by decide +kernel) checked96 checked97
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 307 501 1874 := .split ⟨302, of_decide_eq_true rfl⟩ cert94 cert95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 3888205838709903184838124653541330743333310137684074231735741516961374303784380923904 77371252457588066994880512 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888205838709903184838124653541330743333310137684074231735741516961374303784380923904 77371252457588066994880512 8148147793543783054976967591762166185536616907973882686618793533159042160427650609114513408 8148143905337944345073782753637512644205873574663745002544561797494896451510934891728470016 ⟨302, of_decide_eq_true rfl⟩ cert94 cert95 (by decide +kernel) checked94 checked95
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 307 501 1874 := .split ⟨230, of_decide_eq_true rfl⟩ cert92 cert93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 3888205838709901459401537955900383884644344568427711118958498474364735513153324974080 77371252457588066994880512 cert91 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888205838709901459401537955900383884644344568427711118958498474364735513153324974080 77371252457588066994880512 3888205838709903184838124653541330743333310137684074231735741516961374303784380923904 1725436586697640946858688965569256363112777320413849096378698050830336 ⟨230, of_decide_eq_true rfl⟩ cert92 cert93 (by decide +kernel) checked92 checked93
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 307 501 1874 := .split ⟨213, of_decide_eq_true rfl⟩ cert90 cert91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 3888205838709901459388373919441814236307104814967252314918636587439666874246536101888 77371252457588066994880512 cert89 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888205838709901459388373919441814236307104814967252314918636587439666874246536101888 77371252457588066994880512 3888205838709901459401537955900383884644344568427711118958498474364735513153324974080 13164036458569648337239753460458804039939258177526226973783752704 ⟨213, of_decide_eq_true rfl⟩ cert90 cert91 (by decide +kernel) checked90 checked91
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 307 501 1874 := .split ⟨281, of_decide_eq_true rfl⟩ cert88 cert89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 2868054258443317549450105794776423022291136862973272415011767961858303836119105536 77371252457588066994880512 cert87 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2868054258443317549450105794776423022291136862973272415011767961858303836119105536 77371252457588066994880512 3888205838709901459388373919441814236307104814967252314918636587439666874246536101888 3885337784451458141838923813647037813284813678104279042503702190730266158477411876864 ⟨281, of_decide_eq_true rfl⟩ cert88 cert89 (by decide +kernel) checked88 checked89
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 307 501 1874 := .split ⟨218, of_decide_eq_true rfl⟩ cert86 cert87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 2868054258443317128200939120547676230619026128291543139431386359661858818875195392 77371252457588066994880512 cert85 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2868054258443317128200939120547676230619026128291543139431386359661858818875195392 77371252457588066994880512 2868054258443317549450105794776423022291136862973272415011767961858303836119105536 421249166674228746791672110734681729275657752854654033084238790656 ⟨218, of_decide_eq_true rfl⟩ cert86 cert87 (by decide +kernel) checked86 checked87
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 307 501 1874 := .split ⟨219, of_decide_eq_true rfl⟩ cert84 cert85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 2868054258443316285702605772090182647274804658928084588270623155268968784387375104 77371252457588066994880512 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2868054258443316285702605772090182647274804658928084588270623155268968784387375104 77371252457588066994880512 2868054258443317128200939120547676230619026128291543139431386359661858818875195392 842498333348457493583344221469363458551238134456850478101482700800 ⟨219, of_decide_eq_true rfl⟩ cert84 cert85 (by decide +kernel) checked84 checked85
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 307 501 1874 := .split ⟨48, of_decide_eq_true rfl⟩ cert82 cert83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 2868054258443316285702605772090182647274804658928084588270623155268687309410664448 77371252457588066994880512 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2868054258443316285702605772090182647274804658928084588270623155268687309410664448 77371252457588066994880512 2868054258443316285702605772090182647274804658928084588270623155268968784387375104 77371252457869541971591168 ⟨48, of_decide_eq_true rfl⟩ cert82 cert83 (by decide +kernel) checked82 checked83
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 307 501 1874 := .split ⟨113, of_decide_eq_true rfl⟩ cert80 cert81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 2868054258443316285702605772090182647274804658917699994553553500011626316752224256 77371252457588066994880512 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2868054258443316285702605772090182647274804658917699994553553500011626316752224256 77371252457588066994880512 2868054258443316285702605772090182647274804658928084588270623155268687309410664448 10384593794440907714649059653320704 ⟨113, of_decide_eq_true rfl⟩ cert80 cert81 (by decide +kernel) checked80 checked81
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 307 501 1874 := .split ⟨212, of_decide_eq_true rfl⟩ cert78 cert79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 2868054258443316279120587542805358478654927928688297974622610037477306863357788160 77371252457588066994880512 cert77 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2868054258443316279120587542805358478654927928688297974622610037477306863357788160 77371252457588066994880512 2868054258443316285702605772090182647274804658917699994553553500011626316752224256 6582018229284824168619876730229402020008314714991907520389316608 ⟨212, of_decide_eq_true rfl⟩ cert78 cert79 (by decide +kernel) checked78 checked79
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 307 501 1874 := .split ⟨114, of_decide_eq_true rfl⟩ cert76 cert77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 2868054258443316279120587542805358478654927928667528787188470726963184878040907776 77371252457588066994880512 cert75 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2868054258443316279120587542805358478654927928667528787188470726963184878040907776 77371252457588066994880512 2868054258443316279120587542805358478654927928688297974622610037477306863357788160 20769187511510562971710052311760896 ⟨114, of_decide_eq_true rfl⟩ cert76 cert77 (by decide +kernel) checked76 checked77
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 307 501 1874 := .split ⟨75, of_decide_eq_true rfl⟩ cert74 cert75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 2868054258443316279120587542805358478654927928667528787188432948031321920879198208 77371252457588066994880512 cert73 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2868054258443316279120587542805358478654927928667528787188432948031321920879198208 77371252457588066994880512 2868054258443316279120587542805358478654927928667528787188470726963184878040907776 77409031389451024156590080 ⟨75, of_decide_eq_true rfl⟩ cert74 cert75 (by decide +kernel) checked74 checked75
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 307 501 1874 := .split ⟨236, of_decide_eq_true rfl⟩ cert72 cert73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 2868054258332888337571938522206402384858495521428311043633706763148721533298409472 77371252457588066994880512 cert71 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2868054258332888337571938522206402384858495521428311043633706763148721533298409472 77371252457588066994880512 2868054258443316279120587542805358478654927928667528787188432948031321920879198208 110427941548649020598956093796432407239217743632097437340188454575669248 ⟨236, of_decide_eq_true rfl⟩ cert72 cert73 (by decide +kernel) checked72 checked73
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 307 501 1874 := .split ⟨109, of_decide_eq_true rfl⟩ cert70 cert71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 2868054258332888337571938522206402384858495521427662006526389909695155221257256960 77371252457588066994880512 cert69 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2868054258332888337571938522206402384858495521427662006526389909695155221257256960 77371252457588066994880512 2868054258332888337571938522206402384858495521428311043633706763148721533298409472 649037184688105911154379036033024 ⟨109, of_decide_eq_true rfl⟩ cert70 cert71 (by decide +kernel) checked70 checked71
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 307 501 1874 := .split ⟨256, of_decide_eq_true rfl⟩ cert68 cert69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 2867938466243651021376514951221393696950642251442996365962350452111147308127617024 77371252457588066994880512 cert67 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651021376514951221393696950642251442996365962350452111147308127617024 77371252457588066994880512 2868054258332888337571938522206402384858495521427662006526389909695155221257256960 115792089237316195423570985008687907853269984665640641410710041595980124520448 ⟨256, of_decide_eq_true rfl⟩ cert68 cert69 (by decide +kernel) checked68 checked69
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 307 501 1874 := .split ⟨110, of_decide_eq_true rfl⟩ cert66 cert67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 2867938466243651021376514951221393696950642251441698291747716745204014684045312000 77371252457588066994880512 cert65 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651021376514951221393696950642251441698291747716745204014684045312000 77371252457588066994880512 2867938466243651021376514951221393696950642251442996365962350452111147308127617024 1298074292004959364720691077185536 ⟨110, of_decide_eq_true rfl⟩ cert66 cert67 (by decide +kernel) checked66 checked67
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 307 501 1874 := .split ⟨208, of_decide_eq_true rfl⟩ cert64 cert65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795619718208159744 77371252457588066994880512 cert63 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795619718208159744 77371252457588066994880512 2867938466243651021376514951221393696950642251441698291747716745204014684045312000 411376139330301510538742295639337626323055218865983032832032768 ⟨208, of_decide_eq_true rfl⟩ cert64 cert65 (by decide +kernel) checked64 checked65
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 307 501 1874 := .split ⟨39, of_decide_eq_true rfl⟩ cert62 cert63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795619168452345856 77371252457588066994880512 cert61 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795619168452345856 77371252457588066994880512 2867938466243651020965138811891092186411899955802360665502032778795619718208159744 77371252457588616750694400 ⟨39, of_decide_eq_true rfl⟩ cert62 cert63 (by decide +kernel) checked62 checked63
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 307 501 1874 := .split ⟨40, of_decide_eq_true rfl⟩ cert60 cert61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795618068940718080 77371252457588066994880512 cert59 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138811891092186411899955802360665502032778795618068940718080 77371252457588066994880512 2867938466243651020965138811891092186411899955802360665502032778795619168452345856 77371252457589166506508288 ⟨40, of_decide_eq_true rfl⟩ cert60 cert61 (by decide +kernel) checked60 checked61
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 307 501 1874 := .split ⟨127, of_decide_eq_true rfl⟩ cert58 cert59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 2867938466243651020965138811891092186411899785661177205032801047108314353056612352 77371252457588066994880512 cert57 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138811891092186411899785661177205032801047108314353056612352 77371252457588066994880512 2867938466243651020965138811891092186411899955802360665502032778795618068940718080 170141183460546602984144891782878986240 ⟨127, of_decide_eq_true rfl⟩ cert58 cert59 (by decide +kernel) checked58 checked59
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 307 501 1874 := .split ⟨186, of_decide_eq_true rfl⟩ cert56 cert57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 2867938466243651020965138713811377570995012850726967467413013295509010533306073088 77371252457588066994880512 cert55 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138713811377570995012850726967467413013295509010533306073088 77371252457588066994880512 2867938466243651020965138811891092186411899785661177205032801047108314353056612352 98079714615416886934934209737697159004056891886745419776 ⟨186, of_decide_eq_true rfl⟩ cert56 cert57 (by decide +kernel) checked56 checked57
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 307 501 1874 := .split ⟨46, of_decide_eq_true rfl⟩ cert54 cert55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 2867938466243651020965138713811377570995012850726967467413013295508940164561895424 77371252457588066994880512 cert53 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138713811377570995012850726967467413013295508940164561895424 77371252457588066994880512 2867938466243651020965138713811377570995012850726967467413013295509010533306073088 77371252457658435739058176 ⟨46, of_decide_eq_true rfl⟩ cert54 cert55 (by decide +kernel) checked54 checked55
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 307 501 1874 := .split ⟨187, of_decide_eq_true rfl⟩ cert52 cert53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310332525060816896 77371252457588066994880512 cert51 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310332525060816896 77371252457588066994880512 2867938466243651020965138713811377570995012850726967467413013295508940164561895424 196159429230833773869868419475316946755656195706495959040 ⟨187, of_decide_eq_true rfl⟩ cert52 cert53 (by decide +kernel) checked52 checked53
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 307 501 1874 := .split ⟨38, of_decide_eq_true rfl⟩ cert50 cert51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310332250182909952 77371252457588066994880512 cert49 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310332250182909952 77371252457588066994880512 2867938466243651020965138517651948340161238980858547992173437792310332525060816896 77371252457588341872787456 ⟨38, of_decide_eq_true rfl⟩ cert50 cert51 (by decide +kernel) checked50 checked51
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 307 501 1874 := .split ⟨47, of_decide_eq_true rfl⟩ cert48 cert49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310191512694554624 77371252457588066994880512 cert47 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138517651948340161238980858547992173437792310191512694554624 77371252457588066994880512 2867938466243651020965138517651948340161238980858547992173437792310332250182909952 77371252457728804483235840 ⟨47, of_decide_eq_true rfl⟩ cert48 cert49 (by decide +kernel) checked48 checked49
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 307 501 1874 := .split ⟨130, of_decide_eq_true rfl⟩ cert46 cert47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 2867938466243651020965138517651948340161237619729080308419583938811761785621708800 77371252457588066994880512 cert45 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020965138517651948340161237619729080308419583938811761785621708800 77371252457588066994880512 2867938466243651020965138517651948340161238980858547992173437792310191512694554624 1361129467683831225105956017794067726336 ⟨130, of_decide_eq_true rfl⟩ cert46 cert47 (by decide +kernel) checked46 checked47
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 307 501 1874 := .split ⟨198, of_decide_eq_true rfl⟩ cert44 cert45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 2867938466243651020964736783140883592592352129205995017768953388063316087412883456 77371252457588066994880512 cert43 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2867938466243651020964736783140883592592352129205995017768953388063316087412883456 77371252457588066994880512 2867938466243651020965138517651948340161237619729080308419583938811761785621708800 401734511064747568885490523085290728001803206033765203705856 ⟨198, of_decide_eq_true rfl⟩ cert44 cert45 (by decide +kernel) checked44 checked45
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 307 501 1874 := .split ⟨262, of_decide_eq_true rfl⟩ cert42 cert43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 2860527772532462784457628240100327566489742850187394021670428102686809647115927552 77371252457588066994880512 cert41 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457628240100327566489742850187394021670428102686809647115927552 77371252457588066994880512 2867938466243651020964736783140883592592352129205995017768953388063316087412883456 7410693711188236507108543040556026102609279018600996175896537834094507291836416 ⟨262, of_decide_eq_true rfl⟩ cert42 cert43 (by decide +kernel) checked42 checked43
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 307 501 1874 := .split ⟨179, of_decide_eq_true rfl⟩ cert40 cert41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 2860527772532462784457628239334079796056798421008220508095273510877440086024126464 77371252457588066994880512 cert39 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457628239334079796056798421008220508095273510877440086024126464 77371252457588066994880512 2860527772532462784457628240100327566489742850187394021670428102686809647115927552 766247770432944429179173513652525844266957628086681600 ⟨179, of_decide_eq_true rfl⟩ cert40 cert41 (by decide +kernel) checked40 checked41
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 307 501 1874 := .split ⟨180, of_decide_eq_true rfl⟩ cert38 cert39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944964327258700963840524288 77371252457588066994880512 cert37 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457628237801584255190909562649873480944964327258700963840524288 77371252457588066994880512 2860527772532462784457628239334079796056798421008220508095273510877440086024126464 1532495540865888858358347027227680436076327189178482688 ⟨180, of_decide_eq_true rfl⟩ cert38 cert39 (by decide +kernel) checked38 checked39
/-- The coverage subtree at node 472; `checked472` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert472 : Certificate 307 501 1874 := (.reject ⟨512, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked472 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873481022335579714037231021719552 2251799813685248 cert472 = true := by
  decide +kernel
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 307 501 1874 := .split ⟨86, of_decide_eq_true rfl⟩ cert37 cert472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944964327258700963840524288 2251799813685248 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457628237801584255190909562649873480944964327258700963840524288 2251799813685248 2860527772532462784457628237801584255190909562649873481022335579714037231021719552 77371252457588066994880512 ⟨86, of_decide_eq_true rfl⟩ cert37 cert472 (by decide +kernel) checked37 checked472
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 307 501 1874 := .split ⟨73, of_decide_eq_true rfl⟩ cert35 cert36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944954882525735224550096896 2251799813685248 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457628237801584255190909562649873480944954882525735224550096896 2251799813685248 2860527772532462784457628237801584255190909562649873480944964327258700963840524288 9444735217539104112640 ⟨73, of_decide_eq_true rfl⟩ cert35 cert36 (by decide +kernel) checked35 checked36
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 307 501 1874 := .split ⟨74, of_decide_eq_true rfl⟩ cert33 cert34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944935993059803745969242112 2251799813685248 cert32 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457628237801584255190909562649873480944935993059803745969242112 2251799813685248 2860527772532462784457628237801584255190909562649873480944954882525735224550096896 18889468183278394540032 ⟨74, of_decide_eq_true rfl⟩ cert33 cert34 (by decide +kernel) checked33 checked34
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 307 501 1874 := .split ⟨49, of_decide_eq_true rfl⟩ cert31 cert32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 2860527772532462784457628237801584255190909562649873480944935993059240796015820800 2251799813685248 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457628237801584255190909562649873480944935993059240796015820800 2251799813685248 2860527772532462784457628237801584255190909562649873480944935993059803745969242112 2814749767106560 ⟨49, of_decide_eq_true rfl⟩ cert31 cert32 (by decide +kernel) checked31 checked32
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 307 501 1874 := .split ⟨195, of_decide_eq_true rfl⟩ cert29 cert30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 2860527772532462784457578020987701161744798876334487819613607174215685083739717632 2251799813685248 cert28 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784457578020987701161744798876334487819613607174215685083739717632 2251799813685248 2860527772532462784457628237801584255190909562649873480944935993059240796015820800 50216813883093446110686315385661331328818845807512089788416 ⟨195, of_decide_eq_true rfl⟩ cert29 cert30 (by decide +kernel) checked29 checked30
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 307 501 1874 := .split ⟨202, of_decide_eq_true rfl⟩ cert27 cert28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 2860527772532462784451150268810665200642631027965123169203518362240553912398512128 2251799813685248 cert26 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2860527772532462784451150268810665200642631027965123169203518362240553912398512128 2251799813685248 2860527772532462784457578020987701161744798876334487819613607174215685083739717632 6427752177035961102167848369364650410088811977382971154890752 ⟨202, of_decide_eq_true rfl⟩ cert27 cert28 (by decide +kernel) checked27 checked28
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 307 501 1874 := .split ⟨269, of_decide_eq_true rfl⟩ cert25 cert26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 1911958977500368511541256759619493859508643313584195668592281834047729554388156416 2251799813685248 cert24 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1911958977500368511541256759619493859508643313584195668592281834047729554388156416 2251799813685248 2860527772532462784451150268810665200642631027965123169203518362240553912398512128 948568795032094272909893509191171341133987714380927500611236528195076157824040960 ⟨269, of_decide_eq_true rfl⟩ cert25 cert26 (by decide +kernel) checked25 checked26
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 307 501 1874 := .split ⟨193, of_decide_eq_true rfl⟩ cert23 cert24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 1911958977500368511541244205416023086147115642005349253259449629336840626319130624 2251799813685248 cert22 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1911958977500368511541244205416023086147115642005349253259449629336840626319130624 2251799813685248 1911958977500368511541256759619493859508643313584195668592281834047729554388156416 12554203470773361527671578846415332832204713140727882711040 ⟨193, of_decide_eq_true rfl⟩ cert23 cert24 (by decide +kernel) checked23 checked24
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 307 501 1874 := .split ⟨159, of_decide_eq_true rfl⟩ cert21 cert22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 1911958977500368511541244205416022355396296976553890151417033271195330798352859136 2251799813685248 cert20 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1911958977500368511541244205416022355396296976553890151417033271195330798352859136 2251799813685248 1911958977500368511541244205416023086147115642005349253259449629336840626319130624 730750818665451459101842416358143761627779956736 ⟨159, of_decide_eq_true rfl⟩ cert21 cert22 (by decide +kernel) checked21 checked22
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 307 501 1874 := .split ⟨154, of_decide_eq_true rfl⟩ cert19 cert20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 1911958977500368511541244205416022332560333893258532054484457760003408616228913152 2251799813685248 cert18 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1911958977500368511541244205416022332560333893258532054484457760003408616228913152 2251799813685248 1911958977500368511541244205416022355396296976553890151417033271195330798352859136 22835963083295358096932575511194173981937631232 ⟨154, of_decide_eq_true rfl⟩ cert19 cert20 (by decide +kernel) checked19 checked20
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 307 501 1874 := .split ⟨270, of_decide_eq_true rfl⟩ cert17 cert18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 14821387436179965721457187033679650292358464496677053261984703617759900208201728 2251799813685248 cert16 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14821387436179965721457187033679650292358464496677053261984703617759900208201728 2251799813685248 1911958977500368511541244205416022332560333893258532054484457760003408616228913152 1897137590064188545819787018382342682267975428761855001222473056387900515834396672 ⟨270, of_decide_eq_true rfl⟩ cert17 cert18 (by decide +kernel) checked17 checked18
/-- The coverage subtree at node 473; `checked473` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert473 : Certificate 307 501 1874 := (.reject ⟨281, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked473 : Certificate.checkMask projection candidates clauses 14821387436179965721457187033679650292358464496677053261984703620011700021886976 0 cert473 = true := by
  decide +kernel
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 307 501 1874 := .split ⟨51, of_decide_eq_true rfl⟩ cert16 cert473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 14821387436179965721457187033679650292358464496677053261984703617759900208201728 0 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14821387436179965721457187033679650292358464496677053261984703617759900208201728 0 14821387436179965721457187033679650292358464496677053261984703620011700021886976 2251799813685248 ⟨51, of_decide_eq_true rfl⟩ cert16 cert473 (by decide +kernel) checked16 checked473
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 307 501 1874 := .split ⟨263, of_decide_eq_true rfl⟩ cert14 cert15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 13803492707240100952567598087139906459475061064934132864747019614289920 0 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13803492707240100952567598087139906459475061064934132864747019614289920 0 14821387436179965721457187033679650292358464496677053261984703617759900208201728 14821387422376473014217086081112052205218558037201992197050570753012880593911808 ⟨263, of_decide_eq_true rfl⟩ cert14 cert15 (by decide +kernel) checked14 checked15
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 307 501 1874 := .split ⟨233, of_decide_eq_true rfl⟩ cert12 cert13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 13658973377698086362585855554572843120593359754421971166691328 0 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13658973377698086362585855554572843120593359754421971166691328 0 13803492707240100952567598087139906459475061064934132864747019614289920 13803492693581127574869511724554050904902217944340773110325048447598592 ⟨233, of_decide_eq_true rfl⟩ cert12 cert13 (by decide +kernel) checked12 checked13
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 307 501 1874 := .split ⟨203, of_decide_eq_true rfl⟩ cert10 cert11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 803469023626164158250158815843542300415735804159628484280320 0 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 803469023626164158250158815843542300415735804159628484280320 0 13658973377698086362585855554572843120593359754421971166691328 12855504354071922204335696738729300820177623950262342682411008 ⟨203, of_decide_eq_true rfl⟩ cert10 cert11 (by decide +kernel) checked10 checked11
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 307 501 1874 := .split ⟨199, of_decide_eq_true rfl⟩ cert8 cert9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 1496669020479177769672960999154634307268232066629632 0 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1496669020479177769672960999154634307268232066629632 0 803469023626164158250158815843542300415735804159628484280320 803469022129495137770981046170581301261101496891396417650688 ⟨199, of_decide_eq_true rfl⟩ cert8 cert9 (by decide +kernel) checked8 checked9
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 307 501 1874 := .split ⟨170, of_decide_eq_true rfl⟩ cert6 cert7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 91343852333181432387730453160495140557142622208 0 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 91343852333181432387730453160495140557142622208 0 1496669020479177769672960999154634307268232066629632 1496577676626844588240573268701473812127674924007424 ⟨170, of_decide_eq_true rfl⟩ cert6 cert7 (by decide +kernel) checked6 checked7
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 307 501 1874 := .split ⟨156, of_decide_eq_true rfl⟩ cert4 cert5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 151115727451828646838272 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 151115727451828646838272 0 91343852333181432387730453160495140557142622208 91343852333181432387730302044767688728495783936 ⟨156, of_decide_eq_true rfl⟩ cert4 cert5 (by decide +kernel) checked4 checked5
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 307 501 1874 := .split ⟨77, of_decide_eq_true rfl⟩ cert2 cert3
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
