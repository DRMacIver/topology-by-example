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
def projection (i : Fin 19) : Fin 149 := (if i.val < 9 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then ⟨29, of_decide_eq_true rfl⟩ else ⟨120, of_decide_eq_true rfl⟩) else (if i.val < 3 then ⟨0, of_decide_eq_true rfl⟩ else ⟨54, of_decide_eq_true rfl⟩)) else (if i.val < 6 then (if i.val < 5 then ⟨131, of_decide_eq_true rfl⟩ else ⟨8, of_decide_eq_true rfl⟩) else (if i.val < 7 then ⟨66, of_decide_eq_true rfl⟩ else (if i.val < 8 then ⟨2, of_decide_eq_true rfl⟩ else ⟨104, of_decide_eq_true rfl⟩)))) else (if i.val < 14 then (if i.val < 11 then (if i.val < 10 then ⟨137, of_decide_eq_true rfl⟩ else ⟨132, of_decide_eq_true rfl⟩) else (if i.val < 12 then ⟨49, of_decide_eq_true rfl⟩ else (if i.val < 13 then ⟨61, of_decide_eq_true rfl⟩ else ⟨126, of_decide_eq_true rfl⟩))) else (if i.val < 16 then (if i.val < 15 then ⟨44, of_decide_eq_true rfl⟩ else ⟨77, of_decide_eq_true rfl⟩) else (if i.val < 17 then ⟨3, of_decide_eq_true rfl⟩ else (if i.val < 18 then ⟨59, of_decide_eq_true rfl⟩ else ⟨76, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 1012) : List (Literal 149) := (if i.val < 506 then (if i.val < 253 then (if i.val < 126 then (if i.val < 63 then (if i.val < 31 then (if i.val < 15 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 2 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 5 then (if i.val < 4 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]) else (if i.val < 6 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 11 then (if i.val < 9 then (if i.val < 8 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 10 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 13 then (if i.val < 12 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 14 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 23 then (if i.val < 19 then (if i.val < 17 then (if i.val < 16 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 18 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)])) else (if i.val < 21 then (if i.val < 20 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false)]) else (if i.val < 22 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 27 then (if i.val < 25 then (if i.val < 24 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 26 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])) else (if i.val < 29 then (if i.val < 28 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 30 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 47 then (if i.val < 39 then (if i.val < 35 then (if i.val < 33 then (if i.val < 32 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 34 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨9, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 37 then (if i.val < 36 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 38 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 43 then (if i.val < 41 then (if i.val < 40 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]) else (if i.val < 42 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨108, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨108, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])) else (if i.val < 45 then (if i.val < 44 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 46 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 55 then (if i.val < 51 then (if i.val < 49 then (if i.val < 48 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 50 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 53 then (if i.val < 52 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨12, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 54 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 59 then (if i.val < 57 then (if i.val < 56 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 58 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)])) else (if i.val < 61 then (if i.val < 60 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 62 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false)] else [(⟨17, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 94 then (if i.val < 78 then (if i.val < 70 then (if i.val < 66 then (if i.val < 64 then [(⟨17, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 65 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false)])) else (if i.val < 68 then (if i.val < 67 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 69 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 74 then (if i.val < 72 then (if i.val < 71 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 73 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 76 then (if i.val < 75 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 77 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 86 then (if i.val < 82 then (if i.val < 80 then (if i.val < 79 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 81 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)])) else (if i.val < 84 then (if i.val < 83 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 85 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 90 then (if i.val < 88 then (if i.val < 87 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 89 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 92 then (if i.val < 91 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true), (⟨144, of_decide_eq_true rfl⟩, true)]) else (if i.val < 93 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 110 then (if i.val < 102 then (if i.val < 98 then (if i.val < 96 then (if i.val < 95 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 97 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 100 then (if i.val < 99 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 101 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 106 then (if i.val < 104 then (if i.val < 103 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 105 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)])) else (if i.val < 108 then (if i.val < 107 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]) else (if i.val < 109 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 118 then (if i.val < 114 then (if i.val < 112 then (if i.val < 111 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 113 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 116 then (if i.val < 115 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 117 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 122 then (if i.val < 120 then (if i.val < 119 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 121 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 124 then (if i.val < 123 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 125 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 189 then (if i.val < 157 then (if i.val < 141 then (if i.val < 133 then (if i.val < 129 then (if i.val < 127 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 128 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])) else (if i.val < 131 then (if i.val < 130 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 132 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 137 then (if i.val < 135 then (if i.val < 134 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 136 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)])) else (if i.val < 139 then (if i.val < 138 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 140 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 149 then (if i.val < 145 then (if i.val < 143 then (if i.val < 142 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]) else (if i.val < 144 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 147 then (if i.val < 146 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 148 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 153 then (if i.val < 151 then (if i.val < 150 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false)]) else (if i.val < 152 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false)])) else (if i.val < 155 then (if i.val < 154 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)]) else (if i.val < 156 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 173 then (if i.val < 165 then (if i.val < 161 then (if i.val < 159 then (if i.val < 158 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 160 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 163 then (if i.val < 162 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 164 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 169 then (if i.val < 167 then (if i.val < 166 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 168 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 171 then (if i.val < 170 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 172 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 181 then (if i.val < 177 then (if i.val < 175 then (if i.val < 174 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]) else (if i.val < 176 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 179 then (if i.val < 178 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 180 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 185 then (if i.val < 183 then (if i.val < 182 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]) else (if i.val < 184 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])) else (if i.val < 187 then (if i.val < 186 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, false)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 188 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 221 then (if i.val < 205 then (if i.val < 197 then (if i.val < 193 then (if i.val < 191 then (if i.val < 190 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 192 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 195 then (if i.val < 194 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 196 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 201 then (if i.val < 199 then (if i.val < 198 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 200 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 203 then (if i.val < 202 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]) else (if i.val < 204 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 213 then (if i.val < 209 then (if i.val < 207 then (if i.val < 206 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 208 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 211 then (if i.val < 210 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]) else (if i.val < 212 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 217 then (if i.val < 215 then (if i.val < 214 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, false)]) else (if i.val < 216 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 219 then (if i.val < 218 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 220 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 237 then (if i.val < 229 then (if i.val < 225 then (if i.val < 223 then (if i.val < 222 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 224 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 227 then (if i.val < 226 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 228 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 233 then (if i.val < 231 then (if i.val < 230 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 232 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 235 then (if i.val < 234 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)]) else (if i.val < 236 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 245 then (if i.val < 241 then (if i.val < 239 then (if i.val < 238 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 240 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 243 then (if i.val < 242 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 244 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨137, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 249 then (if i.val < 247 then (if i.val < 246 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 248 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])) else (if i.val < 251 then (if i.val < 250 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 252 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 379 then (if i.val < 316 then (if i.val < 284 then (if i.val < 268 then (if i.val < 260 then (if i.val < 256 then (if i.val < 254 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 255 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 258 then (if i.val < 257 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 259 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 264 then (if i.val < 262 then (if i.val < 261 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]) else (if i.val < 263 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 266 then (if i.val < 265 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 267 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 276 then (if i.val < 272 then (if i.val < 270 then (if i.val < 269 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 271 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])) else (if i.val < 274 then (if i.val < 273 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 275 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 280 then (if i.val < 278 then (if i.val < 277 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 279 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])) else (if i.val < 282 then (if i.val < 281 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 283 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 300 then (if i.val < 292 then (if i.val < 288 then (if i.val < 286 then (if i.val < 285 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 287 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 290 then (if i.val < 289 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 291 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true), (⟨71, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 296 then (if i.val < 294 then (if i.val < 293 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 295 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])) else (if i.val < 298 then (if i.val < 297 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)]) else (if i.val < 299 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 308 then (if i.val < 304 then (if i.val < 302 then (if i.val < 301 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 303 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨22, of_decide_eq_true rfl⟩, false)])) else (if i.val < 306 then (if i.val < 305 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)]) else (if i.val < 307 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 312 then (if i.val < 310 then (if i.val < 309 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 311 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 314 then (if i.val < 313 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]) else (if i.val < 315 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 347 then (if i.val < 331 then (if i.val < 323 then (if i.val < 319 then (if i.val < 317 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 318 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, true)])) else (if i.val < 321 then (if i.val < 320 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 322 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨54, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 327 then (if i.val < 325 then (if i.val < 324 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]) else (if i.val < 326 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 329 then (if i.val < 328 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)]) else (if i.val < 330 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 339 then (if i.val < 335 then (if i.val < 333 then (if i.val < 332 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)]) else (if i.val < 334 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 337 then (if i.val < 336 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]) else (if i.val < 338 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 343 then (if i.val < 341 then (if i.val < 340 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 342 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])) else (if i.val < 345 then (if i.val < 344 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 346 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 363 then (if i.val < 355 then (if i.val < 351 then (if i.val < 349 then (if i.val < 348 then [(⟨59, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 350 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 353 then (if i.val < 352 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]) else (if i.val < 354 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 359 then (if i.val < 357 then (if i.val < 356 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 358 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 361 then (if i.val < 360 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 362 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 371 then (if i.val < 367 then (if i.val < 365 then (if i.val < 364 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]) else (if i.val < 366 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)])) else (if i.val < 369 then (if i.val < 368 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 370 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 375 then (if i.val < 373 then (if i.val < 372 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 374 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)])) else (if i.val < 377 then (if i.val < 376 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 378 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 442 then (if i.val < 410 then (if i.val < 394 then (if i.val < 386 then (if i.val < 382 then (if i.val < 380 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 381 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)])) else (if i.val < 384 then (if i.val < 383 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]) else (if i.val < 385 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 390 then (if i.val < 388 then (if i.val < 387 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 389 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])) else (if i.val < 392 then (if i.val < 391 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 393 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 402 then (if i.val < 398 then (if i.val < 396 then (if i.val < 395 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 397 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)])) else (if i.val < 400 then (if i.val < 399 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 401 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 406 then (if i.val < 404 then (if i.val < 403 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 405 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)])) else (if i.val < 408 then (if i.val < 407 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 409 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 426 then (if i.val < 418 then (if i.val < 414 then (if i.val < 412 then (if i.val < 411 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 413 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 416 then (if i.val < 415 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 417 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 422 then (if i.val < 420 then (if i.val < 419 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]) else (if i.val < 421 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨67, of_decide_eq_true rfl⟩, false)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])) else (if i.val < 424 then (if i.val < 423 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]) else (if i.val < 425 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 434 then (if i.val < 430 then (if i.val < 428 then (if i.val < 427 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]) else (if i.val < 429 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])) else (if i.val < 432 then (if i.val < 431 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)]) else (if i.val < 433 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 438 then (if i.val < 436 then (if i.val < 435 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]) else (if i.val < 437 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])) else (if i.val < 440 then (if i.val < 439 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 441 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 474 then (if i.val < 458 then (if i.val < 450 then (if i.val < 446 then (if i.val < 444 then (if i.val < 443 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 445 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 448 then (if i.val < 447 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 449 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 454 then (if i.val < 452 then (if i.val < 451 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 453 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 456 then (if i.val < 455 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 457 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 466 then (if i.val < 462 then (if i.val < 460 then (if i.val < 459 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 461 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, true)])) else (if i.val < 464 then (if i.val < 463 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 465 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 470 then (if i.val < 468 then (if i.val < 467 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 469 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 472 then (if i.val < 471 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 473 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 490 then (if i.val < 482 then (if i.val < 478 then (if i.val < 476 then (if i.val < 475 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]) else (if i.val < 477 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 480 then (if i.val < 479 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]) else (if i.val < 481 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 486 then (if i.val < 484 then (if i.val < 483 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]) else (if i.val < 485 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 488 then (if i.val < 487 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]) else (if i.val < 489 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 498 then (if i.val < 494 then (if i.val < 492 then (if i.val < 491 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 493 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 496 then (if i.val < 495 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 497 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 502 then (if i.val < 500 then (if i.val < 499 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]) else (if i.val < 501 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 504 then (if i.val < 503 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 505 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 759 then (if i.val < 632 then (if i.val < 569 then (if i.val < 537 then (if i.val < 521 then (if i.val < 513 then (if i.val < 509 then (if i.val < 507 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 508 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])) else (if i.val < 511 then (if i.val < 510 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 512 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 517 then (if i.val < 515 then (if i.val < 514 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 516 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 519 then (if i.val < 518 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨98, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨98, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 520 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 529 then (if i.val < 525 then (if i.val < 523 then (if i.val < 522 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 524 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)])) else (if i.val < 527 then (if i.val < 526 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 528 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 533 then (if i.val < 531 then (if i.val < 530 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 532 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])) else (if i.val < 535 then (if i.val < 534 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 536 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 553 then (if i.val < 545 then (if i.val < 541 then (if i.val < 539 then (if i.val < 538 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]) else (if i.val < 540 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 543 then (if i.val < 542 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 544 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 549 then (if i.val < 547 then (if i.val < 546 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]) else (if i.val < 548 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, true)])) else (if i.val < 551 then (if i.val < 550 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 552 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 561 then (if i.val < 557 then (if i.val < 555 then (if i.val < 554 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)]) else (if i.val < 556 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨102, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 559 then (if i.val < 558 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 560 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 565 then (if i.val < 563 then (if i.val < 562 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]) else (if i.val < 564 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])) else (if i.val < 567 then (if i.val < 566 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 568 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 600 then (if i.val < 584 then (if i.val < 576 then (if i.val < 572 then (if i.val < 570 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 571 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])) else (if i.val < 574 then (if i.val < 573 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 575 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 580 then (if i.val < 578 then (if i.val < 577 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 579 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])) else (if i.val < 582 then (if i.val < 581 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 583 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 592 then (if i.val < 588 then (if i.val < 586 then (if i.val < 585 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 587 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 590 then (if i.val < 589 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 591 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 596 then (if i.val < 594 then (if i.val < 593 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨29, of_decide_eq_true rfl⟩, false)]) else (if i.val < 595 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨69, of_decide_eq_true rfl⟩, false)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)])) else (if i.val < 598 then (if i.val < 597 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)]) else (if i.val < 599 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 616 then (if i.val < 608 then (if i.val < 604 then (if i.val < 602 then (if i.val < 601 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]) else (if i.val < 603 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 606 then (if i.val < 605 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 607 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 612 then (if i.val < 610 then (if i.val < 609 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 611 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])) else (if i.val < 614 then (if i.val < 613 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)]) else (if i.val < 615 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 624 then (if i.val < 620 then (if i.val < 618 then (if i.val < 617 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)]) else (if i.val < 619 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 622 then (if i.val < 621 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 623 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 628 then (if i.val < 626 then (if i.val < 625 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 627 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)])) else (if i.val < 630 then (if i.val < 629 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 631 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 695 then (if i.val < 663 then (if i.val < 647 then (if i.val < 639 then (if i.val < 635 then (if i.val < 633 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 634 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 637 then (if i.val < 636 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)]) else (if i.val < 638 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 643 then (if i.val < 641 then (if i.val < 640 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)]) else (if i.val < 642 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 645 then (if i.val < 644 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false)]) else (if i.val < 646 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 655 then (if i.val < 651 then (if i.val < 649 then (if i.val < 648 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 650 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 653 then (if i.val < 652 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]) else (if i.val < 654 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 659 then (if i.val < 657 then (if i.val < 656 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 658 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 661 then (if i.val < 660 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 662 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 679 then (if i.val < 671 then (if i.val < 667 then (if i.val < 665 then (if i.val < 664 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 666 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 669 then (if i.val < 668 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]) else (if i.val < 670 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 675 then (if i.val < 673 then (if i.val < 672 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 674 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])) else (if i.val < 677 then (if i.val < 676 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 678 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 687 then (if i.val < 683 then (if i.val < 681 then (if i.val < 680 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 682 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 685 then (if i.val < 684 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 686 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 691 then (if i.val < 689 then (if i.val < 688 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 690 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)])) else (if i.val < 693 then (if i.val < 692 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 694 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 727 then (if i.val < 711 then (if i.val < 703 then (if i.val < 699 then (if i.val < 697 then (if i.val < 696 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]) else (if i.val < 698 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 701 then (if i.val < 700 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 702 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 707 then (if i.val < 705 then (if i.val < 704 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 706 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 709 then (if i.val < 708 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]) else (if i.val < 710 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 719 then (if i.val < 715 then (if i.val < 713 then (if i.val < 712 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)]) else (if i.val < 714 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 717 then (if i.val < 716 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 718 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 723 then (if i.val < 721 then (if i.val < 720 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 722 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 725 then (if i.val < 724 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 726 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 743 then (if i.val < 735 then (if i.val < 731 then (if i.val < 729 then (if i.val < 728 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 730 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 733 then (if i.val < 732 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 734 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 739 then (if i.val < 737 then (if i.val < 736 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 738 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])) else (if i.val < 741 then (if i.val < 740 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]) else (if i.val < 742 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 751 then (if i.val < 747 then (if i.val < 745 then (if i.val < 744 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 746 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 749 then (if i.val < 748 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 750 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 755 then (if i.val < 753 then (if i.val < 752 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 754 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 757 then (if i.val < 756 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 758 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 885 then (if i.val < 822 then (if i.val < 790 then (if i.val < 774 then (if i.val < 766 then (if i.val < 762 then (if i.val < 760 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 761 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 764 then (if i.val < 763 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 765 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 770 then (if i.val < 768 then (if i.val < 767 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 769 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 772 then (if i.val < 771 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 773 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 782 then (if i.val < 778 then (if i.val < 776 then (if i.val < 775 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 777 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 780 then (if i.val < 779 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]) else (if i.val < 781 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 786 then (if i.val < 784 then (if i.val < 783 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]) else (if i.val < 785 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 788 then (if i.val < 787 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)]) else (if i.val < 789 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 806 then (if i.val < 798 then (if i.val < 794 then (if i.val < 792 then (if i.val < 791 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 793 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 796 then (if i.val < 795 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 797 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 802 then (if i.val < 800 then (if i.val < 799 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)]) else (if i.val < 801 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 804 then (if i.val < 803 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 805 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 814 then (if i.val < 810 then (if i.val < 808 then (if i.val < 807 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 809 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 812 then (if i.val < 811 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 813 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 818 then (if i.val < 816 then (if i.val < 815 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]) else (if i.val < 817 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 820 then (if i.val < 819 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]) else (if i.val < 821 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 853 then (if i.val < 837 then (if i.val < 829 then (if i.val < 825 then (if i.val < 823 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 824 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 827 then (if i.val < 826 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 828 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 833 then (if i.val < 831 then (if i.val < 830 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]) else (if i.val < 832 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)])) else (if i.val < 835 then (if i.val < 834 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 836 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 845 then (if i.val < 841 then (if i.val < 839 then (if i.val < 838 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 840 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)])) else (if i.val < 843 then (if i.val < 842 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 844 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 849 then (if i.val < 847 then (if i.val < 846 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 848 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)])) else (if i.val < 851 then (if i.val < 850 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]) else (if i.val < 852 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 869 then (if i.val < 861 then (if i.val < 857 then (if i.val < 855 then (if i.val < 854 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]) else (if i.val < 856 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)])) else (if i.val < 859 then (if i.val < 858 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 860 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 865 then (if i.val < 863 then (if i.val < 862 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 864 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)])) else (if i.val < 867 then (if i.val < 866 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 868 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 877 then (if i.val < 873 then (if i.val < 871 then (if i.val < 870 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 872 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 875 then (if i.val < 874 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 876 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 881 then (if i.val < 879 then (if i.val < 878 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 880 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 883 then (if i.val < 882 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 884 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 948 then (if i.val < 916 then (if i.val < 900 then (if i.val < 892 then (if i.val < 888 then (if i.val < 886 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 887 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])) else (if i.val < 890 then (if i.val < 889 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]) else (if i.val < 891 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 896 then (if i.val < 894 then (if i.val < 893 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]) else (if i.val < 895 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])) else (if i.val < 898 then (if i.val < 897 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 899 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 908 then (if i.val < 904 then (if i.val < 902 then (if i.val < 901 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 903 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])) else (if i.val < 906 then (if i.val < 905 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 907 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 912 then (if i.val < 910 then (if i.val < 909 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)]) else (if i.val < 911 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)])) else (if i.val < 914 then (if i.val < 913 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 915 then [(⟨60, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 932 then (if i.val < 924 then (if i.val < 920 then (if i.val < 918 then (if i.val < 917 then [(⟨113, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 919 then [(⟨90, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 922 then (if i.val < 921 then [(⟨22, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 923 then [(⟨39, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 928 then (if i.val < 926 then (if i.val < 925 then [(⟨143, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 927 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 930 then (if i.val < 929 then [(⟨106, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 931 then [(⟨92, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 940 then (if i.val < 936 then (if i.val < 934 then (if i.val < 933 then [(⟨99, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 935 then [(⟨98, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 938 then (if i.val < 937 then [(⟨87, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 939 then [(⟨136, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 944 then (if i.val < 942 then (if i.val < 941 then [(⟨81, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 943 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 946 then (if i.val < 945 then [(⟨112, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 947 then [(⟨88, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 980 then (if i.val < 964 then (if i.val < 956 then (if i.val < 952 then (if i.val < 950 then (if i.val < 949 then [(⟨97, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 951 then [(⟨78, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 954 then (if i.val < 953 then [(⟨123, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 955 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 960 then (if i.val < 958 then (if i.val < 957 then [(⟨24, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 959 then [(⟨4, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 962 then (if i.val < 961 then [(⟨6, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 963 then [(⟨60, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 972 then (if i.val < 968 then (if i.val < 966 then (if i.val < 965 then [(⟨113, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 967 then [(⟨90, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 970 then (if i.val < 969 then [(⟨22, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 971 then [(⟨39, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 976 then (if i.val < 974 then (if i.val < 973 then [(⟨143, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 975 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 978 then (if i.val < 977 then [(⟨106, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 979 then [(⟨92, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 996 then (if i.val < 988 then (if i.val < 984 then (if i.val < 982 then (if i.val < 981 then [(⟨99, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 983 then [(⟨98, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 986 then (if i.val < 985 then [(⟨87, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 987 then [(⟨136, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 992 then (if i.val < 990 then (if i.val < 989 then [(⟨81, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 991 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 994 then (if i.val < 993 then [(⟨112, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 995 then [(⟨88, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1004 then (if i.val < 1000 then (if i.val < 998 then (if i.val < 997 then [(⟨97, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 999 then [(⟨78, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1002 then (if i.val < 1001 then [(⟨123, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1003 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1008 then (if i.val < 1006 then (if i.val < 1005 then [(⟨24, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1007 then [(⟨72, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1010 then (if i.val < 1009 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1011 then [(⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, true)]))))))))))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 149 501 1012 := (.reject ⟨1009, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 4398046511104 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 149 501 1012 := (.reject ⟨237, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 4398046511104 77371252455336267181195264 cert4 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 149 501 1012 := (.reject ⟨238, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 77371252455340665227706368 154742504910672534362390528 cert6 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 149 501 1012 := (.reject ⟨239, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 232113757366013199590096896 1361129467683753853853498429727072845824 cert8 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 149 501 1012 := (.reject ⟨366, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 1361129467683985967610864442926662942720 19342813113834066795298816 cert10 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 149 501 1012 := (.reject ⟨733, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 1361129467684005310423978276993458241536 1208925819614629174706176 cert12 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 149 501 1012 := (.reject ⟨427, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 1361129467684006519349797891622632947712 524288 cert14 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 149 501 1012 := (.reject ⟨428, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 1361129467684006519349797891622633472000 696898287454081973172991196020261297061888 cert16 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 149 501 1012 := (.reject ⟨429, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 698259416921765979692340993911883930533888 44601490397061246283071436545296723011960832 cert18 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 149 501 1012 := (.reject ⟨734, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 45299749813983012262763777539208606942494720 2658455991569831745807614120560689152 cert20 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 149 501 1012 := (.reject ⟨667, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 45299752472439003832595523346822727503183872 340282366920938463463374607431768211456 cert22 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 149 501 1012 := (.reject ⟨735, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 45300092754805924771058986721430159271395328 680564733841876926926749214863536422912 cert24 = true := by
  decide +kernel
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 149 501 1012 := (.reject ⟨725, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 45300773319539766647985913470645022807818240 8796093022208 cert26 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 149 501 1012 := (.reject ⟨726, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 45300773319539766647985913470653818900840448 5070602400912917605986812821504 cert28 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 149 501 1012 := (.reject ⟨727, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 45300773319544837250386826388259805713661952 170141183460469231731687303715884105728 cert30 = true := by
  decide +kernel
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 149 501 1012 := (.reject ⟨1010, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 45300943460728297719618558075563521597767680 134217728 cert32 = true := by
  decide +kernel
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 149 501 1012 := (.reject ⟨135, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 45300943460728297719618558075563521731985408 128 cert34 = true := by
  decide +kernel
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 149 501 1012 := (.reject ⟨29, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 45300943460728297719618558075563521731985536 316912650057057350374175801344 cert36 = true := by
  decide +kernel
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 149 501 1012 := (.reject ⟨1011, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 45300943460728614632268615132913895907786880 4194304 cert38 = true := by
  decide +kernel
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 149 501 1012 := (.reject ⟨72, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 45300943460728614632268615132913895911981184 40564819207303340847894502572032 cert40 = true := by
  decide +kernel
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 149 501 1012 := (.reject ⟨73, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 45300943460769179451475918473761790414553216 549755813888 cert42 = true := by
  decide +kernel
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 149 501 1012 := (.reject ⟨74, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 45300943460769179451475918473762340170367104 309485009821345068724781056 cert44 = true := by
  decide +kernel
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 149 501 1012 := (.reject ⟨75, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 45300943460769179760960928295107408895148160 19807040628566084398385987584 cert46 = true := by
  decide +kernel
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 149 501 1012 := (.reject ⟨76, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 45300943460769199568001556861191807281135744 158456325028528675187087900672 cert48 = true := by
  decide +kernel
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 149 501 1012 := (.reject ⟨77, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 45300943460769358024326585389866994369036416 166153499473114484112975882535043072 cert50 = true := by
  decide +kernel
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 149 501 1012 := (.reject ⟨78, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 45300943626922857497441069502842876904079488 11150372599265311570767859136324180752990208 cert52 = true := by
  decide +kernel
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 149 501 1012 := (.reject ⟨99, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 56451316226188169068208928639167057657069696 2097152 cert54 = true := by
  decide +kernel
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 149 501 1012 := (.reject ⟨100, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 56451316226188169068208928639167057659166848 4951760157141521099596496896 cert56 = true := by
  decide +kernel
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 149 501 1012 := (.reject ⟨195, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 56451316226188174019969085780688157255663744 2199023255552 cert58 = true := by
  decide +kernel
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 149 501 1012 := (.reject ⟨196, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 56451316226188174019969085780690356278919296 2417851639229258349412352 cert60 = true := by
  decide +kernel
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 149 501 1012 := (.reject ⟨197, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 56451316226188174022386937419919614628331648 1267650600228229401496703205376 cert62 = true := by
  decide +kernel
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 149 501 1012 := (.reject ⟨202, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 56451316226189441672987165649321111331537024 1099511627776 cert64 = true := by
  decide +kernel
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 149 501 1012 := (.reject ⟨223, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 56451316226189441672987165649322210843164800 288230376151711744 cert66 = true := by
  decide +kernel
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 149 501 1012 := (.reject ⟨224, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 56451316226189441672987165937552586994876544 144115188075855872 cert68 = true := by
  decide +kernel
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 149 501 1012 := (.reject ⟨227, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 56451316226189441672987166081667775070732416 9007199254740992 cert70 = true := by
  decide +kernel
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 149 501 1012 := (.reject ⟨228, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 56451316226189441672987166090674974325473408 38685626227668133590597632 cert72 = true := by
  decide +kernel
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 149 501 1012 := (.reject ⟨229, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 56451316226189441711672792318343107916071040 1237940039285380274899124224 cert74 = true := by
  decide +kernel
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 149 501 1012 := (.reject ⟨82, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 56451316226189442949612831603723382815195264 70368744177664 cert76 = true := by
  decide +kernel
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 149 501 1012 := (.reject ⟨83, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 56451316226189442949612831603793751559372928 140737488355328 cert78 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 149 501 1012 := (.reject ⟨230, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 56451316226189442949612831603934489047728256 10384593717069655257060992658440192 cert80 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 149 501 1012 := (.reject ⟨246, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 56451316236574036666682486860995481706168448 16777216 cert82 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 149 501 1012 := (.reject ⟨113, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 56451316236574036666682486860995481722945664 1024 cert84 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 149 501 1012 := (.reject ⟨288, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 56451316236574036666682486860995481722946688 4294967296 cert86 = true := by
  decide +kernel
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 149 501 1012 := (.reject ⟨297, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 56451316236574036666682486860995486017913984 2147483648 cert88 = true := by
  decide +kernel
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 149 501 1012 := (.reject ⟨160, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 56451316236574036666682486860995488165397632 4611686018427387904 cert90 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 149 501 1012 := (.reject ⟨95, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 56451316236574036666682491472681506592785536 32768 cert92 = true := by
  decide +kernel
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 149 501 1012 := (.reject ⟨57, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 56451316236574036666682491472681506592818304 16384 cert94 = true := by
  decide +kernel
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 149 501 1012 := (.reject ⟨90, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 56451316236574036666682491472681506592834688 22300745198530623141535718272648361505980416 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 149 501 1012 := (.reject ⟨356, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 78752061435104659808218209745329868098815104 10141204801825835211973894078464 cert99 = true := by
  decide +kernel
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 149 501 1012 := (.reject ⟨357, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 78752061435114801013020035580541841724458112 20769187434139310514121985585315840 cert101 = true := by
  decide +kernel
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 149 501 1012 := (.reject ⟨433, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 78752061455883988447159346094663827041338496 34628435968 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 149 501 1012 := (.reject ⟨455, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 78752061455883988447159346094663861401076864 1342439424 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 149 501 1012 := (.reject ⟨473, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 78752061455883988447159346094663862474818688 1152921504875544576 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 149 501 1012 := (.reject ⟨350, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 78752061455883988447159347247585367081665664 81129638414606681695789273841664 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 149 501 1012 := (.reject ⟨474, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 78752061455965118085573953929281156086809728 18889465931478849552384 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 149 501 1012 := (.reject ⟨378, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 78752061455965118085592843395212634667664512 633825300114114700748620300288 cert114 = true := by
  decide +kernel
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 149 501 1012 := (.reject ⟨380, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 78752061455965751910892957509913383019267200 302252032 cert116 = true := by
  decide +kernel
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 149 501 1012 := (.reject ⟨478, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 78752061455965751910892957509913383052821632 664613997892457936451903530408869888 cert118 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 149 501 1012 := (.reject ⟨170, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 78752062120579749803350893961816913192993920 2596148429267413814265248433307648 cert120 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 149 501 1012 := (.reject ⟨321, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 78752062123175898232618307776082161357603968 17448566784 cert122 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 149 501 1012 := (.reject ⟨172, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 78752062123175898232618307776082178537473152 5575186299632655785383929568162090645192704 cert124 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 149 501 1012 := (.reject ⟨479, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 84327248422808554018002237344244268913968256 42535295865117307932921825929239724032 cert126 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 149 501 1012 := (.reject ⟨506, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 84327290958104419135310170266070197884994688 18446744073978249216 cert128 = true := by
  decide +kernel
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 149 501 1012 := (.reject ⟨362, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 84327290958104419135310188712814271594546304 9223372037123473408 cert130 = true := by
  decide +kernel
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 149 501 1012 := (.reject ⟨508, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 84327290958104419135310197936186308449322112 335806464 cert132 = true := by
  decide +kernel
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 149 501 1012 := (.reject ⟨121, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 84327290958104419135310197936186308516430976 36893488147687800832 cert134 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 149 501 1012 := (.reject ⟨363, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 84327290958104419135310234829674455935534208 2787593149816327892691964784081045456945152 cert136 = true := by
  decide +kernel
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 149 501 1012 := (.reject ⟨535, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 87114884107920747028002199613755501123781760 4835703278458516967522304 cert138 = true := by
  decide +kernel
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 149 501 1012 := (.reject ⟨435, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 87114884107920747032837902892214017822606464 618970019642690137718259712 cert140 = true := by
  decide +kernel
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 149 501 1012 := (.reject ⟨439, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 87114884107920747651807922534904155272168576 9444732965739559124992 cert142 = true := by
  decide +kernel
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 149 501 1012 := (.reject ⟨557, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 87114884107920747651817367267869894562595968 41538374868278621028243970902458368 cert144 = true := by
  decide +kernel
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 149 501 1012 := (.reject ⟨568, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 87114884149459122520095988296113865196356736 5192296858534827628530496597917696 cert146 = true := by
  decide +kernel
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 149 501 1012 := (.reject ⟨609, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 87114884154651419378630815924644361525576832 37778931862957430407168 cert148 = true := by
  decide +kernel
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 149 501 1012 := (.reject ⟨381, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 87114884154651419378668594856507318687286400 137707651072 cert150 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 149 501 1012 := (.reject ⟨651, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 87114884154651419378668594856507456126239872 332306998946228968225951765338783744 cert152 = true := by
  decide +kernel
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 149 501 1012 := (.reject ⟨36, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 87114884486958418324897563082459221196326016 85072214323002907999477567638313762848 cert158 = true := by
  decide +kernel
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 149 501 1012 := (.reject ⟨58, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278631040 85070916248788274292570435014231525408 cert161 = true := by
  decide +kernel
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 149 501 1012 := (.reject ⟨291, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696576 21863142563983427969750514774382668548208 cert174 = true := by
  decide +kernel
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 149 501 1012 := (.reject ⟨937, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 268109933815105987214627842643799834893888112 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 149 501 1012 := (.reject ⟨88, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 265520846076501477671819377354020172149146752 89703972226861002082342244036565532522457712 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 149 501 1012 := (.reject ⟨985, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 265520846076501477671819524927972761825559680 446515895403350972346913588824986726941731440 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 149 501 1012 := (.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨1, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨9, of_decide_eq_true rfl⟩)
(.accept ⟨10, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨18, of_decide_eq_true rfl⟩)
(.accept ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨27, of_decide_eq_true rfl⟩)
(.accept ⟨28, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨36, of_decide_eq_true rfl⟩)
(.accept ⟨37, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨45, of_decide_eq_true rfl⟩)
(.accept ⟨46, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨54, of_decide_eq_true rfl⟩)
(.accept ⟨55, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨63, of_decide_eq_true rfl⟩)
(.accept ⟨64, of_decide_eq_true rfl⟩)))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨245, of_decide_eq_true rfl⟩)
(.accept ⟨246, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨254, of_decide_eq_true rfl⟩)
(.accept ⟨255, of_decide_eq_true rfl⟩)))
(.reject ⟨244, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨263, of_decide_eq_true rfl⟩)
(.accept ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨272, of_decide_eq_true rfl⟩)
(.accept ⟨273, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨281, of_decide_eq_true rfl⟩)
(.accept ⟨282, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨290, of_decide_eq_true rfl⟩)
(.accept ⟨291, of_decide_eq_true rfl⟩))))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨6, of_decide_eq_true rfl⟩)
(.accept ⟨15, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨33, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨42, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨69, of_decide_eq_true rfl⟩))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨251, of_decide_eq_true rfl⟩)
(.accept ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨244, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨269, of_decide_eq_true rfl⟩)
(.accept ⟨278, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨287, of_decide_eq_true rfl⟩)
(.accept ⟨296, of_decide_eq_true rfl⟩)))))))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨3, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨11, of_decide_eq_true rfl⟩)
(.accept ⟨12, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨21, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨29, of_decide_eq_true rfl⟩)
(.accept ⟨30, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨38, of_decide_eq_true rfl⟩)
(.accept ⟨39, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨47, of_decide_eq_true rfl⟩)
(.accept ⟨48, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨56, of_decide_eq_true rfl⟩)
(.accept ⟨57, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨65, of_decide_eq_true rfl⟩)
(.accept ⟨66, of_decide_eq_true rfl⟩)))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨247, of_decide_eq_true rfl⟩)
(.accept ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨256, of_decide_eq_true rfl⟩)
(.accept ⟨257, of_decide_eq_true rfl⟩)))
(.reject ⟨244, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨265, of_decide_eq_true rfl⟩)
(.accept ⟨266, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨274, of_decide_eq_true rfl⟩)
(.accept ⟨275, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨283, of_decide_eq_true rfl⟩)
(.accept ⟨284, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨292, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨7, of_decide_eq_true rfl⟩)
(.accept ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨34, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.accept ⟨52, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨61, of_decide_eq_true rfl⟩)
(.accept ⟨70, of_decide_eq_true rfl⟩))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨252, of_decide_eq_true rfl⟩)
(.accept ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨244, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨270, of_decide_eq_true rfl⟩)
(.accept ⟨279, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨288, of_decide_eq_true rfl⟩)
(.accept ⟨297, of_decide_eq_true rfl⟩)))))))
(.reject ⟨323, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.reject ⟨206, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨81, of_decide_eq_true rfl⟩)
(.accept ⟨82, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨90, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.accept ⟨100, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨109, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨117, of_decide_eq_true rfl⟩)
(.accept ⟨118, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨127, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨135, of_decide_eq_true rfl⟩)
(.accept ⟨136, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨144, of_decide_eq_true rfl⟩)
(.accept ⟨145, of_decide_eq_true rfl⟩)))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨162, of_decide_eq_true rfl⟩)
(.accept ⟨163, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨171, of_decide_eq_true rfl⟩)
(.accept ⟨172, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.accept ⟨181, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨191, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨200, of_decide_eq_true rfl⟩)
(.accept ⟨201, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨209, of_decide_eq_true rfl⟩)
(.accept ⟨210, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨218, of_decide_eq_true rfl⟩)
(.accept ⟨219, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨227, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨96, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨105, of_decide_eq_true rfl⟩)
(.accept ⟨114, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨132, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨141, of_decide_eq_true rfl⟩)
(.accept ⟨150, of_decide_eq_true rfl⟩))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨168, of_decide_eq_true rfl⟩)
(.accept ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨188, of_decide_eq_true rfl⟩)
(.accept ⟨197, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨215, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨224, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩)))))))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨84, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨92, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨101, of_decide_eq_true rfl⟩)
(.accept ⟨102, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨119, of_decide_eq_true rfl⟩)
(.accept ⟨120, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨128, of_decide_eq_true rfl⟩)
(.accept ⟨129, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨137, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.accept ⟨147, of_decide_eq_true rfl⟩)))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨164, of_decide_eq_true rfl⟩)
(.accept ⟨165, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨173, of_decide_eq_true rfl⟩)
(.accept ⟨174, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨182, of_decide_eq_true rfl⟩)
(.accept ⟨183, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨193, of_decide_eq_true rfl⟩)
(.accept ⟨194, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨202, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨211, of_decide_eq_true rfl⟩)
(.accept ⟨212, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨221, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨230, of_decide_eq_true rfl⟩))))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨88, of_decide_eq_true rfl⟩)
(.accept ⟨97, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨115, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨124, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨142, of_decide_eq_true rfl⟩)
(.accept ⟨151, of_decide_eq_true rfl⟩))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨169, of_decide_eq_true rfl⟩)
(.accept ⟨178, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨189, of_decide_eq_true rfl⟩)
(.accept ⟨198, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.accept ⟨216, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨234, of_decide_eq_true rfl⟩)))))))
(.reject ⟨323, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.reject ⟨245, of_decide_eq_true rfl⟩)))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨308, of_decide_eq_true rfl⟩)
(.accept ⟨309, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨317, of_decide_eq_true rfl⟩)
(.accept ⟨318, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨405, of_decide_eq_true rfl⟩)
(.accept ⟨406, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨414, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨314, of_decide_eq_true rfl⟩)
(.accept ⟨323, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨411, of_decide_eq_true rfl⟩)
(.accept ⟨420, of_decide_eq_true rfl⟩)))))
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨326, of_decide_eq_true rfl⟩)
(.accept ⟨327, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨426, of_decide_eq_true rfl⟩)
(.accept ⟨427, of_decide_eq_true rfl⟩)))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.accept ⟨333, of_decide_eq_true rfl⟩)
(.accept ⟨433, of_decide_eq_true rfl⟩))))))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨310, of_decide_eq_true rfl⟩)
(.accept ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨319, of_decide_eq_true rfl⟩)
(.accept ⟨320, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨407, of_decide_eq_true rfl⟩)
(.accept ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨416, of_decide_eq_true rfl⟩)
(.accept ⟨417, of_decide_eq_true rfl⟩))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨315, of_decide_eq_true rfl⟩)
(.accept ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨412, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩)))))
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨328, of_decide_eq_true rfl⟩)
(.accept ⟨329, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨428, of_decide_eq_true rfl⟩)
(.accept ⟨429, of_decide_eq_true rfl⟩)))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.accept ⟨334, of_decide_eq_true rfl⟩)
(.accept ⟨434, of_decide_eq_true rfl⟩))))))
(.reject ⟨323, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.reject ⟨242, of_decide_eq_true rfl⟩))
(.reject ⟨206, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨336, of_decide_eq_true rfl⟩)
(.accept ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨345, of_decide_eq_true rfl⟩)
(.accept ⟨346, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨354, of_decide_eq_true rfl⟩)
(.accept ⟨355, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨363, of_decide_eq_true rfl⟩)
(.accept ⟨364, of_decide_eq_true rfl⟩))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨342, of_decide_eq_true rfl⟩)
(.accept ⟨351, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨360, of_decide_eq_true rfl⟩)
(.accept ⟨369, of_decide_eq_true rfl⟩)))))
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨372, of_decide_eq_true rfl⟩)
(.accept ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨382, of_decide_eq_true rfl⟩)
(.accept ⟨383, of_decide_eq_true rfl⟩)))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨379, of_decide_eq_true rfl⟩)
(.accept ⟨389, of_decide_eq_true rfl⟩))))))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨338, of_decide_eq_true rfl⟩)
(.accept ⟨339, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨347, of_decide_eq_true rfl⟩)
(.accept ⟨348, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨356, of_decide_eq_true rfl⟩)
(.accept ⟨357, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨365, of_decide_eq_true rfl⟩)
(.accept ⟨366, of_decide_eq_true rfl⟩))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨352, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨361, of_decide_eq_true rfl⟩)
(.accept ⟨370, of_decide_eq_true rfl⟩)))))
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨374, of_decide_eq_true rfl⟩)
(.accept ⟨375, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨384, of_decide_eq_true rfl⟩)
(.accept ⟨385, of_decide_eq_true rfl⟩)))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨380, of_decide_eq_true rfl⟩)
(.accept ⟨390, of_decide_eq_true rfl⟩))))))
(.reject ⟨323, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨203, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨392, of_decide_eq_true rfl⟩)
(.accept ⟨393, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.accept ⟨402, of_decide_eq_true rfl⟩)))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨394, of_decide_eq_true rfl⟩)
(.accept ⟨395, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.accept ⟨403, of_decide_eq_true rfl⟩)))
(.reject ⟨323, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))))))
(.reject ⟨245, of_decide_eq_true rfl⟩)))
(.reject ⟨243, of_decide_eq_true rfl⟩)))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.accept ⟨72, of_decide_eq_true rfl⟩)
(.accept ⟨75, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.accept ⟨299, of_decide_eq_true rfl⟩)
(.accept ⟨302, of_decide_eq_true rfl⟩)))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.accept ⟨73, of_decide_eq_true rfl⟩)
(.accept ⟨76, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.accept ⟨300, of_decide_eq_true rfl⟩)
(.accept ⟨303, of_decide_eq_true rfl⟩)))
(.reject ⟨323, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.reject ⟨562, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨305, of_decide_eq_true rfl⟩))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.accept ⟨79, of_decide_eq_true rfl⟩)
(.accept ⟨306, of_decide_eq_true rfl⟩))
(.reject ⟨323, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩))))))
(.reject ⟨206, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.accept ⟨153, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.accept ⟨236, of_decide_eq_true rfl⟩)
(.accept ⟨239, of_decide_eq_true rfl⟩)))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.accept ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨157, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.accept ⟨237, of_decide_eq_true rfl⟩)
(.accept ⟨240, of_decide_eq_true rfl⟩)))
(.reject ⟨323, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.reject ⟨562, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.accept ⟨242, of_decide_eq_true rfl⟩))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.accept ⟨160, of_decide_eq_true rfl⟩)
(.accept ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨323, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩))))))
(.reject ⟨245, of_decide_eq_true rfl⟩)))
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨559, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨423, of_decide_eq_true rfl⟩)
(.accept ⟨424, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨244, of_decide_eq_true rfl⟩)))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨204, of_decide_eq_true rfl⟩)))
(.reject ⟨561, of_decide_eq_true rfl⟩))))
(.reject ⟨225, of_decide_eq_true rfl⟩)))
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨655, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨657, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨661, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨437, of_decide_eq_true rfl⟩)
(.accept ⟨438, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨446, of_decide_eq_true rfl⟩)
(.accept ⟨447, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨455, of_decide_eq_true rfl⟩)
(.accept ⟨456, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨464, of_decide_eq_true rfl⟩)
(.accept ⟨465, of_decide_eq_true rfl⟩))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨452, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨461, of_decide_eq_true rfl⟩)
(.accept ⟨470, of_decide_eq_true rfl⟩)))))
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨476, of_decide_eq_true rfl⟩)
(.accept ⟨477, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨486, of_decide_eq_true rfl⟩)
(.accept ⟨487, of_decide_eq_true rfl⟩)))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨493, of_decide_eq_true rfl⟩))))))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨439, of_decide_eq_true rfl⟩)
(.accept ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨448, of_decide_eq_true rfl⟩)
(.accept ⟨449, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨457, of_decide_eq_true rfl⟩)
(.accept ⟨458, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨466, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨444, of_decide_eq_true rfl⟩)
(.accept ⟨453, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨462, of_decide_eq_true rfl⟩)
(.accept ⟨471, of_decide_eq_true rfl⟩)))))
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨479, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨488, of_decide_eq_true rfl⟩)
(.accept ⟨489, of_decide_eq_true rfl⟩)))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩))))))
(.reject ⟨323, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨473, of_decide_eq_true rfl⟩)
(.accept ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨562, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨561, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩)))
(.reject ⟨640, of_decide_eq_true rfl⟩))
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨215, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨206, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨186, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨210, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨399, of_decide_eq_true rfl⟩)
(.accept ⟨400, of_decide_eq_true rfl⟩)))))
(.reject ⟨323, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.reject ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨226, of_decide_eq_true rfl⟩)))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨217, of_decide_eq_true rfl⟩)))))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.split ⟨2, of_decide_eq_true rfl⟩
(.reject ⟨153, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨206, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨544, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨559, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨496, of_decide_eq_true rfl⟩)
(.accept ⟨497, of_decide_eq_true rfl⟩))
(.reject ⟨640, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.accept ⟨499, of_decide_eq_true rfl⟩)))
(.reject ⟨561, of_decide_eq_true rfl⟩)))))))))))))))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨670, of_decide_eq_true rfl⟩))
(.reject ⟨663, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨52, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 622332769252991447936391017290346545921246336 89703972226861002082493212190064771492883056 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 149 501 1012 := (.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨388, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨389, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨4, of_decide_eq_true rfl⟩)
(.accept ⟨5, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨13, of_decide_eq_true rfl⟩)
(.accept ⟨14, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨22, of_decide_eq_true rfl⟩)
(.accept ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨31, of_decide_eq_true rfl⟩)
(.accept ⟨32, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨40, of_decide_eq_true rfl⟩)
(.accept ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨50, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨58, of_decide_eq_true rfl⟩)
(.accept ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨68, of_decide_eq_true rfl⟩)))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨249, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨258, of_decide_eq_true rfl⟩)
(.accept ⟨259, of_decide_eq_true rfl⟩)))
(.reject ⟨244, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨267, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨276, of_decide_eq_true rfl⟩)
(.accept ⟨277, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨285, of_decide_eq_true rfl⟩)
(.accept ⟨286, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨294, of_decide_eq_true rfl⟩)
(.accept ⟨295, of_decide_eq_true rfl⟩))))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨8, of_decide_eq_true rfl⟩)
(.accept ⟨17, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨26, of_decide_eq_true rfl⟩)
(.accept ⟨35, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨44, of_decide_eq_true rfl⟩)
(.accept ⟨53, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.accept ⟨71, of_decide_eq_true rfl⟩))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨253, of_decide_eq_true rfl⟩)
(.accept ⟨262, of_decide_eq_true rfl⟩))
(.reject ⟨244, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨271, of_decide_eq_true rfl⟩)
(.accept ⟨280, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨289, of_decide_eq_true rfl⟩)
(.accept ⟨298, of_decide_eq_true rfl⟩)))))))
(.reject ⟨206, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨85, of_decide_eq_true rfl⟩)
(.accept ⟨86, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨94, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨103, of_decide_eq_true rfl⟩)
(.accept ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨112, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨122, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨130, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨139, of_decide_eq_true rfl⟩)
(.accept ⟨140, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨148, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩)))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨166, of_decide_eq_true rfl⟩)
(.accept ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨176, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨195, of_decide_eq_true rfl⟩)
(.accept ⟨196, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨204, of_decide_eq_true rfl⟩)
(.accept ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨213, of_decide_eq_true rfl⟩)
(.accept ⟨214, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨223, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨231, of_decide_eq_true rfl⟩)
(.accept ⟨232, of_decide_eq_true rfl⟩))))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨89, of_decide_eq_true rfl⟩)
(.accept ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨107, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨125, of_decide_eq_true rfl⟩)
(.accept ⟨134, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨143, of_decide_eq_true rfl⟩)
(.accept ⟨152, of_decide_eq_true rfl⟩))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨170, of_decide_eq_true rfl⟩)
(.accept ⟨179, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨190, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨208, of_decide_eq_true rfl⟩)
(.accept ⟨217, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨226, of_decide_eq_true rfl⟩)
(.accept ⟨235, of_decide_eq_true rfl⟩)))))))
(.reject ⟨245, of_decide_eq_true rfl⟩)))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨312, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨321, of_decide_eq_true rfl⟩)
(.accept ⟨322, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨409, of_decide_eq_true rfl⟩)
(.accept ⟨410, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨418, of_decide_eq_true rfl⟩)
(.accept ⟨419, of_decide_eq_true rfl⟩))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨316, of_decide_eq_true rfl⟩)
(.accept ⟨325, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨413, of_decide_eq_true rfl⟩)
(.accept ⟨422, of_decide_eq_true rfl⟩)))))
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨330, of_decide_eq_true rfl⟩)
(.accept ⟨331, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨430, of_decide_eq_true rfl⟩)
(.accept ⟨431, of_decide_eq_true rfl⟩)))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.accept ⟨335, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩))))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨7, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.accept ⟨332, of_decide_eq_true rfl⟩)
(.accept ⟨432, of_decide_eq_true rfl⟩))))
(.reject ⟨8, of_decide_eq_true rfl⟩)))
(.reject ⟨6, of_decide_eq_true rfl⟩)))
(.reject ⟨242, of_decide_eq_true rfl⟩))
(.reject ⟨206, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨340, of_decide_eq_true rfl⟩)
(.accept ⟨341, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨349, of_decide_eq_true rfl⟩)
(.accept ⟨350, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨358, of_decide_eq_true rfl⟩)
(.accept ⟨359, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨367, of_decide_eq_true rfl⟩)
(.accept ⟨368, of_decide_eq_true rfl⟩))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨353, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨362, of_decide_eq_true rfl⟩)
(.accept ⟨371, of_decide_eq_true rfl⟩)))))
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨376, of_decide_eq_true rfl⟩)
(.accept ⟨377, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨386, of_decide_eq_true rfl⟩)
(.accept ⟨387, of_decide_eq_true rfl⟩)))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨381, of_decide_eq_true rfl⟩)
(.accept ⟨391, of_decide_eq_true rfl⟩))))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨203, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨396, of_decide_eq_true rfl⟩)
(.accept ⟨397, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.accept ⟨404, of_decide_eq_true rfl⟩)))))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨7, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨378, of_decide_eq_true rfl⟩)
(.accept ⟨388, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨203, of_decide_eq_true rfl⟩)
(.accept ⟨398, of_decide_eq_true rfl⟩)))))
(.reject ⟨8, of_decide_eq_true rfl⟩)))
(.reject ⟨6, of_decide_eq_true rfl⟩)))
(.reject ⟨245, of_decide_eq_true rfl⟩)))
(.reject ⟨243, of_decide_eq_true rfl⟩)))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.accept ⟨74, of_decide_eq_true rfl⟩)
(.accept ⟨77, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.accept ⟨301, of_decide_eq_true rfl⟩)
(.accept ⟨304, of_decide_eq_true rfl⟩)))
(.reject ⟨562, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨307, of_decide_eq_true rfl⟩)))))
(.reject ⟨206, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.accept ⟨155, of_decide_eq_true rfl⟩)
(.accept ⟨158, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.accept ⟨238, of_decide_eq_true rfl⟩)
(.accept ⟨241, of_decide_eq_true rfl⟩)))
(.reject ⟨562, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.accept ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩)))))
(.reject ⟨245, of_decide_eq_true rfl⟩)))
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨559, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨425, of_decide_eq_true rfl⟩)
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨244, of_decide_eq_true rfl⟩)))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨204, of_decide_eq_true rfl⟩)))
(.reject ⟨561, of_decide_eq_true rfl⟩))))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩)))
(.reject ⟨157, of_decide_eq_true rfl⟩))
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨655, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨657, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨661, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨441, of_decide_eq_true rfl⟩)
(.accept ⟨442, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨450, of_decide_eq_true rfl⟩)
(.accept ⟨451, of_decide_eq_true rfl⟩)))
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨459, of_decide_eq_true rfl⟩)
(.accept ⟨460, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨468, of_decide_eq_true rfl⟩)
(.accept ⟨469, of_decide_eq_true rfl⟩))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨454, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨472, of_decide_eq_true rfl⟩)))))
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨480, of_decide_eq_true rfl⟩)
(.accept ⟨481, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨490, of_decide_eq_true rfl⟩)
(.accept ⟨491, of_decide_eq_true rfl⟩)))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩))))))
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨475, of_decide_eq_true rfl⟩)
(.reject ⟨562, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨561, of_decide_eq_true rfl⟩)))))
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨7, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨482, of_decide_eq_true rfl⟩)
(.accept ⟨492, of_decide_eq_true rfl⟩))
(.reject ⟨226, of_decide_eq_true rfl⟩))))
(.reject ⟨8, of_decide_eq_true rfl⟩)))
(.reject ⟨6, of_decide_eq_true rfl⟩)))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.split ⟨2, of_decide_eq_true rfl⟩
(.reject ⟨153, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨498, of_decide_eq_true rfl⟩)
(.reject ⟨561, of_decide_eq_true rfl⟩)))
(.reject ⟨8, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨640, of_decide_eq_true rfl⟩))
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨210, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨207, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨213, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨215, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨203, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨206, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.accept ⟨401, of_decide_eq_true rfl⟩)
(.reject ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))))))
(.reject ⟨8, of_decide_eq_true rfl⟩))
(.reject ⟨6, of_decide_eq_true rfl⟩)))
(.reject ⟨157, of_decide_eq_true rfl⟩))
(.reject ⟨211, of_decide_eq_true rfl⟩))))))
(.reject ⟨665, of_decide_eq_true rfl⟩))
(.reject ⟨662, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩)))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 622332769252991447936542133017798374568084608 89703972226861002082342096462612942846044784 cert201 = true := by
  decide +kernel
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 149 501 1012 := .split ⟨77, of_decide_eq_true rfl⟩ cert200 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 622332769252991447936391017290346545921246336 89703972226861002082342096462612942846044784 cert199 = true := by
  exact Certificate.checkMask_split projection candidates clauses 622332769252991447936391017290346545921246336 89703972226861002082342096462612942846044784 622332769252991447936542133017798374568084608 89703972226861002082493212190064771492883056 ⟨77, of_decide_eq_true rfl⟩ cert200 cert201 (by decide +kernel) checked200 checked201
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 149 501 1012 := .split ⟨148, of_decide_eq_true rfl⟩ cert198 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 265520846076501477671819524927972761825559680 89703972226861002082342096462612942846044784 cert197 = true := by
  exact Certificate.checkMask_split projection candidates clauses 265520846076501477671819524927972761825559680 89703972226861002082342096462612942846044784 622332769252991447936391017290346545921246336 446515895403350972346913588824986726941731440 ⟨148, of_decide_eq_true rfl⟩ cert198 cert199 (by decide +kernel) checked198 checked199
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 149 501 1012 := .split ⟨67, of_decide_eq_true rfl⟩ cert196 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 265520846076501477671819377354020172149146752 89703972226861002082342096462612942846044784 cert195 = true := by
  exact Certificate.checkMask_split projection candidates clauses 265520846076501477671819377354020172149146752 89703972226861002082342096462612942846044784 265520846076501477671819524927972761825559680 89703972226861002082342244036565532522457712 ⟨67, of_decide_eq_true rfl⟩ cert196 cert197 (by decide +kernel) checked196 checked197
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 149 501 1012 := .split ⟨147, of_decide_eq_true rfl⟩ cert194 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 89703972226861002082342096462612942846044784 cert193 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 89703972226861002082342096462612942846044784 265520846076501477671819377354020172149146752 268109933815105987214627842643799834893888112 ⟨147, of_decide_eq_true rfl⟩ cert194 cert195 (by decide +kernel) checked194 checked195
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 149 501 1012 := (.reject ⟨760, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 87463333631983533526120126770843410749834368 89355523083133961095755600864602812197513840 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 149 501 1012 := .split ⟨138, of_decide_eq_true rfl⟩ cert193 cert202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 89355523083133961095755600864602812197513840 cert192 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 89355523083133961095755600864602812197513840 87463333631983533526120126770843410749834368 89703972226861002082342096462612942846044784 ⟨138, of_decide_eq_true rfl⟩ cert193 cert202 (by decide +kernel) checked193 checked202
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 149 501 1012 := (.reject ⟨750, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 87201996774188252786180255072335812763436160 89268410797202200849108976965100279535381104 cert203 = true := by
  decide +kernel
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 149 501 1012 := .split ⟨136, of_decide_eq_true rfl⟩ cert192 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 89268410797202200849108976965100279535381104 cert191 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 89268410797202200849108976965100279535381104 87201996774188252786180255072335812763436160 89355523083133961095755600864602812197513840 ⟨136, of_decide_eq_true rfl⟩ cert192 cert203 (by decide +kernel) checked192 checked203
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 149 501 1012 := (.reject ⟨714, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 87114884488905529646850484626399592142455936 89268410796553163741792123511533967494228592 cert204 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 149 501 1012 := .split ⟨109, of_decide_eq_true rfl⟩ cert191 cert204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 89268410796553163741792123511533967494228592 cert190 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 89268410796553163741792123511533967494228592 87114884488905529646850484626399592142455936 89268410797202200849108976965100279535381104 ⟨109, of_decide_eq_true rfl⟩ cert191 cert204 (by decide +kernel) checked191 checked204
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 149 501 1012 := (.reject ⟨712, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101311616 89268410796553163741792123511533967494220400 cert205 = true := by
  decide +kernel
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 149 501 1012 := .split ⟨13, of_decide_eq_true rfl⟩ cert190 cert205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 89268410796553163741792123511533967494220400 cert189 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 89268410796553163741792123511533967494220400 87114884488256492539533631172833280101311616 89268410796553163741792123511533967494228592 ⟨13, of_decide_eq_true rfl⟩ cert190 cert205 (by decide +kernel) checked190 checked205
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 149 501 1012 := (.reject ⟨674, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 87114895122080458818860614403289762344060032 89268400162729197462465140281077485251463792 cert206 = true := by
  decide +kernel
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 149 501 1012 := .split ⟨123, of_decide_eq_true rfl⟩ cert189 cert206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 89268400162729197462465140281077485251463792 cert188 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 89268400162729197462465140281077485251463792 87114895122080458818860614403289762344060032 89268410796553163741792123511533967494220400 ⟨123, of_decide_eq_true rfl⟩ cert189 cert206 (by decide +kernel) checked189 checked206
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 149 501 1012 := (.reject ⟨648, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 87114884488256502443053945455875479294297216 89268400162729187558944825998035286058470000 cert207 = true := by
  decide +kernel
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 149 501 1012 := .split ⟨93, of_decide_eq_true rfl⟩ cert188 cert207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 89268400162729187558944825998035286058470000 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 89268400162729187558944825998035286058470000 87114884488256502443053945455875479294297216 89268400162729197462465140281077485251463792 ⟨93, of_decide_eq_true rfl⟩ cert188 cert207 (by decide +kernel) checked188 checked207
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 149 501 1012 := (.reject ⟨632, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 87114884571333242276090873229321221368824960 89268400079652437822387583941547344790948464 cert208 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 149 501 1012 := .split ⟨116, of_decide_eq_true rfl⟩ cert187 cert208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 89268400079652437822387583941547344790948464 cert186 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 89268400079652437822387583941547344790948464 87114884571333242276090873229321221368824960 89268400162729187558944825998035286058470000 ⟨116, of_decide_eq_true rfl⟩ cert187 cert208 (by decide +kernel) checked187 checked208
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 149 501 1012 := (.reject ⟨526, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 87114884488256571767696145437170873645253760 89268400079652358594225069677209751246998128 cert209 = true := by
  decide +kernel
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 149 501 1012 := .split ⟨96, of_decide_eq_true rfl⟩ cert186 cert209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 89268400079652358594225069677209751246998128 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 89268400079652358594225069677209751246998128 87114884488256571767696145437170873645253760 89268400079652437822387583941547344790948464 ⟨96, of_decide_eq_true rfl⟩ cert186 cert209 (by decide +kernel) checked186 checked209
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 149 501 1012 := (.reject ⟨489, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 87114884488256495015413709743593829899551872 89268400079652356118344991106449201448749680 cert210 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 149 501 1012 := .split ⟨91, of_decide_eq_true rfl⟩ cert185 cert210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 89268400079652356118344991106449201448749680 cert184 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 89268400079652356118344991106449201448749680 87114884488256495015413709743593829899551872 89268400079652358594225069677209751246998128 ⟨91, of_decide_eq_true rfl⟩ cert185 cert210 (by decide +kernel) checked185 checked210
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 149 501 1012 := (.reject ⟨460, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 87158440631222372662856943122584546432369792 89224843936686475995021679156697935117683312 cert211 = true := by
  decide +kernel
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 149 501 1012 := .split ⟨135, of_decide_eq_true rfl⟩ cert184 cert211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 89224843936686475995021679156697935117683312 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 89224843936686475995021679156697935117683312 87158440631222372662856943122584546432369792 89268400079652356118344991106449201448749680 ⟨135, of_decide_eq_true rfl⟩ cert184 cert211 (by decide +kernel) checked184 checked211
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 149 501 1012 := (.reject ⟨34, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303936 89224843936686475995021679156697935117682800 cert212 = true := by
  decide +kernel
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 149 501 1012 := .split ⟨9, of_decide_eq_true rfl⟩ cert183 cert212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 89224843936686475995021679156697935117682800 cert182 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 89224843936686475995021679156697935117682800 87114884488256492539533631172833280101303936 89224843936686475995021679156697935117683312 ⟨9, of_decide_eq_true rfl⟩ cert183 cert212 (by decide +kernel) checked183 checked212
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 149 501 1012 := (.reject ⟨426, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280102352000 89224843936686475995021679156697935116634224 cert213 = true := by
  decide +kernel
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 149 501 1012 := .split ⟨20, of_decide_eq_true rfl⟩ cert182 cert213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 89224843936686475995021679156697935116634224 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 89224843936686475995021679156697935116634224 87114884488256492539533631172833280102352000 89224843936686475995021679156697935117682800 ⟨20, of_decide_eq_true rfl⟩ cert182 cert213 (by decide +kernel) checked182 checked213
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 149 501 1012 := (.reject ⟨148, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 176317865282378985105676504263426726125225088 21863142563983428878806066104489092712560 cert214 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 149 501 1012 := .split ⟨146, of_decide_eq_true rfl⟩ cert181 cert214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 21863142563983428878806066104489092712560 cert180 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 21863142563983428878806066104489092712560 176317865282378985105676504263426726125225088 89224843936686475995021679156697935116634224 ⟨146, of_decide_eq_true rfl⟩ cert181 cert214 (by decide +kernel) checked181 checked214
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 149 501 1012 := (.reject ⟨408, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 87114884488256492540138094082640594688656512 21863142563983428274343156297174505359472 cert215 = true := by
  decide +kernel
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 149 501 1012 := .split ⟨79, of_decide_eq_true rfl⟩ cert180 cert215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 21863142563983428274343156297174505359472 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 21863142563983428274343156297174505359472 87114884488256492540138094082640594688656512 21863142563983428878806066104489092712560 ⟨79, of_decide_eq_true rfl⟩ cert180 cert215 (by decide +kernel) checked180 checked215
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 149 501 1012 := (.reject ⟨371, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 87114884488256492539538353539316149746517120 21863142563983428269620789814304860145776 cert216 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 149 501 1012 := .split ⟨72, of_decide_eq_true rfl⟩ cert179 cert216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 21863142563983428269620789814304860145776 cert178 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 21863142563983428269620789814304860145776 87114884488256492539538353539316149746517120 21863142563983428274343156297174505359472 ⟨72, of_decide_eq_true rfl⟩ cert179 cert216 (by decide +kernel) checked179 checked216
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 149 501 1012 := (.reject ⟨396, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 87114884488256492539835862627736937394979968 21863142563983427967389334910647566469232 cert217 = true := by
  decide +kernel
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 149 501 1012 := .split ⟨78, of_decide_eq_true rfl⟩ cert178 cert217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 21863142563983427967389334910647566469232 cert177 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 21863142563983427967389334910647566469232 87114884488256492539835862627736937394979968 21863142563983428269620789814304860145776 ⟨78, of_decide_eq_true rfl⟩ cert178 cert217 (by decide +kernel) checked178 checked217
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 149 501 1012 := (.reject ⟨314, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 87114884488256492539533631173959180008146048 21863142563983427967389333784747659626608 cert218 = true := by
  decide +kernel
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 149 501 1012 := .split ⟨50, of_decide_eq_true rfl⟩ cert177 cert218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 21863142563983427967389333784747659626608 cert176 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 21863142563983427967389333784747659626608 87114884488256492539533631173959180008146048 21863142563983427967389334910647566469232 ⟨50, of_decide_eq_true rfl⟩ cert177 cert218 (by decide +kernel) checked177 checked218
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 149 501 1012 := (.reject ⟨318, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 87114884488256492539533631175085079914988672 21863142563983427967389331532947845941360 cert219 = true := by
  decide +kernel
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 149 501 1012 := .split ⟨51, of_decide_eq_true rfl⟩ cert176 cert219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 87114884488256492539533631172833280101303424 21863142563983427967389331532947845941360 cert175 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539533631172833280101303424 21863142563983427967389331532947845941360 87114884488256492539533631175085079914988672 21863142563983427967389333784747659626608 ⟨51, of_decide_eq_true rfl⟩ cert176 cert219 (by decide +kernel) checked176 checked219
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 149 501 1012 := .split ⟨71, of_decide_eq_true rfl⟩ cert174 cert175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696576 21863142563983427967389331532947845941360 cert173 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539531269989591845278696576 21863142563983427967389331532947845941360 87114884488256492539533631172833280101303424 21863142563983427969750514774382668548208 ⟨71, of_decide_eq_true rfl⟩ cert174 cert175 (by decide +kernel) checked174 checked175
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 149 501 1012 := (.reject ⟨328, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 87114884488256492539531270061649439316624512 21863142563983427967389259475353808013424 cert220 = true := by
  decide +kernel
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 149 501 1012 := .split ⟨56, of_decide_eq_true rfl⟩ cert173 cert220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696576 21863142563983427967389259475353808013424 cert172 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539531269989591845278696576 21863142563983427967389259475353808013424 87114884488256492539531270061649439316624512 21863142563983427967389331532947845941360 ⟨56, of_decide_eq_true rfl⟩ cert173 cert220 (by decide +kernel) checked173 checked220
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 149 501 1012 := (.reject ⟨320, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 87114884488256492539531269994095444906067072 21863142563983427967389254971754180642928 cert221 = true := by
  decide +kernel
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 149 501 1012 := .split ⟨52, of_decide_eq_true rfl⟩ cert172 cert221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696576 21863142563983427967389254971754180642928 cert171 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539531269989591845278696576 21863142563983427967389254971754180642928 87114884488256492539531269994095444906067072 21863142563983427967389259475353808013424 ⟨52, of_decide_eq_true rfl⟩ cert172 cert221 (by decide +kernel) checked172 checked221
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 149 501 1012 := (.reject ⟨279, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 87114884488256492539531860285402203984348288 21863142563983427966798959161395474991216 cert222 = true := by
  decide +kernel
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 149 501 1012 := .split ⟨69, of_decide_eq_true rfl⟩ cert171 cert222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696576 21863142563983427966798959161395474991216 cert170 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539531269989591845278696576 21863142563983427966798959161395474991216 87114884488256492539531860285402203984348288 21863142563983427967389254971754180642928 ⟨69, of_decide_eq_true rfl⟩ cert171 cert222 (by decide +kernel) checked171 checked222
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 149 501 1012 := (.reject ⟨231, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 87114884488418751816360483352983423288984704 21863142401724151137585595769817464703088 cert223 = true := by
  decide +kernel
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 149 501 1012 := .split ⟨107, of_decide_eq_true rfl⟩ cert170 cert223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696576 21863142401724151137585595769817464703088 cert169 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539531269989591845278696576 21863142401724151137585595769817464703088 87114884488418751816360483352983423288984704 21863142563983427966798959161395474991216 ⟨107, of_decide_eq_true rfl⟩ cert170 cert223 (by decide +kernel) checked170 checked223
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 149 501 1012 := (.reject ⟨16, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696592 21863142401724151137585595769817464703072 cert224 = true := by
  decide +kernel
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 149 501 1012 := .split ⟨4, of_decide_eq_true rfl⟩ cert169 cert224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696576 21863142401724151137585595769817464703072 cert168 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539531269989591845278696576 21863142401724151137585595769817464703072 87114884488256492539531269989591845278696592 21863142401724151137585595769817464703088 ⟨4, of_decide_eq_true rfl⟩ cert169 cert224 (by decide +kernel) checked169 checked224
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 149 501 1012 := (.reject ⟨169, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989627029650785408 21863142401724151137585595734633092614240 cert225 = true := by
  decide +kernel
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 149 501 1012 := .split ⟨45, of_decide_eq_true rfl⟩ cert168 cert225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696576 21863142401724151137585595734633092614240 cert167 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539531269989591845278696576 21863142401724151137585595734633092614240 87114884488256492539531269989627029650785408 21863142401724151137585595769817464703072 ⟨45, of_decide_eq_true rfl⟩ cert168 cert225 (by decide +kernel) checked168 checked225
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 149 501 1012 := (.reject ⟨86, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 87114884488259027840731726448394838685107328 21863142399188849937129136931639686203488 cert226 = true := by
  decide +kernel
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 149 501 1012 := .split ⟨101, of_decide_eq_true rfl⟩ cert167 cert226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696576 21863142399188849937129136931639686203488 cert166 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539531269989591845278696576 21863142399188849937129136931639686203488 87114884488259027840731726448394838685107328 21863142401724151137585595734633092614240 ⟨101, of_decide_eq_true rfl⟩ cert167 cert226 (by decide +kernel) checked167 checked226
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 149 501 1012 := (.reject ⟨147, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 87136662559739432601192925964467478444229760 85070916248788275473162056006520670304 cert227 = true := by
  decide +kernel
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 149 501 1012 := .split ⟨134, of_decide_eq_true rfl⟩ cert166 cert227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696576 85070916248788275473162056006520670304 cert165 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539531269989591845278696576 85070916248788275473162056006520670304 87136662559739432601192925964467478444229760 21863142399188849937129136931639686203488 ⟨134, of_decide_eq_true rfl⟩ cert166 cert227 (by decide +kernel) checked166 checked227
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 149 501 1012 := (.reject ⟨144, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 87114884488256492539532450581212562690000000 85070916248788274292570435289109366880 cert228 = true := by
  decide +kernel
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 149 501 1012 := .split ⟨70, of_decide_eq_true rfl⟩ cert165 cert228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696576 85070916248788274292570435289109366880 cert164 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539531269989591845278696576 85070916248788274292570435289109366880 87114884488256492539532450581212562690000000 85070916248788275473162056006520670304 ⟨70, of_decide_eq_true rfl⟩ cert165 cert228 (by decide +kernel) checked165 checked228
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 149 501 1012 := (.reject ⟨25, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696640 85070916248788274292570435289109366816 cert229 = true := by
  decide +kernel
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 149 501 1012 := .split ⟨6, of_decide_eq_true rfl⟩ cert164 cert229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696576 85070916248788274292570435289109366816 cert163 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539531269989591845278696576 85070916248788274292570435289109366816 87114884488256492539531269989591845278696640 85070916248788274292570435289109366880 ⟨6, of_decide_eq_true rfl⟩ cert164 cert229 (by decide +kernel) checked164 checked229
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 149 501 1012 := (.reject ⟨93, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989592120156603520 85070916248788274292570435014231459872 cert230 = true := by
  decide +kernel
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 149 501 1012 := .split ⟨38, of_decide_eq_true rfl⟩ cert163 cert230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278696576 85070916248788274292570435014231459872 cert162 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539531269989591845278696576 85070916248788274292570435014231459872 87114884488256492539531269989592120156603520 85070916248788274292570435289109366816 ⟨38, of_decide_eq_true rfl⟩ cert163 cert230 (by decide +kernel) checked163 checked230
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 149 501 1012 := .split ⟨16, of_decide_eq_true rfl⟩ cert161 cert162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278631040 85070916248788274292570435014231459872 cert160 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539531269989591845278631040 85070916248788274292570435014231459872 87114884488256492539531269989591845278696576 85070916248788274292570435014231525408 ⟨16, of_decide_eq_true rfl⟩ cert161 cert162 (by decide +kernel) checked161 checked162
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 149 501 1012 := (.reject ⟨37, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278633088 85070916248788274292570435014231457824 cert231 = true := by
  decide +kernel
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 149 501 1012 := .split ⟨11, of_decide_eq_true rfl⟩ cert160 cert231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 87114884488256492539531269989591845278631040 85070916248788274292570435014231457824 cert159 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884488256492539531269989591845278631040 85070916248788274292570435014231457824 87114884488256492539531269989591845278633088 85070916248788274292570435014231459872 ⟨11, of_decide_eq_true rfl⟩ cert160 cert231 (by decide +kernel) checked160 checked231
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 149 501 1012 := .split ⟨110, of_decide_eq_true rfl⟩ cert158 cert159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 87114884486958418324897563082459221196326016 85070916248788274292570435014231457824 cert157 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884486958418324897563082459221196326016 85070916248788274292570435014231457824 87114884488256492539531269989591845278631040 85072214323002907999477567638313762848 ⟨110, of_decide_eq_true rfl⟩ cert158 cert159 (by decide +kernel) checked158 checked159
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 149 501 1012 := (.reject ⟨22, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 87114884486958418324897563082459221196326048 85070916248788274292570435014231457792 cert232 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 149 501 1012 := .split ⟨5, of_decide_eq_true rfl⟩ cert157 cert232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 87114884486958418324897563082459221196326016 85070916248788274292570435014231457792 cert156 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884486958418324897563082459221196326016 85070916248788274292570435014231457792 87114884486958418324897563082459221196326048 85070916248788274292570435014231457824 ⟨5, of_decide_eq_true rfl⟩ cert157 cert232 (by decide +kernel) checked157 checked232
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 149 501 1012 := (.reject ⟨31, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 87114884487282936878555989809242377216902272 85070591730234615865843651858210881536 cert233 = true := by
  decide +kernel
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 149 501 1012 := .split ⟨108, of_decide_eq_true rfl⟩ cert156 cert233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 87114884486958418324897563082459221196326016 85070591730234615865843651858210881536 cert155 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884486958418324897563082459221196326016 85070591730234615865843651858210881536 87114884487282936878555989809242377216902272 85070916248788274292570435014231457792 ⟨108, of_decide_eq_true rfl⟩ cert156 cert233 (by decide +kernel) checked156 checked233
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 149 501 1012 := (.reject ⟨30, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 87114884486958418324897563082459221196457088 85070591730234615865843651858210750464 cert234 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 149 501 1012 := .split ⟨17, of_decide_eq_true rfl⟩ cert155 cert234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 87114884486958418324897563082459221196326016 85070591730234615865843651858210750464 cert154 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884486958418324897563082459221196326016 85070591730234615865843651858210750464 87114884486958418324897563082459221196457088 85070591730234615865843651858210881536 ⟨17, of_decide_eq_true rfl⟩ cert155 cert234 (by decide +kernel) checked155 checked234
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 149 501 1012 := (.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨687, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨688, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨690, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨203, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨206, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨691, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨40, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨47, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨169, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨171, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨176, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨177, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨192, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨250, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨259, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨51, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨52, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨260, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨261, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨267, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨271, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨305, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨313, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨314, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨316, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨317, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨328, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨54, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨333, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨336, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨389, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨394, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨533, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨695, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨707, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨436, of_decide_eq_true rfl⟩)
(.reject ⟨685, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩)))
(.reject ⟨596, of_decide_eq_true rfl⟩))
(.reject ⟨595, of_decide_eq_true rfl⟩))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨561, of_decide_eq_true rfl⟩))
(.reject ⟨211, of_decide_eq_true rfl⟩)))
(.reject ⟨191, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨126, of_decide_eq_true rfl⟩))
(.split ⟨2, of_decide_eq_true rfl⟩
(.reject ⟨153, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨209, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨127, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨129, of_decide_eq_true rfl⟩)
(.accept ⟨500, of_decide_eq_true rfl⟩))))))
(.reject ⟨211, of_decide_eq_true rfl⟩))))))))))))))))))))))
(.reject ⟨319, of_decide_eq_true rfl⟩))))))))))))))))))))
(.reject ⟨61, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨20, of_decide_eq_true rfl⟩)))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 87114969557550148559513428926111079138378880 268697600 cert235 = true := by
  decide +kernel
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 149 501 1012 := .split ⟨126, of_decide_eq_true rfl⟩ cert154 cert235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 87114884486958418324897563082459221196326016 268697600 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884486958418324897563082459221196326016 268697600 87114969557550148559513428926111079138378880 85070591730234615865843651858210750464 ⟨126, of_decide_eq_true rfl⟩ cert154 cert235 (by decide +kernel) checked154 checked235
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 149 501 1012 := .split ⟨118, of_decide_eq_true rfl⟩ cert152 cert153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 87114884154651419378668594856507456126239872 268697600 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884154651419378668594856507456126239872 268697600 87114884486958418324897563082459221196326016 332306998946228968225951765338783744 ⟨118, of_decide_eq_true rfl⟩ cert152 cert153 (by decide +kernel) checked152 checked153
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 149 501 1012 := .split ⟨37, of_decide_eq_true rfl⟩ cert150 cert151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 87114884154651419378668594856507318687286400 268697600 cert149 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884154651419378668594856507318687286400 268697600 87114884154651419378668594856507456126239872 137707651072 ⟨37, of_decide_eq_true rfl⟩ cert150 cert151 (by decide +kernel) checked150 checked151
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 149 501 1012 := .split ⟨75, of_decide_eq_true rfl⟩ cert148 cert149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 87114884154651419378630815924644361525576832 268697600 cert147 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884154651419378630815924644361525576832 268697600 87114884154651419378668594856507318687286400 37778931862957430407168 ⟨75, of_decide_eq_true rfl⟩ cert148 cert149 (by decide +kernel) checked148 checked149
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 149 501 1012 := .split ⟨112, of_decide_eq_true rfl⟩ cert146 cert147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 87114884149459122520095988296113865196356736 268697600 cert145 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884149459122520095988296113865196356736 268697600 87114884154651419378630815924644361525576832 5192296858534827628530496597917696 ⟨112, of_decide_eq_true rfl⟩ cert146 cert147 (by decide +kernel) checked146 checked147
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 149 501 1012 := .split ⟨115, of_decide_eq_true rfl⟩ cert144 cert145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 87114884107920747651817367267869894562595968 268697600 cert143 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884107920747651817367267869894562595968 268697600 87114884149459122520095988296113865196356736 41538374868278621028243970902458368 ⟨115, of_decide_eq_true rfl⟩ cert144 cert145 (by decide +kernel) checked144 checked145
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 149 501 1012 := .split ⟨73, of_decide_eq_true rfl⟩ cert142 cert143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 87114884107920747651807922534904155272168576 268697600 cert141 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884107920747651807922534904155272168576 268697600 87114884107920747651817367267869894562595968 9444732965739559124992 ⟨73, of_decide_eq_true rfl⟩ cert142 cert143 (by decide +kernel) checked142 checked143
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 149 501 1012 := .split ⟨89, of_decide_eq_true rfl⟩ cert140 cert141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 87114884107920747032837902892214017822606464 268697600 cert139 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884107920747032837902892214017822606464 268697600 87114884107920747651807922534904155272168576 618970019642690137718259712 ⟨89, of_decide_eq_true rfl⟩ cert140 cert141 (by decide +kernel) checked140 checked141
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 149 501 1012 := .split ⟨82, of_decide_eq_true rfl⟩ cert138 cert139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 87114884107920747028002199613755501123781760 268697600 cert137 = true := by
  exact Certificate.checkMask_split projection candidates clauses 87114884107920747028002199613755501123781760 268697600 87114884107920747032837902892214017822606464 4835703278458516967522304 ⟨82, of_decide_eq_true rfl⟩ cert138 cert139 (by decide +kernel) checked138 checked139
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 149 501 1012 := .split ⟨141, of_decide_eq_true rfl⟩ cert136 cert137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 84327290958104419135310234829674455935534208 268697600 cert135 = true := by
  exact Certificate.checkMask_split projection candidates clauses 84327290958104419135310234829674455935534208 268697600 87114884107920747028002199613755501123781760 2787593149816327892691964784081045456945152 ⟨141, of_decide_eq_true rfl⟩ cert136 cert137 (by decide +kernel) checked136 checked137
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 149 501 1012 := .split ⟨65, of_decide_eq_true rfl⟩ cert134 cert135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 84327290958104419135310197936186308516430976 268697600 cert133 = true := by
  exact Certificate.checkMask_split projection candidates clauses 84327290958104419135310197936186308516430976 268697600 84327290958104419135310234829674455935534208 36893488147687800832 ⟨65, of_decide_eq_true rfl⟩ cert134 cert135 (by decide +kernel) checked134 checked135
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 149 501 1012 := .split ⟨26, of_decide_eq_true rfl⟩ cert132 cert133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 84327290958104419135310197936186308449322112 268697600 cert131 = true := by
  exact Certificate.checkMask_split projection candidates clauses 84327290958104419135310197936186308449322112 268697600 84327290958104419135310197936186308516430976 335806464 ⟨26, of_decide_eq_true rfl⟩ cert132 cert133 (by decide +kernel) checked132 checked133
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 149 501 1012 := .split ⟨63, of_decide_eq_true rfl⟩ cert130 cert131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 84327290958104419135310188712814271594546304 268697600 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 84327290958104419135310188712814271594546304 268697600 84327290958104419135310197936186308449322112 9223372037123473408 ⟨63, of_decide_eq_true rfl⟩ cert130 cert131 (by decide +kernel) checked130 checked131
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 149 501 1012 := .split ⟨64, of_decide_eq_true rfl⟩ cert128 cert129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 84327290958104419135310170266070197884994688 268697600 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 84327290958104419135310170266070197884994688 268697600 84327290958104419135310188712814271594546304 18446744073978249216 ⟨64, of_decide_eq_true rfl⟩ cert128 cert129 (by decide +kernel) checked128 checked129
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 149 501 1012 := .split ⟨125, of_decide_eq_true rfl⟩ cert126 cert127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 84327248422808554018002237344244268913968256 268697600 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 84327248422808554018002237344244268913968256 268697600 84327290958104419135310170266070197884994688 42535295865117307932921825929239724032 ⟨125, of_decide_eq_true rfl⟩ cert126 cert127 (by decide +kernel) checked126 checked127
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 149 501 1012 := .split ⟨142, of_decide_eq_true rfl⟩ cert124 cert125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 78752062123175898232618307776082178537473152 268697600 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752062123175898232618307776082178537473152 268697600 84327248422808554018002237344244268913968256 5575186299632655785383929568162090645192704 ⟨142, of_decide_eq_true rfl⟩ cert124 cert125 (by decide +kernel) checked124 checked125
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 149 501 1012 := .split ⟨34, of_decide_eq_true rfl⟩ cert122 cert123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 78752062123175898232618307776082161357603968 268697600 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752062123175898232618307776082161357603968 268697600 78752062123175898232618307776082178537473152 17448566784 ⟨34, of_decide_eq_true rfl⟩ cert122 cert123 (by decide +kernel) checked122 checked123
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 149 501 1012 := .split ⟨111, of_decide_eq_true rfl⟩ cert120 cert121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 78752062120579749803350893961816913192993920 268697600 cert119 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752062120579749803350893961816913192993920 268697600 78752062123175898232618307776082161357603968 2596148429267413814265248433307648 ⟨111, of_decide_eq_true rfl⟩ cert120 cert121 (by decide +kernel) checked120 checked121
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 149 501 1012 := .split ⟨119, of_decide_eq_true rfl⟩ cert118 cert119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 78752061455965751910892957509913383052821632 268697600 cert117 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752061455965751910892957509913383052821632 268697600 78752062120579749803350893961816913192993920 664613997892457936451903530408869888 ⟨119, of_decide_eq_true rfl⟩ cert118 cert119 (by decide +kernel) checked118 checked119
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 149 501 1012 := .split ⟨25, of_decide_eq_true rfl⟩ cert116 cert117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 78752061455965751910892957509913383019267200 268697600 cert115 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752061455965751910892957509913383019267200 268697600 78752061455965751910892957509913383052821632 302252032 ⟨25, of_decide_eq_true rfl⟩ cert116 cert117 (by decide +kernel) checked116 checked117
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 149 501 1012 := .split ⟨99, of_decide_eq_true rfl⟩ cert114 cert115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 78752061455965118085592843395212634667664512 268697600 cert113 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752061455965118085592843395212634667664512 268697600 78752061455965751910892957509913383019267200 633825300114114700748620300288 ⟨99, of_decide_eq_true rfl⟩ cert114 cert115 (by decide +kernel) checked114 checked115
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 149 501 1012 := .split ⟨74, of_decide_eq_true rfl⟩ cert112 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 78752061455965118085573953929281156086809728 268697600 cert111 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752061455965118085573953929281156086809728 268697600 78752061455965118085592843395212634667664512 18889465931478849552384 ⟨74, of_decide_eq_true rfl⟩ cert112 cert113 (by decide +kernel) checked112 checked113
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 149 501 1012 := .split ⟨106, of_decide_eq_true rfl⟩ cert110 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 78752061455883988447159347247585367081665664 268697600 cert109 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752061455883988447159347247585367081665664 268697600 78752061455965118085573953929281156086809728 81129638414606681695789273841664 ⟨106, of_decide_eq_true rfl⟩ cert110 cert111 (by decide +kernel) checked110 checked111
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 149 501 1012 := .split ⟨60, of_decide_eq_true rfl⟩ cert108 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 78752061455883988447159346094663862474818688 268697600 cert107 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752061455883988447159346094663862474818688 268697600 78752061455883988447159347247585367081665664 1152921504875544576 ⟨60, of_decide_eq_true rfl⟩ cert108 cert109 (by decide +kernel) checked108 checked109
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 149 501 1012 := .split ⟨30, of_decide_eq_true rfl⟩ cert106 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 78752061455883988447159346094663861401076864 268697600 cert105 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752061455883988447159346094663861401076864 268697600 78752061455883988447159346094663862474818688 1342439424 ⟨30, of_decide_eq_true rfl⟩ cert106 cert107 (by decide +kernel) checked106 checked107
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 149 501 1012 := .split ⟨35, of_decide_eq_true rfl⟩ cert104 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 78752061455883988447159346094663827041338496 268697600 cert103 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752061455883988447159346094663827041338496 268697600 78752061455883988447159346094663861401076864 34628435968 ⟨35, of_decide_eq_true rfl⟩ cert104 cert105 (by decide +kernel) checked104 checked105
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 149 501 1012 := (.reject ⟨424, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 78752061455883988447159346094663827041600640 268435456 cert236 = true := by
  decide +kernel
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 149 501 1012 := .split ⟨18, of_decide_eq_true rfl⟩ cert103 cert236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 78752061455883988447159346094663827041338496 268435456 cert102 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752061455883988447159346094663827041338496 268435456 78752061455883988447159346094663827041600640 268697600 ⟨18, of_decide_eq_true rfl⟩ cert103 cert236 (by decide +kernel) checked103 checked236
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 149 501 1012 := .split ⟨114, of_decide_eq_true rfl⟩ cert101 cert102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 78752061435114801013020035580541841724458112 268435456 cert100 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752061435114801013020035580541841724458112 268435456 78752061455883988447159346094663827041338496 20769187434139310514121985585315840 ⟨114, of_decide_eq_true rfl⟩ cert101 cert102 (by decide +kernel) checked101 checked102
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 149 501 1012 := .split ⟨103, of_decide_eq_true rfl⟩ cert99 cert100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 78752061435104659808218209745329868098815104 268435456 cert98 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752061435104659808218209745329868098815104 268435456 78752061435114801013020035580541841724458112 10141204801825835211973894078464 ⟨103, of_decide_eq_true rfl⟩ cert99 cert100 (by decide +kernel) checked99 checked100
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 149 501 1012 := (.reject ⟨149, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 78752061435104659808218209745329868367250560 0 cert237 = true := by
  decide +kernel
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 149 501 1012 := .split ⟨28, of_decide_eq_true rfl⟩ cert98 cert237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 78752061435104659808218209745329868098815104 0 cert97 = true := by
  exact Certificate.checkMask_split projection candidates clauses 78752061435104659808218209745329868098815104 0 78752061435104659808218209745329868367250560 268435456 ⟨28, of_decide_eq_true rfl⟩ cert98 cert237 (by decide +kernel) checked98 checked237
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 149 501 1012 := .split ⟨144, of_decide_eq_true rfl⟩ cert96 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 56451316236574036666682491472681506592834688 0 cert95 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316236574036666682491472681506592834688 0 78752061435104659808218209745329868098815104 22300745198530623141535718272648361505980416 ⟨144, of_decide_eq_true rfl⟩ cert96 cert97 (by decide +kernel) checked96 checked97
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 149 501 1012 := .split ⟨14, of_decide_eq_true rfl⟩ cert94 cert95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 56451316236574036666682491472681506592818304 0 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316236574036666682491472681506592818304 0 56451316236574036666682491472681506592834688 16384 ⟨14, of_decide_eq_true rfl⟩ cert94 cert95 (by decide +kernel) checked94 checked95
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 149 501 1012 := .split ⟨15, of_decide_eq_true rfl⟩ cert92 cert93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 56451316236574036666682491472681506592785536 0 cert91 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316236574036666682491472681506592785536 0 56451316236574036666682491472681506592818304 32768 ⟨15, of_decide_eq_true rfl⟩ cert92 cert93 (by decide +kernel) checked92 checked93
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 149 501 1012 := .split ⟨62, of_decide_eq_true rfl⟩ cert90 cert91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 56451316236574036666682486860995488165397632 0 cert89 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316236574036666682486860995488165397632 0 56451316236574036666682491472681506592785536 4611686018427387904 ⟨62, of_decide_eq_true rfl⟩ cert90 cert91 (by decide +kernel) checked90 checked91
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 149 501 1012 := .split ⟨31, of_decide_eq_true rfl⟩ cert88 cert89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 56451316236574036666682486860995486017913984 0 cert87 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316236574036666682486860995486017913984 0 56451316236574036666682486860995488165397632 2147483648 ⟨31, of_decide_eq_true rfl⟩ cert88 cert89 (by decide +kernel) checked88 checked89
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 149 501 1012 := .split ⟨32, of_decide_eq_true rfl⟩ cert86 cert87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 56451316236574036666682486860995481722946688 0 cert85 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316236574036666682486860995481722946688 0 56451316236574036666682486860995486017913984 4294967296 ⟨32, of_decide_eq_true rfl⟩ cert86 cert87 (by decide +kernel) checked86 checked87
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 149 501 1012 := .split ⟨10, of_decide_eq_true rfl⟩ cert84 cert85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 56451316236574036666682486860995481722945664 0 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316236574036666682486860995481722945664 0 56451316236574036666682486860995481722946688 1024 ⟨10, of_decide_eq_true rfl⟩ cert84 cert85 (by decide +kernel) checked84 checked85
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 149 501 1012 := .split ⟨24, of_decide_eq_true rfl⟩ cert82 cert83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 56451316236574036666682486860995481706168448 0 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316236574036666682486860995481706168448 0 56451316236574036666682486860995481722945664 16777216 ⟨24, of_decide_eq_true rfl⟩ cert82 cert83 (by decide +kernel) checked82 checked83
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 149 501 1012 := .split ⟨113, of_decide_eq_true rfl⟩ cert80 cert81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 56451316226189442949612831603934489047728256 0 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316226189442949612831603934489047728256 0 56451316236574036666682486860995481706168448 10384593717069655257060992658440192 ⟨113, of_decide_eq_true rfl⟩ cert80 cert81 (by decide +kernel) checked80 checked81
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 149 501 1012 := .split ⟨47, of_decide_eq_true rfl⟩ cert78 cert79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 56451316226189442949612831603793751559372928 0 cert77 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316226189442949612831603793751559372928 0 56451316226189442949612831603934489047728256 140737488355328 ⟨47, of_decide_eq_true rfl⟩ cert78 cert79 (by decide +kernel) checked78 checked79
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 149 501 1012 := .split ⟨46, of_decide_eq_true rfl⟩ cert76 cert77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 56451316226189442949612831603723382815195264 0 cert75 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316226189442949612831603723382815195264 0 56451316226189442949612831603793751559372928 70368744177664 ⟨46, of_decide_eq_true rfl⟩ cert76 cert77 (by decide +kernel) checked76 checked77
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 149 501 1012 := .split ⟨90, of_decide_eq_true rfl⟩ cert74 cert75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 56451316226189441711672792318343107916071040 0 cert73 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316226189441711672792318343107916071040 0 56451316226189442949612831603723382815195264 1237940039285380274899124224 ⟨90, of_decide_eq_true rfl⟩ cert74 cert75 (by decide +kernel) checked74 checked75
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 149 501 1012 := .split ⟨85, of_decide_eq_true rfl⟩ cert72 cert73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 56451316226189441672987166090674974325473408 0 cert71 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316226189441672987166090674974325473408 0 56451316226189441711672792318343107916071040 38685626227668133590597632 ⟨85, of_decide_eq_true rfl⟩ cert72 cert73 (by decide +kernel) checked72 checked73
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 149 501 1012 := .split ⟨53, of_decide_eq_true rfl⟩ cert70 cert71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 56451316226189441672987166081667775070732416 0 cert69 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316226189441672987166081667775070732416 0 56451316226189441672987166090674974325473408 9007199254740992 ⟨53, of_decide_eq_true rfl⟩ cert70 cert71 (by decide +kernel) checked70 checked71
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 149 501 1012 := .split ⟨57, of_decide_eq_true rfl⟩ cert68 cert69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 56451316226189441672987165937552586994876544 0 cert67 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316226189441672987165937552586994876544 0 56451316226189441672987166081667775070732416 144115188075855872 ⟨57, of_decide_eq_true rfl⟩ cert68 cert69 (by decide +kernel) checked68 checked69
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 149 501 1012 := .split ⟨58, of_decide_eq_true rfl⟩ cert66 cert67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 56451316226189441672987165649322210843164800 0 cert65 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316226189441672987165649322210843164800 0 56451316226189441672987165937552586994876544 288230376151711744 ⟨58, of_decide_eq_true rfl⟩ cert66 cert67 (by decide +kernel) checked66 checked67
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 149 501 1012 := .split ⟨40, of_decide_eq_true rfl⟩ cert64 cert65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 56451316226189441672987165649321111331537024 0 cert63 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316226189441672987165649321111331537024 0 56451316226189441672987165649322210843164800 1099511627776 ⟨40, of_decide_eq_true rfl⟩ cert64 cert65 (by decide +kernel) checked64 checked65
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 149 501 1012 := .split ⟨100, of_decide_eq_true rfl⟩ cert62 cert63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 56451316226188174022386937419919614628331648 0 cert61 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316226188174022386937419919614628331648 0 56451316226189441672987165649321111331537024 1267650600228229401496703205376 ⟨100, of_decide_eq_true rfl⟩ cert62 cert63 (by decide +kernel) checked62 checked63
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 149 501 1012 := .split ⟨81, of_decide_eq_true rfl⟩ cert60 cert61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 56451316226188174019969085780690356278919296 0 cert59 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316226188174019969085780690356278919296 0 56451316226188174022386937419919614628331648 2417851639229258349412352 ⟨81, of_decide_eq_true rfl⟩ cert60 cert61 (by decide +kernel) checked60 checked61
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 149 501 1012 := .split ⟨41, of_decide_eq_true rfl⟩ cert58 cert59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 56451316226188174019969085780688157255663744 0 cert57 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316226188174019969085780688157255663744 0 56451316226188174019969085780690356278919296 2199023255552 ⟨41, of_decide_eq_true rfl⟩ cert58 cert59 (by decide +kernel) checked58 checked59
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 149 501 1012 := .split ⟨92, of_decide_eq_true rfl⟩ cert56 cert57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 56451316226188169068208928639167057659166848 0 cert55 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316226188169068208928639167057659166848 0 56451316226188174019969085780688157255663744 4951760157141521099596496896 ⟨92, of_decide_eq_true rfl⟩ cert56 cert57 (by decide +kernel) checked56 checked57
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 149 501 1012 := .split ⟨21, of_decide_eq_true rfl⟩ cert54 cert55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 56451316226188169068208928639167057657069696 0 cert53 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56451316226188169068208928639167057657069696 0 56451316226188169068208928639167057659166848 2097152 ⟨21, of_decide_eq_true rfl⟩ cert54 cert55 (by decide +kernel) checked54 checked55
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 149 501 1012 := .split ⟨143, of_decide_eq_true rfl⟩ cert52 cert53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 45300943626922857497441069502842876904079488 0 cert51 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300943626922857497441069502842876904079488 0 56451316226188169068208928639167057657069696 11150372599265311570767859136324180752990208 ⟨143, of_decide_eq_true rfl⟩ cert52 cert53 (by decide +kernel) checked52 checked53
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 149 501 1012 := .split ⟨117, of_decide_eq_true rfl⟩ cert50 cert51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 45300943460769358024326585389866994369036416 0 cert49 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300943460769358024326585389866994369036416 0 45300943626922857497441069502842876904079488 166153499473114484112975882535043072 ⟨117, of_decide_eq_true rfl⟩ cert50 cert51 (by decide +kernel) checked50 checked51
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 149 501 1012 := .split ⟨97, of_decide_eq_true rfl⟩ cert48 cert49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 45300943460769199568001556861191807281135744 0 cert47 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300943460769199568001556861191807281135744 0 45300943460769358024326585389866994369036416 158456325028528675187087900672 ⟨97, of_decide_eq_true rfl⟩ cert48 cert49 (by decide +kernel) checked48 checked49
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 149 501 1012 := .split ⟨94, of_decide_eq_true rfl⟩ cert46 cert47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 45300943460769179760960928295107408895148160 0 cert45 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300943460769179760960928295107408895148160 0 45300943460769199568001556861191807281135744 19807040628566084398385987584 ⟨94, of_decide_eq_true rfl⟩ cert46 cert47 (by decide +kernel) checked46 checked47
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 149 501 1012 := .split ⟨88, of_decide_eq_true rfl⟩ cert44 cert45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 45300943460769179451475918473762340170367104 0 cert43 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300943460769179451475918473762340170367104 0 45300943460769179760960928295107408895148160 309485009821345068724781056 ⟨88, of_decide_eq_true rfl⟩ cert44 cert45 (by decide +kernel) checked44 checked45
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 149 501 1012 := .split ⟨39, of_decide_eq_true rfl⟩ cert42 cert43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 45300943460769179451475918473761790414553216 0 cert41 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300943460769179451475918473761790414553216 0 45300943460769179451475918473762340170367104 549755813888 ⟨39, of_decide_eq_true rfl⟩ cert42 cert43 (by decide +kernel) checked42 checked43
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 149 501 1012 := .split ⟨105, of_decide_eq_true rfl⟩ cert40 cert41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 45300943460728614632268615132913895911981184 0 cert39 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300943460728614632268615132913895911981184 0 45300943460769179451475918473761790414553216 40564819207303340847894502572032 ⟨105, of_decide_eq_true rfl⟩ cert40 cert41 (by decide +kernel) checked40 checked41
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 149 501 1012 := .split ⟨22, of_decide_eq_true rfl⟩ cert38 cert39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 45300943460728614632268615132913895907786880 0 cert37 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300943460728614632268615132913895907786880 0 45300943460728614632268615132913895911981184 4194304 ⟨22, of_decide_eq_true rfl⟩ cert38 cert39 (by decide +kernel) checked38 checked39
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 149 501 1012 := .split ⟨98, of_decide_eq_true rfl⟩ cert36 cert37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 45300943460728297719618558075563521731985536 0 cert35 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300943460728297719618558075563521731985536 0 45300943460728614632268615132913895907786880 316912650057057350374175801344 ⟨98, of_decide_eq_true rfl⟩ cert36 cert37 (by decide +kernel) checked36 checked37
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 149 501 1012 := .split ⟨7, of_decide_eq_true rfl⟩ cert34 cert35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 45300943460728297719618558075563521731985408 0 cert33 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300943460728297719618558075563521731985408 0 45300943460728297719618558075563521731985536 128 ⟨7, of_decide_eq_true rfl⟩ cert34 cert35 (by decide +kernel) checked34 checked35
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 149 501 1012 := .split ⟨27, of_decide_eq_true rfl⟩ cert32 cert33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 45300943460728297719618558075563521597767680 0 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300943460728297719618558075563521597767680 0 45300943460728297719618558075563521731985408 134217728 ⟨27, of_decide_eq_true rfl⟩ cert32 cert33 (by decide +kernel) checked32 checked33
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 149 501 1012 := .split ⟨127, of_decide_eq_true rfl⟩ cert30 cert31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 45300773319544837250386826388259805713661952 0 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300773319544837250386826388259805713661952 0 45300943460728297719618558075563521597767680 170141183460469231731687303715884105728 ⟨127, of_decide_eq_true rfl⟩ cert30 cert31 (by decide +kernel) checked30 checked31
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 149 501 1012 := .split ⟨102, of_decide_eq_true rfl⟩ cert28 cert29
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 45300773319539766647985913470653818900840448 0 cert27 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300773319539766647985913470653818900840448 0 45300773319544837250386826388259805713661952 5070602400912917605986812821504 ⟨102, of_decide_eq_true rfl⟩ cert28 cert29 (by decide +kernel) checked28 checked29
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 149 501 1012 := .split ⟨43, of_decide_eq_true rfl⟩ cert26 cert27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 45300773319539766647985913470645022807818240 0 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300773319539766647985913470645022807818240 0 45300773319539766647985913470653818900840448 8796093022208 ⟨43, of_decide_eq_true rfl⟩ cert26 cert27 (by decide +kernel) checked26 checked27
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 149 501 1012 := .split ⟨129, of_decide_eq_true rfl⟩ cert24 cert25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 45300092754805924771058986721430159271395328 0 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45300092754805924771058986721430159271395328 0 45300773319539766647985913470645022807818240 680564733841876926926749214863536422912 ⟨129, of_decide_eq_true rfl⟩ cert24 cert25 (by decide +kernel) checked24 checked25
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 149 501 1012 := .split ⟨128, of_decide_eq_true rfl⟩ cert22 cert23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 45299752472439003832595523346822727503183872 0 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45299752472439003832595523346822727503183872 0 45300092754805924771058986721430159271395328 340282366920938463463374607431768211456 ⟨128, of_decide_eq_true rfl⟩ cert22 cert23 (by decide +kernel) checked22 checked23
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 149 501 1012 := .split ⟨121, of_decide_eq_true rfl⟩ cert20 cert21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 45299749813983012262763777539208606942494720 0 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45299749813983012262763777539208606942494720 0 45299752472439003832595523346822727503183872 2658455991569831745807614120560689152 ⟨121, of_decide_eq_true rfl⟩ cert20 cert21 (by decide +kernel) checked20 checked21
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 149 501 1012 := .split ⟨145, of_decide_eq_true rfl⟩ cert18 cert19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 698259416921765979692340993911883930533888 0 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 698259416921765979692340993911883930533888 0 45299749813983012262763777539208606942494720 44601490397061246283071436545296723011960832 ⟨145, of_decide_eq_true rfl⟩ cert18 cert19 (by decide +kernel) checked18 checked19
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 149 501 1012 := .split ⟨139, of_decide_eq_true rfl⟩ cert16 cert17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 1361129467684006519349797891622633472000 0 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467684006519349797891622633472000 0 698259416921765979692340993911883930533888 696898287454081973172991196020261297061888 ⟨139, of_decide_eq_true rfl⟩ cert16 cert17 (by decide +kernel) checked16 checked17
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 149 501 1012 := .split ⟨19, of_decide_eq_true rfl⟩ cert14 cert15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 1361129467684006519349797891622632947712 0 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467684006519349797891622632947712 0 1361129467684006519349797891622633472000 524288 ⟨19, of_decide_eq_true rfl⟩ cert14 cert15 (by decide +kernel) checked14 checked15
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 149 501 1012 := .split ⟨80, of_decide_eq_true rfl⟩ cert12 cert13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 1361129467684005310423978276993458241536 0 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467684005310423978276993458241536 0 1361129467684006519349797891622632947712 1208925819614629174706176 ⟨80, of_decide_eq_true rfl⟩ cert12 cert13 (by decide +kernel) checked12 checked13
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 149 501 1012 := .split ⟨84, of_decide_eq_true rfl⟩ cert10 cert11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 1361129467683985967610864442926662942720 0 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467683985967610864442926662942720 0 1361129467684005310423978276993458241536 19342813113834066795298816 ⟨84, of_decide_eq_true rfl⟩ cert10 cert11 (by decide +kernel) checked10 checked11
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 149 501 1012 := .split ⟨130, of_decide_eq_true rfl⟩ cert8 cert9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 232113757366013199590096896 0 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 232113757366013199590096896 0 1361129467683985967610864442926662942720 1361129467683753853853498429727072845824 ⟨130, of_decide_eq_true rfl⟩ cert8 cert9 (by decide +kernel) checked8 checked9
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 149 501 1012 := .split ⟨87, of_decide_eq_true rfl⟩ cert6 cert7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 77371252455340665227706368 0 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 77371252455340665227706368 0 232113757366013199590096896 154742504910672534362390528 ⟨87, of_decide_eq_true rfl⟩ cert6 cert7 (by decide +kernel) checked6 checked7
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 149 501 1012 := .split ⟨86, of_decide_eq_true rfl⟩ cert4 cert5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 4398046511104 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4398046511104 0 77371252455340665227706368 77371252455336267181195264 ⟨86, of_decide_eq_true rfl⟩ cert4 cert5 (by decide +kernel) checked4 checked5
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 149 501 1012 := .split ⟨42, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 4398046511104 4398046511104 ⟨42, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 149) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates
