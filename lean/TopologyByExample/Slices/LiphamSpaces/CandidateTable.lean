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
namespace TopologyByExample.Slices.LiphamSpaces.Candidates
@[expose] section
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 0 of `rowValue` covering candidate indices `0` to `127`. -/
def rowValueChunk0 (i : Fin 891) : Nat := (if i.val < 64 then (if i.val < 32 then (if i.val < 16 then (if i.val < 8 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then 262144 else 393216) else (if i.val < 3 then 327680 else 458752)) else (if i.val < 6 then (if i.val < 5 then 270336 else 401408) else (if i.val < 7 then 335872 else 466944))) else (if i.val < 12 then (if i.val < 10 then (if i.val < 9 then 266240 else 397312) else (if i.val < 11 then 331776 else 462848)) else (if i.val < 14 then (if i.val < 13 then 274432 else 405504) else (if i.val < 15 then 339968 else 471040)))) else (if i.val < 24 then (if i.val < 20 then (if i.val < 18 then (if i.val < 17 then 264192 else 395264) else (if i.val < 19 then 272384 else 403456)) else (if i.val < 22 then (if i.val < 21 then 268288 else 399360) else (if i.val < 23 then 276480 else 407552))) else (if i.val < 28 then (if i.val < 26 then (if i.val < 25 then 263168 else 394240) else (if i.val < 27 then 328704 else 459776)) else (if i.val < 30 then (if i.val < 29 then 295936 else 427008) else (if i.val < 31 then 361472 else 492544))))) else (if i.val < 48 then (if i.val < 40 then (if i.val < 36 then (if i.val < 34 then (if i.val < 33 then 271360 else 402432) else (if i.val < 35 then 336896 else 467968)) else (if i.val < 38 then (if i.val < 37 then 304128 else 435200) else (if i.val < 39 then 369664 else 500736))) else (if i.val < 44 then (if i.val < 42 then (if i.val < 41 then 267264 else 398336) else (if i.val < 43 then 332800 else 463872)) else (if i.val < 46 then (if i.val < 45 then 300032 else 431104) else (if i.val < 47 then 365568 else 496640)))) else (if i.val < 56 then (if i.val < 52 then (if i.val < 50 then (if i.val < 49 then 275456 else 406528) else (if i.val < 51 then 340992 else 472064)) else (if i.val < 54 then (if i.val < 53 then 308224 else 439296) else (if i.val < 55 then 373760 else 504832))) else (if i.val < 60 then (if i.val < 58 then (if i.val < 57 then 265216 else 396288) else (if i.val < 59 then 297984 else 429056)) else (if i.val < 62 then (if i.val < 61 then 314368 else 445440) else (if i.val < 63 then 379904 else 510976)))))) else (if i.val < 96 then (if i.val < 80 then (if i.val < 72 then (if i.val < 68 then (if i.val < 66 then (if i.val < 65 then 273408 else 404480) else (if i.val < 67 then 306176 else 437248)) else (if i.val < 70 then (if i.val < 69 then 322560 else 453632) else (if i.val < 71 then 388096 else 519168))) else (if i.val < 76 then (if i.val < 74 then (if i.val < 73 then 269312 else 400384) else (if i.val < 75 then 302080 else 433152)) else (if i.val < 78 then (if i.val < 77 then 318464 else 449536) else (if i.val < 79 then 384000 else 515072)))) else (if i.val < 88 then (if i.val < 84 then (if i.val < 82 then (if i.val < 81 then 277504 else 408576) else (if i.val < 83 then 310272 else 441344)) else (if i.val < 86 then (if i.val < 85 then 326656 else 457728) else (if i.val < 87 then 392192 else 523264))) else (if i.val < 92 then (if i.val < 90 then (if i.val < 89 then 64 else 262208) else (if i.val < 91 then 131136 else 393280)) else (if i.val < 94 then (if i.val < 93 then 8256 else 270400) else (if i.val < 95 then 139328 else 401472))))) else (if i.val < 112 then (if i.val < 104 then (if i.val < 100 then (if i.val < 98 then (if i.val < 97 then 73792 else 335936) else (if i.val < 99 then 204864 else 467008)) else (if i.val < 102 then (if i.val < 101 then 4160 else 266304) else (if i.val < 103 then 135232 else 397376))) else (if i.val < 108 then (if i.val < 106 then (if i.val < 105 then 12352 else 274496) else (if i.val < 107 then 143424 else 405568)) else (if i.val < 110 then (if i.val < 109 then 1088 else 263232) else (if i.val < 111 then 132160 else 394304)))) else (if i.val < 120 then (if i.val < 116 then (if i.val < 114 then (if i.val < 113 then 33856 else 296000) else (if i.val < 115 then 164928 else 427072)) else (if i.val < 118 then (if i.val < 117 then 9280 else 271424) else (if i.val < 119 then 140352 else 402496))) else (if i.val < 124 then (if i.val < 122 then (if i.val < 121 then 74816 else 336960) else (if i.val < 123 then 42048 else 304192)) else (if i.val < 126 then (if i.val < 125 then 173120 else 435264) else (if i.val < 127 then 107584 else 369728)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 1 of `rowValue` covering candidate indices `128` to `255`. -/
def rowValueChunk1 (i : Fin 891) : Nat := (if i.val < 192 then (if i.val < 160 then (if i.val < 144 then (if i.val < 136 then (if i.val < 132 then (if i.val < 130 then (if i.val < 129 then 238656 else 5184) else (if i.val < 131 then 267328 else 136256)) else (if i.val < 134 then (if i.val < 133 then 398400 else 37952) else (if i.val < 135 then 300096 else 169024))) else (if i.val < 140 then (if i.val < 138 then (if i.val < 137 then 431168 else 13376) else (if i.val < 139 then 275520 else 144448)) else (if i.val < 142 then (if i.val < 141 then 406592 else 46144) else (if i.val < 143 then 308288 else 177216)))) else (if i.val < 152 then (if i.val < 148 then (if i.val < 146 then (if i.val < 145 then 439360 else 3136) else (if i.val < 147 then 265280 else 134208)) else (if i.val < 150 then (if i.val < 149 then 396352 else 35904) else (if i.val < 151 then 298048 else 166976))) else (if i.val < 156 then (if i.val < 154 then (if i.val < 153 then 429120 else 52288) else (if i.val < 155 then 314432 else 183360)) else (if i.val < 158 then (if i.val < 157 then 445504 else 11328) else (if i.val < 159 then 273472 else 142400))))) else (if i.val < 176 then (if i.val < 168 then (if i.val < 164 then (if i.val < 162 then (if i.val < 161 then 404544 else 44096) else (if i.val < 163 then 306240 else 175168)) else (if i.val < 166 then (if i.val < 165 then 437312 else 60480) else (if i.val < 167 then 322624 else 191552))) else (if i.val < 172 then (if i.val < 170 then (if i.val < 169 then 453696 else 126016) else (if i.val < 171 then 388160 else 257088)) else (if i.val < 174 then (if i.val < 173 then 7232 else 269376) else (if i.val < 175 then 138304 else 400448)))) else (if i.val < 184 then (if i.val < 180 then (if i.val < 178 then (if i.val < 177 then 40000 else 302144) else (if i.val < 179 then 171072 else 433216)) else (if i.val < 182 then (if i.val < 181 then 56384 else 318528) else (if i.val < 183 then 187456 else 449600))) else (if i.val < 188 then (if i.val < 186 then (if i.val < 185 then 15424 else 277568) else (if i.val < 187 then 146496 else 408640)) else (if i.val < 190 then (if i.val < 189 then 48192 else 310336) else (if i.val < 191 then 179264 else 441408)))))) else (if i.val < 224 then (if i.val < 208 then (if i.val < 200 then (if i.val < 196 then (if i.val < 194 then (if i.val < 193 then 64576 else 326720) else (if i.val < 195 then 195648 else 457792)) else (if i.val < 198 then (if i.val < 197 then 262176 else 393248) else (if i.val < 199 then 270368 else 401440))) else (if i.val < 204 then (if i.val < 202 then (if i.val < 201 then 266272 else 397344) else (if i.val < 203 then 274464 else 405536)) else (if i.val < 206 then (if i.val < 205 then 264224 else 395296) else (if i.val < 207 then 272416 else 403488)))) else (if i.val < 216 then (if i.val < 212 then (if i.val < 210 then (if i.val < 209 then 268320 else 399392) else (if i.val < 211 then 276512 else 407584)) else (if i.val < 214 then (if i.val < 213 then 263200 else 394272) else (if i.val < 215 then 295968 else 427040))) else (if i.val < 220 then (if i.val < 218 then (if i.val < 217 then 271392 else 402464) else (if i.val < 219 then 304160 else 435232)) else (if i.val < 222 then (if i.val < 221 then 267296 else 398368) else (if i.val < 223 then 300064 else 431136))))) else (if i.val < 240 then (if i.val < 232 then (if i.val < 228 then (if i.val < 226 then (if i.val < 225 then 275488 else 406560) else (if i.val < 227 then 308256 else 439328)) else (if i.val < 230 then (if i.val < 229 then 265248 else 396320) else (if i.val < 231 then 298016 else 429088))) else (if i.val < 236 then (if i.val < 234 then (if i.val < 233 then 314400 else 445472) else (if i.val < 235 then 273440 else 404512)) else (if i.val < 238 then (if i.val < 237 then 306208 else 437280) else (if i.val < 239 then 322592 else 453664)))) else (if i.val < 248 then (if i.val < 244 then (if i.val < 242 then (if i.val < 241 then 269344 else 400416) else (if i.val < 243 then 302112 else 433184)) else (if i.val < 246 then (if i.val < 245 then 318496 else 449568) else (if i.val < 247 then 277536 else 408608))) else (if i.val < 252 then (if i.val < 250 then (if i.val < 249 then 310304 else 441376) else (if i.val < 251 then 326688 else 457760)) else (if i.val < 254 then (if i.val < 253 then 96 else 262240) else (if i.val < 255 then 131168 else 393312)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 2 of `rowValue` covering candidate indices `256` to `383`. -/
def rowValueChunk2 (i : Fin 891) : Nat := (if i.val < 320 then (if i.val < 288 then (if i.val < 272 then (if i.val < 264 then (if i.val < 260 then (if i.val < 258 then (if i.val < 257 then 8288 else 270432) else (if i.val < 259 then 139360 else 401504)) else (if i.val < 262 then (if i.val < 261 then 4192 else 266336) else (if i.val < 263 then 135264 else 397408))) else (if i.val < 268 then (if i.val < 266 then (if i.val < 265 then 12384 else 274528) else (if i.val < 267 then 143456 else 405600)) else (if i.val < 270 then (if i.val < 269 then 1120 else 263264) else (if i.val < 271 then 132192 else 394336)))) else (if i.val < 280 then (if i.val < 276 then (if i.val < 274 then (if i.val < 273 then 33888 else 296032) else (if i.val < 275 then 164960 else 427104)) else (if i.val < 278 then (if i.val < 277 then 9312 else 271456) else (if i.val < 279 then 140384 else 402528))) else (if i.val < 284 then (if i.val < 282 then (if i.val < 281 then 42080 else 304224) else (if i.val < 283 then 173152 else 435296)) else (if i.val < 286 then (if i.val < 285 then 5216 else 267360) else (if i.val < 287 then 136288 else 398432))))) else (if i.val < 304 then (if i.val < 296 then (if i.val < 292 then (if i.val < 290 then (if i.val < 289 then 37984 else 300128) else (if i.val < 291 then 169056 else 431200)) else (if i.val < 294 then (if i.val < 293 then 13408 else 275552) else (if i.val < 295 then 144480 else 406624))) else (if i.val < 300 then (if i.val < 298 then (if i.val < 297 then 46176 else 308320) else (if i.val < 299 then 177248 else 439392)) else (if i.val < 302 then (if i.val < 301 then 3168 else 265312) else (if i.val < 303 then 134240 else 396384)))) else (if i.val < 312 then (if i.val < 308 then (if i.val < 306 then (if i.val < 305 then 35936 else 298080) else (if i.val < 307 then 167008 else 429152)) else (if i.val < 310 then (if i.val < 309 then 52320 else 314464) else (if i.val < 311 then 183392 else 445536))) else (if i.val < 316 then (if i.val < 314 then (if i.val < 313 then 11360 else 273504) else (if i.val < 315 then 142432 else 404576)) else (if i.val < 318 then (if i.val < 317 then 44128 else 306272) else (if i.val < 319 then 175200 else 437344)))))) else (if i.val < 352 then (if i.val < 336 then (if i.val < 328 then (if i.val < 324 then (if i.val < 322 then (if i.val < 321 then 60512 else 322656) else (if i.val < 323 then 191584 else 453728)) else (if i.val < 326 then (if i.val < 325 then 7264 else 269408) else (if i.val < 327 then 138336 else 400480))) else (if i.val < 332 then (if i.val < 330 then (if i.val < 329 then 40032 else 302176) else (if i.val < 331 then 171104 else 433248)) else (if i.val < 334 then (if i.val < 333 then 56416 else 318560) else (if i.val < 335 then 187488 else 449632)))) else (if i.val < 344 then (if i.val < 340 then (if i.val < 338 then (if i.val < 337 then 15456 else 277600) else (if i.val < 339 then 146528 else 408672)) else (if i.val < 342 then (if i.val < 341 then 48224 else 310368) else (if i.val < 343 then 179296 else 441440))) else (if i.val < 348 then (if i.val < 346 then (if i.val < 345 then 64608 else 326752) else (if i.val < 347 then 195680 else 457824)) else (if i.val < 350 then (if i.val < 349 then 1248 else 132320) else (if i.val < 351 then 394464 else 34016))))) else (if i.val < 368 then (if i.val < 360 then (if i.val < 356 then (if i.val < 354 then (if i.val < 353 then 165088 else 427232) else (if i.val < 355 then 9440 else 140512)) else (if i.val < 358 then (if i.val < 357 then 402656 else 42208) else (if i.val < 359 then 173280 else 435424))) else (if i.val < 364 then (if i.val < 362 then (if i.val < 361 then 5344 else 136416) else (if i.val < 363 then 398560 else 38112)) else (if i.val < 366 then (if i.val < 365 then 169184 else 431328) else (if i.val < 367 then 13536 else 144608)))) else (if i.val < 376 then (if i.val < 372 then (if i.val < 370 then (if i.val < 369 then 406752 else 46304) else (if i.val < 371 then 177376 else 439520)) else (if i.val < 374 then (if i.val < 373 then 3296 else 134368) else (if i.val < 375 then 396512 else 36064))) else (if i.val < 380 then (if i.val < 378 then (if i.val < 377 then 167136 else 429280) else (if i.val < 379 then 52448 else 183520)) else (if i.val < 382 then (if i.val < 381 then 445664 else 11488) else (if i.val < 383 then 142560 else 404704)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 3 of `rowValue` covering candidate indices `384` to `511`. -/
def rowValueChunk3 (i : Fin 891) : Nat := (if i.val < 448 then (if i.val < 416 then (if i.val < 400 then (if i.val < 392 then (if i.val < 388 then (if i.val < 386 then (if i.val < 385 then 44256 else 175328) else (if i.val < 387 then 437472 else 60640)) else (if i.val < 390 then (if i.val < 389 then 191712 else 453856) else (if i.val < 391 then 7392 else 138464))) else (if i.val < 396 then (if i.val < 394 then (if i.val < 393 then 400608 else 40160) else (if i.val < 395 then 171232 else 433376)) else (if i.val < 398 then (if i.val < 397 then 56544 else 187616) else (if i.val < 399 then 449760 else 15584)))) else (if i.val < 408 then (if i.val < 404 then (if i.val < 402 then (if i.val < 401 then 146656 else 408800) else (if i.val < 403 then 48352 else 179424)) else (if i.val < 406 then (if i.val < 405 then 441568 else 64736) else (if i.val < 407 then 195808 else 457952))) else (if i.val < 412 then (if i.val < 410 then (if i.val < 409 then 262145 else 393217) else (if i.val < 411 then 270337 else 401409)) else (if i.val < 414 then (if i.val < 413 then 266241 else 397313) else (if i.val < 415 then 274433 else 405505))))) else (if i.val < 432 then (if i.val < 424 then (if i.val < 420 then (if i.val < 418 then (if i.val < 417 then 263169 else 394241) else (if i.val < 419 then 295937 else 427009)) else (if i.val < 422 then (if i.val < 421 then 271361 else 402433) else (if i.val < 423 then 304129 else 435201))) else (if i.val < 428 then (if i.val < 426 then (if i.val < 425 then 267265 else 398337) else (if i.val < 427 then 275457 else 406529)) else (if i.val < 430 then (if i.val < 429 then 65 else 262209) else (if i.val < 431 then 131137 else 393281)))) else (if i.val < 440 then (if i.val < 436 then (if i.val < 434 then (if i.val < 433 then 8257 else 270401) else (if i.val < 435 then 139329 else 401473)) else (if i.val < 438 then (if i.val < 437 then 4161 else 266305) else (if i.val < 439 then 135233 else 397377))) else (if i.val < 444 then (if i.val < 442 then (if i.val < 441 then 12353 else 274497) else (if i.val < 443 then 143425 else 405569)) else (if i.val < 446 then (if i.val < 445 then 1089 else 263233) else (if i.val < 447 then 132161 else 394305)))))) else (if i.val < 480 then (if i.val < 464 then (if i.val < 456 then (if i.val < 452 then (if i.val < 450 then (if i.val < 449 then 33857 else 296001) else (if i.val < 451 then 164929 else 427073)) else (if i.val < 454 then (if i.val < 453 then 9281 else 271425) else (if i.val < 455 then 140353 else 402497))) else (if i.val < 460 then (if i.val < 458 then (if i.val < 457 then 42049 else 304193) else (if i.val < 459 then 173121 else 435265)) else (if i.val < 462 then (if i.val < 461 then 5185 else 267329) else (if i.val < 463 then 136257 else 398401)))) else (if i.val < 472 then (if i.val < 468 then (if i.val < 466 then (if i.val < 465 then 13377 else 275521) else (if i.val < 467 then 144449 else 406593)) else (if i.val < 470 then (if i.val < 469 then 262177 else 393249) else (if i.val < 471 then 270369 else 401441))) else (if i.val < 476 then (if i.val < 474 then (if i.val < 473 then 266273 else 397345) else (if i.val < 475 then 274465 else 405537)) else (if i.val < 478 then (if i.val < 477 then 263201 else 394273) else (if i.val < 479 then 295969 else 427041))))) else (if i.val < 496 then (if i.val < 488 then (if i.val < 484 then (if i.val < 482 then (if i.val < 481 then 271393 else 402465) else (if i.val < 483 then 304161 else 435233)) else (if i.val < 486 then (if i.val < 485 then 267297 else 398369) else (if i.val < 487 then 275489 else 406561))) else (if i.val < 492 then (if i.val < 490 then (if i.val < 489 then 97 else 262241) else (if i.val < 491 then 131169 else 393313)) else (if i.val < 494 then (if i.val < 493 then 8289 else 270433) else (if i.val < 495 then 139361 else 401505)))) else (if i.val < 504 then (if i.val < 500 then (if i.val < 498 then (if i.val < 497 then 4193 else 266337) else (if i.val < 499 then 135265 else 397409)) else (if i.val < 502 then (if i.val < 501 then 12385 else 274529) else (if i.val < 503 then 143457 else 405601))) else (if i.val < 508 then (if i.val < 506 then (if i.val < 505 then 1121 else 263265) else (if i.val < 507 then 132193 else 394337)) else (if i.val < 510 then (if i.val < 509 then 33889 else 296033) else (if i.val < 511 then 164961 else 427105)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 4 of `rowValue` covering candidate indices `512` to `639`. -/
def rowValueChunk4 (i : Fin 891) : Nat := (if i.val < 576 then (if i.val < 544 then (if i.val < 528 then (if i.val < 520 then (if i.val < 516 then (if i.val < 514 then (if i.val < 513 then 9313 else 271457) else (if i.val < 515 then 140385 else 402529)) else (if i.val < 518 then (if i.val < 517 then 42081 else 304225) else (if i.val < 519 then 173153 else 435297))) else (if i.val < 524 then (if i.val < 522 then (if i.val < 521 then 5217 else 267361) else (if i.val < 523 then 136289 else 398433)) else (if i.val < 526 then (if i.val < 525 then 13409 else 275553) else (if i.val < 527 then 144481 else 406625)))) else (if i.val < 536 then (if i.val < 532 then (if i.val < 530 then (if i.val < 529 then 1249 else 132321) else (if i.val < 531 then 394465 else 34017)) else (if i.val < 534 then (if i.val < 533 then 165089 else 9441) else (if i.val < 535 then 140513 else 402657))) else (if i.val < 540 then (if i.val < 538 then (if i.val < 537 then 42209 else 173281) else (if i.val < 539 then 5345 else 136417)) else (if i.val < 542 then (if i.val < 541 then 398561 else 13537) else (if i.val < 543 then 144609 else 406753))))) else (if i.val < 560 then (if i.val < 552 then (if i.val < 548 then (if i.val < 546 then (if i.val < 545 then 262147 else 393219) else (if i.val < 547 then 270339 else 401411)) else (if i.val < 550 then (if i.val < 549 then 266243 else 397315) else (if i.val < 551 then 274435 else 405507))) else (if i.val < 556 then (if i.val < 554 then (if i.val < 553 then 67 else 262211) else (if i.val < 555 then 131139 else 393283)) else (if i.val < 558 then (if i.val < 557 then 8259 else 270403) else (if i.val < 559 then 139331 else 401475)))) else (if i.val < 568 then (if i.val < 564 then (if i.val < 562 then (if i.val < 561 then 4163 else 266307) else (if i.val < 563 then 135235 else 397379)) else (if i.val < 566 then (if i.val < 565 then 12355 else 274499) else (if i.val < 567 then 143427 else 405571))) else (if i.val < 572 then (if i.val < 570 then (if i.val < 569 then 262179 else 393251) else (if i.val < 571 then 270371 else 401443)) else (if i.val < 574 then (if i.val < 573 then 266275 else 397347) else (if i.val < 575 then 274467 else 405539)))))) else (if i.val < 608 then (if i.val < 592 then (if i.val < 584 then (if i.val < 580 then (if i.val < 578 then (if i.val < 577 then 99 else 262243) else (if i.val < 579 then 131171 else 393315)) else (if i.val < 582 then (if i.val < 581 then 8291 else 270435) else (if i.val < 583 then 139363 else 401507))) else (if i.val < 588 then (if i.val < 586 then (if i.val < 585 then 4195 else 266339) else (if i.val < 587 then 135267 else 397411)) else (if i.val < 590 then (if i.val < 589 then 12387 else 274531) else (if i.val < 591 then 143459 else 405603)))) else (if i.val < 600 then (if i.val < 596 then (if i.val < 594 then (if i.val < 593 then 262151 else 393223) else (if i.val < 595 then 270343 else 401415)) else (if i.val < 598 then (if i.val < 597 then 266247 else 397319) else (if i.val < 599 then 274439 else 405511))) else (if i.val < 604 then (if i.val < 602 then (if i.val < 601 then 71 else 262215) else (if i.val < 603 then 131143 else 393287)) else (if i.val < 606 then (if i.val < 605 then 8263 else 270407) else (if i.val < 607 then 139335 else 401479))))) else (if i.val < 624 then (if i.val < 616 then (if i.val < 612 then (if i.val < 610 then (if i.val < 609 then 4167 else 266311) else (if i.val < 611 then 135239 else 397383)) else (if i.val < 614 then (if i.val < 613 then 12359 else 274503) else (if i.val < 615 then 143431 else 405575))) else (if i.val < 620 then (if i.val < 618 then (if i.val < 617 then 262183 else 393255) else (if i.val < 619 then 270375 else 401447)) else (if i.val < 622 then (if i.val < 621 then 266279 else 397351) else (if i.val < 623 then 274471 else 405543)))) else (if i.val < 632 then (if i.val < 628 then (if i.val < 626 then (if i.val < 625 then 103 else 262247) else (if i.val < 627 then 131175 else 393319)) else (if i.val < 630 then (if i.val < 629 then 8295 else 270439) else (if i.val < 631 then 139367 else 401511))) else (if i.val < 636 then (if i.val < 634 then (if i.val < 633 then 4199 else 266343) else (if i.val < 635 then 135271 else 397415)) else (if i.val < 638 then (if i.val < 637 then 12391 else 274535) else (if i.val < 639 then 143463 else 405607)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 5 of `rowValue` covering candidate indices `640` to `767`. -/
def rowValueChunk5 (i : Fin 891) : Nat := (if i.val < 704 then (if i.val < 672 then (if i.val < 656 then (if i.val < 648 then (if i.val < 644 then (if i.val < 642 then (if i.val < 641 then 262159 else 393231) else (if i.val < 643 then 270351 else 401423)) else (if i.val < 646 then (if i.val < 645 then 266255 else 397327) else (if i.val < 647 then 274447 else 405519))) else (if i.val < 652 then (if i.val < 650 then (if i.val < 649 then 264207 else 395279) else (if i.val < 651 then 272399 else 403471)) else (if i.val < 654 then (if i.val < 653 then 268303 else 399375) else (if i.val < 655 then 276495 else 407567)))) else (if i.val < 664 then (if i.val < 660 then (if i.val < 658 then (if i.val < 657 then 265231 else 396303) else (if i.val < 659 then 273423 else 404495)) else (if i.val < 662 then (if i.val < 661 then 269327 else 400399) else (if i.val < 663 then 277519 else 408591))) else (if i.val < 668 then (if i.val < 666 then (if i.val < 665 then 79 else 262223) else (if i.val < 667 then 131151 else 393295)) else (if i.val < 670 then (if i.val < 669 then 8271 else 270415) else (if i.val < 671 then 139343 else 401487))))) else (if i.val < 688 then (if i.val < 680 then (if i.val < 676 then (if i.val < 674 then (if i.val < 673 then 4175 else 266319) else (if i.val < 675 then 135247 else 397391)) else (if i.val < 678 then (if i.val < 677 then 12367 else 274511) else (if i.val < 679 then 143439 else 405583))) else (if i.val < 684 then (if i.val < 682 then (if i.val < 681 then 3151 else 265295) else (if i.val < 683 then 134223 else 396367)) else (if i.val < 686 then (if i.val < 685 then 11343 else 273487) else (if i.val < 687 then 142415 else 404559)))) else (if i.val < 696 then (if i.val < 692 then (if i.val < 690 then (if i.val < 689 then 7247 else 269391) else (if i.val < 691 then 138319 else 400463)) else (if i.val < 694 then (if i.val < 693 then 15439 else 277583) else (if i.val < 695 then 146511 else 408655))) else (if i.val < 700 then (if i.val < 698 then (if i.val < 697 then 262191 else 393263) else (if i.val < 699 then 270383 else 401455)) else (if i.val < 702 then (if i.val < 701 then 266287 else 397359) else (if i.val < 703 then 274479 else 405551)))))) else (if i.val < 736 then (if i.val < 720 then (if i.val < 712 then (if i.val < 708 then (if i.val < 706 then (if i.val < 705 then 264239 else 395311) else (if i.val < 707 then 272431 else 403503)) else (if i.val < 710 then (if i.val < 709 then 268335 else 399407) else (if i.val < 711 then 276527 else 407599))) else (if i.val < 716 then (if i.val < 714 then (if i.val < 713 then 265263 else 396335) else (if i.val < 715 then 273455 else 404527)) else (if i.val < 718 then (if i.val < 717 then 269359 else 400431) else (if i.val < 719 then 277551 else 408623)))) else (if i.val < 728 then (if i.val < 724 then (if i.val < 722 then (if i.val < 721 then 111 else 262255) else (if i.val < 723 then 131183 else 393327)) else (if i.val < 726 then (if i.val < 725 then 8303 else 270447) else (if i.val < 727 then 139375 else 401519))) else (if i.val < 732 then (if i.val < 730 then (if i.val < 729 then 4207 else 266351) else (if i.val < 731 then 135279 else 397423)) else (if i.val < 734 then (if i.val < 733 then 12399 else 274543) else (if i.val < 735 then 143471 else 405615))))) else (if i.val < 752 then (if i.val < 744 then (if i.val < 740 then (if i.val < 738 then (if i.val < 737 then 3183 else 265327) else (if i.val < 739 then 134255 else 396399)) else (if i.val < 742 then (if i.val < 741 then 11375 else 273519) else (if i.val < 743 then 142447 else 404591))) else (if i.val < 748 then (if i.val < 746 then (if i.val < 745 then 7279 else 269423) else (if i.val < 747 then 138351 else 400495)) else (if i.val < 750 then (if i.val < 749 then 15471 else 277615) else (if i.val < 751 then 146543 else 408687)))) else (if i.val < 760 then (if i.val < 756 then (if i.val < 754 then (if i.val < 753 then 262175 else 393247) else (if i.val < 755 then 270367 else 401439)) else (if i.val < 758 then (if i.val < 757 then 266271 else 397343) else (if i.val < 759 then 274463 else 405535))) else (if i.val < 764 then (if i.val < 762 then (if i.val < 761 then 264223 else 395295) else (if i.val < 763 then 272415 else 403487)) else (if i.val < 766 then (if i.val < 765 then 268319 else 399391) else (if i.val < 767 then 276511 else 407583)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 6 of `rowValue` covering candidate indices `768` to `890`. -/
def rowValueChunk6 (i : Fin 891) : Nat := (if i.val < 829 then (if i.val < 798 then (if i.val < 783 then (if i.val < 775 then (if i.val < 771 then (if i.val < 769 then 265247 else (if i.val < 770 then 396319 else 273439)) else (if i.val < 773 then (if i.val < 772 then 404511 else 269343) else (if i.val < 774 then 400415 else 277535))) else (if i.val < 779 then (if i.val < 777 then (if i.val < 776 then 408607 else 95) else (if i.val < 778 then 262239 else 131167)) else (if i.val < 781 then (if i.val < 780 then 393311 else 8287) else (if i.val < 782 then 270431 else 139359)))) else (if i.val < 790 then (if i.val < 786 then (if i.val < 784 then 401503 else (if i.val < 785 then 4191 else 266335)) else (if i.val < 788 then (if i.val < 787 then 135263 else 397407) else (if i.val < 789 then 12383 else 274527))) else (if i.val < 794 then (if i.val < 792 then (if i.val < 791 then 143455 else 405599) else (if i.val < 793 then 3167 else 265311)) else (if i.val < 796 then (if i.val < 795 then 134239 else 396383) else (if i.val < 797 then 11359 else 273503))))) else (if i.val < 813 then (if i.val < 805 then (if i.val < 801 then (if i.val < 799 then 142431 else (if i.val < 800 then 404575 else 7263)) else (if i.val < 803 then (if i.val < 802 then 269407 else 138335) else (if i.val < 804 then 400479 else 15455))) else (if i.val < 809 then (if i.val < 807 then (if i.val < 806 then 277599 else 146527) else (if i.val < 808 then 408671 else 262207)) else (if i.val < 811 then (if i.val < 810 then 393279 else 270399) else (if i.val < 812 then 401471 else 266303)))) else (if i.val < 821 then (if i.val < 817 then (if i.val < 815 then (if i.val < 814 then 397375 else 274495) else (if i.val < 816 then 405567 else 264255)) else (if i.val < 819 then (if i.val < 818 then 395327 else 272447) else (if i.val < 820 then 403519 else 268351))) else (if i.val < 825 then (if i.val < 823 then (if i.val < 822 then 399423 else 276543) else (if i.val < 824 then 407615 else 265279)) else (if i.val < 827 then (if i.val < 826 then 396351 else 273471) else (if i.val < 828 then 404543 else 269375)))))) else (if i.val < 860 then (if i.val < 844 then (if i.val < 836 then (if i.val < 832 then (if i.val < 830 then 400447 else (if i.val < 831 then 277567 else 408639)) else (if i.val < 834 then (if i.val < 833 then 264511 else 395583) else (if i.val < 835 then 272703 else 403775))) else (if i.val < 840 then (if i.val < 838 then (if i.val < 837 then 268607 else 399679) else (if i.val < 839 then 276799 else 407871)) else (if i.val < 842 then (if i.val < 841 then 269119 else 400191) else (if i.val < 843 then 277311 else 408383)))) else (if i.val < 852 then (if i.val < 848 then (if i.val < 846 then (if i.val < 845 then 127 else 262271) else (if i.val < 847 then 131199 else 393343)) else (if i.val < 850 then (if i.val < 849 then 8319 else 270463) else (if i.val < 851 then 139391 else 401535))) else (if i.val < 856 then (if i.val < 854 then (if i.val < 853 then 4223 else 266367) else (if i.val < 855 then 135295 else 397439)) else (if i.val < 858 then (if i.val < 857 then 12415 else 274559) else (if i.val < 859 then 143487 else 405631))))) else (if i.val < 875 then (if i.val < 867 then (if i.val < 863 then (if i.val < 861 then 3199 else (if i.val < 862 then 265343 else 134271)) else (if i.val < 865 then (if i.val < 864 then 396415 else 11391) else (if i.val < 866 then 273535 else 142463))) else (if i.val < 871 then (if i.val < 869 then (if i.val < 868 then 404607 else 7295) else (if i.val < 870 then 269439 else 138367)) else (if i.val < 873 then (if i.val < 872 then 400511 else 15487) else (if i.val < 874 then 277631 else 146559)))) else (if i.val < 883 then (if i.val < 879 then (if i.val < 877 then (if i.val < 876 then 408703 else 3583) else (if i.val < 878 then 134655 else 396799)) else (if i.val < 881 then (if i.val < 880 then 11775 else 142847) else (if i.val < 882 then 404991 else 7679))) else (if i.val < 887 then (if i.val < 885 then (if i.val < 884 then 138751 else 400895) else (if i.val < 886 then 15871 else 146943)) else (if i.val < 889 then (if i.val < 888 then 409087 else 16383) else (if i.val < 890 then 147455 else 409599)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The natural-number encoding of each candidate, with the first coordinate as bit zero. -/
def rowValue (i : Fin 891) : Nat := (if i.val < 384 then (if i.val < 128 then rowValueChunk0 i else (if i.val < 256 then rowValueChunk1 i else rowValueChunk2 i)) else (if i.val < 640 then (if i.val < 512 then rowValueChunk3 i else rowValueChunk4 i) else (if i.val < 768 then rowValueChunk5 i else rowValueChunk6 i)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The finite table of candidate assignments to the projected study coordinates. -/
def candidates (i : Fin 891) (j : Fin 19) : Bool := (rowValue i).testBit j.val
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The inclusion of the ordered study coordinates into the full Boolean theory. -/
def projection (i : Fin 19) : Fin 152 := (if i.val < 9 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then ⟨133, of_decide_eq_true rfl⟩ else ⟨109, of_decide_eq_true rfl⟩) else (if i.val < 3 then ⟨26, of_decide_eq_true rfl⟩ else ⟨95, of_decide_eq_true rfl⟩)) else (if i.val < 6 then (if i.val < 5 then ⟨102, of_decide_eq_true rfl⟩ else ⟨61, of_decide_eq_true rfl⟩) else (if i.val < 7 then ⟨116, of_decide_eq_true rfl⟩ else (if i.val < 8 then ⟨114, of_decide_eq_true rfl⟩ else ⟨92, of_decide_eq_true rfl⟩)))) else (if i.val < 14 then (if i.val < 11 then (if i.val < 10 then ⟨24, of_decide_eq_true rfl⟩ else ⟨84, of_decide_eq_true rfl⟩) else (if i.val < 12 then ⟨100, of_decide_eq_true rfl⟩ else (if i.val < 13 then ⟨10, of_decide_eq_true rfl⟩ else ⟨69, of_decide_eq_true rfl⟩))) else (if i.val < 16 then (if i.val < 15 then ⟨22, of_decide_eq_true rfl⟩ else ⟨120, of_decide_eq_true rfl⟩) else (if i.val < 17 then ⟨88, of_decide_eq_true rfl⟩ else (if i.val < 18 then ⟨78, of_decide_eq_true rfl⟩ else ⟨33, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 1159) : List (Literal 152) := (if i.val < 579 then (if i.val < 289 then (if i.val < 144 then (if i.val < 72 then (if i.val < 36 then (if i.val < 18 then (if i.val < 9 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 3 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 6 then (if i.val < 5 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 7 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else (if i.val < 8 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 13 then (if i.val < 11 then (if i.val < 10 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]) else (if i.val < 12 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 15 then (if i.val < 14 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 16 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 17 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 27 then (if i.val < 22 then (if i.val < 20 then (if i.val < 19 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 21 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)])) else (if i.val < 24 then (if i.val < 23 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false)]) else (if i.val < 25 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 26 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 31 then (if i.val < 29 then (if i.val < 28 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]) else (if i.val < 30 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 33 then (if i.val < 32 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 34 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else (if i.val < 35 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 54 then (if i.val < 45 then (if i.val < 40 then (if i.val < 38 then (if i.val < 37 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 39 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 42 then (if i.val < 41 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨9, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)]) else (if i.val < 43 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 44 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 49 then (if i.val < 47 then (if i.val < 46 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 48 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)])) else (if i.val < 51 then (if i.val < 50 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 52 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 53 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 63 then (if i.val < 58 then (if i.val < 56 then (if i.val < 55 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 57 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 60 then (if i.val < 59 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 61 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 62 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 67 then (if i.val < 65 then (if i.val < 64 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨12, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 66 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 69 then (if i.val < 68 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 70 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 71 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 108 then (if i.val < 90 then (if i.val < 81 then (if i.val < 76 then (if i.val < 74 then (if i.val < 73 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 75 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false)] else [(⟨17, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])) else (if i.val < 78 then (if i.val < 77 then [(⟨17, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 79 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false)] else (if i.val < 80 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 85 then (if i.val < 83 then (if i.val < 82 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]) else (if i.val < 84 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 87 then (if i.val < 86 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 88 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 89 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 99 then (if i.val < 94 then (if i.val < 92 then (if i.val < 91 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 93 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])) else (if i.val < 96 then (if i.val < 95 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 97 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 98 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 103 then (if i.val < 101 then (if i.val < 100 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 102 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 105 then (if i.val < 104 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 106 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 107 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 126 then (if i.val < 117 then (if i.val < 112 then (if i.val < 110 then (if i.val < 109 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 111 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 114 then (if i.val < 113 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]) else (if i.val < 115 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 116 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 121 then (if i.val < 119 then (if i.val < 118 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 120 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 123 then (if i.val < 122 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 124 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 125 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 135 then (if i.val < 130 then (if i.val < 128 then (if i.val < 127 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 129 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 132 then (if i.val < 131 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]) else (if i.val < 133 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else (if i.val < 134 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 139 then (if i.val < 137 then (if i.val < 136 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨110, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 138 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 141 then (if i.val < 140 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 142 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 143 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 216 then (if i.val < 180 then (if i.val < 162 then (if i.val < 153 then (if i.val < 148 then (if i.val < 146 then (if i.val < 145 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 147 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)])) else (if i.val < 150 then (if i.val < 149 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 151 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 152 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 157 then (if i.val < 155 then (if i.val < 154 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 156 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 159 then (if i.val < 158 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 160 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else (if i.val < 161 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 171 then (if i.val < 166 then (if i.val < 164 then (if i.val < 163 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 165 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 168 then (if i.val < 167 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 169 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 170 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 175 then (if i.val < 173 then (if i.val < 172 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)]) else (if i.val < 174 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 177 then (if i.val < 176 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 178 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 179 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 198 then (if i.val < 189 then (if i.val < 184 then (if i.val < 182 then (if i.val < 181 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false)]) else (if i.val < 183 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)])) else (if i.val < 186 then (if i.val < 185 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 187 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 188 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 193 then (if i.val < 191 then (if i.val < 190 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]) else (if i.val < 192 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)])) else (if i.val < 195 then (if i.val < 194 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 196 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 197 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 207 then (if i.val < 202 then (if i.val < 200 then (if i.val < 199 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 201 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 204 then (if i.val < 203 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 205 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 206 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 211 then (if i.val < 209 then (if i.val < 208 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 210 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])) else (if i.val < 213 then (if i.val < 212 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 214 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 215 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 252 then (if i.val < 234 then (if i.val < 225 then (if i.val < 220 then (if i.val < 218 then (if i.val < 217 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 219 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 222 then (if i.val < 221 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 223 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 224 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 229 then (if i.val < 227 then (if i.val < 226 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 228 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 231 then (if i.val < 230 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, false)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]) else (if i.val < 232 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 233 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 243 then (if i.val < 238 then (if i.val < 236 then (if i.val < 235 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 237 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 240 then (if i.val < 239 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 241 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else (if i.val < 242 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 247 then (if i.val < 245 then (if i.val < 244 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 246 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 249 then (if i.val < 248 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 250 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 251 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 270 then (if i.val < 261 then (if i.val < 256 then (if i.val < 254 then (if i.val < 253 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]) else (if i.val < 255 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 258 then (if i.val < 257 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨123, of_decide_eq_true rfl⟩, false)]) else (if i.val < 259 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else (if i.val < 260 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨129, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 265 then (if i.val < 263 then (if i.val < 262 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)]) else (if i.val < 264 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 267 then (if i.val < 266 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 268 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 269 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 279 then (if i.val < 274 then (if i.val < 272 then (if i.val < 271 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨110, of_decide_eq_true rfl⟩, false)]) else (if i.val < 273 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])) else (if i.val < 276 then (if i.val < 275 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 277 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 278 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 284 then (if i.val < 281 then (if i.val < 280 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 282 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 283 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 286 then (if i.val < 285 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 287 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 288 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 434 then (if i.val < 361 then (if i.val < 325 then (if i.val < 307 then (if i.val < 298 then (if i.val < 293 then (if i.val < 291 then (if i.val < 290 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨123, of_decide_eq_true rfl⟩, true)]) else (if i.val < 292 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨123, of_decide_eq_true rfl⟩, true)])) else (if i.val < 295 then (if i.val < 294 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 296 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 297 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 302 then (if i.val < 300 then (if i.val < 299 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 301 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 304 then (if i.val < 303 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 305 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 306 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 316 then (if i.val < 311 then (if i.val < 309 then (if i.val < 308 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)]) else (if i.val < 310 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 313 then (if i.val < 312 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 314 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 315 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 320 then (if i.val < 318 then (if i.val < 317 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 319 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)])) else (if i.val < 322 then (if i.val < 321 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 323 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 324 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 343 then (if i.val < 334 then (if i.val < 329 then (if i.val < 327 then (if i.val < 326 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 328 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])) else (if i.val < 331 then (if i.val < 330 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]) else (if i.val < 332 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 333 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true), (⟨80, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 338 then (if i.val < 336 then (if i.val < 335 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 337 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)])) else (if i.val < 340 then (if i.val < 339 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 341 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)] else (if i.val < 342 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 352 then (if i.val < 347 then (if i.val < 345 then (if i.val < 344 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 346 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)])) else (if i.val < 349 then (if i.val < 348 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)]) else (if i.val < 350 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, true)] else (if i.val < 351 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨88, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 356 then (if i.val < 354 then (if i.val < 353 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨22, of_decide_eq_true rfl⟩, false)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]) else (if i.val < 355 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)])) else (if i.val < 358 then (if i.val < 357 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 359 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true), (⟨110, of_decide_eq_true rfl⟩, false)] else (if i.val < 360 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 397 then (if i.val < 379 then (if i.val < 370 then (if i.val < 365 then (if i.val < 363 then (if i.val < 362 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 364 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])) else (if i.val < 367 then (if i.val < 366 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 368 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else (if i.val < 369 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 374 then (if i.val < 372 then (if i.val < 371 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]) else (if i.val < 373 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨54, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 376 then (if i.val < 375 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 377 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 378 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 388 then (if i.val < 383 then (if i.val < 381 then (if i.val < 380 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 382 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)])) else (if i.val < 385 then (if i.val < 384 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 386 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 387 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 392 then (if i.val < 390 then (if i.val < 389 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 391 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)])) else (if i.val < 394 then (if i.val < 393 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 395 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 396 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 415 then (if i.val < 406 then (if i.val < 401 then (if i.val < 399 then (if i.val < 398 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 400 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 403 then (if i.val < 402 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 404 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 405 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 410 then (if i.val < 408 then (if i.val < 407 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 409 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)])) else (if i.val < 412 then (if i.val < 411 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]) else (if i.val < 413 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 414 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 424 then (if i.val < 419 then (if i.val < 417 then (if i.val < 416 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 418 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)])) else (if i.val < 421 then (if i.val < 420 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]) else (if i.val < 422 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 423 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 429 then (if i.val < 426 then (if i.val < 425 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]) else (if i.val < 427 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else (if i.val < 428 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 431 then (if i.val < 430 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 432 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 433 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 506 then (if i.val < 470 then (if i.val < 452 then (if i.val < 443 then (if i.val < 438 then (if i.val < 436 then (if i.val < 435 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 437 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])) else (if i.val < 440 then (if i.val < 439 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)]) else (if i.val < 441 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 442 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 447 then (if i.val < 445 then (if i.val < 444 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 446 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)])) else (if i.val < 449 then (if i.val < 448 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)]) else (if i.val < 450 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 451 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 461 then (if i.val < 456 then (if i.val < 454 then (if i.val < 453 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 455 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 458 then (if i.val < 457 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 459 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 460 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 465 then (if i.val < 463 then (if i.val < 462 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false)]) else (if i.val < 464 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)])) else (if i.val < 467 then (if i.val < 466 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 468 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 469 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 488 then (if i.val < 479 then (if i.val < 474 then (if i.val < 472 then (if i.val < 471 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 473 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])) else (if i.val < 476 then (if i.val < 475 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 477 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 478 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 483 then (if i.val < 481 then (if i.val < 480 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 482 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])) else (if i.val < 485 then (if i.val < 484 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)]) else (if i.val < 486 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 487 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 497 then (if i.val < 492 then (if i.val < 490 then (if i.val < 489 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)]) else (if i.val < 491 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 494 then (if i.val < 493 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)]) else (if i.val < 495 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨68, of_decide_eq_true rfl⟩, false)] else (if i.val < 496 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 501 then (if i.val < 499 then (if i.val < 498 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false)]) else (if i.val < 500 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 503 then (if i.val < 502 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)]) else (if i.val < 504 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 505 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 542 then (if i.val < 524 then (if i.val < 515 then (if i.val < 510 then (if i.val < 508 then (if i.val < 507 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨110, of_decide_eq_true rfl⟩, false)]) else (if i.val < 509 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 512 then (if i.val < 511 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 513 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else (if i.val < 514 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 519 then (if i.val < 517 then (if i.val < 516 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 518 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])) else (if i.val < 521 then (if i.val < 520 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 522 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 523 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 533 then (if i.val < 528 then (if i.val < 526 then (if i.val < 525 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]) else (if i.val < 527 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)])) else (if i.val < 530 then (if i.val < 529 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 531 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 532 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 537 then (if i.val < 535 then (if i.val < 534 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 536 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 539 then (if i.val < 538 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 540 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 541 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 560 then (if i.val < 551 then (if i.val < 546 then (if i.val < 544 then (if i.val < 543 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 545 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])) else (if i.val < 548 then (if i.val < 547 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 549 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 550 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 555 then (if i.val < 553 then (if i.val < 552 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 554 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)])) else (if i.val < 557 then (if i.val < 556 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 558 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 559 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 569 then (if i.val < 564 then (if i.val < 562 then (if i.val < 561 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)]) else (if i.val < 563 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 566 then (if i.val < 565 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 567 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 568 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 574 then (if i.val < 571 then (if i.val < 570 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 572 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 573 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 576 then (if i.val < 575 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 577 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 578 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)])))))))))) else (if i.val < 869 then (if i.val < 724 then (if i.val < 651 then (if i.val < 615 then (if i.val < 597 then (if i.val < 588 then (if i.val < 583 then (if i.val < 581 then (if i.val < 580 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)]) else (if i.val < 582 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)])) else (if i.val < 585 then (if i.val < 584 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false)]) else (if i.val < 586 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 587 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 592 then (if i.val < 590 then (if i.val < 589 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 591 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)])) else (if i.val < 594 then (if i.val < 593 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 595 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 596 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 606 then (if i.val < 601 then (if i.val < 599 then (if i.val < 598 then [(⟨70, of_decide_eq_true rfl⟩, true), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 600 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)])) else (if i.val < 603 then (if i.val < 602 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 604 then [(⟨132, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 605 then [(⟨132, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨88, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨88, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 610 then (if i.val < 608 then (if i.val < 607 then [(⟨132, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 609 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 612 then (if i.val < 611 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 613 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 614 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 633 then (if i.val < 624 then (if i.val < 619 then (if i.val < 617 then (if i.val < 616 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 618 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 621 then (if i.val < 620 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 622 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else (if i.val < 623 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 628 then (if i.val < 626 then (if i.val < 625 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 627 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 630 then (if i.val < 629 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 631 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 632 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 642 then (if i.val < 637 then (if i.val < 635 then (if i.val < 634 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 636 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 639 then (if i.val < 638 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]) else (if i.val < 640 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 641 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true), (⟨141, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 646 then (if i.val < 644 then (if i.val < 643 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨102, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 645 then [(⟨102, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨102, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 648 then (if i.val < 647 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 649 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 650 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 687 then (if i.val < 669 then (if i.val < 660 then (if i.val < 655 then (if i.val < 653 then (if i.val < 652 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 654 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])) else (if i.val < 657 then (if i.val < 656 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 658 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false)] else (if i.val < 659 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 664 then (if i.val < 662 then (if i.val < 661 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 663 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 666 then (if i.val < 665 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 667 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 668 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 678 then (if i.val < 673 then (if i.val < 671 then (if i.val < 670 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 672 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 675 then (if i.val < 674 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 676 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 677 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 682 then (if i.val < 680 then (if i.val < 679 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 681 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 684 then (if i.val < 683 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 685 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)] else (if i.val < 686 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 705 then (if i.val < 696 then (if i.val < 691 then (if i.val < 689 then (if i.val < 688 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 690 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 693 then (if i.val < 692 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 694 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨29, of_decide_eq_true rfl⟩, false)] else (if i.val < 695 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨70, of_decide_eq_true rfl⟩, false)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 700 then (if i.val < 698 then (if i.val < 697 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨96, of_decide_eq_true rfl⟩, true)]) else (if i.val < 699 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 702 then (if i.val < 701 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 703 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 704 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 714 then (if i.val < 709 then (if i.val < 707 then (if i.val < 706 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 708 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 711 then (if i.val < 710 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 712 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 713 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 719 then (if i.val < 716 then (if i.val < 715 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)]) else (if i.val < 717 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 718 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 721 then (if i.val < 720 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 722 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 723 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 796 then (if i.val < 760 then (if i.val < 742 then (if i.val < 733 then (if i.val < 728 then (if i.val < 726 then (if i.val < 725 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 727 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 730 then (if i.val < 729 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 731 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false)] else (if i.val < 732 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 737 then (if i.val < 735 then (if i.val < 734 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)]) else (if i.val < 736 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 739 then (if i.val < 738 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 740 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 741 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 751 then (if i.val < 746 then (if i.val < 744 then (if i.val < 743 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 745 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 748 then (if i.val < 747 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 749 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)] else (if i.val < 750 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 755 then (if i.val < 753 then (if i.val < 752 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)]) else (if i.val < 754 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)])) else (if i.val < 757 then (if i.val < 756 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 758 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 759 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 778 then (if i.val < 769 then (if i.val < 764 then (if i.val < 762 then (if i.val < 761 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)]) else (if i.val < 763 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 766 then (if i.val < 765 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]) else (if i.val < 767 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 768 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 773 then (if i.val < 771 then (if i.val < 770 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 772 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 775 then (if i.val < 774 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 776 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 777 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 787 then (if i.val < 782 then (if i.val < 780 then (if i.val < 779 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 781 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 784 then (if i.val < 783 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)]) else (if i.val < 785 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else (if i.val < 786 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 791 then (if i.val < 789 then (if i.val < 788 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true), (⟨139, of_decide_eq_true rfl⟩, true)]) else (if i.val < 790 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 793 then (if i.val < 792 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 794 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 795 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 832 then (if i.val < 814 then (if i.val < 805 then (if i.val < 800 then (if i.val < 798 then (if i.val < 797 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 799 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)])) else (if i.val < 802 then (if i.val < 801 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 803 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 804 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 809 then (if i.val < 807 then (if i.val < 806 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 808 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)])) else (if i.val < 811 then (if i.val < 810 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 812 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else (if i.val < 813 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 823 then (if i.val < 818 then (if i.val < 816 then (if i.val < 815 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 817 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 820 then (if i.val < 819 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 821 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 822 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 827 then (if i.val < 825 then (if i.val < 824 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 826 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 829 then (if i.val < 828 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 830 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 831 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 850 then (if i.val < 841 then (if i.val < 836 then (if i.val < 834 then (if i.val < 833 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 835 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 838 then (if i.val < 837 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 839 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 840 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 845 then (if i.val < 843 then (if i.val < 842 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 844 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])) else (if i.val < 847 then (if i.val < 846 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 848 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 849 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 859 then (if i.val < 854 then (if i.val < 852 then (if i.val < 851 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)]) else (if i.val < 853 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])) else (if i.val < 856 then (if i.val < 855 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 857 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 858 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 864 then (if i.val < 861 then (if i.val < 860 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 862 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 863 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 866 then (if i.val < 865 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 867 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else (if i.val < 868 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1014 then (if i.val < 941 then (if i.val < 905 then (if i.val < 887 then (if i.val < 878 then (if i.val < 873 then (if i.val < 871 then (if i.val < 870 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 872 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 875 then (if i.val < 874 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)]) else (if i.val < 876 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else (if i.val < 877 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 882 then (if i.val < 880 then (if i.val < 879 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]) else (if i.val < 881 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 884 then (if i.val < 883 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 885 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 886 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 896 then (if i.val < 891 then (if i.val < 889 then (if i.val < 888 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 890 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 893 then (if i.val < 892 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 894 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else (if i.val < 895 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 900 then (if i.val < 898 then (if i.val < 897 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 899 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 902 then (if i.val < 901 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 903 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 904 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 923 then (if i.val < 914 then (if i.val < 909 then (if i.val < 907 then (if i.val < 906 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 908 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])) else (if i.val < 911 then (if i.val < 910 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 912 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 913 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 918 then (if i.val < 916 then (if i.val < 915 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 917 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 920 then (if i.val < 919 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨149, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)]) else (if i.val < 921 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else (if i.val < 922 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨149, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 932 then (if i.val < 927 then (if i.val < 925 then (if i.val < 924 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 926 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨149, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 929 then (if i.val < 928 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 930 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 931 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 936 then (if i.val < 934 then (if i.val < 933 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)]) else (if i.val < 935 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 938 then (if i.val < 937 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 939 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 940 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 977 then (if i.val < 959 then (if i.val < 950 then (if i.val < 945 then (if i.val < 943 then (if i.val < 942 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]) else (if i.val < 944 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])) else (if i.val < 947 then (if i.val < 946 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 948 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 949 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 954 then (if i.val < 952 then (if i.val < 951 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 953 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 956 then (if i.val < 955 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 957 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else (if i.val < 958 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 968 then (if i.val < 963 then (if i.val < 961 then (if i.val < 960 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]) else (if i.val < 962 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 965 then (if i.val < 964 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 966 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 967 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 972 then (if i.val < 970 then (if i.val < 969 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 971 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 974 then (if i.val < 973 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]) else (if i.val < 975 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 976 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 995 then (if i.val < 986 then (if i.val < 981 then (if i.val < 979 then (if i.val < 978 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 980 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 983 then (if i.val < 982 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 984 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else (if i.val < 985 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 990 then (if i.val < 988 then (if i.val < 987 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]) else (if i.val < 989 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])) else (if i.val < 992 then (if i.val < 991 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 993 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 994 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1004 then (if i.val < 999 then (if i.val < 997 then (if i.val < 996 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 998 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1001 then (if i.val < 1000 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1002 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 1003 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1009 then (if i.val < 1006 then (if i.val < 1005 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1007 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 1008 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1011 then (if i.val < 1010 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1012 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 1013 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1086 then (if i.val < 1050 then (if i.val < 1032 then (if i.val < 1023 then (if i.val < 1018 then (if i.val < 1016 then (if i.val < 1015 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1017 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1020 then (if i.val < 1019 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1021 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 1022 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1027 then (if i.val < 1025 then (if i.val < 1024 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1026 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1029 then (if i.val < 1028 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1030 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else (if i.val < 1031 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1041 then (if i.val < 1036 then (if i.val < 1034 then (if i.val < 1033 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1035 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1038 then (if i.val < 1037 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1039 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else (if i.val < 1040 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1045 then (if i.val < 1043 then (if i.val < 1042 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1044 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1047 then (if i.val < 1046 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1048 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 1049 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1068 then (if i.val < 1059 then (if i.val < 1054 then (if i.val < 1052 then (if i.val < 1051 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1053 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1056 then (if i.val < 1055 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1057 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 1058 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1063 then (if i.val < 1061 then (if i.val < 1060 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1062 then [(⟨114, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1065 then (if i.val < 1064 then [(⟨84, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1066 then [(⟨133, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1067 then [(⟨22, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1077 then (if i.val < 1072 then (if i.val < 1070 then (if i.val < 1069 then [(⟨39, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1071 then [(⟨146, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1074 then (if i.val < 1073 then [(⟨132, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨144, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1075 then [(⟨109, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1076 then [(⟨26, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1081 then (if i.val < 1079 then (if i.val < 1078 then [(⟨25, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨102, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1080 then [(⟨27, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1083 then (if i.val < 1082 then [(⟨88, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1084 then [(⟨137, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1085 then [(⟨139, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨149, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1122 then (if i.val < 1104 then (if i.val < 1095 then (if i.val < 1090 then (if i.val < 1088 then (if i.val < 1087 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1089 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1092 then (if i.val < 1091 then [(⟨115, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1093 then [(⟨90, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1094 then [(⟨121, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1099 then (if i.val < 1097 then (if i.val < 1096 then [(⟨41, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1098 then [(⟨141, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1101 then (if i.val < 1100 then [(⟨138, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1102 then [(⟨111, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1103 then [(⟨24, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1113 then (if i.val < 1108 then (if i.val < 1106 then (if i.val < 1105 then [(⟨4, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1107 then [(⟨6, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1110 then (if i.val < 1109 then [(⟨61, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1111 then [(⟨116, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1112 then [(⟨84, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1117 then (if i.val < 1115 then (if i.val < 1114 then [(⟨133, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1116 then [(⟨120, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1119 then (if i.val < 1118 then [(⟨118, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1120 then [(⟨131, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1121 then [(⟨132, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨144, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1140 then (if i.val < 1131 then (if i.val < 1126 then (if i.val < 1124 then (if i.val < 1123 then [(⟨109, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1125 then [(⟨95, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1128 then (if i.val < 1127 then [(⟨102, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1129 then [(⟨101, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1130 then [(⟨88, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1135 then (if i.val < 1133 then (if i.val < 1132 then [(⟨137, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1134 then [(⟨149, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1137 then (if i.val < 1136 then [(⟨32, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1138 then [(⟨66, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1139 then [(⟨115, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1149 then (if i.val < 1144 then (if i.val < 1142 then (if i.val < 1141 then [(⟨90, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1143 then [(⟨100, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1146 then (if i.val < 1145 then [(⟨79, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1147 then [(⟨126, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1148 then [(⟨138, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1154 then (if i.val < 1151 then (if i.val < 1150 then [(⟨111, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1152 then [(⟨4, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1153 then [(⟨73, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1156 then (if i.val < 1155 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1157 then [(⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 1158 then [(⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, true)])))))))))))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 152 891 1159 := (.reject ⟨1155, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 19807040628566084398385987584 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 152 891 1159 := (.reject ⟨1156, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 19807040628566084398385987584 6125082604576892342340742933771827806208 cert5 = true := by
  decide +kernel
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 152 891 1159 := (.reject ⟨847, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 5444517870754822456042559803306677370880 680564733841876926926749223659629445120 cert7 = true := by
  decide +kernel
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 152 891 1159 := (.reject ⟨294, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 5444517870754822456042559812102770393088 3402823669209384634633746074317682114560 cert9 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 152 891 1159 := (.reject ⟨848, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 8166776806122330163749556671556916084736 680564774406697343155909677387213701120 cert12 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 152 891 1159 := (.reject ⟨849, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 8166776846687149371052897519451418656768 2041694201525631989706067259219783974912 cert14 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 152 891 1159 := (.reject ⟨1097, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 9527906314370903224906395949178491502592 1430035966420510050829123231535371413572550656 cert18 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 152 891 1159 := (.reject ⟨854, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 1427257220612274251961510875845444314874249216 2788273714550169770837557233781456542629888 cert20 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 152 891 1159 := (.reject ⟨1145, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 1427257220612274251961511170993349494227075072 2857283659126469931887409200984866549955297280 cert22 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 152 891 1159 := (.reject ⟨1157, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339766992568320 2788273714550169770837262085876277189806080 cert24 = true := by
  decide +kernel
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 152 891 1159 := (.reject ⟨51, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339766992570368 2788273714550169770837262085876277324021888 cert27 = true := by
  decide +kernel
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 152 891 1159 := (.reject ⟨842, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 716934793790909117145035845442170059554300592 cert42 = true := by
  decide +kernel
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 152 891 1159 := (.reject ⟨873, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605490349897775319040 716586344647182076158449350422309531606327989 cert49 = true := by
  decide +kernel
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 152 891 1159 := (.reject ⟨874, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605490349897775319041 716586344647182076158449350422309531606328244 cert51 = true := by
  decide +kernel
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 152 891 1159 := (.reject ⟨875, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605490349897775319297 716586344647182076158449350458338328625291956 cert53 = true := by
  decide +kernel
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 152 891 1159 := (.reject ⟨375, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605526378694794283265 716586344647182076158449350710539907758039732 cert55 = true := by
  decide +kernel
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 152 891 1159 := (.reject ⟨877, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605814609070945995009 716608122718665016220111006397185164771861172 cert57 = true := by
  decide +kernel
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 152 891 1159 := (.reject ⟨878, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 4282122833239403995126331261789484704111528193 716629900790147956281772662372060797937394356 cert59 = true := by
  decide +kernel
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 152 891 1159 := (.reject ⟨879, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 4282166389382369875249654573739235970442594561 717980141222252499381624546177741632210739892 cert62 = true := by
  decide +kernel
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 152 891 1159 := (.reject ⟨1158, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131276493036718337 717283253568624919607949014313745750803096244 cert69 = true := by
  decide +kernel
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 152 891 1159 := (.reject ⟨600, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 784196718587149797944047428529608971450852028 cert99 = true := by
  decide +kernel
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 152 891 1159 := (.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨6, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨16, of_decide_eq_true rfl⟩)
(.accept ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨853, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩)))))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨464, of_decide_eq_true rfl⟩))
(.reject ⟨628, of_decide_eq_true rfl⟩)))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨8, of_decide_eq_true rfl⟩)
(.accept ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨10, of_decide_eq_true rfl⟩)
(.accept ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩))))
(.reject ⟨43, of_decide_eq_true rfl⟩)))))))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨22, of_decide_eq_true rfl⟩))
(.reject ⟨853, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩)))))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨464, of_decide_eq_true rfl⟩))
(.reject ⟨628, of_decide_eq_true rfl⟩)))))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨26, of_decide_eq_true rfl⟩)
(.accept ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨28, of_decide_eq_true rfl⟩)
(.accept ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨30, of_decide_eq_true rfl⟩)
(.accept ⟨38, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨56, of_decide_eq_true rfl⟩)
(.accept ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨58, of_decide_eq_true rfl⟩)
(.accept ⟨66, of_decide_eq_true rfl⟩))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))
(.reject ⟨853, of_decide_eq_true rfl⟩)))
(.reject ⟨363, of_decide_eq_true rfl⟩)))
(.reject ⟨250, of_decide_eq_true rfl⟩))))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨40, of_decide_eq_true rfl⟩)
(.accept ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨42, of_decide_eq_true rfl⟩)
(.accept ⟨50, of_decide_eq_true rfl⟩))
(.reject ⟨549, of_decide_eq_true rfl⟩))
(.reject ⟨585, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩))))
(.reject ⟨43, of_decide_eq_true rfl⟩)))))))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨44, of_decide_eq_true rfl⟩)
(.accept ⟨52, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨46, of_decide_eq_true rfl⟩)
(.accept ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨549, of_decide_eq_true rfl⟩))
(.reject ⟨585, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩))))
(.reject ⟨43, of_decide_eq_true rfl⟩)))))))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨72, of_decide_eq_true rfl⟩)
(.accept ⟨80, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨74, of_decide_eq_true rfl⟩)
(.accept ⟨82, of_decide_eq_true rfl⟩))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))
(.reject ⟨853, of_decide_eq_true rfl⟩)))
(.reject ⟨363, of_decide_eq_true rfl⟩)))
(.reject ⟨250, of_decide_eq_true rfl⟩))))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨509, of_decide_eq_true rfl⟩)))
(.reject ⟨768, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨196, of_decide_eq_true rfl⟩)
(.accept ⟨198, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨200, of_decide_eq_true rfl⟩)
(.accept ⟨202, of_decide_eq_true rfl⟩))
(.reject ⟨846, of_decide_eq_true rfl⟩))))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨204, of_decide_eq_true rfl⟩)
(.accept ⟨206, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨208, of_decide_eq_true rfl⟩)
(.accept ⟨210, of_decide_eq_true rfl⟩))
(.reject ⟨846, of_decide_eq_true rfl⟩))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩)))))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.reject ⟨628, of_decide_eq_true rfl⟩)))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨212, of_decide_eq_true rfl⟩)
(.accept ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨214, of_decide_eq_true rfl⟩)
(.accept ⟨218, of_decide_eq_true rfl⟩)))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨224, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨226, of_decide_eq_true rfl⟩)))
(.reject ⟨846, of_decide_eq_true rfl⟩))))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨228, of_decide_eq_true rfl⟩)
(.accept ⟨234, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨230, of_decide_eq_true rfl⟩)
(.accept ⟨236, of_decide_eq_true rfl⟩)))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨240, of_decide_eq_true rfl⟩)
(.accept ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨242, of_decide_eq_true rfl⟩)
(.accept ⟨248, of_decide_eq_true rfl⟩)))
(.reject ⟨846, of_decide_eq_true rfl⟩))))))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨509, of_decide_eq_true rfl⟩)))
(.reject ⟨743, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346870370830593 784196718587149797944349659984512620154593980 cert101 = true := by
  decide +kernel
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 152 891 1159 := (.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨1, of_decide_eq_true rfl⟩)
(.accept ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨3, of_decide_eq_true rfl⟩)
(.accept ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨17, of_decide_eq_true rfl⟩)
(.accept ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨853, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩)))))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨464, of_decide_eq_true rfl⟩))
(.reject ⟨628, of_decide_eq_true rfl⟩)))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨9, of_decide_eq_true rfl⟩)
(.accept ⟨13, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨11, of_decide_eq_true rfl⟩)
(.accept ⟨15, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩))))
(.reject ⟨43, of_decide_eq_true rfl⟩)))))))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨21, of_decide_eq_true rfl⟩)
(.accept ⟨23, of_decide_eq_true rfl⟩))
(.reject ⟨853, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩)))))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨464, of_decide_eq_true rfl⟩))
(.reject ⟨628, of_decide_eq_true rfl⟩)))))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨33, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨27, of_decide_eq_true rfl⟩)
(.accept ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨29, of_decide_eq_true rfl⟩)
(.accept ⟨37, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨31, of_decide_eq_true rfl⟩)
(.accept ⟨39, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨57, of_decide_eq_true rfl⟩)
(.accept ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨59, of_decide_eq_true rfl⟩)
(.accept ⟨67, of_decide_eq_true rfl⟩))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))
(.reject ⟨853, of_decide_eq_true rfl⟩)))
(.reject ⟨363, of_decide_eq_true rfl⟩)))
(.reject ⟨250, of_decide_eq_true rfl⟩))))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨41, of_decide_eq_true rfl⟩)
(.accept ⟨49, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨549, of_decide_eq_true rfl⟩))
(.reject ⟨585, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩))))
(.reject ⟨43, of_decide_eq_true rfl⟩)))))))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨45, of_decide_eq_true rfl⟩)
(.accept ⟨53, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨47, of_decide_eq_true rfl⟩)
(.accept ⟨55, of_decide_eq_true rfl⟩))
(.reject ⟨549, of_decide_eq_true rfl⟩))
(.reject ⟨585, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩))))
(.reject ⟨43, of_decide_eq_true rfl⟩)))))))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨73, of_decide_eq_true rfl⟩)
(.accept ⟨81, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨75, of_decide_eq_true rfl⟩)
(.accept ⟨83, of_decide_eq_true rfl⟩))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))
(.reject ⟨853, of_decide_eq_true rfl⟩)))
(.reject ⟨363, of_decide_eq_true rfl⟩)))
(.reject ⟨250, of_decide_eq_true rfl⟩))))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨509, of_decide_eq_true rfl⟩)))
(.reject ⟨768, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨197, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨201, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩))
(.reject ⟨846, of_decide_eq_true rfl⟩))))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨205, of_decide_eq_true rfl⟩)
(.accept ⟨207, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨209, of_decide_eq_true rfl⟩)
(.accept ⟨211, of_decide_eq_true rfl⟩))
(.reject ⟨846, of_decide_eq_true rfl⟩))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩)))))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.reject ⟨628, of_decide_eq_true rfl⟩)))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨213, of_decide_eq_true rfl⟩)
(.accept ⟨217, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨215, of_decide_eq_true rfl⟩)
(.accept ⟨219, of_decide_eq_true rfl⟩)))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨221, of_decide_eq_true rfl⟩)
(.accept ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨223, of_decide_eq_true rfl⟩)
(.accept ⟨227, of_decide_eq_true rfl⟩)))
(.reject ⟨846, of_decide_eq_true rfl⟩))))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨235, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨231, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩)))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨241, of_decide_eq_true rfl⟩)
(.accept ⟨247, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨243, of_decide_eq_true rfl⟩)
(.accept ⟨249, of_decide_eq_true rfl⟩)))
(.reject ⟨846, of_decide_eq_true rfl⟩))))))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨509, of_decide_eq_true rfl⟩)))
(.reject ⟨743, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩)))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 4283560185957278039196302787586250527664507137 784196718587149797944047428529608962860917436 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 152 891 1159 := .split ⟨78, of_decide_eq_true rfl⟩ cert101 cert102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346870370830593 784196718587149797944047428529608962860917436 cert100 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346870370830593 784196718587149797944047428529608962860917436 4283560185957278039196302787586250527664507137 784196718587149797944349659984512620154593980 ⟨78, of_decide_eq_true rfl⟩ cert101 cert102 (by decide +kernel) checked101 checked102
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 152 891 1159 := .split ⟨33, of_decide_eq_true rfl⟩ cert99 cert100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 784196718587149797944047428529608962860917436 cert98 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 784196718587149797944047428529608962860917436 4283560185957278039196000556131346870370830593 784196718587149797944047428529608971450852028 ⟨33, of_decide_eq_true rfl⟩ cert99 cert100 (by decide +kernel) checked99 checked100
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 152 891 1159 := (.reject ⟨447, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 4283560185957278039196076113995072776104315137 784196718587149797943971870665883048537498300 cert103 = true := by
  decide +kernel
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 152 891 1159 := .split ⟨76, of_decide_eq_true rfl⟩ cert98 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 784196718587149797943971870665883048537498300 cert97 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 784196718587149797943971870665883048537498300 4283560185957278039196076113995072776104315137 784196718587149797944047428529608962860917436 ⟨76, of_decide_eq_true rfl⟩ cert98 cert103 (by decide +kernel) checked98 checked103
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 152 891 1159 := (.reject ⟨224, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131347136658802945 784196718587149797943971870665882773659591356 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 152 891 1159 := .split ⟨38, of_decide_eq_true rfl⟩ cert97 cert104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 784196718587149797943971870665882773659591356 cert96 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 784196718587149797943971870665882773659591356 4283560185957278039196000556131347136658802945 784196718587149797943971870665883048537498300 ⟨38, of_decide_eq_true rfl⟩ cert97 cert104 (by decide +kernel) checked97 checked104
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 152 891 1159 := (.reject ⟨729, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 4283560186040354788932557798187834803048417537 784196718504073048207414628609394836687037116 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 152 891 1159 := (.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨88, of_decide_eq_true rfl⟩)
(.accept ⟨92, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨89, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.accept ⟨96, of_decide_eq_true rfl⟩)
(.accept ⟨97, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩)))))))))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨252, of_decide_eq_true rfl⟩)
(.accept ⟨256, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨253, of_decide_eq_true rfl⟩)
(.accept ⟨257, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨743, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨100, of_decide_eq_true rfl⟩)
(.accept ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨101, of_decide_eq_true rfl⟩)
(.accept ⟨105, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨260, of_decide_eq_true rfl⟩)
(.accept ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨261, of_decide_eq_true rfl⟩)
(.accept ⟨265, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨846, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨413, of_decide_eq_true rfl⟩))))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨733, of_decide_eq_true rfl⟩))))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨90, of_decide_eq_true rfl⟩)
(.accept ⟨94, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨91, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.accept ⟨98, of_decide_eq_true rfl⟩)
(.accept ⟨99, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩)))))))))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨254, of_decide_eq_true rfl⟩)
(.accept ⟨258, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨255, of_decide_eq_true rfl⟩)
(.accept ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨743, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨102, of_decide_eq_true rfl⟩)
(.accept ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨103, of_decide_eq_true rfl⟩)
(.accept ⟨107, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨262, of_decide_eq_true rfl⟩)
(.accept ⟨266, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨263, of_decide_eq_true rfl⟩)
(.accept ⟨267, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨846, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨413, of_decide_eq_true rfl⟩))))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨733, of_decide_eq_true rfl⟩)))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨734, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨628, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨223, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 4283560186040354788932557798187834807343384833 784196723820985189822745961867132327396647612 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 152 891 1159 := (.reject ⟨512, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 4283560186040354788951900611301668874138683649 784196723820985189803403148753298844716901052 cert113 = true := by
  decide +kernel
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 152 891 1159 := (.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨109, of_decide_eq_true rfl⟩)
(.accept ⟨117, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.accept ⟨120, of_decide_eq_true rfl⟩)
(.accept ⟨121, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨145, of_decide_eq_true rfl⟩)
(.accept ⟨157, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.accept ⟨158, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨853, of_decide_eq_true rfl⟩)))
(.reject ⟨363, of_decide_eq_true rfl⟩)))
(.reject ⟨250, of_decide_eq_true rfl⟩))))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨112, of_decide_eq_true rfl⟩)
(.accept ⟨122, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨113, of_decide_eq_true rfl⟩)
(.accept ⟨123, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨127, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨149, of_decide_eq_true rfl⟩)
(.accept ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨150, of_decide_eq_true rfl⟩)
(.accept ⟨162, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨853, of_decide_eq_true rfl⟩)))
(.reject ⟨363, of_decide_eq_true rfl⟩)))
(.reject ⟨250, of_decide_eq_true rfl⟩)))))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨268, of_decide_eq_true rfl⟩)
(.accept ⟨276, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨272, of_decide_eq_true rfl⟩)
(.accept ⟨280, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨269, of_decide_eq_true rfl⟩)
(.accept ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨273, of_decide_eq_true rfl⟩)
(.accept ⟨281, of_decide_eq_true rfl⟩)))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨300, of_decide_eq_true rfl⟩)
(.accept ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨304, of_decide_eq_true rfl⟩)
(.accept ⟨316, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨301, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨305, of_decide_eq_true rfl⟩)
(.accept ⟨317, of_decide_eq_true rfl⟩)))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))))))
(.reject ⟨743, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩)))
(.reject ⟨212, of_decide_eq_true rfl⟩)))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨129, of_decide_eq_true rfl⟩)
(.accept ⟨137, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨130, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨133, of_decide_eq_true rfl⟩)
(.accept ⟨141, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨134, of_decide_eq_true rfl⟩)
(.accept ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨172, of_decide_eq_true rfl⟩)
(.accept ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨173, of_decide_eq_true rfl⟩)
(.accept ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨176, of_decide_eq_true rfl⟩)
(.accept ⟨188, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨177, of_decide_eq_true rfl⟩)
(.accept ⟨189, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))))))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨284, of_decide_eq_true rfl⟩)
(.accept ⟨292, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨288, of_decide_eq_true rfl⟩)
(.accept ⟨296, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨285, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨289, of_decide_eq_true rfl⟩)
(.accept ⟨297, of_decide_eq_true rfl⟩)))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨336, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨328, of_decide_eq_true rfl⟩)
(.accept ⟨340, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨325, of_decide_eq_true rfl⟩)
(.accept ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨329, of_decide_eq_true rfl⟩)
(.accept ⟨341, of_decide_eq_true rfl⟩)))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))))))
(.reject ⟨846, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨413, of_decide_eq_true rfl⟩))))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨733, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 4283560186040354788951900611301668908498422017 784196724153292188759605754991071266118836924 cert118 = true := by
  decide +kernel
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 152 891 1159 := (.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨118, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨111, of_decide_eq_true rfl⟩)
(.accept ⟨119, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨147, of_decide_eq_true rfl⟩)
(.accept ⟨159, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨148, of_decide_eq_true rfl⟩)
(.accept ⟨160, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))))))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨114, of_decide_eq_true rfl⟩)
(.accept ⟨124, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨115, of_decide_eq_true rfl⟩)
(.accept ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨151, of_decide_eq_true rfl⟩)
(.accept ⟨163, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨152, of_decide_eq_true rfl⟩)
(.accept ⟨164, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))))))))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨731, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨795, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.accept ⟨128, of_decide_eq_true rfl⟩)
(.reject ⟨630, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩)))
(.reject ⟨443, of_decide_eq_true rfl⟩))
(.reject ⟨250, of_decide_eq_true rfl⟩)))))))
(.reject ⟨730, of_decide_eq_true rfl⟩))))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨270, of_decide_eq_true rfl⟩)
(.accept ⟨278, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨274, of_decide_eq_true rfl⟩)
(.accept ⟨282, of_decide_eq_true rfl⟩)))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨271, of_decide_eq_true rfl⟩)
(.accept ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨275, of_decide_eq_true rfl⟩)
(.accept ⟨283, of_decide_eq_true rfl⟩)))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨302, of_decide_eq_true rfl⟩)
(.accept ⟨314, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨306, of_decide_eq_true rfl⟩)
(.accept ⟨318, of_decide_eq_true rfl⟩)))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨303, of_decide_eq_true rfl⟩)
(.accept ⟨315, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨307, of_decide_eq_true rfl⟩)
(.accept ⟨319, of_decide_eq_true rfl⟩)))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))))))
(.reject ⟨743, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨212, of_decide_eq_true rfl⟩)))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨131, of_decide_eq_true rfl⟩)
(.accept ⟨139, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨132, of_decide_eq_true rfl⟩)
(.accept ⟨140, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨135, of_decide_eq_true rfl⟩)
(.accept ⟨143, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨136, of_decide_eq_true rfl⟩)
(.accept ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨174, of_decide_eq_true rfl⟩)
(.accept ⟨186, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨178, of_decide_eq_true rfl⟩)
(.accept ⟨190, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨179, of_decide_eq_true rfl⟩)
(.accept ⟨191, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))))))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨286, of_decide_eq_true rfl⟩)
(.accept ⟨294, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨290, of_decide_eq_true rfl⟩)
(.accept ⟨298, of_decide_eq_true rfl⟩)))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨287, of_decide_eq_true rfl⟩)
(.accept ⟨295, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨291, of_decide_eq_true rfl⟩)
(.accept ⟨299, of_decide_eq_true rfl⟩)))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨326, of_decide_eq_true rfl⟩)
(.accept ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨330, of_decide_eq_true rfl⟩)
(.accept ⟨342, of_decide_eq_true rfl⟩)))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨327, of_decide_eq_true rfl⟩)
(.accept ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨331, of_decide_eq_true rfl⟩)
(.accept ⟨343, of_decide_eq_true rfl⟩)))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))))))
(.reject ⟨846, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨413, of_decide_eq_true rfl⟩))))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨733, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨197, of_decide_eq_true rfl⟩)))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨451, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 4283560186040354788952202842756572565792098561 784196724153292188759303523536167608825160380 cert119 = true := by
  decide +kernel
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 152 891 1159 := .split ⟨78, of_decide_eq_true rfl⟩ cert118 cert119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 4283560186040354788951900611301668908498422017 784196724153292188759303523536167608825160380 cert117 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560186040354788951900611301668908498422017 784196724153292188759303523536167608825160380 4283560186040354788952202842756572565792098561 784196724153292188759605754991071266118836924 ⟨78, of_decide_eq_true rfl⟩ cert118 cert119 (by decide +kernel) checked118 checked119
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 152 891 1159 := (.reject ⟨852, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 4283560186040354788961572017858585941896071425 784196724153292188749632116979250575427510972 cert120 = true := by
  decide +kernel
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 152 891 1159 := .split ⟨83, of_decide_eq_true rfl⟩ cert117 cert120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 4283560186040354788951900611301668908498422017 784196724153292188749632116979250575427510972 cert116 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560186040354788951900611301668908498422017 784196724153292188749632116979250575427510972 4283560186040354788961572017858585941896071425 784196724153292188759303523536167608825160380 ⟨83, of_decide_eq_true rfl⟩ cert117 cert120 (by decide +kernel) checked117 checked120
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 152 891 1159 := (.reject ⟨745, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 4283560186372661787898129579527620673568508161 784196723820985189803403148753298810357424828 cert121 = true := by
  decide +kernel
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 152 891 1159 := .split ⟨118, of_decide_eq_true rfl⟩ cert116 cert121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 4283560186040354788951900611301668908498422017 784196723820985189803403148753298810357424828 cert115 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560186040354788951900611301668908498422017 784196723820985189803403148753298810357424828 4283560186372661787898129579527620673568508161 784196724153292188749632116979250575427510972 ⟨118, of_decide_eq_true rfl⟩ cert116 cert121 (by decide +kernel) checked116 checked121
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 152 891 1159 := (.reject ⟨78, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 4283560186040354788951900611301668908498684161 784196723820985189803403148753298810357162684 cert122 = true := by
  decide +kernel
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 152 891 1159 := .split ⟨18, of_decide_eq_true rfl⟩ cert115 cert122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 4283560186040354788951900611301668908498422017 784196723820985189803403148753298810357162684 cert114 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560186040354788951900611301668908498422017 784196723820985189803403148753298810357162684 4283560186040354788951900611301668908498684161 784196723820985189803403148753298810357424828 ⟨18, of_decide_eq_true rfl⟩ cert115 cert122 (by decide +kernel) checked115 checked122
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 152 891 1159 := .split ⟨35, of_decide_eq_true rfl⟩ cert113 cert114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 4283560186040354788951900611301668874138683649 784196723820985189803403148753298810357162684 cert112 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560186040354788951900611301668874138683649 784196723820985189803403148753298810357162684 4283560186040354788951900611301668908498422017 784196723820985189803403148753298844716901052 ⟨35, of_decide_eq_true rfl⟩ cert113 cert114 (by decide +kernel) checked113 checked114
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 152 891 1159 := (.reject ⟨509, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 4283560186040354788951900611301669423894497537 784196723820985189803403148753298260601348796 cert123 = true := by
  decide +kernel
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 152 891 1159 := .split ⟨39, of_decide_eq_true rfl⟩ cert112 cert123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 4283560186040354788951900611301668874138683649 784196723820985189803403148753298260601348796 cert111 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560186040354788951900611301668874138683649 784196723820985189803403148753298260601348796 4283560186040354788951900611301669423894497537 784196723820985189803403148753298810357162684 ⟨39, of_decide_eq_true rfl⟩ cert112 cert123 (by decide +kernel) checked112 checked123
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 152 891 1159 := .split ⟨84, of_decide_eq_true rfl⟩ cert110 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 4283560186040354788932557798187834807343384833 784196723820985189803403148753298260601348796 cert109 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560186040354788932557798187834807343384833 784196723820985189803403148753298260601348796 4283560186040354788951900611301668874138683649 784196723820985189822745961867132327396647612 ⟨84, of_decide_eq_true rfl⟩ cert110 cert111 (by decide +kernel) checked110 checked111
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 152 891 1159 := (.reject ⟨736, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 4283560186040354947388882826716509994431285505 784196723820985031347078120224623073513448124 cert124 = true := by
  decide +kernel
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 152 891 1159 := .split ⟨97, of_decide_eq_true rfl⟩ cert109 cert124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 4283560186040354788932557798187834807343384833 784196723820985031347078120224623073513448124 cert108 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560186040354788932557798187834807343384833 784196723820985031347078120224623073513448124 4283560186040354947388882826716509994431285505 784196723820985189803403148753298260601348796 ⟨97, of_decide_eq_true rfl⟩ cert109 cert124 (by decide +kernel) checked109 checked124
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 152 891 1159 := (.reject ⟨204, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 4283560191357266772072221289803063048464763137 784196718504073048207414628609394832392069820 cert125 = true := by
  decide +kernel
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 152 891 1159 := .split ⟨122, of_decide_eq_true rfl⟩ cert108 cert125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 4283560186040354788932557798187834807343384833 784196718504073048207414628609394832392069820 cert107 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560186040354788932557798187834807343384833 784196718504073048207414628609394832392069820 4283560191357266772072221289803063048464763137 784196723820985031347078120224623073513448124 ⟨122, of_decide_eq_true rfl⟩ cert108 cert125 (by decide +kernel) checked108 checked125
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 152 891 1159 := .split ⟨32, of_decide_eq_true rfl⟩ cert106 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 4283560186040354788932557798187834803048417537 784196718504073048207414628609394832392069820 cert105 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560186040354788932557798187834803048417537 784196718504073048207414628609394832392069820 4283560186040354788932557798187834807343384833 784196718504073048207414628609394836687037116 ⟨32, of_decide_eq_true rfl⟩ cert106 cert107 (by decide +kernel) checked106 checked107
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 152 891 1159 := .split ⟨116, of_decide_eq_true rfl⟩ cert96 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 784196718504073048207414628609394832392069820 cert95 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 784196718504073048207414628609394832392069820 4283560186040354788932557798187834803048417537 784196718587149797943971870665882773659591356 ⟨116, of_decide_eq_true rfl⟩ cert96 cert105 (by decide +kernel) checked96 checked105
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 152 891 1159 := (.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨712, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨713, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨439, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨446, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨447, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨718, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨721, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨348, of_decide_eq_true rfl⟩)
(.accept ⟨354, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨351, of_decide_eq_true rfl⟩)
(.accept ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨372, of_decide_eq_true rfl⟩)
(.accept ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨375, of_decide_eq_true rfl⟩)
(.accept ⟨384, of_decide_eq_true rfl⟩)))))))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨360, of_decide_eq_true rfl⟩)
(.accept ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨363, of_decide_eq_true rfl⟩)
(.accept ⟨369, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨390, of_decide_eq_true rfl⟩)
(.accept ⟨399, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨393, of_decide_eq_true rfl⟩)
(.accept ⟨402, of_decide_eq_true rfl⟩)))))))
(.reject ⟨846, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨711, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨349, of_decide_eq_true rfl⟩)
(.accept ⟨355, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨352, of_decide_eq_true rfl⟩)
(.accept ⟨358, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨350, of_decide_eq_true rfl⟩)
(.accept ⟨356, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨353, of_decide_eq_true rfl⟩)
(.accept ⟨359, of_decide_eq_true rfl⟩)))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨373, of_decide_eq_true rfl⟩)
(.accept ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨376, of_decide_eq_true rfl⟩)
(.accept ⟨385, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨374, of_decide_eq_true rfl⟩)
(.accept ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨377, of_decide_eq_true rfl⟩)
(.accept ⟨386, of_decide_eq_true rfl⟩)))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩)))))))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨361, of_decide_eq_true rfl⟩)
(.accept ⟨367, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨370, of_decide_eq_true rfl⟩)))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨362, of_decide_eq_true rfl⟩)
(.accept ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨365, of_decide_eq_true rfl⟩)
(.accept ⟨371, of_decide_eq_true rfl⟩)))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨630, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨391, of_decide_eq_true rfl⟩)
(.accept ⟨400, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨394, of_decide_eq_true rfl⟩)
(.accept ⟨403, of_decide_eq_true rfl⟩)))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨392, of_decide_eq_true rfl⟩)
(.accept ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨395, of_decide_eq_true rfl⟩)
(.accept ⟨404, of_decide_eq_true rfl⟩)))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))))))
(.reject ⟨846, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨197, of_decide_eq_true rfl⟩)))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨451, of_decide_eq_true rfl⟩)))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))))))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨509, of_decide_eq_true rfl⟩)))))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 4283560185978047226630139866645468847097776385 784196718483303860773275318095272847075189436 cert126 = true := by
  decide +kernel
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 152 891 1159 := .split ⟨114, of_decide_eq_true rfl⟩ cert95 cert126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 784196718483303860773275318095272847075189436 cert94 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 784196718483303860773275318095272847075189436 4283560185978047226630139866645468847097776385 784196718504073048207414628609394832392069820 ⟨114, of_decide_eq_true rfl⟩ cert95 cert126 (by decide +kernel) checked95 checked126
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 152 891 1159 := (.reject ⟨569, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 4283560185957278049099520870414389060973889793 784196718483303850869755003812230647882195644 cert127 = true := by
  decide +kernel
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 152 891 1159 := .split ⟨93, of_decide_eq_true rfl⟩ cert94 cert127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 784196718483303850869755003812230647882195644 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 784196718483303850869755003812230647882195644 4283560185957278049099520870414389060973889793 784196718483303860773275318095272847075189436 ⟨93, of_decide_eq_true rfl⟩ cert94 cert127 (by decide +kernel) checked94 checked127
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 152 891 1159 := (.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.reject ⟨90, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨244, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨246, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨508, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨752, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨765, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨600, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.accept ⟨70, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.reject ⟨224, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨729, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨153, of_decide_eq_true rfl⟩)
(.accept ⟨165, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.accept ⟨169, of_decide_eq_true rfl⟩)
(.accept ⟨170, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨600, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨61, of_decide_eq_true rfl⟩)
(.accept ⟨69, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨63, of_decide_eq_true rfl⟩)
(.accept ⟨71, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨224, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨729, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨155, of_decide_eq_true rfl⟩)
(.accept ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨156, of_decide_eq_true rfl⟩)
(.accept ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩)))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.accept ⟨171, of_decide_eq_true rfl⟩))
(.reject ⟨730, of_decide_eq_true rfl⟩)))))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨451, of_decide_eq_true rfl⟩)))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨600, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨76, of_decide_eq_true rfl⟩)
(.accept ⟨84, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨86, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩))))
(.reject ⟨43, of_decide_eq_true rfl⟩)))))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨729, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨181, of_decide_eq_true rfl⟩)
(.accept ⟨193, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨733, of_decide_eq_true rfl⟩))))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨600, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨77, of_decide_eq_true rfl⟩)
(.accept ⟨85, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨794, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨853, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨464, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨79, of_decide_eq_true rfl⟩)
(.accept ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩))))
(.reject ⟨43, of_decide_eq_true rfl⟩)))))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨729, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨182, of_decide_eq_true rfl⟩)
(.accept ⟨194, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨183, of_decide_eq_true rfl⟩)
(.accept ⟨195, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨733, of_decide_eq_true rfl⟩)))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨237, of_decide_eq_true rfl⟩))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨85, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨740, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨600, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨232, of_decide_eq_true rfl⟩)
(.accept ⟨238, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨244, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩))
(.reject ⟨846, of_decide_eq_true rfl⟩)))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨729, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨308, of_decide_eq_true rfl⟩)
(.accept ⟨320, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨332, of_decide_eq_true rfl⟩)
(.accept ⟨344, of_decide_eq_true rfl⟩))
(.reject ⟨846, of_decide_eq_true rfl⟩))))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨309, of_decide_eq_true rfl⟩)
(.accept ⟨321, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨333, of_decide_eq_true rfl⟩)
(.accept ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨846, of_decide_eq_true rfl⟩))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨600, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨233, of_decide_eq_true rfl⟩)
(.accept ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨245, of_decide_eq_true rfl⟩)
(.accept ⟨251, of_decide_eq_true rfl⟩))
(.reject ⟨846, of_decide_eq_true rfl⟩)))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨729, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨310, of_decide_eq_true rfl⟩)
(.accept ⟨322, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨311, of_decide_eq_true rfl⟩)
(.accept ⟨323, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨334, of_decide_eq_true rfl⟩)
(.accept ⟨346, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨335, of_decide_eq_true rfl⟩)
(.accept ⟨347, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨846, of_decide_eq_true rfl⟩)))))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨743, of_decide_eq_true rfl⟩)))))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨565, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))))
(.reject ⟨212, of_decide_eq_true rfl⟩))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨712, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨85, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨713, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨446, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨447, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨740, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨378, of_decide_eq_true rfl⟩)
(.accept ⟨387, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨396, of_decide_eq_true rfl⟩)
(.accept ⟨405, of_decide_eq_true rfl⟩))
(.reject ⟨846, of_decide_eq_true rfl⟩))
(.reject ⟨565, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨711, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨379, of_decide_eq_true rfl⟩)
(.accept ⟨388, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨380, of_decide_eq_true rfl⟩)
(.accept ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨565, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩)))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨397, of_decide_eq_true rfl⟩)
(.accept ⟨406, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨398, of_decide_eq_true rfl⟩)
(.accept ⟨407, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨846, of_decide_eq_true rfl⟩))
(.reject ⟨565, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨197, of_decide_eq_true rfl⟩)))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨451, of_decide_eq_true rfl⟩)))
(.reject ⟨743, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))))))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨94, of_decide_eq_true rfl⟩))))))))
(.reject ⟨27, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861785090305 784196718483303850869755003812230647878001340 cert128 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 152 891 1159 := .split ⟨22, of_decide_eq_true rfl⟩ cert93 cert128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 784196718483303850869755003812230647878001340 cert92 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 784196718483303850869755003812230647878001340 4283560185957278039196000556131346861785090305 784196718483303850869755003812230647882195644 ⟨22, of_decide_eq_true rfl⟩ cert93 cert128 (by decide +kernel) checked93 checked128
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 152 891 1159 := (.reject ⟨908, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 4328161676354339285479071992676643584792856833 739595228086242604586683567266933924866040508 cert129 = true := by
  decide +kernel
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 152 891 1159 := .split ⟨145, of_decide_eq_true rfl⟩ cert92 cert129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 739595228086242604586683567266933924866040508 cert91 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 739595228086242604586683567266933924866040508 4328161676354339285479071992676643584792856833 784196718483303850869755003812230647878001340 ⟨145, of_decide_eq_true rfl⟩ cert92 cert129 (by decide +kernel) checked92 checked129
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 152 891 1159 := (.reject ⟨841, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 4283560185957927076303317409584913173822048513 739595228085593567479366713813367612824887996 cert130 = true := by
  decide +kernel
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 152 891 1159 := .split ⟨109, of_decide_eq_true rfl⟩ cert91 cert130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 739595228085593567479366713813367612824887996 cert90 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 739595228085593567479366713813367612824887996 4283560185957927076303317409584913173822048513 739595228086242604586683567266933924866040508 ⟨109, of_decide_eq_true rfl⟩ cert91 cert130 (by decide +kernel) checked91 checked130
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 152 891 1159 := (.reject ⟨799, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 4283560526239644960134464019505954293549107457 739594887803226646540903250438760181056676540 cert131 = true := by
  decide +kernel
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 152 891 1159 := .split ⟨128, of_decide_eq_true rfl⟩ cert90 cert131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803226646540903250438760181056676540 cert89 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803226646540903250438760181056676540 4283560526239644960134464019505954293549107457 739595228085593567479366713813367612824887996 ⟨128, of_decide_eq_true rfl⟩ cert90 cert131 (by decide +kernel) checked90 checked131
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 152 891 1159 := (.reject ⟨643, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 4283560185957283109798401469048952848593717505 739594887803221575938502337521154194243855036 cert132 = true := by
  decide +kernel
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 152 891 1159 := .split ⟨102, of_decide_eq_true rfl⟩ cert89 cert132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803221575938502337521154194243855036 cert88 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803221575938502337521154194243855036 4283560185957283109798401469048952848593717505 739594887803226646540903250438760181056676540 ⟨102, of_decide_eq_true rfl⟩ cert89 cert132 (by decide +kernel) checked89 checked132
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 152 891 1159 := (.reject ⟨421, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 4283560185957278039196000574578090935490447617 739594887803221575938502319074410120534303420 cert133 = true := by
  decide +kernel
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 152 891 1159 := .split ⟨64, of_decide_eq_true rfl⟩ cert88 cert133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803221575938502319074410120534303420 cert87 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803221575938502319074410120534303420 4283560185957278039196000574578090935490447617 739594887803221575938502337521154194243855036 ⟨64, of_decide_eq_true rfl⟩ cert88 cert133 (by decide +kernel) checked88 checked133
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 152 891 1159 := (.reject ⟨424, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 4283560185957278039196000593024835009199999233 739594887803221575938502282180921973115200188 cert134 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 152 891 1159 := .split ⟨65, of_decide_eq_true rfl⟩ cert87 cert134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803221575938502282180921973115200188 cert86 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803221575938502282180921973115200188 4283560185957278039196000593024835009199999233 739594887803221575938502319074410120534303420 ⟨65, of_decide_eq_true rfl⟩ cert87 cert134 (by decide +kernel) checked87 checked134
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 152 891 1159 := (.reject ⟨145, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861814450433 739594887803221575938502282180921973081645756 cert135 = true := by
  decide +kernel
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 152 891 1159 := .split ⟨25, of_decide_eq_true rfl⟩ cert86 cert135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803221575938502282180921973081645756 cert85 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803221575938502282180921973081645756 4283560185957278039196000556131346861814450433 739594887803221575938502282180921973115200188 ⟨25, of_decide_eq_true rfl⟩ cert86 cert135 (by decide +kernel) checked86 checked135
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 152 891 1159 := (.reject ⟨595, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 4283560185957278078810081813263515658552871169 739594887803221536324421025048753176309670588 cert136 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 152 891 1159 := .split ⟨95, of_decide_eq_true rfl⟩ cert85 cert136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803221536324421025048753176309670588 cert84 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803221536324421025048753176309670588 4283560185957278078810081813263515658552871169 739594887803221575938502282180921973081645756 ⟨95, of_decide_eq_true rfl⟩ cert85 cert136 (by decide +kernel) checked85 checked136
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 152 891 1159 := (.reject ⟨150, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861848004865 739594887803221536324421025048753176242561724 cert137 = true := by
  decide +kernel
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 152 891 1159 := .split ⟨26, of_decide_eq_true rfl⟩ cert84 cert137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803221536324421025048753176242561724 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803221536324421025048753176242561724 4283560185957278039196000556131346861848004865 739594887803221536324421025048753176309670588 ⟨26, of_decide_eq_true rfl⟩ cert84 cert137 (by decide +kernel) checked84 checked137
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 152 891 1159 := (.reject ⟨426, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 4283560185957278039196000629918323156619102465 739594887803221536324420951261776881404355260 cert138 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 152 891 1159 := .split ⟨66, of_decide_eq_true rfl⟩ cert83 cert138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803221536324420951261776881404355260 cert82 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 739594887803221536324420951261776881404355260 4283560185957278039196000629918323156619102465 739594887803221536324421025048753176242561724 ⟨66, of_decide_eq_true rfl⟩ cert83 cert138 (by decide +kernel) checked83 checked138
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 152 891 1159 := (.reject ⟨907, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 4305860931155808662337536274403995223286876417 717294142604690913182885232989128519898374844 cert139 = true := by
  decide +kernel
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 152 891 1159 := .split ⟨144, of_decide_eq_true rfl⟩ cert82 cert139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604690913182885232989128519898374844 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604690913182885232989128519898374844 4305860931155808662337536274403995223286876417 739594887803221536324420951261776881404355260 ⟨144, of_decide_eq_true rfl⟩ cert82 cert139 (by decide +kernel) checked82 checked139
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 152 891 1159 := (.reject ⟨833, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896009 717294142604690913182885232989128519898374836 cert140 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 152 891 1159 := .split ⟨3, of_decide_eq_true rfl⟩ cert81 cert140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604690913182885232989128519898374836 cert80 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604690913182885232989128519898374836 4283560185957278039196000556131346861780896009 717294142604690913182885232989128519898374844 ⟨3, of_decide_eq_true rfl⟩ cert81 cert140 (by decide +kernel) checked81 checked140
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 152 891 1159 := (.reject ⟨660, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 4283560185957602557749658982858130017801472257 717294142604366394629226806262345363877798580 cert141 = true := by
  decide +kernel
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 152 891 1159 := .split ⟨108, of_decide_eq_true rfl⟩ cert80 cert141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366394629226806262345363877798580 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366394629226806262345363877798580 4283560185957602557749658982858130017801472257 717294142604690913182885232989128519898374836 ⟨108, of_decide_eq_true rfl⟩ cert80 cert141 (by decide +kernel) checked80 checked141
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 152 891 1159 := (.reject ⟨141, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861797673217 717294142604366394629226806262345363861021364 cert142 = true := by
  decide +kernel
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 152 891 1159 := .split ⟨24, of_decide_eq_true rfl⟩ cert79 cert142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366394629226806262345363861021364 cert78 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366394629226806262345363861021364 4283560185957278039196000556131346861797673217 717294142604366394629226806262345363877798580 ⟨24, of_decide_eq_true rfl⟩ cert79 cert142 (by decide +kernel) checked79 checked142
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 152 891 1159 := (.reject ⟨557, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 4283560185957278044147760713272867961377392897 717294142604366389677466649120824264264524468 cert143 = true := by
  decide +kernel
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 152 891 1159 := .split ⟨92, of_decide_eq_true rfl⟩ cert78 cert143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366389677466649120824264264524468 cert77 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366389677466649120824264264524468 4283560185957278044147760713272867961377392897 717294142604366394629226806262345363861021364 ⟨92, of_decide_eq_true rfl⟩ cert78 cert143 (by decide +kernel) checked78 checked143
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 152 891 1159 := (.reject ⟨138, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861789284609 717294142604366389677466649120824264256135860 cert144 = true := by
  decide +kernel
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 152 891 1159 := .split ⟨23, of_decide_eq_true rfl⟩ cert77 cert144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366389677466649120824264256135860 cert76 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366389677466649120824264256135860 4283560185957278039196000556131346861789284609 717294142604366389677466649120824264264524468 ⟨23, of_decide_eq_true rfl⟩ cert77 cert144 (by decide +kernel) checked77 checked144
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 152 891 1159 := (.reject ⟨524, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 4283560185957278039234686182359014995371493633 717294142604366389638781022893156130665538228 cert145 = true := by
  decide +kernel
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 152 891 1159 := .split ⟨85, of_decide_eq_true rfl⟩ cert76 cert145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366389638781022893156130665538228 cert75 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366389638781022893156130665538228 4283560185957278039234686182359014995371493633 717294142604366389677466649120824264256135860 ⟨85, of_decide_eq_true rfl⟩ cert76 cert145 (by decide +kernel) checked76 checked145
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 152 891 1159 := (.reject ⟨346, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131628336757606657 717294142604366389638781022892874655688827572 cert146 = true := by
  decide +kernel
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 152 891 1159 := .split ⟨48, of_decide_eq_true rfl⟩ cert75 cert146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366389638781022892874655688827572 cert74 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366389638781022892874655688827572 4283560185957278039196000556131628336757606657 717294142604366389638781022893156130665538228 ⟨48, of_decide_eq_true rfl⟩ cert75 cert146 (by decide +kernel) checked75 checked146
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 152 891 1159 := (.reject ⟨339, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131487599269251329 717294142604366389638781022892733918200472244 cert147 = true := by
  decide +kernel
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 152 891 1159 := .split ⟨47, of_decide_eq_true rfl⟩ cert74 cert147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366389638781022892733918200472244 cert73 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366389638781022892733918200472244 4283560185957278039196000556131487599269251329 717294142604366389638781022892874655688827572 ⟨47, of_decide_eq_true rfl⟩ cert74 cert147 (by decide +kernel) checked74 checked147
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 152 891 1159 := (.reject ⟨191, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346863928379649 717294142604366389638781022892733916052988596 cert148 = true := by
  decide +kernel
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 152 891 1159 := .split ⟨31, of_decide_eq_true rfl⟩ cert73 cert148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366389638781022892733916052988596 cert72 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 717294142604366389638781022892733916052988596 4283560185957278039196000556131346863928379649 717294142604366389638781022892733918200472244 ⟨31, of_decide_eq_true rfl⟩ cert73 cert148 (by decide +kernel) checked73 checked148
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 152 891 1159 := (.reject ⟨60, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 4283571074993019509226831384118784678363662593 717283253568645202017553846575720046721508020 cert150 = true := by
  decide +kernel
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 152 891 1159 := (.reject ⟨175, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 4283571074993039791636435035789208625614948609 717283253568624999145597718990978761751536308 cert155 = true := by
  decide +kernel
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 152 891 1159 := (.reject ⟨859, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219158898945 806486237021203415393738474522551722550764212 cert169 = true := by
  decide +kernel
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 152 891 1159 := (.reject ⟨504, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 4283571074993039870869433253332004735857723649 806486237021203415391320622883322464201351860 cert171 = true := by
  decide +kernel
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 152 891 1159 := (.reject ⟨501, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 4283571074993039870871851104971233994207136001 806486237021203415388902771244093205852463796 cert173 = true := by
  decide +kernel
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 152 891 1159 := (.reject ⟨502, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 4283571074993039870871851104971233994207660289 812061423320836071174286700812255296228434612 cert175 = true := by
  decide +kernel
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 152 891 1159 := (.reject ⟨503, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 4289146261292672526657235034539396084584155393 1163298160197693385653474263606466989947626164 cert177 = true := by
  decide +kernel
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 152 891 1159 := (.reject ⟨861, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 4645958184469162496921806526901769868679842049 806486258288851347947556737705006170337452724 cert179 = true := by
  decide +kernel
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 152 891 1159 := (.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨600, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨408, of_decide_eq_true rfl⟩)
(.accept ⟨410, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨412, of_decide_eq_true rfl⟩)
(.accept ⟨414, of_decide_eq_true rfl⟩))))
(.reject ⟨768, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨468, of_decide_eq_true rfl⟩)
(.accept ⟨470, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨472, of_decide_eq_true rfl⟩)
(.accept ⟨474, of_decide_eq_true rfl⟩))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))))
(.reject ⟨411, of_decide_eq_true rfl⟩))))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨416, of_decide_eq_true rfl⟩)
(.accept ⟨420, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨424, of_decide_eq_true rfl⟩)
(.accept ⟨426, of_decide_eq_true rfl⟩))))
(.reject ⟨768, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨476, of_decide_eq_true rfl⟩)
(.accept ⟨480, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨486, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨763, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨418, of_decide_eq_true rfl⟩)
(.accept ⟨422, of_decide_eq_true rfl⟩))
(.reject ⟨768, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨482, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))))))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨753, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨622, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩)))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨409, of_decide_eq_true rfl⟩)
(.accept ⟨411, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨413, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩))))
(.reject ⟨768, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨469, of_decide_eq_true rfl⟩)
(.accept ⟨471, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨473, of_decide_eq_true rfl⟩)
(.accept ⟨475, of_decide_eq_true rfl⟩))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))))
(.reject ⟨411, of_decide_eq_true rfl⟩))))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨417, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨425, of_decide_eq_true rfl⟩)
(.accept ⟨427, of_decide_eq_true rfl⟩))))
(.reject ⟨768, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨477, of_decide_eq_true rfl⟩)
(.accept ⟨481, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨487, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨763, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨419, of_decide_eq_true rfl⟩)
(.accept ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨768, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨479, of_decide_eq_true rfl⟩)
(.accept ⟨483, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))))))
(.reject ⟨753, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨622, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.reject ⟨224, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨729, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨739, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨428, of_decide_eq_true rfl⟩)
(.accept ⟨432, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨436, of_decide_eq_true rfl⟩)
(.accept ⟨440, of_decide_eq_true rfl⟩))))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨429, of_decide_eq_true rfl⟩)
(.accept ⟨433, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨437, of_decide_eq_true rfl⟩)
(.accept ⟨441, of_decide_eq_true rfl⟩))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨488, of_decide_eq_true rfl⟩)
(.accept ⟨492, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨496, of_decide_eq_true rfl⟩)
(.accept ⟨500, of_decide_eq_true rfl⟩))))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨489, of_decide_eq_true rfl⟩)
(.accept ⟨493, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨497, of_decide_eq_true rfl⟩)
(.accept ⟨501, of_decide_eq_true rfl⟩))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))
(.reject ⟨620, of_decide_eq_true rfl⟩))))
(.reject ⟨411, of_decide_eq_true rfl⟩))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨430, of_decide_eq_true rfl⟩)
(.accept ⟨434, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨438, of_decide_eq_true rfl⟩)
(.accept ⟨442, of_decide_eq_true rfl⟩))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨431, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨439, of_decide_eq_true rfl⟩)
(.accept ⟨443, of_decide_eq_true rfl⟩))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨490, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨498, of_decide_eq_true rfl⟩)
(.accept ⟨502, of_decide_eq_true rfl⟩))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨491, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨503, of_decide_eq_true rfl⟩))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))
(.reject ⟨620, of_decide_eq_true rfl⟩))))
(.reject ⟨411, of_decide_eq_true rfl⟩))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨734, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨223, of_decide_eq_true rfl⟩))
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨444, of_decide_eq_true rfl⟩)
(.accept ⟨452, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨460, of_decide_eq_true rfl⟩)
(.accept ⟨464, of_decide_eq_true rfl⟩))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨504, of_decide_eq_true rfl⟩)
(.accept ⟨512, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨520, of_decide_eq_true rfl⟩)
(.accept ⟨524, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨453, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨461, of_decide_eq_true rfl⟩)
(.accept ⟨465, of_decide_eq_true rfl⟩))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨505, of_decide_eq_true rfl⟩)
(.accept ⟨513, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨521, of_decide_eq_true rfl⟩)
(.accept ⟨525, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨763, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨448, of_decide_eq_true rfl⟩)
(.accept ⟨456, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨449, of_decide_eq_true rfl⟩)
(.accept ⟨457, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨508, of_decide_eq_true rfl⟩)
(.accept ⟨516, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨509, of_decide_eq_true rfl⟩)
(.accept ⟨517, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨743, of_decide_eq_true rfl⟩))))))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))
(.reject ⟨31, of_decide_eq_true rfl⟩))
(.reject ⟨212, of_decide_eq_true rfl⟩)))))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨753, of_decide_eq_true rfl⟩)))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨446, of_decide_eq_true rfl⟩)
(.accept ⟨454, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨763, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨450, of_decide_eq_true rfl⟩)
(.accept ⟨458, of_decide_eq_true rfl⟩))))
(.reject ⟨753, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨447, of_decide_eq_true rfl⟩)
(.accept ⟨455, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨763, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨451, of_decide_eq_true rfl⟩)
(.accept ⟨459, of_decide_eq_true rfl⟩))))
(.reject ⟨753, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩)))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨506, of_decide_eq_true rfl⟩)
(.accept ⟨514, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨763, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨510, of_decide_eq_true rfl⟩)
(.accept ⟨518, of_decide_eq_true rfl⟩))))
(.reject ⟨753, of_decide_eq_true rfl⟩)))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨507, of_decide_eq_true rfl⟩)
(.accept ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨763, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨511, of_decide_eq_true rfl⟩)
(.accept ⟨519, of_decide_eq_true rfl⟩))))
(.reject ⟨753, of_decide_eq_true rfl⟩)))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨212, of_decide_eq_true rfl⟩)))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨462, of_decide_eq_true rfl⟩)
(.accept ⟨466, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨522, of_decide_eq_true rfl⟩)
(.accept ⟨526, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨523, of_decide_eq_true rfl⟩)
(.accept ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨197, of_decide_eq_true rfl⟩)))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨451, of_decide_eq_true rfl⟩)))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨622, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))))
(.reject ⟨736, of_decide_eq_true rfl⟩))
(.reject ⟨204, of_decide_eq_true rfl⟩))))
(.reject ⟨659, of_decide_eq_true rfl⟩))
(.reject ⟨6, of_decide_eq_true rfl⟩))
(.reject ⟨148, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833165355265 851087727439689269032310761449870785520870068 cert193 = true := by
  decide +kernel
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 152 891 1159 := (.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨664, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨841, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨600, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨544, of_decide_eq_true rfl⟩)
(.accept ⟨546, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨568, of_decide_eq_true rfl⟩)
(.accept ⟨570, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨548, of_decide_eq_true rfl⟩)
(.accept ⟨550, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨572, of_decide_eq_true rfl⟩)
(.accept ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨659, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨592, of_decide_eq_true rfl⟩)
(.accept ⟨594, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨616, of_decide_eq_true rfl⟩)
(.accept ⟨618, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨596, of_decide_eq_true rfl⟩)
(.accept ⟨598, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨620, of_decide_eq_true rfl⟩)
(.accept ⟨622, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨791, of_decide_eq_true rfl⟩)))
(.reject ⟨149, of_decide_eq_true rfl⟩)))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨545, of_decide_eq_true rfl⟩)
(.accept ⟨547, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨569, of_decide_eq_true rfl⟩)
(.accept ⟨571, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨549, of_decide_eq_true rfl⟩)
(.accept ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨573, of_decide_eq_true rfl⟩)
(.accept ⟨575, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨659, of_decide_eq_true rfl⟩))
(.reject ⟨6, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨593, of_decide_eq_true rfl⟩)
(.accept ⟨595, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨599, of_decide_eq_true rfl⟩))))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨617, of_decide_eq_true rfl⟩)
(.accept ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨621, of_decide_eq_true rfl⟩)
(.accept ⟨623, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))
(.reject ⟨409, of_decide_eq_true rfl⟩))))
(.reject ⟨791, of_decide_eq_true rfl⟩)))
(.reject ⟨149, of_decide_eq_true rfl⟩))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨729, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨737, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨739, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨552, of_decide_eq_true rfl⟩)
(.accept ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨576, of_decide_eq_true rfl⟩)
(.accept ⟨580, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨560, of_decide_eq_true rfl⟩)
(.accept ⟨564, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨584, of_decide_eq_true rfl⟩)
(.accept ⟨588, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨553, of_decide_eq_true rfl⟩)
(.accept ⟨557, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨577, of_decide_eq_true rfl⟩)
(.accept ⟨581, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨561, of_decide_eq_true rfl⟩)
(.accept ⟨565, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨585, of_decide_eq_true rfl⟩)
(.accept ⟨589, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨659, of_decide_eq_true rfl⟩))
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨600, of_decide_eq_true rfl⟩)
(.accept ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨624, of_decide_eq_true rfl⟩)
(.accept ⟨628, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨608, of_decide_eq_true rfl⟩)
(.accept ⟨612, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨632, of_decide_eq_true rfl⟩)
(.accept ⟨636, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨601, of_decide_eq_true rfl⟩)
(.accept ⟨605, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨625, of_decide_eq_true rfl⟩)
(.accept ⟨629, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨609, of_decide_eq_true rfl⟩)
(.accept ⟨613, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨633, of_decide_eq_true rfl⟩)
(.accept ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨791, of_decide_eq_true rfl⟩)))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨147, of_decide_eq_true rfl⟩)))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨554, of_decide_eq_true rfl⟩)
(.accept ⟨558, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨578, of_decide_eq_true rfl⟩)
(.accept ⟨582, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨555, of_decide_eq_true rfl⟩)
(.accept ⟨559, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨579, of_decide_eq_true rfl⟩)
(.accept ⟨583, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨562, of_decide_eq_true rfl⟩)
(.accept ⟨566, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨586, of_decide_eq_true rfl⟩)
(.accept ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨563, of_decide_eq_true rfl⟩)
(.accept ⟨567, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨587, of_decide_eq_true rfl⟩)
(.accept ⟨591, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))))
(.reject ⟨659, of_decide_eq_true rfl⟩))
(.reject ⟨6, of_decide_eq_true rfl⟩))
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨602, of_decide_eq_true rfl⟩)
(.accept ⟨606, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨603, of_decide_eq_true rfl⟩)
(.accept ⟨607, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨610, of_decide_eq_true rfl⟩)
(.accept ⟨614, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨611, of_decide_eq_true rfl⟩)
(.accept ⟨615, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨626, of_decide_eq_true rfl⟩)
(.accept ⟨630, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨627, of_decide_eq_true rfl⟩)
(.accept ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨634, of_decide_eq_true rfl⟩)
(.accept ⟨638, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨635, of_decide_eq_true rfl⟩)
(.accept ⟨639, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))
(.reject ⟨409, of_decide_eq_true rfl⟩)))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.reject ⟨791, of_decide_eq_true rfl⟩)))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨147, of_decide_eq_true rfl⟩))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩)))))
(.reject ⟨736, of_decide_eq_true rfl⟩))
(.reject ⟨734, of_decide_eq_true rfl⟩)))))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.reject ⟨665, of_decide_eq_true rfl⟩)))
(.reject ⟨624, of_decide_eq_true rfl⟩))
(.reject ⟨221, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 4645958205737459466587777346816249145206507777 851087727439040231924993907996304473479717556 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 152 891 1159 := .split ⟨109, of_decide_eq_true rfl⟩ cert193 cert194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833165355265 851087727439040231924993907996304473479717556 cert192 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810429480460493362682833165355265 851087727439040231924993907996304473479717556 4645958205737459466587777346816249145206507777 851087727439689269032310761449870785520870068 ⟨109, of_decide_eq_true rfl⟩ cert193 cert194 (by decide +kernel) checked193 checked194
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 152 891 1159 := (.reject ⟨908, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 4690559696133871675763531929907979556177316097 806486237041978985641922471451007750467756724 cert195 = true := by
  decide +kernel
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 152 891 1159 := .split ⟨145, of_decide_eq_true rfl⟩ cert192 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041978985641922471451007750467756724 cert191 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041978985641922471451007750467756724 4690559696133871675763531929907979556177316097 851087727439040231924993907996304473479717556 ⟨145, of_decide_eq_true rfl⟩ cert192 cert195 (by decide +kernel) checked192 checked195
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 152 891 1159 := (.reject ⟨643, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 4645958205736815500082861406280288819978176769 806486237041973915039521558533401763654935220 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 152 891 1159 := .split ⟨102, of_decide_eq_true rfl⟩ cert191 cert196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041973915039521558533401763654935220 cert190 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041973915039521558533401763654935220 4645958205736815500082861406280288819978176769 806486237041978985641922471451007750467756724 ⟨102, of_decide_eq_true rfl⟩ cert191 cert196 (by decide +kernel) checked191 checked196
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 152 891 1159 := (.reject ⟨635, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 4645958205736811697131060721592084329868560641 806486237041972647388921330304000266951729844 cert197 = true := by
  decide +kernel
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 152 891 1159 := .split ⟨100, of_decide_eq_true rfl⟩ cert190 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972647388921330304000266951729844 cert189 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972647388921330304000266951729844 4645958205736811697131060721592084329868560641 806486237041973915039521558533401763654935220 ⟨100, of_decide_eq_true rfl⟩ cert190 cert197 (by decide +kernel) checked190 checked197
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 152 891 1159 := (.reject ⟨141, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833182132481 806486237041972647388921330304000266934952628 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 152 891 1159 := .split ⟨24, of_decide_eq_true rfl⟩ cert189 cert198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972647388921330304000266934952628 cert188 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972647388921330304000266934952628 4645958205736810429480460493362682833182132481 806486237041972647388921330304000266951729844 ⟨24, of_decide_eq_true rfl⟩ cert189 cert198 (by decide +kernel) checked189 checked198
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 152 891 1159 := (.reject ⟨551, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 4645958205736810434432220650504203932761852161 806486237041972642437161173162479167338455732 cert199 = true := by
  decide +kernel
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 152 891 1159 := .split ⟨92, of_decide_eq_true rfl⟩ cert188 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972642437161173162479167338455732 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972642437161173162479167338455732 4645958205736810434432220650504203932761852161 806486237041972647388921330304000266934952628 ⟨92, of_decide_eq_true rfl⟩ cert188 cert199 (by decide +kernel) checked188 checked199
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 152 891 1159 := (.reject ⟨445, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 4645958205736810429480498272294545790327064833 806486237041972642437123394230616210176746164 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 152 891 1159 := .split ⟨75, of_decide_eq_true rfl⟩ cert187 cert200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972642437123394230616210176746164 cert186 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972642437123394230616210176746164 4645958205736810429480498272294545790327064833 806486237041972642437161173162479167338455732 ⟨75, of_decide_eq_true rfl⟩ cert187 cert200 (by decide +kernel) checked187 checked200
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 152 891 1159 := (.reject ⟨421, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 4645958205736810429480460511809426906874906881 806486237041972642437123375783872136467194548 cert201 = true := by
  decide +kernel
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 152 891 1159 := .split ⟨64, of_decide_eq_true rfl⟩ cert186 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972642437123375783872136467194548 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972642437123375783872136467194548 4645958205736810429480460511809426906874906881 806486237041972642437123394230616210176746164 ⟨64, of_decide_eq_true rfl⟩ cert186 cert201 (by decide +kernel) checked186 checked201
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 152 891 1159 := (.reject ⟨424, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 4645958205736810429480460530256170980584458497 806486237041972642437123338890383989048091316 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 152 891 1159 := .split ⟨65, of_decide_eq_true rfl⟩ cert185 cert202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972642437123338890383989048091316 cert184 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972642437123338890383989048091316 4645958205736810429480460530256170980584458497 806486237041972642437123375783872136467194548 ⟨65, of_decide_eq_true rfl⟩ cert185 cert202 (by decide +kernel) checked185 checked202
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 152 891 1159 := (.reject ⟨145, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833198909697 806486237041972642437123338890383989014536884 cert203 = true := by
  decide +kernel
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 152 891 1159 := .split ⟨25, of_decide_eq_true rfl⟩ cert184 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972642437123338890383989014536884 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972642437123338890383989014536884 4645958205736810429480460493362682833198909697 806486237041972642437123338890383989048091316 ⟨25, of_decide_eq_true rfl⟩ cert184 cert203 (by decide +kernel) checked184 checked203
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 152 891 1159 := (.reject ⟨595, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 4645958205736810469094541750494851629937330433 806486237041972602823042081758215192309670580 cert205 = true := by
  decide +kernel
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 152 891 1159 := (.reject ⟨148, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 4645958205736810469094541750494851630004439297 806486237042621639930358935211781504283714228 cert207 = true := by
  decide +kernel
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 152 891 1159 := (.reject ⟨150, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 4645958205737459506201858603948417942045591809 806486237041972602823042155545191487080899252 cert210 = true := by
  decide +kernel
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 152 891 1159 := (.reject ⟨426, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 4645958205737459506201858677735394236883798273 828786982240503225964577800030863828626580148 cert213 = true := by
  decide +kernel
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 152 891 1159 := (.reject ⟨664, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 4668258950935990129343394396008042598389778689 806486322154103341751236682744812044048016052 cert217 = true := by
  decide +kernel
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 152 891 1159 := (.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨600, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨640, of_decide_eq_true rfl⟩)
(.accept ⟨642, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨696, of_decide_eq_true rfl⟩)
(.accept ⟨698, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨643, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨644, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨752, of_decide_eq_true rfl⟩)
(.accept ⟨754, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨808, of_decide_eq_true rfl⟩)
(.accept ⟨810, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨180, of_decide_eq_true rfl⟩))))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨644, of_decide_eq_true rfl⟩)
(.accept ⟨646, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨700, of_decide_eq_true rfl⟩)
(.accept ⟨702, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨643, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨644, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨756, of_decide_eq_true rfl⟩)
(.accept ⟨758, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨651, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨812, of_decide_eq_true rfl⟩)
(.accept ⟨814, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨180, of_decide_eq_true rfl⟩))))))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨423, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨648, of_decide_eq_true rfl⟩)
(.accept ⟨650, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨704, of_decide_eq_true rfl⟩)
(.accept ⟨706, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨652, of_decide_eq_true rfl⟩)
(.accept ⟨654, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨708, of_decide_eq_true rfl⟩)
(.accept ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨632, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨760, of_decide_eq_true rfl⟩)
(.accept ⟨762, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨816, of_decide_eq_true rfl⟩)
(.accept ⟨818, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨764, of_decide_eq_true rfl⟩)
(.accept ⟨766, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨820, of_decide_eq_true rfl⟩)
(.accept ⟨822, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨180, of_decide_eq_true rfl⟩)))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨651, of_decide_eq_true rfl⟩)))
(.reject ⟨628, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩)))))
(.reject ⟨243, of_decide_eq_true rfl⟩))))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨666, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨423, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨656, of_decide_eq_true rfl⟩)
(.accept ⟨658, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨660, of_decide_eq_true rfl⟩)
(.accept ⟨662, of_decide_eq_true rfl⟩))))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨712, of_decide_eq_true rfl⟩)
(.accept ⟨714, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨716, of_decide_eq_true rfl⟩)
(.accept ⟨718, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨768, of_decide_eq_true rfl⟩)
(.accept ⟨770, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨772, of_decide_eq_true rfl⟩)
(.accept ⟨774, of_decide_eq_true rfl⟩))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨824, of_decide_eq_true rfl⟩)
(.accept ⟨826, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨828, of_decide_eq_true rfl⟩)
(.accept ⟨830, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨180, of_decide_eq_true rfl⟩))))
(.reject ⟨147, of_decide_eq_true rfl⟩)))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))))))))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨509, of_decide_eq_true rfl⟩))))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨641, of_decide_eq_true rfl⟩)
(.accept ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨645, of_decide_eq_true rfl⟩)
(.accept ⟨647, of_decide_eq_true rfl⟩))))
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨643, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨644, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨753, of_decide_eq_true rfl⟩)
(.accept ⟨755, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨757, of_decide_eq_true rfl⟩)
(.accept ⟨759, of_decide_eq_true rfl⟩))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨651, of_decide_eq_true rfl⟩))))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩)))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨697, of_decide_eq_true rfl⟩)
(.accept ⟨699, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨643, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨644, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨809, of_decide_eq_true rfl⟩)
(.accept ⟨811, of_decide_eq_true rfl⟩))))))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨701, of_decide_eq_true rfl⟩)
(.accept ⟨703, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨643, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨644, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨813, of_decide_eq_true rfl⟩)
(.accept ⟨815, of_decide_eq_true rfl⟩))))))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))
(.reject ⟨409, of_decide_eq_true rfl⟩))))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨423, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨649, of_decide_eq_true rfl⟩)
(.accept ⟨651, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨653, of_decide_eq_true rfl⟩)
(.accept ⟨655, of_decide_eq_true rfl⟩))))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨632, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨761, of_decide_eq_true rfl⟩)
(.accept ⟨763, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨765, of_decide_eq_true rfl⟩)
(.accept ⟨767, of_decide_eq_true rfl⟩))))
(.reject ⟨180, of_decide_eq_true rfl⟩)))))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨705, of_decide_eq_true rfl⟩)
(.accept ⟨707, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨709, of_decide_eq_true rfl⟩)
(.accept ⟨711, of_decide_eq_true rfl⟩))))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨632, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨817, of_decide_eq_true rfl⟩)
(.accept ⟨819, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨821, of_decide_eq_true rfl⟩)
(.accept ⟨823, of_decide_eq_true rfl⟩)))))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))
(.reject ⟨409, of_decide_eq_true rfl⟩))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨651, of_decide_eq_true rfl⟩)))
(.reject ⟨628, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩)))))
(.reject ⟨243, of_decide_eq_true rfl⟩))))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨666, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨423, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨657, of_decide_eq_true rfl⟩)
(.accept ⟨659, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨661, of_decide_eq_true rfl⟩)
(.accept ⟨663, of_decide_eq_true rfl⟩))))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨713, of_decide_eq_true rfl⟩)
(.accept ⟨715, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨717, of_decide_eq_true rfl⟩)
(.accept ⟨719, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))
(.reject ⟨409, of_decide_eq_true rfl⟩)))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨769, of_decide_eq_true rfl⟩)
(.accept ⟨771, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨773, of_decide_eq_true rfl⟩)
(.accept ⟨775, of_decide_eq_true rfl⟩))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨825, of_decide_eq_true rfl⟩)
(.accept ⟨827, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨829, of_decide_eq_true rfl⟩)
(.accept ⟨831, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))
(.reject ⟨409, of_decide_eq_true rfl⟩))))))))
(.reject ⟨180, of_decide_eq_true rfl⟩))))
(.reject ⟨147, of_decide_eq_true rfl⟩)))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))))))))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨509, of_decide_eq_true rfl⟩)))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨550, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨555, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨423, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨832, of_decide_eq_true rfl⟩)
(.accept ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨140, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨836, of_decide_eq_true rfl⟩)
(.accept ⟨838, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨840, of_decide_eq_true rfl⟩)
(.accept ⟨842, of_decide_eq_true rfl⟩)))))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨833, of_decide_eq_true rfl⟩)
(.accept ⟨835, of_decide_eq_true rfl⟩))
(.reject ⟨140, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨837, of_decide_eq_true rfl⟩)
(.accept ⟨839, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨841, of_decide_eq_true rfl⟩)
(.accept ⟨843, of_decide_eq_true rfl⟩))))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))
(.reject ⟨651, of_decide_eq_true rfl⟩)))
(.reject ⟨609, of_decide_eq_true rfl⟩))))))
(.reject ⟨558, of_decide_eq_true rfl⟩)))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨204, of_decide_eq_true rfl⟩))))
(.reject ⟨180, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 4668258950977528504211673017036286569023539457 806486323524869712404431176676863074962121396 cert220 = true := by
  decide +kernel
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 152 891 1159 := (.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨729, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨737, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨739, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨664, of_decide_eq_true rfl⟩)
(.accept ⟨668, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨720, of_decide_eq_true rfl⟩)
(.accept ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨643, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨644, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨776, of_decide_eq_true rfl⟩)
(.accept ⟨780, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨844, of_decide_eq_true rfl⟩)
(.accept ⟨848, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨180, of_decide_eq_true rfl⟩))))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨672, of_decide_eq_true rfl⟩)
(.accept ⟨676, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨728, of_decide_eq_true rfl⟩)
(.accept ⟨732, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨643, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨644, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨784, of_decide_eq_true rfl⟩)
(.accept ⟨788, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨651, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨852, of_decide_eq_true rfl⟩)
(.accept ⟨856, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨180, of_decide_eq_true rfl⟩))))))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨665, of_decide_eq_true rfl⟩)
(.accept ⟨669, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨721, of_decide_eq_true rfl⟩)
(.accept ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨643, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨644, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨777, of_decide_eq_true rfl⟩)
(.accept ⟨781, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨845, of_decide_eq_true rfl⟩)
(.accept ⟨849, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨180, of_decide_eq_true rfl⟩))))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨673, of_decide_eq_true rfl⟩)
(.accept ⟨677, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨729, of_decide_eq_true rfl⟩)
(.accept ⟨733, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨643, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨644, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨785, of_decide_eq_true rfl⟩)
(.accept ⟨789, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨651, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨853, of_decide_eq_true rfl⟩)
(.accept ⟨857, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨180, of_decide_eq_true rfl⟩))))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨666, of_decide_eq_true rfl⟩)
(.accept ⟨670, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨667, of_decide_eq_true rfl⟩)
(.accept ⟨671, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨674, of_decide_eq_true rfl⟩)
(.accept ⟨678, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨675, of_decide_eq_true rfl⟩)
(.accept ⟨679, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))))
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨643, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨644, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨778, of_decide_eq_true rfl⟩)
(.accept ⟨782, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨786, of_decide_eq_true rfl⟩)
(.accept ⟨790, of_decide_eq_true rfl⟩))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨779, of_decide_eq_true rfl⟩)
(.accept ⟨783, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨787, of_decide_eq_true rfl⟩)
(.accept ⟨791, of_decide_eq_true rfl⟩))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨651, of_decide_eq_true rfl⟩))))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨247, of_decide_eq_true rfl⟩)))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨722, of_decide_eq_true rfl⟩)
(.accept ⟨726, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨643, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨644, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨846, of_decide_eq_true rfl⟩)
(.accept ⟨850, of_decide_eq_true rfl⟩))))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨723, of_decide_eq_true rfl⟩)
(.accept ⟨727, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨643, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨644, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨847, of_decide_eq_true rfl⟩)
(.accept ⟨851, of_decide_eq_true rfl⟩))))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨730, of_decide_eq_true rfl⟩)
(.accept ⟨734, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨643, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨644, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨854, of_decide_eq_true rfl⟩)
(.accept ⟨858, of_decide_eq_true rfl⟩))))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨731, of_decide_eq_true rfl⟩)
(.accept ⟨735, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨643, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨644, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨855, of_decide_eq_true rfl⟩)
(.accept ⟨859, of_decide_eq_true rfl⟩))))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))
(.reject ⟨409, of_decide_eq_true rfl⟩)))
(.reject ⟨179, of_decide_eq_true rfl⟩))))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨734, of_decide_eq_true rfl⟩))
(.reject ⟨421, of_decide_eq_true rfl⟩))
(.reject ⟨728, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨628, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨666, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨423, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨680, of_decide_eq_true rfl⟩)
(.accept ⟨684, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨688, of_decide_eq_true rfl⟩)
(.accept ⟨692, of_decide_eq_true rfl⟩))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨736, of_decide_eq_true rfl⟩)
(.accept ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨744, of_decide_eq_true rfl⟩)
(.accept ⟨748, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨681, of_decide_eq_true rfl⟩)
(.accept ⟨685, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨689, of_decide_eq_true rfl⟩)
(.accept ⟨693, of_decide_eq_true rfl⟩))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨737, of_decide_eq_true rfl⟩)
(.accept ⟨741, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨745, of_decide_eq_true rfl⟩)
(.accept ⟨749, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨442, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨792, of_decide_eq_true rfl⟩)
(.accept ⟨796, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨800, of_decide_eq_true rfl⟩)
(.accept ⟨804, of_decide_eq_true rfl⟩))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨860, of_decide_eq_true rfl⟩)
(.accept ⟨864, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨868, of_decide_eq_true rfl⟩)
(.accept ⟨872, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨793, of_decide_eq_true rfl⟩)
(.accept ⟨797, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨801, of_decide_eq_true rfl⟩)
(.accept ⟨805, of_decide_eq_true rfl⟩))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨861, of_decide_eq_true rfl⟩)
(.accept ⟨865, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨869, of_decide_eq_true rfl⟩)
(.accept ⟨873, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩)))
(.reject ⟨180, of_decide_eq_true rfl⟩))))))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨682, of_decide_eq_true rfl⟩)
(.accept ⟨686, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨690, of_decide_eq_true rfl⟩)
(.accept ⟨694, of_decide_eq_true rfl⟩))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨683, of_decide_eq_true rfl⟩)
(.accept ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨691, of_decide_eq_true rfl⟩)
(.accept ⟨695, of_decide_eq_true rfl⟩))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨738, of_decide_eq_true rfl⟩)
(.accept ⟨742, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨746, of_decide_eq_true rfl⟩)
(.accept ⟨750, of_decide_eq_true rfl⟩))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨739, of_decide_eq_true rfl⟩)
(.accept ⟨743, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨747, of_decide_eq_true rfl⟩)
(.accept ⟨751, of_decide_eq_true rfl⟩))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))
(.reject ⟨409, of_decide_eq_true rfl⟩)))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨442, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨794, of_decide_eq_true rfl⟩)
(.accept ⟨798, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨802, of_decide_eq_true rfl⟩)
(.accept ⟨806, of_decide_eq_true rfl⟩))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨795, of_decide_eq_true rfl⟩)
(.accept ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨803, of_decide_eq_true rfl⟩)
(.accept ⟨807, of_decide_eq_true rfl⟩))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨862, of_decide_eq_true rfl⟩)
(.accept ⟨866, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨870, of_decide_eq_true rfl⟩)
(.accept ⟨874, of_decide_eq_true rfl⟩))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨863, of_decide_eq_true rfl⟩)
(.accept ⟨867, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨871, of_decide_eq_true rfl⟩)
(.accept ⟨875, of_decide_eq_true rfl⟩))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))
(.reject ⟨409, of_decide_eq_true rfl⟩))))))
(.reject ⟨180, of_decide_eq_true rfl⟩)))))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))))))))
(.reject ⟨661, of_decide_eq_true rfl⟩)))
(.reject ⟨509, of_decide_eq_true rfl⟩))))))
(.reject ⟨736, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨555, of_decide_eq_true rfl⟩))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨147, of_decide_eq_true rfl⟩)))
(.reject ⟨499, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 4668258951060605253948230259092774510291060993 806486323441792962667873934620375133694599860 cert221 = true := by
  decide +kernel
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 152 891 1159 := .split ⟨116, of_decide_eq_true rfl⟩ cert220 cert221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 4668258950977528504211673017036286569023539457 806486323441792962667873934620375133694599860 cert219 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4668258950977528504211673017036286569023539457 806486323441792962667873934620375133694599860 4668258951060605253948230259092774510291060993 806486323524869712404431176676863074962121396 ⟨116, of_decide_eq_true rfl⟩ cert220 cert221 (by decide +kernel) checked220 checked221
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 152 891 1159 := (.reject ⟨755, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 4668258952306756499996588889940093629303884033 806486322112564966882958061716568073414255284 cert222 = true := by
  decide +kernel
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 152 891 1159 := .split ⟨120, of_decide_eq_true rfl⟩ cert219 cert222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 4668258950977528504211673017036286569023539457 806486322112564966882958061716568073414255284 cert218 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4668258950977528504211673017036286569023539457 806486322112564966882958061716568073414255284 4668258952306756499996588889940093629303884033 806486323441792962667873934620375133694599860 ⟨120, of_decide_eq_true rfl⟩ cert219 cert222 (by decide +kernel) checked219 checked222
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 152 891 1159 := .split ⟨115, of_decide_eq_true rfl⟩ cert217 cert218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 4668258950935990129343394396008042598389778689 806486322112564966882958061716568073414255284 cert216 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4668258950935990129343394396008042598389778689 806486322112564966882958061716568073414255284 4668258950977528504211673017036286569023539457 806486322154103341751236682744812044048016052 ⟨115, of_decide_eq_true rfl⟩ cert217 cert218 (by decide +kernel) checked217 checked218
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 152 891 1159 := (.reject ⟨617, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 4668258950935990763168694510122743346741381377 806486322112564333057657947601867325062652596 cert223 = true := by
  decide +kernel
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 152 891 1159 := .split ⟨99, of_decide_eq_true rfl⟩ cert216 cert223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 4668258950935990129343394396008042598389778689 806486322112564333057657947601867325062652596 cert215 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4668258950935990129343394396008042598389778689 806486322112564333057657947601867325062652596 4668258950935990763168694510122743346741381377 806486322112564966882958061716568073414255284 ⟨99, of_decide_eq_true rfl⟩ cert216 cert223 (by decide +kernel) checked216 checked223
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 152 891 1159 := (.reject ⟨596, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 4668259036006581859578010261851694456331831553 806486237041972602823042081758215467120599732 cert224 = true := by
  decide +kernel
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 152 891 1159 := .split ⟨126, of_decide_eq_true rfl⟩ cert215 cert224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 4668258950935990129343394396008042598389778689 806486237041972602823042081758215467120599732 cert214 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4668258950935990129343394396008042598389778689 806486237041972602823042081758215467120599732 4668259036006581859578010261851694456331831553 806486322112564333057657947601867325062652596 ⟨126, of_decide_eq_true rfl⟩ cert215 cert224 (by decide +kernel) checked215 checked224
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 152 891 1159 := .split ⟨144, of_decide_eq_true rfl⟩ cert213 cert214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 4645958205737459506201858677735394236883798273 806486237041972602823042081758215467120599732 cert212 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205737459506201858677735394236883798273 806486237041972602823042081758215467120599732 4668258950935990129343394396008042598389778689 828786982240503225964577800030863828626580148 ⟨144, of_decide_eq_true rfl⟩ cert213 cert214 (by decide +kernel) checked213 checked214
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 152 891 1159 := (.reject ⟨207, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 4645958205737459506201858677735394511761705217 806486237041972602823042081758215192242692788 cert225 = true := by
  decide +kernel
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 152 891 1159 := .split ⟨38, of_decide_eq_true rfl⟩ cert212 cert225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 4645958205737459506201858677735394236883798273 806486237041972602823042081758215192242692788 cert211 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205737459506201858677735394236883798273 806486237041972602823042081758215192242692788 4645958205737459506201858677735394511761705217 806486237041972602823042081758215467120599732 ⟨38, of_decide_eq_true rfl⟩ cert212 cert225 (by decide +kernel) checked212 checked225
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 152 891 1159 := .split ⟨66, of_decide_eq_true rfl⟩ cert210 cert211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 4645958205737459506201858603948417942045591809 806486237041972602823042081758215192242692788 cert209 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205737459506201858603948417942045591809 806486237041972602823042081758215192242692788 4645958205737459506201858677735394236883798273 806486237041972602823042155545191487080899252 ⟨66, of_decide_eq_true rfl⟩ cert210 cert211 (by decide +kernel) checked210 checked211
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 152 891 1159 := (.reject ⟨149, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 4645958205737459506201858603948417942045722881 806486237041972602823042081758215192242561716 cert226 = true := by
  decide +kernel
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 152 891 1159 := .split ⟨17, of_decide_eq_true rfl⟩ cert209 cert226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 4645958205737459506201858603948417942045591809 806486237041972602823042081758215192242561716 cert208 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205737459506201858603948417942045591809 806486237041972602823042081758215192242561716 4645958205737459506201858603948417942045722881 806486237041972602823042081758215192242692788 ⟨17, of_decide_eq_true rfl⟩ cert209 cert226 (by decide +kernel) checked209 checked226
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 152 891 1159 := .split ⟨109, of_decide_eq_true rfl⟩ cert207 cert208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 4645958205736810469094541750494851630004439297 806486237041972602823042081758215192242561716 cert206 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810469094541750494851630004439297 806486237041972602823042081758215192242561716 4645958205737459506201858603948417942045591809 806486237042621639930358935211781504283714228 ⟨109, of_decide_eq_true rfl⟩ cert207 cert208 (by decide +kernel) checked207 checked208
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 152 891 1159 := .split ⟨26, of_decide_eq_true rfl⟩ cert205 cert206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 4645958205736810469094541750494851629937330433 806486237041972602823042081758215192242561716 cert204 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810469094541750494851629937330433 806486237041972602823042081758215192242561716 4645958205736810469094541750494851630004439297 806486237041972602823042081758215192309670580 ⟨26, of_decide_eq_true rfl⟩ cert205 cert206 (by decide +kernel) checked205 checked206
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 152 891 1159 := .split ⟨95, of_decide_eq_true rfl⟩ cert183 cert204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972602823042081758215192242561716 cert182 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810429480460493362682833165355265 806486237041972602823042081758215192242561716 4645958205736810469094541750494851629937330433 806486237041972642437123338890383989014536884 ⟨95, of_decide_eq_true rfl⟩ cert183 cert204 (by decide +kernel) checked183 checked204
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 152 891 1159 := (.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨712, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨713, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨439, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨446, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨447, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨528, of_decide_eq_true rfl⟩)
(.accept ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨763, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨531, of_decide_eq_true rfl⟩)
(.accept ⟨536, of_decide_eq_true rfl⟩))))
(.reject ⟨753, of_decide_eq_true rfl⟩)))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨538, of_decide_eq_true rfl⟩)
(.accept ⟨541, of_decide_eq_true rfl⟩))
(.reject ⟨753, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨711, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨529, of_decide_eq_true rfl⟩)
(.accept ⟨534, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨539, of_decide_eq_true rfl⟩)
(.accept ⟨542, of_decide_eq_true rfl⟩))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨530, of_decide_eq_true rfl⟩)
(.accept ⟨535, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨540, of_decide_eq_true rfl⟩)
(.accept ⟨543, of_decide_eq_true rfl⟩))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨763, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨532, of_decide_eq_true rfl⟩)
(.accept ⟨537, of_decide_eq_true rfl⟩))))
(.reject ⟨757, of_decide_eq_true rfl⟩))
(.reject ⟨753, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨451, of_decide_eq_true rfl⟩)))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.reject ⟨659, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨635, of_decide_eq_true rfl⟩))
(.reject ⟨445, of_decide_eq_true rfl⟩))
(.reject ⟨421, of_decide_eq_true rfl⟩))
(.reject ⟨424, of_decide_eq_true rfl⟩))
(.reject ⟨145, of_decide_eq_true rfl⟩))
(.reject ⟨595, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨554, of_decide_eq_true rfl⟩))
(.reject ⟨6, of_decide_eq_true rfl⟩))
(.reject ⟨148, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨145, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨442, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨423, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨595, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨426, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨664, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨674, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨876, of_decide_eq_true rfl⟩)
(.accept ⟨879, of_decide_eq_true rfl⟩))
(.reject ⟨140, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨882, of_decide_eq_true rfl⟩)
(.accept ⟨885, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨646, of_decide_eq_true rfl⟩)
(.accept ⟨888, of_decide_eq_true rfl⟩)))))
(.reject ⟨905, of_decide_eq_true rfl⟩))
(.reject ⟨787, of_decide_eq_true rfl⟩))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨711, of_decide_eq_true rfl⟩))
(.reject ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨877, of_decide_eq_true rfl⟩)
(.accept ⟨880, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨883, of_decide_eq_true rfl⟩)
(.accept ⟨886, of_decide_eq_true rfl⟩))))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨140, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨646, of_decide_eq_true rfl⟩)
(.accept ⟨889, of_decide_eq_true rfl⟩))
(.reject ⟨143, of_decide_eq_true rfl⟩)))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨878, of_decide_eq_true rfl⟩)
(.accept ⟨881, of_decide_eq_true rfl⟩))
(.reject ⟨140, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨884, of_decide_eq_true rfl⟩)
(.accept ⟨887, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨646, of_decide_eq_true rfl⟩)
(.accept ⟨890, of_decide_eq_true rfl⟩)))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))))
(.reject ⟨402, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨755, of_decide_eq_true rfl⟩)))))
(.reject ⟨596, of_decide_eq_true rfl⟩)))
(.reject ⟨207, of_decide_eq_true rfl⟩)))))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨147, of_decide_eq_true rfl⟩)))
(.reject ⟨594, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨509, of_decide_eq_true rfl⟩))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))))
(.reject ⟨620, of_decide_eq_true rfl⟩))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 4645958205757579616914599803876804818482235649 806486237021203415388902771244093206925681332 cert227 = true := by
  decide +kernel
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 152 891 1159 := .split ⟨114, of_decide_eq_true rfl⟩ cert182 cert227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833165355265 806486237021203415388902771244093206925681332 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810429480460493362682833165355265 806486237021203415388902771244093206925681332 4645958205757579616914599803876804818482235649 806486237041972602823042081758215192242561716 ⟨114, of_decide_eq_true rfl⟩ cert182 cert227 (by decide +kernel) checked182 checked227
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 152 891 1159 := (.reject ⟨780, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682834239097089 806486237021203415388902771244093205851939508 cert228 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 152 891 1159 := .split ⟨30, of_decide_eq_true rfl⟩ cert181 cert228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 4645958205736810429480460493362682833165355265 806486237021203415388902771244093205851939508 cert180 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958205736810429480460493362682833165355265 806486237021203415388902771244093205851939508 4645958205736810429480460493362682834239097089 806486237021203415388902771244093206925681332 ⟨30, of_decide_eq_true rfl⟩ cert181 cert228 (by decide +kernel) checked181 checked228
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 152 891 1159 := .split ⟨124, of_decide_eq_true rfl⟩ cert179 cert180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 4645958184469162496921806526901769868679842049 806486237021203415388902771244093205851939508 cert178 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4645958184469162496921806526901769868679842049 806486237021203415388902771244093205851939508 4645958205736810429480460493362682833165355265 806486258288851347947556737705006170337452724 ⟨124, of_decide_eq_true rfl⟩ cert179 cert180 (by decide +kernel) checked179 checked180
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 152 891 1159 := .split ⟨148, of_decide_eq_true rfl⟩ cert177 cert178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 4289146261292672526657235034539396084584155393 806486237021203415388902771244093205851939508 cert176 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4289146261292672526657235034539396084584155393 806486237021203415388902771244093205851939508 4645958184469162496921806526901769868679842049 1163298160197693385653474263606466989947626164 ⟨148, of_decide_eq_true rfl⟩ cert177 cert178 (by decide +kernel) checked177 checked178
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 152 891 1159 := .split ⟨142, of_decide_eq_true rfl⟩ cert175 cert176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 4283571074993039870871851104971233994207660289 806486237021203415388902771244093205851939508 cert174 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870871851104971233994207660289 806486237021203415388902771244093205851939508 4289146261292672526657235034539396084584155393 812061423320836071174286700812255296228434612 ⟨142, of_decide_eq_true rfl⟩ cert175 cert176 (by decide +kernel) checked175 checked176
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 152 891 1159 := .split ⟨19, of_decide_eq_true rfl⟩ cert173 cert174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 4283571074993039870871851104971233994207136001 806486237021203415388902771244093205851939508 cert172 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870871851104971233994207136001 806486237021203415388902771244093205851939508 4283571074993039870871851104971233994207660289 806486237021203415388902771244093205852463796 ⟨19, of_decide_eq_true rfl⟩ cert173 cert174 (by decide +kernel) checked173 checked174
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 152 891 1159 := .split ⟨81, of_decide_eq_true rfl⟩ cert171 cert172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 4283571074993039870869433253332004735857723649 806486237021203415388902771244093205851939508 cert170 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870869433253332004735857723649 806486237021203415388902771244093205851939508 4283571074993039870871851104971233994207136001 806486237021203415391320622883322464201351860 ⟨81, of_decide_eq_true rfl⟩ cert171 cert172 (by decide +kernel) checked171 checked172
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 152 891 1159 := .split ⟨82, of_decide_eq_true rfl⟩ cert169 cert170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219158898945 806486237021203415388902771244093205851939508 cert168 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870864597550053546219158898945 806486237021203415388902771244093205851939508 4283571074993039870869433253332004735857723649 806486237021203415393738474522551722550764212 ⟨82, of_decide_eq_true rfl⟩ cert169 cert170 (by decide +kernel) checked169 checked170
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 152 891 1159 := (.reject ⟨767, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 4283571077651495862434429295861160339719588097 806486234362747423819071025436479085291250356 cert229 = true := by
  decide +kernel
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 152 891 1159 := .split ⟨121, of_decide_eq_true rfl⟩ cert168 cert229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219158898945 806486234362747423819071025436479085291250356 cert167 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870864597550053546219158898945 806486234362747423819071025436479085291250356 4283571077651495862434429295861160339719588097 806486237021203415388902771244093205851939508 ⟨121, of_decide_eq_true rfl⟩ cert168 cert229 (by decide +kernel) checked168 checked229
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 152 891 1159 := (.reject ⟨546, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 4283571074993039872102537589338926494058023169 806486234362747422581130986151098810392126132 cert230 = true := by
  decide +kernel
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 152 891 1159 := .split ⟨90, of_decide_eq_true rfl⟩ cert167 cert230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219158898945 806486234362747422581130986151098810392126132 cert166 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870864597550053546219158898945 806486234362747422581130986151098810392126132 4283571074993039872102537589338926494058023169 806486234362747423819071025436479085291250356 ⟨90, of_decide_eq_true rfl⟩ cert167 cert230 (by decide +kernel) checked167 checked230
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 152 891 1159 := (.reject ⟨584, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 4372774055787162363430740423144139665182820609 717283253568624930014988113060505364368204468 cert231 = true := by
  decide +kernel
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 152 891 1159 := .split ⟨146, of_decide_eq_true rfl⟩ cert166 cert231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624930014988113060505364368204468 cert165 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624930014988113060505364368204468 4372774055787162363430740423144139665182820609 806486234362747422581130986151098810392126132 ⟨146, of_decide_eq_true rfl⟩ cert166 cert231 (by decide +kernel) checked166 checked231
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 152 891 1159 := (.reject ⟨568, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 4283571074993039880768117864336588418351892737 717283253568624920111467798777463165175210676 cert232 = true := by
  decide +kernel
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 152 891 1159 := .split ⟨93, of_decide_eq_true rfl⟩ cert165 cert232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624920111467798777463165175210676 cert164 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624920111467798777463165175210676 4283571074993039880768117864336588418351892737 717283253568624930014988113060505364368204468 ⟨93, of_decide_eq_true rfl⟩ cert165 cert232 (by decide +kernel) checked165 checked232
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 152 891 1159 := (.reject ⟨104, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219159947521 717283253568624920111467798777463165174162100 cert233 = true := by
  decide +kernel
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 152 891 1159 := .split ⟨20, of_decide_eq_true rfl⟩ cert164 cert233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624920111467798777463165174162100 cert163 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624920111467798777463165174162100 4283571074993039870864597550053546219159947521 717283253568624920111467798777463165175210676 ⟨20, of_decide_eq_true rfl⟩ cert164 cert233 (by decide +kernel) checked164 checked233
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 152 891 1159 := (.reject ⟨533, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 4283571074993039871019340054964218753521289473 717283253568624919956725293866790630811771572 cert234 = true := by
  decide +kernel
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 152 891 1159 := .split ⟨87, of_decide_eq_true rfl⟩ cert163 cert234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624919956725293866790630811771572 cert162 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624919956725293866790630811771572 4283571074993039871019340054964218753521289473 717283253568624920111467798777463165174162100 ⟨87, of_decide_eq_true rfl⟩ cert163 cert234 (by decide +kernel) checked163 checked234
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 152 891 1159 := (.reject ⟨518, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 4283571074993039870903283176281214352749496577 717283253568624919918039667639122497221173940 cert235 = true := by
  decide +kernel
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 152 891 1159 := .split ⟨85, of_decide_eq_true rfl⟩ cert162 cert235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624919918039667639122497221173940 cert161 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624919918039667639122497221173940 4283571074993039870903283176281214352749496577 717283253568624919956725293866790630811771572 ⟨85, of_decide_eq_true rfl⟩ cert162 cert235 (by decide +kernel) checked162 checked235
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 152 891 1159 := (.reject ⟨465, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 4283571074993039870865202012963353533746252033 717283253568624919917435204729315182633820852 cert236 = true := by
  decide +kernel
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 152 891 1159 := .split ⟨79, of_decide_eq_true rfl⟩ cert161 cert236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624919917435204729315182633820852 cert160 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624919917435204729315182633820852 4283571074993039870865202012963353533746252033 717283253568624919918039667639122497221173940 ⟨79, of_decide_eq_true rfl⟩ cert161 cert236 (by decide +kernel) checked161 checked236
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 152 891 1159 := (.reject ⟨367, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550055798018972584193 717283253568624919917435204727063382820135604 cert237 = true := by
  decide +kernel
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 152 891 1159 := .split ⟨51, of_decide_eq_true rfl⟩ cert160 cert237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624919917435204727063382820135604 cert159 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624919917435204727063382820135604 4283571074993039870864597550055798018972584193 717283253568624919917435204729315182633820852 ⟨51, of_decide_eq_true rfl⟩ cert160 cert237 (by decide +kernel) checked160 checked237
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 152 891 1159 := (.reject ⟨346, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053827694135609601 717283253568624919917435204726781907843424948 cert238 = true := by
  decide +kernel
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 152 891 1159 := .split ⟨48, of_decide_eq_true rfl⟩ cert159 cert238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624919917435204726781907843424948 cert158 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624919917435204726781907843424948 4283571074993039870864597550053827694135609601 717283253568624919917435204727063382820135604 ⟨48, of_decide_eq_true rfl⟩ cert159 cert238 (by decide +kernel) checked159 checked238
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 152 891 1159 := (.reject ⟨338, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053686956647254273 717283253568624919917435204726641170355069620 cert239 = true := by
  decide +kernel
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 152 891 1159 := .split ⟨47, of_decide_eq_true rfl⟩ cert158 cert239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624919917435204726641170355069620 cert157 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624919917435204726641170355069620 4283571074993039870864597550053686956647254273 717283253568624919917435204726781907843424948 ⟨47, of_decide_eq_true rfl⟩ cert158 cert239 (by decide +kernel) checked158 checked239
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 152 891 1159 := (.reject ⟨189, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546221306382593 717283253568624919917435204726641168207585972 cert240 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 152 891 1159 := .split ⟨31, of_decide_eq_true rfl⟩ cert157 cert240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624919917435204726641168207585972 cert156 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039870864597550053546219158898945 717283253568624919917435204726641168207585972 4283571074993039870864597550053546221306382593 717283253568624919917435204726641170355069620 ⟨31, of_decide_eq_true rfl⟩ cert157 cert240 (by decide +kernel) checked157 checked240
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 152 891 1159 := .split ⟨96, of_decide_eq_true rfl⟩ cert155 cert156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 4283571074993039791636435035789208625614948609 717283253568624919917435204726641168207585972 cert154 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039791636435035789208625614948609 717283253568624919917435204726641168207585972 4283571074993039870864597550053546219158898945 717283253568624999145597718990978761751536308 ⟨96, of_decide_eq_true rfl⟩ cert155 cert156 (by decide +kernel) checked155 checked156
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 152 891 1159 := (.reject ⟨136, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 4283571074993039791636435035789208625623337217 717283253568624919917435204726641168199197364 cert241 = true := by
  decide +kernel
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 152 891 1159 := .split ⟨23, of_decide_eq_true rfl⟩ cert154 cert241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 4283571074993039791636435035789208625614948609 717283253568624919917435204726641168199197364 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039791636435035789208625614948609 717283253568624919917435204726641168199197364 4283571074993039791636435035789208625623337217 717283253568624919917435204726641168207585972 ⟨23, of_decide_eq_true rfl⟩ cert154 cert241 (by decide +kernel) checked154 checked241
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 152 891 1159 := (.reject ⟨106, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 4283571074993039791636435035789208625619142913 717283253568624919917435204726641168195003060 cert242 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 152 891 1159 := .split ⟨22, of_decide_eq_true rfl⟩ cert153 cert242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 4283571074993039791636435035789208625614948609 717283253568624919917435204726641168195003060 cert152 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039791636435035789208625614948609 717283253568624919917435204726641168195003060 4283571074993039791636435035789208625619142913 717283253568624919917435204726641168199197364 ⟨22, of_decide_eq_true rfl⟩ cert153 cert242 (by decide +kernel) checked153 checked242
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 152 891 1159 := (.reject ⟨62, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 4283571074993039791945920045610553694339729665 717283253568624919607950194905296099470222004 cert243 = true := by
  decide +kernel
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 152 891 1159 := .split ⟨88, of_decide_eq_true rfl⟩ cert152 cert243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 4283571074993039791636435035789208625614948609 717283253568624919607950194905296099470222004 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993039791636435035789208625614948609 717283253568624919607950194905296099470222004 4283571074993039791945920045610553694339729665 717283253568624919917435204726641168195003060 ⟨88, of_decide_eq_true rfl⟩ cert152 cert243 (by decide +kernel) checked152 checked243
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 152 891 1159 := .split ⟨104, of_decide_eq_true rfl⟩ cert150 cert151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 4283571074993019509226831384118784678363662593 717283253568624919607950194905296099470222004 cert149 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283571074993019509226831384118784678363662593 717283253568624919607950194905296099470222004 4283571074993039791636435035789208625614948609 717283253568645202017553846575720046721508020 ⟨104, of_decide_eq_true rfl⟩ cert150 cert151 (by decide +kernel) checked150 checked151
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 152 891 1159 := .split ⟨133, of_decide_eq_true rfl⟩ cert72 cert149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 717283253568624919607950194905296099470222004 cert71 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 717283253568624919607950194905296099470222004 4283571074993019509226831384118784678363662593 717294142604366389638781022892733916052988596 ⟨133, of_decide_eq_true rfl⟩ cert72 cert149 (by decide +kernel) checked72 checked149
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 152 891 1159 := (.reject ⟨327, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 4283560185957278039196001736722967579192199425 717283253568624919607949014313675382058918580 cert244 = true := by
  decide +kernel
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 152 891 1159 := .split ⟨70, of_decide_eq_true rfl⟩ cert71 cert244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131346861780896001 717283253568624919607949014313675382058918580 cert70 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131346861780896001 717283253568624919607949014313675382058918580 4283560185957278039196001736722967579192199425 717283253568624919607950194905296099470222004 ⟨70, of_decide_eq_true rfl⟩ cert71 cert244 (by decide +kernel) checked71 checked244
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 152 891 1159 := .split ⟨46, of_decide_eq_true rfl⟩ cert69 cert70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131276493036718337 717283253568624919607949014313675382058918580 cert68 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131276493036718337 717283253568624919607949014313675382058918580 4283560185957278039196000556131346861780896001 717283253568624919607949014313745750803096244 ⟨46, of_decide_eq_true rfl⟩ cert69 cert70 (by decide +kernel) checked69 checked70
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 152 891 1159 := (.reject ⟨884, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 4284257084244732121169173547327296754333780225 716586355281170837634776023117655120761856692 cert245 = true := by
  decide +kernel
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 152 891 1159 := .split ⟨139, of_decide_eq_true rfl⟩ cert68 cert245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131276493036718337 716586355281170837634776023117655120761856692 cert67 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131276493036718337 716586355281170837634776023117655120761856692 4284257084244732121169173547327296754333780225 717283253568624919607949014313675382058918580 ⟨139, of_decide_eq_true rfl⟩ cert68 cert245 (by decide +kernel) checked68 checked245
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 152 891 1159 := (.reject ⟨773, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 4283560196591102005475327539361732975279474945 716586344647346871355449039887198638519100084 cert246 = true := by
  decide +kernel
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 152 891 1159 := .split ⟨123, of_decide_eq_true rfl⟩ cert67 cert246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131276493036718337 716586344647346871355449039887198638519100084 cert66 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131276493036718337 716586344647346871355449039887198638519100084 4283560196591102005475327539361732975279474945 716586355281170837634776023117655120761856692 ⟨123, of_decide_eq_true rfl⟩ cert67 cert246 (by decide +kernel) checked67 checked246
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 152 891 1159 := (.reject ⟨881, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 4283560185957280574497201012590079486443129089 716586344647344336054248583428395645112689332 cert247 = true := by
  decide +kernel
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 152 891 1159 := .split ⟨101, of_decide_eq_true rfl⟩ cert66 cert247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131276493036718337 716586344647344336054248583428395645112689332 cert65 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131276493036718337 716586344647344336054248583428395645112689332 4283560185957280574497201012590079486443129089 716586344647346871355449039887198638519100084 ⟨101, of_decide_eq_true rfl⟩ cert66 cert247 (by decide +kernel) checked66 checked247
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 152 891 1159 := (.reject ⟨281, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131280891083229441 716586344647344336054248583428391247066178228 cert248 = true := by
  decide +kernel
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 152 891 1159 := .split ⟨42, of_decide_eq_true rfl⟩ cert65 cert248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131276493036718337 716586344647344336054248583428391247066178228 cert64 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131276493036718337 716586344647344336054248583428391247066178228 4283560185957278039196000556131280891083229441 716586344647344336054248583428395645112689332 ⟨42, of_decide_eq_true rfl⟩ cert65 cert248 (by decide +kernel) checked65 checked248
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 152 891 1159 := (.reject ⟨880, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 4283560185957278039814970575773966630486280449 716586344647344335435278563785701109616616116 cert249 = true := by
  decide +kernel
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 152 891 1159 := .split ⟨89, of_decide_eq_true rfl⟩ cert64 cert249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 4283560185957278039196000556131276493036718337 716586344647344335435278563785701109616616116 cert63 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4283560185957278039196000556131276493036718337 716586344647344335435278563785701109616616116 4283560185957278039814970575773966630486280449 716586344647344336054248583428391247066178228 ⟨89, of_decide_eq_true rfl⟩ cert64 cert249 (by decide +kernel) checked64 checked249
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 152 891 1159 := .split ⟨140, of_decide_eq_true rfl⟩ cert62 cert63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 4282166389382369875249654573739235970442594561 716586344647344335435278563785701109616616116 cert61 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4282166389382369875249654573739235970442594561 716586344647344335435278563785701109616616116 4283560185957278039196000556131276493036718337 717980141222252499381624546177741632210739892 ⟨140, of_decide_eq_true rfl⟩ cert62 cert63 (by decide +kernel) checked62 checked63
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 152 891 1159 := (.reject ⟨658, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 4282166389382532134526483787102627548452882689 716586344647182076158449350422309531606327988 cert250 = true := by
  decide +kernel
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 152 891 1159 := .split ⟨107, of_decide_eq_true rfl⟩ cert61 cert250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 4282166389382369875249654573739235970442594561 716586344647182076158449350422309531606327988 cert60 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4282166389382369875249654573739235970442594561 716586344647182076158449350422309531606327988 4282166389382532134526483787102627548452882689 716586344647344335435278563785701109616616116 ⟨107, of_decide_eq_true rfl⟩ cert61 cert250 (by decide +kernel) checked61 checked250
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 152 891 1159 := .split ⟨135, of_decide_eq_true rfl⟩ cert59 cert60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 4282122833239403995126331261789484704111528193 716586344647182076158449350422309531606327988 cert58 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4282122833239403995126331261789484704111528193 716586344647182076158449350422309531606327988 4282166389382369875249654573739235970442594561 716629900790147956281772662372060797937394356 ⟨135, of_decide_eq_true rfl⟩ cert59 cert60 (by decide +kernel) checked59 checked60
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 152 891 1159 := .split ⟨134, of_decide_eq_true rfl⟩ cert57 cert58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605814609070945995009 716586344647182076158449350422309531606327988 cert56 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4282101055167921055064669605814609070945995009 716586344647182076158449350422309531606327988 4282122833239403995126331261789484704111528193 716608122718665016220111006397185164771861172 ⟨134, of_decide_eq_true rfl⟩ cert57 cert58 (by decide +kernel) checked57 checked58
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 152 891 1159 := .split ⟨58, of_decide_eq_true rfl⟩ cert55 cert56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605526378694794283265 716586344647182076158449350422309531606327988 cert54 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4282101055167921055064669605526378694794283265 716586344647182076158449350422309531606327988 4282101055167921055064669605814609070945995009 716586344647182076158449350710539907758039732 ⟨58, of_decide_eq_true rfl⟩ cert55 cert56 (by decide +kernel) checked55 checked56
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 152 891 1159 := .split ⟨55, of_decide_eq_true rfl⟩ cert53 cert54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605490349897775319297 716586344647182076158449350422309531606327988 cert52 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4282101055167921055064669605490349897775319297 716586344647182076158449350422309531606327988 4282101055167921055064669605526378694794283265 716586344647182076158449350458338328625291956 ⟨55, of_decide_eq_true rfl⟩ cert53 cert54 (by decide +kernel) checked53 checked54
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 152 891 1159 := .split ⟨8, of_decide_eq_true rfl⟩ cert51 cert52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605490349897775319041 716586344647182076158449350422309531606327988 cert50 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4282101055167921055064669605490349897775319041 716586344647182076158449350422309531606327988 4282101055167921055064669605490349897775319297 716586344647182076158449350422309531606328244 ⟨8, of_decide_eq_true rfl⟩ cert51 cert52 (by decide +kernel) checked51 checked52
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 152 891 1159 := .split ⟨0, of_decide_eq_true rfl⟩ cert49 cert50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605490349897775319040 716586344647182076158449350422309531606327988 cert48 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4282101055167921055064669605490349897775319040 716586344647182076158449350422309531606327988 4282101055167921055064669605490349897775319041 716586344647182076158449350422309531606327989 ⟨0, of_decide_eq_true rfl⟩ cert49 cert50 (by decide +kernel) checked49 checked50
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 152 891 1159 := (.reject ⟨183, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605490349898312189952 716586344647182076158449350422309531069457076 cert251 = true := by
  decide +kernel
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 152 891 1159 := .split ⟨29, of_decide_eq_true rfl⟩ cert48 cert251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605490349897775319040 716586344647182076158449350422309531069457076 cert47 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4282101055167921055064669605490349897775319040 716586344647182076158449350422309531069457076 4282101055167921055064669605490349898312189952 716586344647182076158449350422309531606327988 ⟨29, of_decide_eq_true rfl⟩ cert48 cert251 (by decide +kernel) checked48 checked251
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 152 891 1159 := (.reject ⟨1, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605490349897775319044 716586344647182076158449350422309531069457072 cert252 = true := by
  decide +kernel
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 152 891 1159 := .split ⟨2, of_decide_eq_true rfl⟩ cert47 cert252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605490349897775319040 716586344647182076158449350422309531069457072 cert46 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4282101055167921055064669605490349897775319040 716586344647182076158449350422309531069457072 4282101055167921055064669605490349897775319044 716586344647182076158449350422309531069457076 ⟨2, of_decide_eq_true rfl⟩ cert47 cert252 (by decide +kernel) checked47 checked252
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 152 891 1159 := (.reject ⟨872, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 4282101055167921055064669606066810650078742528 716586344647182076158449349845848778766033584 cert253 = true := by
  decide +kernel
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 152 891 1159 := .split ⟨59, of_decide_eq_true rfl⟩ cert46 cert253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605490349897775319040 716586344647182076158449349845848778766033584 cert45 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4282101055167921055064669605490349897775319040 716586344647182076158449349845848778766033584 4282101055167921055064669606066810650078742528 716586344647182076158449350422309531069457072 ⟨59, of_decide_eq_true rfl⟩ cert46 cert253 (by decide +kernel) checked46 checked253
/-- The coverage subtree at node 254; `checked254` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert254 : Certificate 152 891 1159 := (.reject ⟨583, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked254 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605491475797682161664 716586344647182076158449349844722878859190960 cert254 = true := by
  decide +kernel
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 152 891 1159 := .split ⟨50, of_decide_eq_true rfl⟩ cert45 cert254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605490349897775319040 716586344647182076158449349844722878859190960 cert44 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4282101055167921055064669605490349897775319040 716586344647182076158449349844722878859190960 4282101055167921055064669605491475797682161664 716586344647182076158449349845848778766033584 ⟨50, of_decide_eq_true rfl⟩ cert45 cert254 (by decide +kernel) checked45 checked254
/-- The coverage subtree at node 255; `checked255` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert255 : Certificate 152 891 1159 := (.reject ⟨361, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked255 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605490912847728740352 716586344647182076158449349844159928905769648 cert255 = true := by
  decide +kernel
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 152 891 1159 := .split ⟨49, of_decide_eq_true rfl⟩ cert44 cert255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 4282101055167921055064669605490349897775319040 716586344647182076158449349844159928905769648 cert43 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4282101055167921055064669605490349897775319040 716586344647182076158449349844159928905769648 4282101055167921055064669605490912847728740352 716586344647182076158449349844722878859190960 ⟨49, of_decide_eq_true rfl⟩ cert44 cert255 (by decide +kernel) checked44 checked255
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 152 891 1159 := .split ⟨138, of_decide_eq_true rfl⟩ cert42 cert43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 716586344647182076158449349844159928905769648 cert41 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339767126788096 716586344647182076158449349844159928905769648 4282101055167921055064669605490349897775319040 716934793790909117145035845442170059554300592 ⟨138, of_decide_eq_true rfl⟩ cert42 cert43 (by decide +kernel) checked42 checked43
/-- The coverage subtree at node 256; `checked256` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert256 : Certificate 152 891 1159 := (.reject ⟨832, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked256 : Certificate.checkMask projection candidates clauses 4281752606029386310936617937520870263456008192 716586344641989779299914522215629432576549552 cert256 = true := by
  decide +kernel
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 152 891 1159 := .split ⟨112, of_decide_eq_true rfl⟩ cert41 cert256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 716586344641989779299914522215629432576549552 cert40 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339767126788096 716586344641989779299914522215629432576549552 4281752606029386310936617937520870263456008192 716586344647182076158449349844159928905769648 ⟨112, of_decide_eq_true rfl⟩ cert41 cert256 (by decide +kernel) checked41 checked256
/-- The coverage subtree at node 257; `checked257` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert257 : Certificate 152 891 1159 := (.reject ⟨41, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked257 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788608 716586344641989779299914522215629432576549040 cert257 = true := by
  decide +kernel
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 152 891 1159 := .split ⟨9, of_decide_eq_true rfl⟩ cert40 cert257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 716586344641989779299914522215629432576549040 cert39 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339767126788096 716586344641989779299914522215629432576549040 4281752606024194014078083109892339767126788608 716586344641989779299914522215629432576549552 ⟨9, of_decide_eq_true rfl⟩ cert40 cert257 (by decide +kernel) checked40 checked257
/-- The coverage subtree at node 258; `checked258` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert258 : Certificate 152 891 1159 := (.reject ⟨830, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked258 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126796288 716586344641989779299914522215629432576540848 cert258 = true := by
  decide +kernel
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 152 891 1159 := .split ⟨13, of_decide_eq_true rfl⟩ cert39 cert258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 716586344641989779299914522215629432576540848 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339767126788096 716586344641989779299914522215629432576540848 4281752606024194014078083109892339767126796288 716586344641989779299914522215629432576549040 ⟨13, of_decide_eq_true rfl⟩ cert39 cert258 (by decide +kernel) checked39 checked258
/-- The coverage subtree at node 259; `checked259` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert259 : Certificate 152 891 1159 := (.reject ⟨372, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked259 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109901346966381529088 716586344641989779299914522206622233321799856 cert259 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 152 891 1159 := .split ⟨53, of_decide_eq_true rfl⟩ cert38 cert259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 716586344641989779299914522206622233321799856 cert37 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339767126788096 716586344641989779299914522206622233321799856 4281752606024194014078083109901346966381529088 716586344641989779299914522215629432576540848 ⟨53, of_decide_eq_true rfl⟩ cert38 cert259 (by decide +kernel) checked38 checked259
/-- The coverage subtree at node 260; `checked260` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert260 : Certificate 152 891 1159 := (.reject ⟨698, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked260 : Certificate.checkMask projection candidates clauses 4281752606026790162507350523706605015291398144 716586344639393630870647108392356985157189808 cert260 = true := by
  decide +kernel
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 152 891 1159 := .split ⟨111, of_decide_eq_true rfl⟩ cert37 cert260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 716586344639393630870647108392356985157189808 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339767126788096 716586344639393630870647108392356985157189808 4281752606026790162507350523706605015291398144 716586344641989779299914522206622233321799856 ⟨111, of_decide_eq_true rfl⟩ cert37 cert260 (by decide +kernel) checked37 checked260
/-- The coverage subtree at node 261; `checked261` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert261 : Certificate 152 891 1159 := (.reject ⟨381, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked261 : Certificate.checkMask projection candidates clauses 4281752606024194014078083110036454955202643968 716586344639393630870647108248241797081333936 cert261 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 152 891 1159 := .split ⟨57, of_decide_eq_true rfl⟩ cert36 cert261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 716586344639393630870647108248241797081333936 cert35 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339767126788096 716586344639393630870647108248241797081333936 4281752606024194014078083110036454955202643968 716586344639393630870647108392356985157189808 ⟨57, of_decide_eq_true rfl⟩ cert36 cert261 (by decide +kernel) checked36 checked261
/-- The coverage subtree at node 262; `checked262` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert262 : Certificate 152 891 1159 := (.reject ⟨52, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked262 : Certificate.checkMask projection candidates clauses 4281752606024194014155454362347676034307983360 716586344639393630793275855792905529900138672 cert262 = true := by
  decide +kernel
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 152 891 1159 := .split ⟨86, of_decide_eq_true rfl⟩ cert35 cert262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 716586344639393630793275855792905529900138672 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339767126788096 716586344639393630793275855792905529900138672 4281752606024194014155454362347676034307983360 716586344639393630870647108248241797081333936 ⟨86, of_decide_eq_true rfl⟩ cert35 cert262 (by decide +kernel) checked35 checked262
/-- The coverage subtree at node 263; `checked263` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert263 : Certificate 152 891 1159 := (.reject ⟨300, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked263 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892374951498876928 716586344639393630793275855792870345528049840 cert263 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 152 891 1159 := .split ⟨45, of_decide_eq_true rfl⟩ cert34 cert263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 716586344639393630793275855792870345528049840 cert33 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339767126788096 716586344639393630793275855792870345528049840 4281752606024194014078083109892374951498876928 716586344639393630793275855792905529900138672 ⟨45, of_decide_eq_true rfl⟩ cert34 cert263 (by decide +kernel) checked34 checked263
/-- The coverage subtree at node 264; `checked264` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert264 : Certificate 152 891 1159 := (.reject ⟨26, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked264 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788128 716586344639393630793275855792870345528049808 cert264 = true := by
  decide +kernel
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 152 891 1159 := .split ⟨5, of_decide_eq_true rfl⟩ cert33 cert264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 716586344639393630793275855792870345528049808 cert32 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339767126788096 716586344639393630793275855792870345528049808 4281752606024194014078083109892339767126788128 716586344639393630793275855792870345528049840 ⟨5, of_decide_eq_true rfl⟩ cert33 cert264 (by decide +kernel) checked33 checked264
/-- The coverage subtree at node 265; `checked265` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert265 : Certificate 152 891 1159 := (.reject ⟨15, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked265 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788112 716586344639393630793275855792870345528049792 cert265 = true := by
  decide +kernel
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 152 891 1159 := .split ⟨4, of_decide_eq_true rfl⟩ cert32 cert265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 716586344639393630793275855792870345528049792 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339767126788096 716586344639393630793275855792870345528049792 4281752606024194014078083109892339767126788112 716586344639393630793275855792870345528049808 ⟨4, of_decide_eq_true rfl⟩ cert32 cert265 (by decide +kernel) checked32 checked265
/-- The coverage subtree at node 266; `checked266` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert266 : Certificate 152 891 1159 := (.reject ⟨178, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked266 : Certificate.checkMask projection candidates clauses 4995376452377173954607226094617087335318161408 2962498286413690264132871068122777336676480 cert266 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 152 891 1159 := .split ⟨149, of_decide_eq_true rfl⟩ cert31 cert266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 2962498286413690264132871068122777336676480 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339767126788096 2962498286413690264132871068122777336676480 4995376452377173954607226094617087335318161408 716586344639393630793275855792870345528049792 ⟨149, of_decide_eq_true rfl⟩ cert31 cert266 (by decide +kernel) checked31 checked266
/-- The coverage subtree at node 267; `checked267` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert267 : Certificate 152 891 1159 := (.reject ⟨177, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked267 : Certificate.checkMask projection candidates clauses 4281926830596057534571376357691344832451053568 2788273714550169770839623269117712012411008 cert267 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 152 891 1159 := .split ⟨137, of_decide_eq_true rfl⟩ cert30 cert267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 2788273714550169770839623269117712012411008 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339767126788096 2788273714550169770839623269117712012411008 4281926830596057534571376357691344832451053568 2962498286413690264132871068122777336676480 ⟨137, of_decide_eq_true rfl⟩ cert30 cert267 (by decide +kernel) checked30 checked267
/-- The coverage subtree at node 268; `checked268` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert268 : Certificate 152 891 1159 := (.reject ⟨174, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked268 : Certificate.checkMask projection candidates clauses 4281752606024194014078085471075581201949394944 2788273714550169770837262085876277189804160 cert268 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 152 891 1159 := .split ⟨71, of_decide_eq_true rfl⟩ cert29 cert268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339767126788096 2788273714550169770837262085876277189804160 cert28 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339767126788096 2788273714550169770837262085876277189804160 4281752606024194014078085471075581201949394944 2788273714550169770839623269117712012411008 ⟨71, of_decide_eq_true rfl⟩ cert29 cert268 (by decide +kernel) checked29 checked268
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 152 891 1159 := .split ⟨27, of_decide_eq_true rfl⟩ cert27 cert28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339766992570368 2788273714550169770837262085876277189804160 cert26 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339766992570368 2788273714550169770837262085876277189804160 4281752606024194014078083109892339767126788096 2788273714550169770837262085876277324021888 ⟨27, of_decide_eq_true rfl⟩ cert27 cert28 (by decide +kernel) checked27 checked28
/-- The coverage subtree at node 269; `checked269` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert269 : Certificate 152 891 1159 := (.reject ⟨50, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked269 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339766992570496 2788273714550169770837262085876277189804032 cert269 = true := by
  decide +kernel
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 152 891 1159 := .split ⟨7, of_decide_eq_true rfl⟩ cert26 cert269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339766992570368 2788273714550169770837262085876277189804032 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339766992570368 2788273714550169770837262085876277189804032 4281752606024194014078083109892339766992570496 2788273714550169770837262085876277189804160 ⟨7, of_decide_eq_true rfl⟩ cert26 cert269 (by decide +kernel) checked26 checked269
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 152 891 1159 := .split ⟨11, of_decide_eq_true rfl⟩ cert24 cert25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 4281752606024194014078083109892339766992568320 2788273714550169770837262085876277189804032 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4281752606024194014078083109892339766992568320 2788273714550169770837262085876277189804032 4281752606024194014078083109892339766992570368 2788273714550169770837262085876277189806080 ⟨11, of_decide_eq_true rfl⟩ cert24 cert25 (by decide +kernel) checked24 checked25
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 152 891 1159 := .split ⟨151, of_decide_eq_true rfl⟩ cert22 cert23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 1427257220612274251961511170993349494227075072 2788273714550169770837262085876277189804032 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1427257220612274251961511170993349494227075072 2788273714550169770837262085876277189804032 4281752606024194014078083109892339766992568320 2857283659126469931887409200984866549955297280 ⟨151, of_decide_eq_true rfl⟩ cert22 cert23 (by decide +kernel) checked22 checked23
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 152 891 1159 := .split ⟨68, of_decide_eq_true rfl⟩ cert20 cert21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 1427257220612274251961510875845444314874249216 2788273714550169770837262085876277189804032 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1427257220612274251961510875845444314874249216 2788273714550169770837262085876277189804032 1427257220612274251961511170993349494227075072 2788273714550169770837557233781456542629888 ⟨68, of_decide_eq_true rfl⟩ cert20 cert21 (by decide +kernel) checked20 checked21
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 152 891 1159 := .split ⟨150, of_decide_eq_true rfl⟩ cert18 cert19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 9527906314370903224906395949178491502592 2788273714550169770837262085876277189804032 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9527906314370903224906395949178491502592 2788273714550169770837262085876277189804032 1427257220612274251961510875845444314874249216 1430035966420510050829123231535371413572550656 ⟨150, of_decide_eq_true rfl⟩ cert18 cert19 (by decide +kernel) checked18 checked19
/-- The coverage subtree at node 270; `checked270` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert270 : Certificate 152 891 1159 := (.reject ⟨437, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked270 : Certificate.checkMask projection candidates clauses 9527906314370903234351128914917781929984 2788273714550169770827817352910537899376640 cert270 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 152 891 1159 := .split ⟨73, of_decide_eq_true rfl⟩ cert17 cert270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 9527906314370903224906395949178491502592 2788273714550169770827817352910537899376640 cert16 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9527906314370903224906395949178491502592 2788273714550169770827817352910537899376640 9527906314370903234351128914917781929984 2788273714550169770837262085876277189804032 ⟨73, of_decide_eq_true rfl⟩ cert17 cert270 (by decide +kernel) checked17 checked270
/-- The coverage subtree at node 271; `checked271` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert271 : Certificate 152 891 1159 := (.reject ⟨900, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked271 : Certificate.checkMask projection candidates clauses 2797121056130698795916871180030223679750144 680564733841878135852568829492711129088 cert271 = true := by
  decide +kernel
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 152 891 1159 := .split ⟨141, of_decide_eq_true rfl⟩ cert16 cert271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 9527906314370903224906395949178491502592 680564733841878135852568829492711129088 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9527906314370903224906395949178491502592 680564733841878135852568829492711129088 2797121056130698795916871180030223679750144 2788273714550169770827817352910537899376640 ⟨141, of_decide_eq_true rfl⟩ cert16 cert271 (by decide +kernel) checked16 checked271
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 152 891 1159 := .split ⟨130, of_decide_eq_true rfl⟩ cert14 cert15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 8166776846687149371052897519451418656768 680564733841878135852568829492711129088 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8166776846687149371052897519451418656768 680564733841878135852568829492711129088 9527906314370903224906395949178491502592 2041694201525631989706067259219783974912 ⟨130, of_decide_eq_true rfl⟩ cert14 cert15 (by decide +kernel) checked14 checked15
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 152 891 1159 := .split ⟨105, of_decide_eq_true rfl⟩ cert12 cert13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 8166776806122330163749556671556916084736 680564733841878135852568829492711129088 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8166776806122330163749556671556916084736 680564733841878135852568829492711129088 8166776846687149371052897519451418656768 680564774406697343155909677387213701120 ⟨105, of_decide_eq_true rfl⟩ cert12 cert13 (by decide +kernel) checked12 checked13
/-- The coverage subtree at node 272; `checked272` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert272 : Certificate 152 891 1159 := (.reject ⟨496, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked272 : Certificate.checkMask projection candidates clauses 8166776806122331372675376286186090790912 680564733841876926926749214863536422912 cert272 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 152 891 1159 := .split ⟨80, of_decide_eq_true rfl⟩ cert11 cert272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 8166776806122330163749556671556916084736 680564733841876926926749214863536422912 cert10 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8166776806122330163749556671556916084736 680564733841876926926749214863536422912 8166776806122331372675376286186090790912 680564733841878135852568829492711129088 ⟨80, of_decide_eq_true rfl⟩ cert11 cert272 (by decide +kernel) checked11 checked272
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 152 891 1159 := .split ⟨131, of_decide_eq_true rfl⟩ cert9 cert10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 5444517870754822456042559812102770393088 680564733841876926926749214863536422912 cert8 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5444517870754822456042559812102770393088 680564733841876926926749214863536422912 8166776806122330163749556671556916084736 3402823669209384634633746074317682114560 ⟨131, of_decide_eq_true rfl⟩ cert9 cert10 (by decide +kernel) checked9 checked10
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 152 891 1159 := .split ⟨43, of_decide_eq_true rfl⟩ cert7 cert8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 5444517870754822456042559803306677370880 680564733841876926926749214863536422912 cert6 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5444517870754822456042559803306677370880 680564733841876926926749214863536422912 5444517870754822456042559812102770393088 680564733841876926926749223659629445120 ⟨43, of_decide_eq_true rfl⟩ cert7 cert8 (by decide +kernel) checked7 checked8
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 152 891 1159 := .split ⟨132, of_decide_eq_true rfl⟩ cert5 cert6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 19807040628566084398385987584 680564733841876926926749214863536422912 cert4 = true := by
  exact Certificate.checkMask_split projection candidates clauses 19807040628566084398385987584 680564733841876926926749214863536422912 5444517870754822456042559803306677370880 6125082604576892342340742933771827806208 ⟨132, of_decide_eq_true rfl⟩ cert5 cert6 (by decide +kernel) checked5 checked6
/-- The coverage subtree at node 273; `checked273` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert273 : Certificate 152 891 1159 := (.reject ⟨577, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked273 : Certificate.checkMask projection candidates clauses 680564733861683967555315299261922410496 0 cert273 = true := by
  decide +kernel
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 152 891 1159 := .split ⟨129, of_decide_eq_true rfl⟩ cert4 cert273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 19807040628566084398385987584 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 19807040628566084398385987584 0 680564733861683967555315299261922410496 680564733841876926926749214863536422912 ⟨129, of_decide_eq_true rfl⟩ cert4 cert273 (by decide +kernel) checked4 checked273
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 152 891 1159 := .split ⟨94, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 19807040628566084398385987584 19807040628566084398385987584 ⟨94, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 152) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.LiphamSpaces.Candidates
