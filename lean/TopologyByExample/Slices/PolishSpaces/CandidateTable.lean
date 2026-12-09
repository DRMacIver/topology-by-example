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
namespace TopologyByExample.Slices.PolishSpaces.Candidates
@[expose] section
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 0 of `rowValue` covering candidate indices `0` to `127`. -/
def rowValueChunk0 (i : Fin 3420) : Nat := (if i.val < 64 then (if i.val < 32 then (if i.val < 16 then (if i.val < 8 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then 0 else 1073741824) else (if i.val < 3 then 1610612736 else 1879048192)) else (if i.val < 6 then (if i.val < 5 then 2013265920 else 16777216) else (if i.val < 7 then 1090519040 else 1627389952))) else (if i.val < 12 then (if i.val < 10 then (if i.val < 9 then 1895825408 else 2030043136) else (if i.val < 11 then 4194304 else 1077936128)) else (if i.val < 14 then (if i.val < 13 then 1614807040 else 1883242496) else (if i.val < 15 then 2017460224 else 524288)))) else (if i.val < 24 then (if i.val < 20 then (if i.val < 18 then (if i.val < 17 then 1074266112 else 1611137024) else (if i.val < 19 then 1879572480 else 2013790208)) else (if i.val < 22 then (if i.val < 21 then 17301504 else 1091043328) else (if i.val < 23 then 1627914240 else 1896349696))) else (if i.val < 28 then (if i.val < 26 then (if i.val < 25 then 2030567424 else 4718592) else (if i.val < 27 then 1078460416 else 1615331328)) else (if i.val < 30 then (if i.val < 29 then 1883766784 else 2017984512) else (if i.val < 31 then 262144 else 1074003968))))) else (if i.val < 48 then (if i.val < 40 then (if i.val < 36 then (if i.val < 34 then (if i.val < 33 then 1610874880 else 1879310336) else (if i.val < 35 then 2013528064 else 17039360)) else (if i.val < 38 then (if i.val < 37 then 1090781184 else 1627652096) else (if i.val < 39 then 1896087552 else 2030305280))) else (if i.val < 44 then (if i.val < 42 then (if i.val < 41 then 4456448 else 1078198272) else (if i.val < 43 then 1615069184 else 1883504640)) else (if i.val < 46 then (if i.val < 45 then 2017722368 else 1310720) else (if i.val < 47 then 1075052544 else 1611923456)))) else (if i.val < 56 then (if i.val < 52 then (if i.val < 50 then (if i.val < 49 then 1880358912 else 2014576640) else (if i.val < 51 then 5505024 else 1079246848)) else (if i.val < 54 then (if i.val < 53 then 1616117760 else 1884553216) else (if i.val < 55 then 2018770944 else 3407872))) else (if i.val < 60 then (if i.val < 58 then (if i.val < 57 then 1077149696 else 1614020608) else (if i.val < 59 then 1882456064 else 2016673792)) else (if i.val < 62 then (if i.val < 61 then 11796480 else 1085538304) else (if i.val < 63 then 1622409216 else 1890844672)))))) else (if i.val < 96 then (if i.val < 80 then (if i.val < 72 then (if i.val < 68 then (if i.val < 66 then (if i.val < 65 then 2025062400 else 7602176) else (if i.val < 67 then 1081344000 else 1618214912)) else (if i.val < 70 then (if i.val < 69 then 1886650368 else 2020868096) else (if i.val < 71 then 15990784 else 1089732608))) else (if i.val < 76 then (if i.val < 74 then (if i.val < 73 then 1626603520 else 1895038976) else (if i.val < 75 then 2029256704 else 131072)) else (if i.val < 78 then (if i.val < 77 then 1073872896 else 1610743808) else (if i.val < 79 then 1879179264 else 2013396992)))) else (if i.val < 88 then (if i.val < 84 then (if i.val < 82 then (if i.val < 81 then 16908288 else 1090650112) else (if i.val < 83 then 1627521024 else 1895956480)) else (if i.val < 86 then (if i.val < 85 then 2030174208 else 655360) else (if i.val < 87 then 1074397184 else 1611268096))) else (if i.val < 92 then (if i.val < 90 then (if i.val < 89 then 1879703552 else 2013921280) else (if i.val < 91 then 17432576 else 1091174400)) else (if i.val < 94 then (if i.val < 93 then 1628045312 else 1896480768) else (if i.val < 95 then 2030698496 else 196608))))) else (if i.val < 112 then (if i.val < 104 then (if i.val < 100 then (if i.val < 98 then (if i.val < 97 then 1073938432 else 1610809344) else (if i.val < 99 then 1879244800 else 2013462528)) else (if i.val < 102 then (if i.val < 101 then 16973824 else 1090715648) else (if i.val < 103 then 1627586560 else 1896022016))) else (if i.val < 108 then (if i.val < 106 then (if i.val < 105 then 2030239744 else 4390912) else (if i.val < 107 then 1078132736 else 1615003648)) else (if i.val < 110 then (if i.val < 109 then 1883439104 else 2017656832) else (if i.val < 111 then 1245184 else 1074987008)))) else (if i.val < 120 then (if i.val < 116 then (if i.val < 114 then (if i.val < 113 then 1611857920 else 1880293376) else (if i.val < 115 then 2014511104 else 5439488)) else (if i.val < 118 then (if i.val < 117 then 1079181312 else 1616052224) else (if i.val < 119 then 1884487680 else 2018705408))) else (if i.val < 124 then (if i.val < 122 then (if i.val < 121 then 3342336 else 1077084160) else (if i.val < 123 then 1613955072 else 1882390528)) else (if i.val < 126 then (if i.val < 125 then 2016608256 else 11730944) else (if i.val < 127 then 1085472768 else 1622343680)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 1 of `rowValue` covering candidate indices `128` to `255`. -/
def rowValueChunk1 (i : Fin 3420) : Nat := (if i.val < 192 then (if i.val < 160 then (if i.val < 144 then (if i.val < 136 then (if i.val < 132 then (if i.val < 130 then (if i.val < 129 then 1890779136 else 2024996864) else (if i.val < 131 then 7536640 else 1081278464)) else (if i.val < 134 then (if i.val < 133 then 1618149376 else 1886584832) else (if i.val < 135 then 2020802560 else 15925248))) else (if i.val < 140 then (if i.val < 138 then (if i.val < 137 then 1089667072 else 1626537984) else (if i.val < 139 then 1894973440 else 2029191168)) else (if i.val < 142 then (if i.val < 141 then 720896 else 1074462720) else (if i.val < 143 then 1611333632 else 1879769088)))) else (if i.val < 152 then (if i.val < 148 then (if i.val < 146 then (if i.val < 145 then 2013986816 else 17498112) else (if i.val < 147 then 1091239936 else 1628110848)) else (if i.val < 150 then (if i.val < 149 then 1896546304 else 2030764032) else (if i.val < 151 then 4915200 else 1078657024))) else (if i.val < 156 then (if i.val < 154 then (if i.val < 153 then 1615527936 else 1883963392) else (if i.val < 155 then 2018181120 else 229376)) else (if i.val < 158 then (if i.val < 157 then 1073971200 else 1610842112) else (if i.val < 159 then 1879277568 else 2013495296))))) else (if i.val < 176 then (if i.val < 168 then (if i.val < 164 then (if i.val < 162 then (if i.val < 161 then 17006592 else 1090748416) else (if i.val < 163 then 1627619328 else 1896054784)) else (if i.val < 166 then (if i.val < 165 then 2030272512 else 4423680) else (if i.val < 167 then 1078165504 else 1615036416))) else (if i.val < 172 then (if i.val < 170 then (if i.val < 169 then 1883471872 else 2017689600) else (if i.val < 171 then 1277952 else 1075019776)) else (if i.val < 174 then (if i.val < 173 then 1611890688 else 1880326144) else (if i.val < 175 then 2014543872 else 5472256)))) else (if i.val < 184 then (if i.val < 180 then (if i.val < 178 then (if i.val < 177 then 1079214080 else 1616084992) else (if i.val < 179 then 1884520448 else 2018738176)) else (if i.val < 182 then (if i.val < 181 then 3375104 else 1077116928) else (if i.val < 183 then 1613987840 else 1882423296))) else (if i.val < 188 then (if i.val < 186 then (if i.val < 185 then 2016641024 else 11763712) else (if i.val < 187 then 1085505536 else 1622376448)) else (if i.val < 190 then (if i.val < 189 then 1890811904 else 2025029632) else (if i.val < 191 then 7569408 else 1081311232)))))) else (if i.val < 224 then (if i.val < 208 then (if i.val < 200 then (if i.val < 196 then (if i.val < 194 then (if i.val < 193 then 1618182144 else 1886617600) else (if i.val < 195 then 2020835328 else 15958016)) else (if i.val < 198 then (if i.val < 197 then 1089699840 else 1626570752) else (if i.val < 199 then 1895006208 else 2029223936))) else (if i.val < 204 then (if i.val < 202 then (if i.val < 201 then 753664 else 1074495488) else (if i.val < 203 then 1611366400 else 1879801856)) else (if i.val < 206 then (if i.val < 205 then 2014019584 else 17530880) else (if i.val < 207 then 1091272704 else 1628143616)))) else (if i.val < 216 then (if i.val < 212 then (if i.val < 210 then (if i.val < 209 then 1896579072 else 2030796800) else (if i.val < 211 then 4947968 else 1078689792)) else (if i.val < 214 then (if i.val < 213 then 1615560704 else 1883996160) else (if i.val < 215 then 2018213888 else 4096))) else (if i.val < 220 then (if i.val < 218 then (if i.val < 217 then 1073745920 else 1610616832) else (if i.val < 219 then 1879052288 else 2013270016)) else (if i.val < 222 then (if i.val < 221 then 2080378880 else 2113933312) else (if i.val < 223 then 16781312 else 1090523136))))) else (if i.val < 240 then (if i.val < 232 then (if i.val < 228 then (if i.val < 226 then (if i.val < 225 then 1627394048 else 1895829504) else (if i.val < 227 then 2030047232 else 4198400)) else (if i.val < 230 then (if i.val < 229 then 1077940224 else 1614811136) else (if i.val < 231 then 1883246592 else 2017464320))) else (if i.val < 236 then (if i.val < 234 then (if i.val < 233 then 2118127616 else 528384) else (if i.val < 235 then 1074270208 else 1611141120)) else (if i.val < 238 then (if i.val < 237 then 1879576576 else 2013794304) else (if i.val < 239 then 2080903168 else 2114457600)))) else (if i.val < 248 then (if i.val < 244 then (if i.val < 242 then (if i.val < 241 then 17305600 else 1091047424) else (if i.val < 243 then 1627918336 else 1896353792)) else (if i.val < 246 then (if i.val < 245 then 2030571520 else 4722688) else (if i.val < 247 then 1078464512 else 1615335424))) else (if i.val < 252 then (if i.val < 250 then (if i.val < 249 then 1883770880 else 2017988608) else (if i.val < 251 then 2118651904 else 266240)) else (if i.val < 254 then (if i.val < 253 then 1074008064 else 1610878976) else (if i.val < 255 then 1879314432 else 2013532160)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 2 of `rowValue` covering candidate indices `256` to `383`. -/
def rowValueChunk2 (i : Fin 3420) : Nat := (if i.val < 320 then (if i.val < 288 then (if i.val < 272 then (if i.val < 264 then (if i.val < 260 then (if i.val < 258 then (if i.val < 257 then 17043456 else 1090785280) else (if i.val < 259 then 1627656192 else 1896091648)) else (if i.val < 262 then (if i.val < 261 then 2030309376 else 4460544) else (if i.val < 263 then 1078202368 else 1615073280))) else (if i.val < 268 then (if i.val < 266 then (if i.val < 265 then 1883508736 else 2017726464) else (if i.val < 267 then 1314816 else 1075056640)) else (if i.val < 270 then (if i.val < 269 then 1611927552 else 1880363008) else (if i.val < 271 then 2014580736 else 5509120)))) else (if i.val < 280 then (if i.val < 276 then (if i.val < 274 then (if i.val < 273 then 1079250944 else 1616121856) else (if i.val < 275 then 1884557312 else 2018775040)) else (if i.val < 278 then (if i.val < 277 then 3411968 else 1077153792) else (if i.val < 279 then 1614024704 else 1882460160))) else (if i.val < 284 then (if i.val < 282 then (if i.val < 281 then 2016677888 else 11800576) else (if i.val < 283 then 1085542400 else 1622413312)) else (if i.val < 286 then (if i.val < 285 then 1890848768 else 2025066496) else (if i.val < 287 then 7606272 else 1081348096))))) else (if i.val < 304 then (if i.val < 296 then (if i.val < 292 then (if i.val < 290 then (if i.val < 289 then 1618219008 else 1886654464) else (if i.val < 291 then 2020872192 else 15994880)) else (if i.val < 294 then (if i.val < 293 then 1089736704 else 1626607616) else (if i.val < 295 then 1895043072 else 2029260800))) else (if i.val < 300 then (if i.val < 298 then (if i.val < 297 then 2013401088 else 2080509952) else (if i.val < 299 then 2114064384 else 2030178304)) else (if i.val < 302 then (if i.val < 301 then 2013925376 else 2081034240) else (if i.val < 303 then 2114588672 else 2030702592)))) else (if i.val < 312 then (if i.val < 308 then (if i.val < 306 then (if i.val < 305 then 2013466624 else 2080575488) else (if i.val < 307 then 2114129920 else 2030243840)) else (if i.val < 310 then (if i.val < 309 then 2017660928 else 2084769792) else (if i.val < 311 then 2118324224 else 2014515200))) else (if i.val < 316 then (if i.val < 314 then (if i.val < 313 then 2018709504 else 2016612352) else (if i.val < 315 then 2025000960 else 2020806656)) else (if i.val < 318 then (if i.val < 317 then 2029195264 else 2013990912) else (if i.val < 319 then 2081099776 else 2114654208)))))) else (if i.val < 352 then (if i.val < 336 then (if i.val < 328 then (if i.val < 324 then (if i.val < 322 then (if i.val < 321 then 2030768128 else 2018185216) else (if i.val < 323 then 2085294080 else 2118848512)) else (if i.val < 326 then (if i.val < 325 then 2013499392 else 2114162688) else (if i.val < 327 then 2030276608 else 2017693696))) else (if i.val < 332 then (if i.val < 330 then (if i.val < 329 then 2014547968 else 2018742272) else (if i.val < 331 then 2016645120 else 2025033728)) else (if i.val < 334 then (if i.val < 333 then 2020839424 else 2029228032) else (if i.val < 335 then 2014023680 else 2114686976)))) else (if i.val < 344 then (if i.val < 340 then (if i.val < 338 then (if i.val < 337 then 2030800896 else 2018217984) else (if i.val < 339 then 32 else 1073741856)) else (if i.val < 342 then (if i.val < 341 then 1610612768 else 1879048224) else (if i.val < 343 then 2013265952 else 16777248))) else (if i.val < 348 then (if i.val < 346 then (if i.val < 345 then 1090519072 else 1627389984) else (if i.val < 347 then 1895825440 else 2030043168)) else (if i.val < 350 then (if i.val < 349 then 4194336 else 1077936160) else (if i.val < 351 then 1614807072 else 1883242528))))) else (if i.val < 368 then (if i.val < 360 then (if i.val < 356 then (if i.val < 354 then (if i.val < 353 then 2017460256 else 524320) else (if i.val < 355 then 1074266144 else 1611137056)) else (if i.val < 358 then (if i.val < 357 then 1879572512 else 2013790240) else (if i.val < 359 then 17301536 else 1091043360))) else (if i.val < 364 then (if i.val < 362 then (if i.val < 361 then 1627914272 else 1896349728) else (if i.val < 363 then 2030567456 else 4718624)) else (if i.val < 366 then (if i.val < 365 then 1078460448 else 1615331360) else (if i.val < 367 then 1883766816 else 2017984544)))) else (if i.val < 376 then (if i.val < 372 then (if i.val < 370 then (if i.val < 369 then 262176 else 1074004000) else (if i.val < 371 then 1610874912 else 1879310368)) else (if i.val < 374 then (if i.val < 373 then 2013528096 else 17039392) else (if i.val < 375 then 1090781216 else 1627652128))) else (if i.val < 380 then (if i.val < 378 then (if i.val < 377 then 1896087584 else 2030305312) else (if i.val < 379 then 4456480 else 1078198304)) else (if i.val < 382 then (if i.val < 381 then 1615069216 else 1883504672) else (if i.val < 383 then 2017722400 else 1310752)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 3 of `rowValue` covering candidate indices `384` to `511`. -/
def rowValueChunk3 (i : Fin 3420) : Nat := (if i.val < 448 then (if i.val < 416 then (if i.val < 400 then (if i.val < 392 then (if i.val < 388 then (if i.val < 386 then (if i.val < 385 then 1075052576 else 1611923488) else (if i.val < 387 then 1880358944 else 2014576672)) else (if i.val < 390 then (if i.val < 389 then 5505056 else 1079246880) else (if i.val < 391 then 1616117792 else 1884553248))) else (if i.val < 396 then (if i.val < 394 then (if i.val < 393 then 2018770976 else 3407904) else (if i.val < 395 then 1077149728 else 1614020640)) else (if i.val < 398 then (if i.val < 397 then 1882456096 else 2016673824) else (if i.val < 399 then 11796512 else 1085538336)))) else (if i.val < 408 then (if i.val < 404 then (if i.val < 402 then (if i.val < 401 then 1622409248 else 1890844704) else (if i.val < 403 then 2025062432 else 7602208)) else (if i.val < 406 then (if i.val < 405 then 1081344032 else 1618214944) else (if i.val < 407 then 1886650400 else 2020868128))) else (if i.val < 412 then (if i.val < 410 then (if i.val < 409 then 15990816 else 1089732640) else (if i.val < 411 then 1626603552 else 1895039008)) else (if i.val < 414 then (if i.val < 413 then 2029256736 else 131104) else (if i.val < 415 then 1073872928 else 1610743840))))) else (if i.val < 432 then (if i.val < 424 then (if i.val < 420 then (if i.val < 418 then (if i.val < 417 then 1879179296 else 2013397024) else (if i.val < 419 then 16908320 else 1090650144)) else (if i.val < 422 then (if i.val < 421 then 1627521056 else 1895956512) else (if i.val < 423 then 2030174240 else 655392))) else (if i.val < 428 then (if i.val < 426 then (if i.val < 425 then 1074397216 else 1611268128) else (if i.val < 427 then 1879703584 else 2013921312)) else (if i.val < 430 then (if i.val < 429 then 17432608 else 1091174432) else (if i.val < 431 then 1628045344 else 1896480800)))) else (if i.val < 440 then (if i.val < 436 then (if i.val < 434 then (if i.val < 433 then 2030698528 else 196640) else (if i.val < 435 then 1073938464 else 1610809376)) else (if i.val < 438 then (if i.val < 437 then 1879244832 else 2013462560) else (if i.val < 439 then 16973856 else 1090715680))) else (if i.val < 444 then (if i.val < 442 then (if i.val < 441 then 1627586592 else 1896022048) else (if i.val < 443 then 2030239776 else 4390944)) else (if i.val < 446 then (if i.val < 445 then 1078132768 else 1615003680) else (if i.val < 447 then 1883439136 else 2017656864)))))) else (if i.val < 480 then (if i.val < 464 then (if i.val < 456 then (if i.val < 452 then (if i.val < 450 then (if i.val < 449 then 1245216 else 1074987040) else (if i.val < 451 then 1611857952 else 1880293408)) else (if i.val < 454 then (if i.val < 453 then 2014511136 else 5439520) else (if i.val < 455 then 1079181344 else 1616052256))) else (if i.val < 460 then (if i.val < 458 then (if i.val < 457 then 1884487712 else 2018705440) else (if i.val < 459 then 3342368 else 1077084192)) else (if i.val < 462 then (if i.val < 461 then 1613955104 else 1882390560) else (if i.val < 463 then 2016608288 else 11730976)))) else (if i.val < 472 then (if i.val < 468 then (if i.val < 466 then (if i.val < 465 then 1085472800 else 1622343712) else (if i.val < 467 then 1890779168 else 2024996896)) else (if i.val < 470 then (if i.val < 469 then 7536672 else 1081278496) else (if i.val < 471 then 1618149408 else 1886584864))) else (if i.val < 476 then (if i.val < 474 then (if i.val < 473 then 2020802592 else 15925280) else (if i.val < 475 then 1089667104 else 1626538016)) else (if i.val < 478 then (if i.val < 477 then 1894973472 else 2029191200) else (if i.val < 479 then 720928 else 1074462752))))) else (if i.val < 496 then (if i.val < 488 then (if i.val < 484 then (if i.val < 482 then (if i.val < 481 then 1611333664 else 1879769120) else (if i.val < 483 then 2013986848 else 17498144)) else (if i.val < 486 then (if i.val < 485 then 1091239968 else 1628110880) else (if i.val < 487 then 1896546336 else 2030764064))) else (if i.val < 492 then (if i.val < 490 then (if i.val < 489 then 4915232 else 1078657056) else (if i.val < 491 then 1615527968 else 1883963424)) else (if i.val < 494 then (if i.val < 493 then 2018181152 else 229408) else (if i.val < 495 then 1073971232 else 1610842144)))) else (if i.val < 504 then (if i.val < 500 then (if i.val < 498 then (if i.val < 497 then 1879277600 else 2013495328) else (if i.val < 499 then 17006624 else 1090748448)) else (if i.val < 502 then (if i.val < 501 then 1627619360 else 1896054816) else (if i.val < 503 then 2030272544 else 4423712))) else (if i.val < 508 then (if i.val < 506 then (if i.val < 505 then 1078165536 else 1615036448) else (if i.val < 507 then 1883471904 else 2017689632)) else (if i.val < 510 then (if i.val < 509 then 1277984 else 1075019808) else (if i.val < 511 then 1611890720 else 1880326176)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 4 of `rowValue` covering candidate indices `512` to `639`. -/
def rowValueChunk4 (i : Fin 3420) : Nat := (if i.val < 576 then (if i.val < 544 then (if i.val < 528 then (if i.val < 520 then (if i.val < 516 then (if i.val < 514 then (if i.val < 513 then 2014543904 else 5472288) else (if i.val < 515 then 1079214112 else 1616085024)) else (if i.val < 518 then (if i.val < 517 then 1884520480 else 2018738208) else (if i.val < 519 then 3375136 else 1077116960))) else (if i.val < 524 then (if i.val < 522 then (if i.val < 521 then 1613987872 else 1882423328) else (if i.val < 523 then 2016641056 else 11763744)) else (if i.val < 526 then (if i.val < 525 then 1085505568 else 1622376480) else (if i.val < 527 then 1890811936 else 2025029664)))) else (if i.val < 536 then (if i.val < 532 then (if i.val < 530 then (if i.val < 529 then 7569440 else 1081311264) else (if i.val < 531 then 1618182176 else 1886617632)) else (if i.val < 534 then (if i.val < 533 then 2020835360 else 15958048) else (if i.val < 535 then 1089699872 else 1626570784))) else (if i.val < 540 then (if i.val < 538 then (if i.val < 537 then 1895006240 else 2029223968) else (if i.val < 539 then 753696 else 1074495520)) else (if i.val < 542 then (if i.val < 541 then 1611366432 else 1879801888) else (if i.val < 543 then 2014019616 else 17530912))))) else (if i.val < 560 then (if i.val < 552 then (if i.val < 548 then (if i.val < 546 then (if i.val < 545 then 1091272736 else 1628143648) else (if i.val < 547 then 1896579104 else 2030796832)) else (if i.val < 550 then (if i.val < 549 then 4948000 else 1078689824) else (if i.val < 551 then 1615560736 else 1883996192))) else (if i.val < 556 then (if i.val < 554 then (if i.val < 553 then 2018213920 else 4128) else (if i.val < 555 then 1073745952 else 1610616864)) else (if i.val < 558 then (if i.val < 557 then 1879052320 else 2013270048) else (if i.val < 559 then 16781344 else 1090523168)))) else (if i.val < 568 then (if i.val < 564 then (if i.val < 562 then (if i.val < 561 then 1627394080 else 1895829536) else (if i.val < 563 then 2030047264 else 4198432)) else (if i.val < 566 then (if i.val < 565 then 1077940256 else 1614811168) else (if i.val < 567 then 1883246624 else 2017464352))) else (if i.val < 572 then (if i.val < 570 then (if i.val < 569 then 528416 else 1074270240) else (if i.val < 571 then 1611141152 else 1879576608)) else (if i.val < 574 then (if i.val < 573 then 2013794336 else 17305632) else (if i.val < 575 then 1091047456 else 1627918368)))))) else (if i.val < 608 then (if i.val < 592 then (if i.val < 584 then (if i.val < 580 then (if i.val < 578 then (if i.val < 577 then 1896353824 else 2030571552) else (if i.val < 579 then 4722720 else 1078464544)) else (if i.val < 582 then (if i.val < 581 then 1615335456 else 1883770912) else (if i.val < 583 then 2017988640 else 266272))) else (if i.val < 588 then (if i.val < 586 then (if i.val < 585 then 1074008096 else 1610879008) else (if i.val < 587 then 1879314464 else 2013532192)) else (if i.val < 590 then (if i.val < 589 then 17043488 else 1090785312) else (if i.val < 591 then 1627656224 else 1896091680)))) else (if i.val < 600 then (if i.val < 596 then (if i.val < 594 then (if i.val < 593 then 2030309408 else 4460576) else (if i.val < 595 then 1078202400 else 1615073312)) else (if i.val < 598 then (if i.val < 597 then 1883508768 else 2017726496) else (if i.val < 599 then 1314848 else 1075056672))) else (if i.val < 604 then (if i.val < 602 then (if i.val < 601 then 1611927584 else 1880363040) else (if i.val < 603 then 2014580768 else 5509152)) else (if i.val < 606 then (if i.val < 605 then 1079250976 else 1616121888) else (if i.val < 607 then 1884557344 else 2018775072))))) else (if i.val < 624 then (if i.val < 616 then (if i.val < 612 then (if i.val < 610 then (if i.val < 609 then 3412000 else 1077153824) else (if i.val < 611 then 1614024736 else 1882460192)) else (if i.val < 614 then (if i.val < 613 then 2016677920 else 11800608) else (if i.val < 615 then 1085542432 else 1622413344))) else (if i.val < 620 then (if i.val < 618 then (if i.val < 617 then 1890848800 else 2025066528) else (if i.val < 619 then 7606304 else 1081348128)) else (if i.val < 622 then (if i.val < 621 then 1618219040 else 1886654496) else (if i.val < 623 then 2020872224 else 15994912)))) else (if i.val < 632 then (if i.val < 628 then (if i.val < 626 then (if i.val < 625 then 1089736736 else 1626607648) else (if i.val < 627 then 1895043104 else 2029260832)) else (if i.val < 630 then (if i.val < 629 then 2013401120 else 2030178336) else (if i.val < 631 then 2013925408 else 2030702624))) else (if i.val < 636 then (if i.val < 634 then (if i.val < 633 then 2013466656 else 2030243872) else (if i.val < 635 then 2017660960 else 2014515232)) else (if i.val < 638 then (if i.val < 637 then 2018709536 else 2016612384) else (if i.val < 639 then 2025000992 else 2020806688)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 5 of `rowValue` covering candidate indices `640` to `767`. -/
def rowValueChunk5 (i : Fin 3420) : Nat := (if i.val < 704 then (if i.val < 672 then (if i.val < 656 then (if i.val < 648 then (if i.val < 644 then (if i.val < 642 then (if i.val < 641 then 2029195296 else 2013990944) else (if i.val < 643 then 2030768160 else 2018185248)) else (if i.val < 646 then (if i.val < 645 then 2013499424 else 2030276640) else (if i.val < 647 then 2017693728 else 2014548000))) else (if i.val < 652 then (if i.val < 650 then (if i.val < 649 then 2018742304 else 2016645152) else (if i.val < 651 then 2025033760 else 2020839456)) else (if i.val < 654 then (if i.val < 653 then 2029228064 else 2014023712) else (if i.val < 655 then 2030800928 else 2018218016)))) else (if i.val < 664 then (if i.val < 660 then (if i.val < 658 then (if i.val < 657 then 2080 else 1073743904) else (if i.val < 659 then 1610614816 else 1879050272)) else (if i.val < 662 then (if i.val < 661 then 2013268000 else 16779296) else (if i.val < 663 then 1090521120 else 1627392032))) else (if i.val < 668 then (if i.val < 666 then (if i.val < 665 then 1895827488 else 2030045216) else (if i.val < 667 then 4196384 else 1077938208)) else (if i.val < 670 then (if i.val < 669 then 1614809120 else 1883244576) else (if i.val < 671 then 2017462304 else 526368))))) else (if i.val < 688 then (if i.val < 680 then (if i.val < 676 then (if i.val < 674 then (if i.val < 673 then 1074268192 else 1611139104) else (if i.val < 675 then 1879574560 else 2013792288)) else (if i.val < 678 then (if i.val < 677 then 17303584 else 1091045408) else (if i.val < 679 then 1627916320 else 1896351776))) else (if i.val < 684 then (if i.val < 682 then (if i.val < 681 then 2030569504 else 4720672) else (if i.val < 683 then 1078462496 else 1615333408)) else (if i.val < 686 then (if i.val < 685 then 1883768864 else 2017986592) else (if i.val < 687 then 264224 else 1074006048)))) else (if i.val < 696 then (if i.val < 692 then (if i.val < 690 then (if i.val < 689 then 1610876960 else 1879312416) else (if i.val < 691 then 2013530144 else 17041440)) else (if i.val < 694 then (if i.val < 693 then 1090783264 else 1627654176) else (if i.val < 695 then 1896089632 else 2030307360))) else (if i.val < 700 then (if i.val < 698 then (if i.val < 697 then 4458528 else 1078200352) else (if i.val < 699 then 1615071264 else 1883506720)) else (if i.val < 702 then (if i.val < 701 then 2017724448 else 1312800) else (if i.val < 703 then 1075054624 else 1611925536)))))) else (if i.val < 736 then (if i.val < 720 then (if i.val < 712 then (if i.val < 708 then (if i.val < 706 then (if i.val < 705 then 1880360992 else 2014578720) else (if i.val < 707 then 5507104 else 1079248928)) else (if i.val < 710 then (if i.val < 709 then 1616119840 else 1884555296) else (if i.val < 711 then 2018773024 else 3409952))) else (if i.val < 716 then (if i.val < 714 then (if i.val < 713 then 1077151776 else 1614022688) else (if i.val < 715 then 1882458144 else 2016675872)) else (if i.val < 718 then (if i.val < 717 then 11798560 else 1085540384) else (if i.val < 719 then 1622411296 else 1890846752)))) else (if i.val < 728 then (if i.val < 724 then (if i.val < 722 then (if i.val < 721 then 2025064480 else 7604256) else (if i.val < 723 then 1081346080 else 1618216992)) else (if i.val < 726 then (if i.val < 725 then 1886652448 else 2020870176) else (if i.val < 727 then 15992864 else 1089734688))) else (if i.val < 732 then (if i.val < 730 then (if i.val < 729 then 1626605600 else 1895041056) else (if i.val < 731 then 2029258784 else 6176)) else (if i.val < 734 then (if i.val < 733 then 1073748000 else 1610618912) else (if i.val < 735 then 1879054368 else 2013272096))))) else (if i.val < 752 then (if i.val < 744 then (if i.val < 740 then (if i.val < 738 then (if i.val < 737 then 16783392 else 1090525216) else (if i.val < 739 then 1627396128 else 1895831584)) else (if i.val < 742 then (if i.val < 741 then 2030049312 else 4200480) else (if i.val < 743 then 1077942304 else 1614813216))) else (if i.val < 748 then (if i.val < 746 then (if i.val < 745 then 1883248672 else 2017466400) else (if i.val < 747 then 530464 else 1074272288)) else (if i.val < 750 then (if i.val < 749 then 1611143200 else 1879578656) else (if i.val < 751 then 2013796384 else 17307680)))) else (if i.val < 760 then (if i.val < 756 then (if i.val < 754 then (if i.val < 753 then 1091049504 else 1627920416) else (if i.val < 755 then 1896355872 else 2030573600)) else (if i.val < 758 then (if i.val < 757 then 4724768 else 1078466592) else (if i.val < 759 then 1615337504 else 1883772960))) else (if i.val < 764 then (if i.val < 762 then (if i.val < 761 then 2017990688 else 268320) else (if i.val < 763 then 1074010144 else 1610881056)) else (if i.val < 766 then (if i.val < 765 then 1879316512 else 2013534240) else (if i.val < 767 then 17045536 else 1090787360)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 6 of `rowValue` covering candidate indices `768` to `895`. -/
def rowValueChunk6 (i : Fin 3420) : Nat := (if i.val < 832 then (if i.val < 800 then (if i.val < 784 then (if i.val < 776 then (if i.val < 772 then (if i.val < 770 then (if i.val < 769 then 1627658272 else 1896093728) else (if i.val < 771 then 2030311456 else 4462624)) else (if i.val < 774 then (if i.val < 773 then 1078204448 else 1615075360) else (if i.val < 775 then 1883510816 else 2017728544))) else (if i.val < 780 then (if i.val < 778 then (if i.val < 777 then 1316896 else 1075058720) else (if i.val < 779 then 1611929632 else 1880365088)) else (if i.val < 782 then (if i.val < 781 then 2014582816 else 5511200) else (if i.val < 783 then 1079253024 else 1616123936)))) else (if i.val < 792 then (if i.val < 788 then (if i.val < 786 then (if i.val < 785 then 1884559392 else 2018777120) else (if i.val < 787 then 3414048 else 1077155872)) else (if i.val < 790 then (if i.val < 789 then 1614026784 else 1882462240) else (if i.val < 791 then 2016679968 else 11802656))) else (if i.val < 796 then (if i.val < 794 then (if i.val < 793 then 1085544480 else 1622415392) else (if i.val < 795 then 1890850848 else 2025068576)) else (if i.val < 798 then (if i.val < 797 then 7608352 else 1081350176) else (if i.val < 799 then 1618221088 else 1886656544))))) else (if i.val < 816 then (if i.val < 808 then (if i.val < 804 then (if i.val < 802 then (if i.val < 801 then 2020874272 else 15996960) else (if i.val < 803 then 1089738784 else 1626609696)) else (if i.val < 806 then (if i.val < 805 then 1895045152 else 2029262880) else (if i.val < 807 then 6240 else 1073748064))) else (if i.val < 812 then (if i.val < 810 then (if i.val < 809 then 1610618976 else 1879054432) else (if i.val < 811 then 2013272160 else 16783456)) else (if i.val < 814 then (if i.val < 813 then 1090525280 else 1627396192) else (if i.val < 815 then 1895831648 else 2030049376)))) else (if i.val < 824 then (if i.val < 820 then (if i.val < 818 then (if i.val < 817 then 4200544 else 1077942368) else (if i.val < 819 then 1614813280 else 1883248736)) else (if i.val < 822 then (if i.val < 821 then 2017466464 else 530528) else (if i.val < 823 then 1074272352 else 1611143264))) else (if i.val < 828 then (if i.val < 826 then (if i.val < 825 then 1879578720 else 2013796448) else (if i.val < 827 then 17307744 else 1091049568)) else (if i.val < 830 then (if i.val < 829 then 1627920480 else 1896355936) else (if i.val < 831 then 2030573664 else 4724832)))))) else (if i.val < 864 then (if i.val < 848 then (if i.val < 840 then (if i.val < 836 then (if i.val < 834 then (if i.val < 833 then 1078466656 else 1615337568) else (if i.val < 835 then 1883773024 else 2017990752)) else (if i.val < 838 then (if i.val < 837 then 268384 else 1074010208) else (if i.val < 839 then 1610881120 else 1879316576))) else (if i.val < 844 then (if i.val < 842 then (if i.val < 841 then 2013534304 else 17045600) else (if i.val < 843 then 1090787424 else 1627658336)) else (if i.val < 846 then (if i.val < 845 then 1896093792 else 2030311520) else (if i.val < 847 then 4462688 else 1078204512)))) else (if i.val < 856 then (if i.val < 852 then (if i.val < 850 then (if i.val < 849 then 1615075424 else 1883510880) else (if i.val < 851 then 2017728608 else 1316960)) else (if i.val < 854 then (if i.val < 853 then 1075058784 else 1611929696) else (if i.val < 855 then 1880365152 else 2014582880))) else (if i.val < 860 then (if i.val < 858 then (if i.val < 857 then 5511264 else 1079253088) else (if i.val < 859 then 1616124000 else 1884559456)) else (if i.val < 862 then (if i.val < 861 then 2018777184 else 3414112) else (if i.val < 863 then 1077155936 else 1614026848))))) else (if i.val < 880 then (if i.val < 872 then (if i.val < 868 then (if i.val < 866 then (if i.val < 865 then 1882462304 else 2016680032) else (if i.val < 867 then 11802720 else 1085544544)) else (if i.val < 870 then (if i.val < 869 then 1622415456 else 1890850912) else (if i.val < 871 then 2025068640 else 7608416))) else (if i.val < 876 then (if i.val < 874 then (if i.val < 873 then 1081350240 else 1618221152) else (if i.val < 875 then 1886656608 else 2020874336)) else (if i.val < 878 then (if i.val < 877 then 15997024 else 1089738848) else (if i.val < 879 then 1626609760 else 1895045216)))) else (if i.val < 888 then (if i.val < 884 then (if i.val < 882 then (if i.val < 881 then 2029262944 else 6368) else (if i.val < 883 then 1073748192 else 1610619104)) else (if i.val < 886 then (if i.val < 885 then 1879054560 else 2013272288) else (if i.val < 887 then 16783584 else 1090525408))) else (if i.val < 892 then (if i.val < 890 then (if i.val < 889 then 1627396320 else 1895831776) else (if i.val < 891 then 2030049504 else 4200672)) else (if i.val < 894 then (if i.val < 893 then 1077942496 else 1614813408) else (if i.val < 895 then 1883248864 else 2017466592)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 7 of `rowValue` covering candidate indices `896` to `1023`. -/
def rowValueChunk7 (i : Fin 3420) : Nat := (if i.val < 960 then (if i.val < 928 then (if i.val < 912 then (if i.val < 904 then (if i.val < 900 then (if i.val < 898 then (if i.val < 897 then 530656 else 1074272480) else (if i.val < 899 then 1611143392 else 1879578848)) else (if i.val < 902 then (if i.val < 901 then 2013796576 else 17307872) else (if i.val < 903 then 1091049696 else 1627920608))) else (if i.val < 908 then (if i.val < 906 then (if i.val < 905 then 1896356064 else 2030573792) else (if i.val < 907 then 4724960 else 1078466784)) else (if i.val < 910 then (if i.val < 909 then 1615337696 else 1883773152) else (if i.val < 911 then 2017990880 else 268512)))) else (if i.val < 920 then (if i.val < 916 then (if i.val < 914 then (if i.val < 913 then 1074010336 else 1610881248) else (if i.val < 915 then 1879316704 else 2013534432)) else (if i.val < 918 then (if i.val < 917 then 17045728 else 1090787552) else (if i.val < 919 then 1627658464 else 1896093920))) else (if i.val < 924 then (if i.val < 922 then (if i.val < 921 then 2030311648 else 4462816) else (if i.val < 923 then 1078204640 else 1615075552)) else (if i.val < 926 then (if i.val < 925 then 1883511008 else 2017728736) else (if i.val < 927 then 1317088 else 1075058912))))) else (if i.val < 944 then (if i.val < 936 then (if i.val < 932 then (if i.val < 930 then (if i.val < 929 then 1611929824 else 1880365280) else (if i.val < 931 then 2014583008 else 5511392)) else (if i.val < 934 then (if i.val < 933 then 1079253216 else 1616124128) else (if i.val < 935 then 1884559584 else 2018777312))) else (if i.val < 940 then (if i.val < 938 then (if i.val < 937 then 3414240 else 1077156064) else (if i.val < 939 then 1614026976 else 1882462432)) else (if i.val < 942 then (if i.val < 941 then 2016680160 else 11802848) else (if i.val < 943 then 1085544672 else 1622415584)))) else (if i.val < 952 then (if i.val < 948 then (if i.val < 946 then (if i.val < 945 then 1890851040 else 2025068768) else (if i.val < 947 then 7608544 else 1081350368)) else (if i.val < 950 then (if i.val < 949 then 1618221280 else 1886656736) else (if i.val < 951 then 2020874464 else 15997152))) else (if i.val < 956 then (if i.val < 954 then (if i.val < 953 then 1089738976 else 1626609888) else (if i.val < 955 then 1895045344 else 2029263072)) else (if i.val < 958 then (if i.val < 957 then 2113935840 else 2118130144) else (if i.val < 959 then 2114460128 else 2118654432)))))) else (if i.val < 992 then (if i.val < 976 then (if i.val < 968 then (if i.val < 964 then (if i.val < 962 then (if i.val < 961 then 2129926624 else 2114066912) else (if i.val < 963 then 2114591200 else 2129861088)) else (if i.val < 966 then (if i.val < 965 then 2114656736 else 2118851040) else (if i.val < 967 then 2129893856 else 2114689504))) else (if i.val < 972 then (if i.val < 970 then (if i.val < 969 then 2118883808 else 2114591712) else (if i.val < 971 then 2114657248 else 2114690016)) else (if i.val < 974 then (if i.val < 973 then 4 else 1073741828) else (if i.val < 975 then 1610612740 else 1879048196)))) else (if i.val < 984 then (if i.val < 980 then (if i.val < 978 then (if i.val < 977 then 2013265924 else 16777220) else (if i.val < 979 then 1090519044 else 1627389956)) else (if i.val < 982 then (if i.val < 981 then 1895825412 else 2030043140) else (if i.val < 983 then 4194308 else 1077936132))) else (if i.val < 988 then (if i.val < 986 then (if i.val < 985 then 1614807044 else 1883242500) else (if i.val < 987 then 2017460228 else 524292)) else (if i.val < 990 then (if i.val < 989 then 1074266116 else 1611137028) else (if i.val < 991 then 1879572484 else 2013790212))))) else (if i.val < 1008 then (if i.val < 1000 then (if i.val < 996 then (if i.val < 994 then (if i.val < 993 then 17301508 else 1091043332) else (if i.val < 995 then 1627914244 else 1896349700)) else (if i.val < 998 then (if i.val < 997 then 2030567428 else 4718596) else (if i.val < 999 then 1078460420 else 1615331332))) else (if i.val < 1004 then (if i.val < 1002 then (if i.val < 1001 then 1883766788 else 2017984516) else (if i.val < 1003 then 262148 else 1074003972)) else (if i.val < 1006 then (if i.val < 1005 then 1610874884 else 1879310340) else (if i.val < 1007 then 2013528068 else 17039364)))) else (if i.val < 1016 then (if i.val < 1012 then (if i.val < 1010 then (if i.val < 1009 then 1090781188 else 1627652100) else (if i.val < 1011 then 1896087556 else 2030305284)) else (if i.val < 1014 then (if i.val < 1013 then 4456452 else 1078198276) else (if i.val < 1015 then 1615069188 else 1883504644))) else (if i.val < 1020 then (if i.val < 1018 then (if i.val < 1017 then 2017722372 else 1310724) else (if i.val < 1019 then 1075052548 else 1611923460)) else (if i.val < 1022 then (if i.val < 1021 then 1880358916 else 2014576644) else (if i.val < 1023 then 5505028 else 1079246852)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 8 of `rowValue` covering candidate indices `1024` to `1151`. -/
def rowValueChunk8 (i : Fin 3420) : Nat := (if i.val < 1088 then (if i.val < 1056 then (if i.val < 1040 then (if i.val < 1032 then (if i.val < 1028 then (if i.val < 1026 then (if i.val < 1025 then 1616117764 else 1884553220) else (if i.val < 1027 then 2018770948 else 3407876)) else (if i.val < 1030 then (if i.val < 1029 then 1077149700 else 1614020612) else (if i.val < 1031 then 1882456068 else 2016673796))) else (if i.val < 1036 then (if i.val < 1034 then (if i.val < 1033 then 11796484 else 1085538308) else (if i.val < 1035 then 1622409220 else 1890844676)) else (if i.val < 1038 then (if i.val < 1037 then 2025062404 else 7602180) else (if i.val < 1039 then 1081344004 else 1618214916)))) else (if i.val < 1048 then (if i.val < 1044 then (if i.val < 1042 then (if i.val < 1041 then 1886650372 else 2020868100) else (if i.val < 1043 then 15990788 else 1089732612)) else (if i.val < 1046 then (if i.val < 1045 then 1626603524 else 1895038980) else (if i.val < 1047 then 2029256708 else 131076))) else (if i.val < 1052 then (if i.val < 1050 then (if i.val < 1049 then 1073872900 else 1610743812) else (if i.val < 1051 then 1879179268 else 2013396996)) else (if i.val < 1054 then (if i.val < 1053 then 16908292 else 1090650116) else (if i.val < 1055 then 1627521028 else 1895956484))))) else (if i.val < 1072 then (if i.val < 1064 then (if i.val < 1060 then (if i.val < 1058 then (if i.val < 1057 then 2030174212 else 655364) else (if i.val < 1059 then 1074397188 else 1611268100)) else (if i.val < 1062 then (if i.val < 1061 then 1879703556 else 2013921284) else (if i.val < 1063 then 17432580 else 1091174404))) else (if i.val < 1068 then (if i.val < 1066 then (if i.val < 1065 then 1628045316 else 1896480772) else (if i.val < 1067 then 2030698500 else 196612)) else (if i.val < 1070 then (if i.val < 1069 then 1073938436 else 1610809348) else (if i.val < 1071 then 1879244804 else 2013462532)))) else (if i.val < 1080 then (if i.val < 1076 then (if i.val < 1074 then (if i.val < 1073 then 16973828 else 1090715652) else (if i.val < 1075 then 1627586564 else 1896022020)) else (if i.val < 1078 then (if i.val < 1077 then 2030239748 else 4390916) else (if i.val < 1079 then 1078132740 else 1615003652))) else (if i.val < 1084 then (if i.val < 1082 then (if i.val < 1081 then 1883439108 else 2017656836) else (if i.val < 1083 then 1245188 else 1074987012)) else (if i.val < 1086 then (if i.val < 1085 then 1611857924 else 1880293380) else (if i.val < 1087 then 2014511108 else 5439492)))))) else (if i.val < 1120 then (if i.val < 1104 then (if i.val < 1096 then (if i.val < 1092 then (if i.val < 1090 then (if i.val < 1089 then 1079181316 else 1616052228) else (if i.val < 1091 then 1884487684 else 2018705412)) else (if i.val < 1094 then (if i.val < 1093 then 3342340 else 1077084164) else (if i.val < 1095 then 1613955076 else 1882390532))) else (if i.val < 1100 then (if i.val < 1098 then (if i.val < 1097 then 2016608260 else 11730948) else (if i.val < 1099 then 1085472772 else 1622343684)) else (if i.val < 1102 then (if i.val < 1101 then 1890779140 else 2024996868) else (if i.val < 1103 then 7536644 else 1081278468)))) else (if i.val < 1112 then (if i.val < 1108 then (if i.val < 1106 then (if i.val < 1105 then 1618149380 else 1886584836) else (if i.val < 1107 then 2020802564 else 15925252)) else (if i.val < 1110 then (if i.val < 1109 then 1089667076 else 1626537988) else (if i.val < 1111 then 1894973444 else 2029191172))) else (if i.val < 1116 then (if i.val < 1114 then (if i.val < 1113 then 720900 else 1074462724) else (if i.val < 1115 then 1611333636 else 1879769092)) else (if i.val < 1118 then (if i.val < 1117 then 2013986820 else 17498116) else (if i.val < 1119 then 1091239940 else 1628110852))))) else (if i.val < 1136 then (if i.val < 1128 then (if i.val < 1124 then (if i.val < 1122 then (if i.val < 1121 then 1896546308 else 2030764036) else (if i.val < 1123 then 4915204 else 1078657028)) else (if i.val < 1126 then (if i.val < 1125 then 1615527940 else 1883963396) else (if i.val < 1127 then 2018181124 else 229380))) else (if i.val < 1132 then (if i.val < 1130 then (if i.val < 1129 then 1073971204 else 1610842116) else (if i.val < 1131 then 1879277572 else 2013495300)) else (if i.val < 1134 then (if i.val < 1133 then 17006596 else 1090748420) else (if i.val < 1135 then 1627619332 else 1896054788)))) else (if i.val < 1144 then (if i.val < 1140 then (if i.val < 1138 then (if i.val < 1137 then 2030272516 else 4423684) else (if i.val < 1139 then 1078165508 else 1615036420)) else (if i.val < 1142 then (if i.val < 1141 then 1883471876 else 2017689604) else (if i.val < 1143 then 1277956 else 1075019780))) else (if i.val < 1148 then (if i.val < 1146 then (if i.val < 1145 then 1611890692 else 1880326148) else (if i.val < 1147 then 2014543876 else 5472260)) else (if i.val < 1150 then (if i.val < 1149 then 1079214084 else 1616084996) else (if i.val < 1151 then 1884520452 else 2018738180)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 9 of `rowValue` covering candidate indices `1152` to `1279`. -/
def rowValueChunk9 (i : Fin 3420) : Nat := (if i.val < 1216 then (if i.val < 1184 then (if i.val < 1168 then (if i.val < 1160 then (if i.val < 1156 then (if i.val < 1154 then (if i.val < 1153 then 3375108 else 1077116932) else (if i.val < 1155 then 1613987844 else 1882423300)) else (if i.val < 1158 then (if i.val < 1157 then 2016641028 else 11763716) else (if i.val < 1159 then 1085505540 else 1622376452))) else (if i.val < 1164 then (if i.val < 1162 then (if i.val < 1161 then 1890811908 else 2025029636) else (if i.val < 1163 then 7569412 else 1081311236)) else (if i.val < 1166 then (if i.val < 1165 then 1618182148 else 1886617604) else (if i.val < 1167 then 2020835332 else 15958020)))) else (if i.val < 1176 then (if i.val < 1172 then (if i.val < 1170 then (if i.val < 1169 then 1089699844 else 1626570756) else (if i.val < 1171 then 1895006212 else 2029223940)) else (if i.val < 1174 then (if i.val < 1173 then 753668 else 1074495492) else (if i.val < 1175 then 1611366404 else 1879801860))) else (if i.val < 1180 then (if i.val < 1178 then (if i.val < 1177 then 2014019588 else 17530884) else (if i.val < 1179 then 1091272708 else 1628143620)) else (if i.val < 1182 then (if i.val < 1181 then 1896579076 else 2030796804) else (if i.val < 1183 then 4947972 else 1078689796))))) else (if i.val < 1200 then (if i.val < 1192 then (if i.val < 1188 then (if i.val < 1186 then (if i.val < 1185 then 1615560708 else 1883996164) else (if i.val < 1187 then 2018213892 else 4100)) else (if i.val < 1190 then (if i.val < 1189 then 1073745924 else 1610616836) else (if i.val < 1191 then 1879052292 else 2013270020))) else (if i.val < 1196 then (if i.val < 1194 then (if i.val < 1193 then 16781316 else 1090523140) else (if i.val < 1195 then 1627394052 else 1895829508)) else (if i.val < 1198 then (if i.val < 1197 then 2030047236 else 4198404) else (if i.val < 1199 then 1077940228 else 1614811140)))) else (if i.val < 1208 then (if i.val < 1204 then (if i.val < 1202 then (if i.val < 1201 then 1883246596 else 2017464324) else (if i.val < 1203 then 528388 else 1074270212)) else (if i.val < 1206 then (if i.val < 1205 then 1611141124 else 1879576580) else (if i.val < 1207 then 2013794308 else 17305604))) else (if i.val < 1212 then (if i.val < 1210 then (if i.val < 1209 then 1091047428 else 1627918340) else (if i.val < 1211 then 1896353796 else 2030571524)) else (if i.val < 1214 then (if i.val < 1213 then 4722692 else 1078464516) else (if i.val < 1215 then 1615335428 else 1883770884)))))) else (if i.val < 1248 then (if i.val < 1232 then (if i.val < 1224 then (if i.val < 1220 then (if i.val < 1218 then (if i.val < 1217 then 2017988612 else 266244) else (if i.val < 1219 then 1074008068 else 1610878980)) else (if i.val < 1222 then (if i.val < 1221 then 1879314436 else 2013532164) else (if i.val < 1223 then 17043460 else 1090785284))) else (if i.val < 1228 then (if i.val < 1226 then (if i.val < 1225 then 1627656196 else 1896091652) else (if i.val < 1227 then 2030309380 else 4460548)) else (if i.val < 1230 then (if i.val < 1229 then 1078202372 else 1615073284) else (if i.val < 1231 then 1883508740 else 2017726468)))) else (if i.val < 1240 then (if i.val < 1236 then (if i.val < 1234 then (if i.val < 1233 then 1314820 else 1075056644) else (if i.val < 1235 then 1611927556 else 1880363012)) else (if i.val < 1238 then (if i.val < 1237 then 2014580740 else 5509124) else (if i.val < 1239 then 1079250948 else 1616121860))) else (if i.val < 1244 then (if i.val < 1242 then (if i.val < 1241 then 1884557316 else 2018775044) else (if i.val < 1243 then 3411972 else 1077153796)) else (if i.val < 1246 then (if i.val < 1245 then 1614024708 else 1882460164) else (if i.val < 1247 then 2016677892 else 11800580))))) else (if i.val < 1264 then (if i.val < 1256 then (if i.val < 1252 then (if i.val < 1250 then (if i.val < 1249 then 1085542404 else 1622413316) else (if i.val < 1251 then 1890848772 else 2025066500)) else (if i.val < 1254 then (if i.val < 1253 then 7606276 else 1081348100) else (if i.val < 1255 then 1618219012 else 1886654468))) else (if i.val < 1260 then (if i.val < 1258 then (if i.val < 1257 then 2020872196 else 15994884) else (if i.val < 1259 then 1089736708 else 1626607620)) else (if i.val < 1262 then (if i.val < 1261 then 1895043076 else 2029260804) else (if i.val < 1263 then 2013401092 else 2030178308)))) else (if i.val < 1272 then (if i.val < 1268 then (if i.val < 1266 then (if i.val < 1265 then 2013925380 else 2030702596) else (if i.val < 1267 then 2013466628 else 2080575492)) else (if i.val < 1270 then (if i.val < 1269 then 2114129924 else 2030243844) else (if i.val < 1271 then 2017660932 else 2014515204))) else (if i.val < 1276 then (if i.val < 1274 then (if i.val < 1273 then 2018709508 else 2016612356) else (if i.val < 1275 then 2025000964 else 2020806660)) else (if i.val < 1278 then (if i.val < 1277 then 2029195268 else 2129858564) else (if i.val < 1279 then 2013990916 else 2081099780)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 10 of `rowValue` covering candidate indices `1280` to `1407`. -/
def rowValueChunk10 (i : Fin 3420) : Nat := (if i.val < 1344 then (if i.val < 1312 then (if i.val < 1296 then (if i.val < 1288 then (if i.val < 1284 then (if i.val < 1282 then (if i.val < 1281 then 2114654212 else 2030768132) else (if i.val < 1283 then 2018185220 else 2085294084)) else (if i.val < 1286 then (if i.val < 1285 then 2118848516 else 2013499396) else (if i.val < 1287 then 2114162692 else 2030276612))) else (if i.val < 1292 then (if i.val < 1290 then (if i.val < 1289 then 2017693700 else 2014547972) else (if i.val < 1291 then 2018742276 else 2016645124)) else (if i.val < 1294 then (if i.val < 1293 then 2025033732 else 2020839428) else (if i.val < 1295 then 2029228036 else 2014023684)))) else (if i.val < 1304 then (if i.val < 1300 then (if i.val < 1298 then (if i.val < 1297 then 2114686980 else 2030800900) else (if i.val < 1299 then 2018217988 else 2130386916)) else (if i.val < 1302 then (if i.val < 1301 then 2130419684 else 1) else (if i.val < 1303 then 1073741825 else 1610612737))) else (if i.val < 1308 then (if i.val < 1306 then (if i.val < 1305 then 1879048193 else 2013265921) else (if i.val < 1307 then 16777217 else 1090519041)) else (if i.val < 1310 then (if i.val < 1309 then 1627389953 else 1895825409) else (if i.val < 1311 then 2030043137 else 262145))))) else (if i.val < 1328 then (if i.val < 1320 then (if i.val < 1316 then (if i.val < 1314 then (if i.val < 1313 then 1074003969 else 1610874881) else (if i.val < 1315 then 1879310337 else 2013528065)) else (if i.val < 1318 then (if i.val < 1317 then 17039361 else 1090781185) else (if i.val < 1319 then 1627652097 else 1896087553))) else (if i.val < 1324 then (if i.val < 1322 then (if i.val < 1321 then 2030305281 else 1310721) else (if i.val < 1323 then 1075052545 else 1611923457)) else (if i.val < 1326 then (if i.val < 1325 then 1880358913 else 2014576641) else (if i.val < 1327 then 5505025 else 1079246849)))) else (if i.val < 1336 then (if i.val < 1332 then (if i.val < 1330 then (if i.val < 1329 then 1616117761 else 1884553217) else (if i.val < 1331 then 2018770945 else 3407873)) else (if i.val < 1334 then (if i.val < 1333 then 1077149697 else 1614020609) else (if i.val < 1335 then 1882456065 else 2016673793))) else (if i.val < 1340 then (if i.val < 1338 then (if i.val < 1337 then 11796481 else 1085538305) else (if i.val < 1339 then 1622409217 else 1890844673)) else (if i.val < 1342 then (if i.val < 1341 then 2025062401 else 7602177) else (if i.val < 1343 then 1081344001 else 1618214913)))))) else (if i.val < 1376 then (if i.val < 1360 then (if i.val < 1352 then (if i.val < 1348 then (if i.val < 1346 then (if i.val < 1345 then 1886650369 else 2020868097) else (if i.val < 1347 then 15990785 else 1089732609)) else (if i.val < 1350 then (if i.val < 1349 then 1626603521 else 1895038977) else (if i.val < 1351 then 2029256705 else 131073))) else (if i.val < 1356 then (if i.val < 1354 then (if i.val < 1353 then 1073872897 else 1610743809) else (if i.val < 1355 then 1879179265 else 2013396993)) else (if i.val < 1358 then (if i.val < 1357 then 16908289 else 1090650113) else (if i.val < 1359 then 1627521025 else 1895956481)))) else (if i.val < 1368 then (if i.val < 1364 then (if i.val < 1362 then (if i.val < 1361 then 2030174209 else 196609) else (if i.val < 1363 then 1073938433 else 1610809345)) else (if i.val < 1366 then (if i.val < 1365 then 1879244801 else 2013462529) else (if i.val < 1367 then 16973825 else 1090715649))) else (if i.val < 1372 then (if i.val < 1370 then (if i.val < 1369 then 1627586561 else 1896022017) else (if i.val < 1371 then 2030239745 else 1245185)) else (if i.val < 1374 then (if i.val < 1373 then 1074987009 else 1611857921) else (if i.val < 1375 then 1880293377 else 2014511105))))) else (if i.val < 1392 then (if i.val < 1384 then (if i.val < 1380 then (if i.val < 1378 then (if i.val < 1377 then 3342337 else 1077084161) else (if i.val < 1379 then 1613955073 else 1882390529)) else (if i.val < 1382 then (if i.val < 1381 then 2016608257 else 11730945) else (if i.val < 1383 then 1085472769 else 1622343681))) else (if i.val < 1388 then (if i.val < 1386 then (if i.val < 1385 then 1890779137 else 2024996865) else (if i.val < 1387 then 229377 else 1073971201)) else (if i.val < 1390 then (if i.val < 1389 then 1610842113 else 1879277569) else (if i.val < 1391 then 2013495297 else 17006593)))) else (if i.val < 1400 then (if i.val < 1396 then (if i.val < 1394 then (if i.val < 1393 then 1090748417 else 1627619329) else (if i.val < 1395 then 1896054785 else 2030272513)) else (if i.val < 1398 then (if i.val < 1397 then 1277953 else 1075019777) else (if i.val < 1399 then 1611890689 else 1880326145))) else (if i.val < 1404 then (if i.val < 1402 then (if i.val < 1401 then 2014543873 else 3375105) else (if i.val < 1403 then 1077116929 else 1613987841)) else (if i.val < 1406 then (if i.val < 1405 then 1882423297 else 2016641025) else (if i.val < 1407 then 11763713 else 1085505537)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 11 of `rowValue` covering candidate indices `1408` to `1535`. -/
def rowValueChunk11 (i : Fin 3420) : Nat := (if i.val < 1472 then (if i.val < 1440 then (if i.val < 1424 then (if i.val < 1416 then (if i.val < 1412 then (if i.val < 1410 then (if i.val < 1409 then 1622376449 else 1890811905) else (if i.val < 1411 then 2025029633 else 16385)) else (if i.val < 1414 then (if i.val < 1413 then 1073758209 else 1610629121) else (if i.val < 1415 then 1879064577 else 2013282305))) else (if i.val < 1420 then (if i.val < 1418 then (if i.val < 1417 then 16793601 else 1090535425) else (if i.val < 1419 then 1627406337 else 1895841793)) else (if i.val < 1422 then (if i.val < 1421 then 2030059521 else 278529) else (if i.val < 1423 then 1074020353 else 1610891265)))) else (if i.val < 1432 then (if i.val < 1428 then (if i.val < 1426 then (if i.val < 1425 then 1879326721 else 2013544449) else (if i.val < 1427 then 17055745 else 1090797569)) else (if i.val < 1430 then (if i.val < 1429 then 1627668481 else 1896103937) else (if i.val < 1431 then 2030321665 else 1327105))) else (if i.val < 1436 then (if i.val < 1434 then (if i.val < 1433 then 1075068929 else 1611939841) else (if i.val < 1435 then 1880375297 else 2014593025)) else (if i.val < 1438 then (if i.val < 1437 then 5521409 else 1079263233) else (if i.val < 1439 then 1616134145 else 1884569601))))) else (if i.val < 1456 then (if i.val < 1448 then (if i.val < 1444 then (if i.val < 1442 then (if i.val < 1441 then 2018787329 else 3424257) else (if i.val < 1443 then 1077166081 else 1614036993)) else (if i.val < 1446 then (if i.val < 1445 then 1882472449 else 2016690177) else (if i.val < 1447 then 7618561 else 1081360385))) else (if i.val < 1452 then (if i.val < 1450 then (if i.val < 1449 then 1618231297 else 1886666753) else (if i.val < 1451 then 2020884481 else 147457)) else (if i.val < 1454 then (if i.val < 1453 then 1073889281 else 1610760193) else (if i.val < 1455 then 1879195649 else 2013413377)))) else (if i.val < 1464 then (if i.val < 1460 then (if i.val < 1458 then (if i.val < 1457 then 16924673 else 1090666497) else (if i.val < 1459 then 1627537409 else 1895972865)) else (if i.val < 1462 then (if i.val < 1461 then 2030190593 else 212993) else (if i.val < 1463 then 1073954817 else 1610825729))) else (if i.val < 1468 then (if i.val < 1466 then (if i.val < 1465 then 1879261185 else 2013478913) else (if i.val < 1467 then 16990209 else 1090732033)) else (if i.val < 1470 then (if i.val < 1469 then 1627602945 else 1896038401) else (if i.val < 1471 then 2030256129 else 1261569)))))) else (if i.val < 1504 then (if i.val < 1488 then (if i.val < 1480 then (if i.val < 1476 then (if i.val < 1474 then (if i.val < 1473 then 1075003393 else 1611874305) else (if i.val < 1475 then 1880309761 else 2014527489)) else (if i.val < 1478 then (if i.val < 1477 then 3358721 else 1077100545) else (if i.val < 1479 then 1613971457 else 1882406913))) else (if i.val < 1484 then (if i.val < 1482 then (if i.val < 1481 then 2016624641 else 245761) else (if i.val < 1483 then 1073987585 else 1610858497)) else (if i.val < 1486 then (if i.val < 1485 then 1879293953 else 2013511681) else (if i.val < 1487 then 17022977 else 1090764801)))) else (if i.val < 1496 then (if i.val < 1492 then (if i.val < 1490 then (if i.val < 1489 then 1627635713 else 1896071169) else (if i.val < 1491 then 2030288897 else 1294337)) else (if i.val < 1494 then (if i.val < 1493 then 1075036161 else 1611907073) else (if i.val < 1495 then 1880342529 else 2014560257))) else (if i.val < 1500 then (if i.val < 1498 then (if i.val < 1497 then 3391489 else 1077133313) else (if i.val < 1499 then 1614004225 else 1882439681)) else (if i.val < 1502 then (if i.val < 1501 then 2016657409 else 4097) else (if i.val < 1503 then 1073745921 else 1610616833))))) else (if i.val < 1520 then (if i.val < 1512 then (if i.val < 1508 then (if i.val < 1506 then (if i.val < 1505 then 1879052289 else 2013270017) else (if i.val < 1507 then 16781313 else 1090523137)) else (if i.val < 1510 then (if i.val < 1509 then 1627394049 else 1895829505) else (if i.val < 1511 then 2030047233 else 266241))) else (if i.val < 1516 then (if i.val < 1514 then (if i.val < 1513 then 1074008065 else 1610878977) else (if i.val < 1515 then 1879314433 else 2013532161)) else (if i.val < 1518 then (if i.val < 1517 then 17043457 else 1090785281) else (if i.val < 1519 then 1627656193 else 1896091649)))) else (if i.val < 1528 then (if i.val < 1524 then (if i.val < 1522 then (if i.val < 1521 then 2030309377 else 1314817) else (if i.val < 1523 then 1075056641 else 1611927553)) else (if i.val < 1526 then (if i.val < 1525 then 1880363009 else 2014580737) else (if i.val < 1527 then 5509121 else 1079250945))) else (if i.val < 1532 then (if i.val < 1530 then (if i.val < 1529 then 1616121857 else 1884557313) else (if i.val < 1531 then 2018775041 else 3411969)) else (if i.val < 1534 then (if i.val < 1533 then 1077153793 else 1614024705) else (if i.val < 1535 then 1882460161 else 2016677889)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 12 of `rowValue` covering candidate indices `1536` to `1663`. -/
def rowValueChunk12 (i : Fin 3420) : Nat := (if i.val < 1600 then (if i.val < 1568 then (if i.val < 1552 then (if i.val < 1544 then (if i.val < 1540 then (if i.val < 1538 then (if i.val < 1537 then 11800577 else 1085542401) else (if i.val < 1539 then 1622413313 else 1890848769)) else (if i.val < 1542 then (if i.val < 1541 then 2025066497 else 7606273) else (if i.val < 1543 then 1081348097 else 1618219009))) else (if i.val < 1548 then (if i.val < 1546 then (if i.val < 1545 then 1886654465 else 2020872193) else (if i.val < 1547 then 15994881 else 1089736705)) else (if i.val < 1550 then (if i.val < 1549 then 1626607617 else 1895043073) else (if i.val < 1551 then 2029260801 else 2013401089)))) else (if i.val < 1560 then (if i.val < 1556 then (if i.val < 1554 then (if i.val < 1553 then 2030178305 else 2013466625) else (if i.val < 1555 then 2030243841 else 2014515201)) else (if i.val < 1558 then (if i.val < 1557 then 2016612353 else 2025000961) else (if i.val < 1559 then 2013499393 else 2030276609))) else (if i.val < 1564 then (if i.val < 1562 then (if i.val < 1561 then 2014547969 else 2016645121) else (if i.val < 1563 then 2025033729 else 20481)) else (if i.val < 1566 then (if i.val < 1565 then 1073762305 else 1610633217) else (if i.val < 1567 then 1879068673 else 2013286401))))) else (if i.val < 1584 then (if i.val < 1576 then (if i.val < 1572 then (if i.val < 1570 then (if i.val < 1569 then 16797697 else 1090539521) else (if i.val < 1571 then 1627410433 else 1895845889)) else (if i.val < 1574 then (if i.val < 1573 then 2030063617 else 282625) else (if i.val < 1575 then 1074024449 else 1610895361))) else (if i.val < 1580 then (if i.val < 1578 then (if i.val < 1577 then 1879330817 else 2013548545) else (if i.val < 1579 then 17059841 else 1090801665)) else (if i.val < 1582 then (if i.val < 1581 then 1627672577 else 1896108033) else (if i.val < 1583 then 2030325761 else 1331201)))) else (if i.val < 1592 then (if i.val < 1588 then (if i.val < 1586 then (if i.val < 1585 then 1075073025 else 1611943937) else (if i.val < 1587 then 1880379393 else 2014597121)) else (if i.val < 1590 then (if i.val < 1589 then 5525505 else 1079267329) else (if i.val < 1591 then 1616138241 else 1884573697))) else (if i.val < 1596 then (if i.val < 1594 then (if i.val < 1593 then 2018791425 else 3428353) else (if i.val < 1595 then 1077170177 else 1614041089)) else (if i.val < 1598 then (if i.val < 1597 then 1882476545 else 2016694273) else (if i.val < 1599 then 7622657 else 1081364481)))))) else (if i.val < 1632 then (if i.val < 1616 then (if i.val < 1608 then (if i.val < 1604 then (if i.val < 1602 then (if i.val < 1601 then 1618235393 else 1886670849) else (if i.val < 1603 then 2020888577 else 2013417473)) else (if i.val < 1606 then (if i.val < 1605 then 2030194689 else 2013483009) else (if i.val < 1607 then 2030260225 else 2014531585))) else (if i.val < 1612 then (if i.val < 1610 then (if i.val < 1609 then 2016628737 else 2013515777) else (if i.val < 1611 then 2030292993 else 2014564353)) else (if i.val < 1614 then (if i.val < 1613 then 2016661505 else 33) else (if i.val < 1615 then 1073741857 else 1610612769)))) else (if i.val < 1624 then (if i.val < 1620 then (if i.val < 1618 then (if i.val < 1617 then 1879048225 else 2013265953) else (if i.val < 1619 then 16777249 else 1090519073)) else (if i.val < 1622 then (if i.val < 1621 then 1627389985 else 1895825441) else (if i.val < 1623 then 2030043169 else 262177))) else (if i.val < 1628 then (if i.val < 1626 then (if i.val < 1625 then 1074004001 else 1610874913) else (if i.val < 1627 then 1879310369 else 2013528097)) else (if i.val < 1630 then (if i.val < 1629 then 17039393 else 1090781217) else (if i.val < 1631 then 1627652129 else 1896087585))))) else (if i.val < 1648 then (if i.val < 1640 then (if i.val < 1636 then (if i.val < 1634 then (if i.val < 1633 then 2030305313 else 1310753) else (if i.val < 1635 then 1075052577 else 1611923489)) else (if i.val < 1638 then (if i.val < 1637 then 1880358945 else 2014576673) else (if i.val < 1639 then 5505057 else 1079246881))) else (if i.val < 1644 then (if i.val < 1642 then (if i.val < 1641 then 1616117793 else 1884553249) else (if i.val < 1643 then 2018770977 else 3407905)) else (if i.val < 1646 then (if i.val < 1645 then 1077149729 else 1614020641) else (if i.val < 1647 then 1882456097 else 2016673825)))) else (if i.val < 1656 then (if i.val < 1652 then (if i.val < 1650 then (if i.val < 1649 then 11796513 else 1085538337) else (if i.val < 1651 then 1622409249 else 1890844705)) else (if i.val < 1654 then (if i.val < 1653 then 2025062433 else 7602209) else (if i.val < 1655 then 1081344033 else 1618214945))) else (if i.val < 1660 then (if i.val < 1658 then (if i.val < 1657 then 1886650401 else 2020868129) else (if i.val < 1659 then 15990817 else 1089732641)) else (if i.val < 1662 then (if i.val < 1661 then 1626603553 else 1895039009) else (if i.val < 1663 then 2029256737 else 131105)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 13 of `rowValue` covering candidate indices `1664` to `1791`. -/
def rowValueChunk13 (i : Fin 3420) : Nat := (if i.val < 1728 then (if i.val < 1696 then (if i.val < 1680 then (if i.val < 1672 then (if i.val < 1668 then (if i.val < 1666 then (if i.val < 1665 then 1073872929 else 1610743841) else (if i.val < 1667 then 1879179297 else 2013397025)) else (if i.val < 1670 then (if i.val < 1669 then 16908321 else 1090650145) else (if i.val < 1671 then 1627521057 else 1895956513))) else (if i.val < 1676 then (if i.val < 1674 then (if i.val < 1673 then 2030174241 else 196641) else (if i.val < 1675 then 1073938465 else 1610809377)) else (if i.val < 1678 then (if i.val < 1677 then 1879244833 else 2013462561) else (if i.val < 1679 then 16973857 else 1090715681)))) else (if i.val < 1688 then (if i.val < 1684 then (if i.val < 1682 then (if i.val < 1681 then 1627586593 else 1896022049) else (if i.val < 1683 then 2030239777 else 1245217)) else (if i.val < 1686 then (if i.val < 1685 then 1074987041 else 1611857953) else (if i.val < 1687 then 1880293409 else 2014511137))) else (if i.val < 1692 then (if i.val < 1690 then (if i.val < 1689 then 3342369 else 1077084193) else (if i.val < 1691 then 1613955105 else 1882390561)) else (if i.val < 1694 then (if i.val < 1693 then 2016608289 else 11730977) else (if i.val < 1695 then 1085472801 else 1622343713))))) else (if i.val < 1712 then (if i.val < 1704 then (if i.val < 1700 then (if i.val < 1698 then (if i.val < 1697 then 1890779169 else 2024996897) else (if i.val < 1699 then 229409 else 1073971233)) else (if i.val < 1702 then (if i.val < 1701 then 1610842145 else 1879277601) else (if i.val < 1703 then 2013495329 else 17006625))) else (if i.val < 1708 then (if i.val < 1706 then (if i.val < 1705 then 1090748449 else 1627619361) else (if i.val < 1707 then 1896054817 else 2030272545)) else (if i.val < 1710 then (if i.val < 1709 then 1277985 else 1075019809) else (if i.val < 1711 then 1611890721 else 1880326177)))) else (if i.val < 1720 then (if i.val < 1716 then (if i.val < 1714 then (if i.val < 1713 then 2014543905 else 3375137) else (if i.val < 1715 then 1077116961 else 1613987873)) else (if i.val < 1718 then (if i.val < 1717 then 1882423329 else 2016641057) else (if i.val < 1719 then 11763745 else 1085505569))) else (if i.val < 1724 then (if i.val < 1722 then (if i.val < 1721 then 1622376481 else 1890811937) else (if i.val < 1723 then 2025029665 else 16417)) else (if i.val < 1726 then (if i.val < 1725 then 1073758241 else 1610629153) else (if i.val < 1727 then 1879064609 else 2013282337)))))) else (if i.val < 1760 then (if i.val < 1744 then (if i.val < 1736 then (if i.val < 1732 then (if i.val < 1730 then (if i.val < 1729 then 16793633 else 1090535457) else (if i.val < 1731 then 1627406369 else 1895841825)) else (if i.val < 1734 then (if i.val < 1733 then 2030059553 else 278561) else (if i.val < 1735 then 1074020385 else 1610891297))) else (if i.val < 1740 then (if i.val < 1738 then (if i.val < 1737 then 1879326753 else 2013544481) else (if i.val < 1739 then 17055777 else 1090797601)) else (if i.val < 1742 then (if i.val < 1741 then 1627668513 else 1896103969) else (if i.val < 1743 then 2030321697 else 1327137)))) else (if i.val < 1752 then (if i.val < 1748 then (if i.val < 1746 then (if i.val < 1745 then 1075068961 else 1611939873) else (if i.val < 1747 then 1880375329 else 2014593057)) else (if i.val < 1750 then (if i.val < 1749 then 5521441 else 1079263265) else (if i.val < 1751 then 1616134177 else 1884569633))) else (if i.val < 1756 then (if i.val < 1754 then (if i.val < 1753 then 2018787361 else 3424289) else (if i.val < 1755 then 1077166113 else 1614037025)) else (if i.val < 1758 then (if i.val < 1757 then 1882472481 else 2016690209) else (if i.val < 1759 then 7618593 else 1081360417))))) else (if i.val < 1776 then (if i.val < 1768 then (if i.val < 1764 then (if i.val < 1762 then (if i.val < 1761 then 1618231329 else 1886666785) else (if i.val < 1763 then 2020884513 else 147489)) else (if i.val < 1766 then (if i.val < 1765 then 1073889313 else 1610760225) else (if i.val < 1767 then 1879195681 else 2013413409))) else (if i.val < 1772 then (if i.val < 1770 then (if i.val < 1769 then 16924705 else 1090666529) else (if i.val < 1771 then 1627537441 else 1895972897)) else (if i.val < 1774 then (if i.val < 1773 then 2030190625 else 213025) else (if i.val < 1775 then 1073954849 else 1610825761)))) else (if i.val < 1784 then (if i.val < 1780 then (if i.val < 1778 then (if i.val < 1777 then 1879261217 else 2013478945) else (if i.val < 1779 then 16990241 else 1090732065)) else (if i.val < 1782 then (if i.val < 1781 then 1627602977 else 1896038433) else (if i.val < 1783 then 2030256161 else 1261601))) else (if i.val < 1788 then (if i.val < 1786 then (if i.val < 1785 then 1075003425 else 1611874337) else (if i.val < 1787 then 1880309793 else 2014527521)) else (if i.val < 1790 then (if i.val < 1789 then 3358753 else 1077100577) else (if i.val < 1791 then 1613971489 else 1882406945)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 14 of `rowValue` covering candidate indices `1792` to `1919`. -/
def rowValueChunk14 (i : Fin 3420) : Nat := (if i.val < 1856 then (if i.val < 1824 then (if i.val < 1808 then (if i.val < 1800 then (if i.val < 1796 then (if i.val < 1794 then (if i.val < 1793 then 2016624673 else 245793) else (if i.val < 1795 then 1073987617 else 1610858529)) else (if i.val < 1798 then (if i.val < 1797 then 1879293985 else 2013511713) else (if i.val < 1799 then 17023009 else 1090764833))) else (if i.val < 1804 then (if i.val < 1802 then (if i.val < 1801 then 1627635745 else 1896071201) else (if i.val < 1803 then 2030288929 else 1294369)) else (if i.val < 1806 then (if i.val < 1805 then 1075036193 else 1611907105) else (if i.val < 1807 then 1880342561 else 2014560289)))) else (if i.val < 1816 then (if i.val < 1812 then (if i.val < 1810 then (if i.val < 1809 then 3391521 else 1077133345) else (if i.val < 1811 then 1614004257 else 1882439713)) else (if i.val < 1814 then (if i.val < 1813 then 2016657441 else 4129) else (if i.val < 1815 then 1073745953 else 1610616865))) else (if i.val < 1820 then (if i.val < 1818 then (if i.val < 1817 then 1879052321 else 2013270049) else (if i.val < 1819 then 16781345 else 1090523169)) else (if i.val < 1822 then (if i.val < 1821 then 1627394081 else 1895829537) else (if i.val < 1823 then 2030047265 else 266273))))) else (if i.val < 1840 then (if i.val < 1832 then (if i.val < 1828 then (if i.val < 1826 then (if i.val < 1825 then 1074008097 else 1610879009) else (if i.val < 1827 then 1879314465 else 2013532193)) else (if i.val < 1830 then (if i.val < 1829 then 17043489 else 1090785313) else (if i.val < 1831 then 1627656225 else 1896091681))) else (if i.val < 1836 then (if i.val < 1834 then (if i.val < 1833 then 2030309409 else 1314849) else (if i.val < 1835 then 1075056673 else 1611927585)) else (if i.val < 1838 then (if i.val < 1837 then 1880363041 else 2014580769) else (if i.val < 1839 then 5509153 else 1079250977)))) else (if i.val < 1848 then (if i.val < 1844 then (if i.val < 1842 then (if i.val < 1841 then 1616121889 else 1884557345) else (if i.val < 1843 then 2018775073 else 3412001)) else (if i.val < 1846 then (if i.val < 1845 then 1077153825 else 1614024737) else (if i.val < 1847 then 1882460193 else 2016677921))) else (if i.val < 1852 then (if i.val < 1850 then (if i.val < 1849 then 11800609 else 1085542433) else (if i.val < 1851 then 1622413345 else 1890848801)) else (if i.val < 1854 then (if i.val < 1853 then 2025066529 else 7606305) else (if i.val < 1855 then 1081348129 else 1618219041)))))) else (if i.val < 1888 then (if i.val < 1872 then (if i.val < 1864 then (if i.val < 1860 then (if i.val < 1858 then (if i.val < 1857 then 1886654497 else 2020872225) else (if i.val < 1859 then 15994913 else 1089736737)) else (if i.val < 1862 then (if i.val < 1861 then 1626607649 else 1895043105) else (if i.val < 1863 then 2029260833 else 2013401121))) else (if i.val < 1868 then (if i.val < 1866 then (if i.val < 1865 then 2030178337 else 2013466657) else (if i.val < 1867 then 2030243873 else 2014515233)) else (if i.val < 1870 then (if i.val < 1869 then 2016612385 else 2025000993) else (if i.val < 1871 then 2013499425 else 2030276641)))) else (if i.val < 1880 then (if i.val < 1876 then (if i.val < 1874 then (if i.val < 1873 then 2014548001 else 2016645153) else (if i.val < 1875 then 2025033761 else 20513)) else (if i.val < 1878 then (if i.val < 1877 then 1073762337 else 1610633249) else (if i.val < 1879 then 1879068705 else 2013286433))) else (if i.val < 1884 then (if i.val < 1882 then (if i.val < 1881 then 16797729 else 1090539553) else (if i.val < 1883 then 1627410465 else 1895845921)) else (if i.val < 1886 then (if i.val < 1885 then 2030063649 else 282657) else (if i.val < 1887 then 1074024481 else 1610895393))))) else (if i.val < 1904 then (if i.val < 1896 then (if i.val < 1892 then (if i.val < 1890 then (if i.val < 1889 then 1879330849 else 2013548577) else (if i.val < 1891 then 17059873 else 1090801697)) else (if i.val < 1894 then (if i.val < 1893 then 1627672609 else 1896108065) else (if i.val < 1895 then 2030325793 else 1331233))) else (if i.val < 1900 then (if i.val < 1898 then (if i.val < 1897 then 1075073057 else 1611943969) else (if i.val < 1899 then 1880379425 else 2014597153)) else (if i.val < 1902 then (if i.val < 1901 then 5525537 else 1079267361) else (if i.val < 1903 then 1616138273 else 1884573729)))) else (if i.val < 1912 then (if i.val < 1908 then (if i.val < 1906 then (if i.val < 1905 then 2018791457 else 3428385) else (if i.val < 1907 then 1077170209 else 1614041121)) else (if i.val < 1910 then (if i.val < 1909 then 1882476577 else 2016694305) else (if i.val < 1911 then 7622689 else 1081364513))) else (if i.val < 1916 then (if i.val < 1914 then (if i.val < 1913 then 1618235425 else 1886670881) else (if i.val < 1915 then 2020888609 else 2013417505)) else (if i.val < 1918 then (if i.val < 1917 then 2030194721 else 2013483041) else (if i.val < 1919 then 2030260257 else 2014531617)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 15 of `rowValue` covering candidate indices `1920` to `2047`. -/
def rowValueChunk15 (i : Fin 3420) : Nat := (if i.val < 1984 then (if i.val < 1952 then (if i.val < 1936 then (if i.val < 1928 then (if i.val < 1924 then (if i.val < 1922 then (if i.val < 1921 then 2016628769 else 2013515809) else (if i.val < 1923 then 2030293025 else 2014564385)) else (if i.val < 1926 then (if i.val < 1925 then 2016661537 else 264225) else (if i.val < 1927 then 1074006049 else 1610876961))) else (if i.val < 1932 then (if i.val < 1930 then (if i.val < 1929 then 1879312417 else 2013530145) else (if i.val < 1931 then 17041441 else 1090783265)) else (if i.val < 1934 then (if i.val < 1933 then 1627654177 else 1896089633) else (if i.val < 1935 then 2030307361 else 1312801)))) else (if i.val < 1944 then (if i.val < 1940 then (if i.val < 1938 then (if i.val < 1937 then 1075054625 else 1611925537) else (if i.val < 1939 then 1880360993 else 2014578721)) else (if i.val < 1942 then (if i.val < 1941 then 5507105 else 1079248929) else (if i.val < 1943 then 1616119841 else 1884555297))) else (if i.val < 1948 then (if i.val < 1946 then (if i.val < 1945 then 2018773025 else 3409953) else (if i.val < 1947 then 1077151777 else 1614022689)) else (if i.val < 1950 then (if i.val < 1949 then 1882458145 else 2016675873) else (if i.val < 1951 then 11798561 else 1085540385))))) else (if i.val < 1968 then (if i.val < 1960 then (if i.val < 1956 then (if i.val < 1954 then (if i.val < 1953 then 1622411297 else 1890846753) else (if i.val < 1955 then 2025064481 else 7604257)) else (if i.val < 1958 then (if i.val < 1957 then 1081346081 else 1618216993) else (if i.val < 1959 then 1886652449 else 2020870177))) else (if i.val < 1964 then (if i.val < 1962 then (if i.val < 1961 then 15992865 else 1089734689) else (if i.val < 1963 then 1626605601 else 1895041057)) else (if i.val < 1966 then (if i.val < 1965 then 2029258785 else 280609) else (if i.val < 1967 then 1074022433 else 1610893345)))) else (if i.val < 1976 then (if i.val < 1972 then (if i.val < 1970 then (if i.val < 1969 then 1879328801 else 2013546529) else (if i.val < 1971 then 17057825 else 1090799649)) else (if i.val < 1974 then (if i.val < 1973 then 1627670561 else 1896106017) else (if i.val < 1975 then 2030323745 else 1329185))) else (if i.val < 1980 then (if i.val < 1978 then (if i.val < 1977 then 1075071009 else 1611941921) else (if i.val < 1979 then 1880377377 else 2014595105)) else (if i.val < 1982 then (if i.val < 1981 then 5523489 else 1079265313) else (if i.val < 1983 then 1616136225 else 1884571681)))))) else (if i.val < 2016 then (if i.val < 2000 then (if i.val < 1992 then (if i.val < 1988 then (if i.val < 1986 then (if i.val < 1985 then 2018789409 else 3426337) else (if i.val < 1987 then 1077168161 else 1614039073)) else (if i.val < 1990 then (if i.val < 1989 then 1882474529 else 2016692257) else (if i.val < 1991 then 7620641 else 1081362465))) else (if i.val < 1996 then (if i.val < 1994 then (if i.val < 1993 then 1618233377 else 1886668833) else (if i.val < 1995 then 2020886561 else 268321)) else (if i.val < 1998 then (if i.val < 1997 then 1074010145 else 1610881057) else (if i.val < 1999 then 1879316513 else 2013534241)))) else (if i.val < 2008 then (if i.val < 2004 then (if i.val < 2002 then (if i.val < 2001 then 17045537 else 1090787361) else (if i.val < 2003 then 1627658273 else 1896093729)) else (if i.val < 2006 then (if i.val < 2005 then 2030311457 else 1316897) else (if i.val < 2007 then 1075058721 else 1611929633))) else (if i.val < 2012 then (if i.val < 2010 then (if i.val < 2009 then 1880365089 else 2014582817) else (if i.val < 2011 then 5511201 else 1079253025)) else (if i.val < 2014 then (if i.val < 2013 then 1616123937 else 1884559393) else (if i.val < 2015 then 2018777121 else 3414049))))) else (if i.val < 2032 then (if i.val < 2024 then (if i.val < 2020 then (if i.val < 2018 then (if i.val < 2017 then 1077155873 else 1614026785) else (if i.val < 2019 then 1882462241 else 2016679969)) else (if i.val < 2022 then (if i.val < 2021 then 11802657 else 1085544481) else (if i.val < 2023 then 1622415393 else 1890850849))) else (if i.val < 2028 then (if i.val < 2026 then (if i.val < 2025 then 2025068577 else 7608353) else (if i.val < 2027 then 1081350177 else 1618221089)) else (if i.val < 2030 then (if i.val < 2029 then 1886656545 else 2020874273) else (if i.val < 2031 then 15996961 else 1089738785)))) else (if i.val < 2040 then (if i.val < 2036 then (if i.val < 2034 then (if i.val < 2033 then 1626609697 else 1895045153) else (if i.val < 2035 then 2029262881 else 284705)) else (if i.val < 2038 then (if i.val < 2037 then 1074026529 else 1610897441) else (if i.val < 2039 then 1879332897 else 2013550625))) else (if i.val < 2044 then (if i.val < 2042 then (if i.val < 2041 then 17061921 else 1090803745) else (if i.val < 2043 then 1627674657 else 1896110113)) else (if i.val < 2046 then (if i.val < 2045 then 2030327841 else 1333281) else (if i.val < 2047 then 1075075105 else 1611946017)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 16 of `rowValue` covering candidate indices `2048` to `2175`. -/
def rowValueChunk16 (i : Fin 3420) : Nat := (if i.val < 2112 then (if i.val < 2080 then (if i.val < 2064 then (if i.val < 2056 then (if i.val < 2052 then (if i.val < 2050 then (if i.val < 2049 then 1880381473 else 2014599201) else (if i.val < 2051 then 5527585 else 1079269409)) else (if i.val < 2054 then (if i.val < 2053 then 1616140321 else 1884575777) else (if i.val < 2055 then 2018793505 else 3430433))) else (if i.val < 2060 then (if i.val < 2058 then (if i.val < 2057 then 1077172257 else 1614043169) else (if i.val < 2059 then 1882478625 else 2016696353)) else (if i.val < 2062 then (if i.val < 2061 then 7624737 else 1081366561) else (if i.val < 2063 then 1618237473 else 1886672929)))) else (if i.val < 2072 then (if i.val < 2068 then (if i.val < 2066 then (if i.val < 2065 then 2020890657 else 268329) else (if i.val < 2067 then 1074010153 else 1610881065)) else (if i.val < 2070 then (if i.val < 2069 then 1879316521 else 2013534249) else (if i.val < 2071 then 17045545 else 1090787369))) else (if i.val < 2076 then (if i.val < 2074 then (if i.val < 2073 then 1627658281 else 1896093737) else (if i.val < 2075 then 2030311465 else 1316905)) else (if i.val < 2078 then (if i.val < 2077 then 1075058729 else 1611929641) else (if i.val < 2079 then 1880365097 else 2014582825))))) else (if i.val < 2096 then (if i.val < 2088 then (if i.val < 2084 then (if i.val < 2082 then (if i.val < 2081 then 5511209 else 1079253033) else (if i.val < 2083 then 1616123945 else 1884559401)) else (if i.val < 2086 then (if i.val < 2085 then 2018777129 else 3414057) else (if i.val < 2087 then 1077155881 else 1614026793))) else (if i.val < 2092 then (if i.val < 2090 then (if i.val < 2089 then 1882462249 else 2016679977) else (if i.val < 2091 then 11802665 else 1085544489)) else (if i.val < 2094 then (if i.val < 2093 then 1622415401 else 1890850857) else (if i.val < 2095 then 2025068585 else 7608361)))) else (if i.val < 2104 then (if i.val < 2100 then (if i.val < 2098 then (if i.val < 2097 then 1081350185 else 1618221097) else (if i.val < 2099 then 1886656553 else 2020874281)) else (if i.val < 2102 then (if i.val < 2101 then 15996969 else 1089738793) else (if i.val < 2103 then 1626609705 else 1895045161))) else (if i.val < 2108 then (if i.val < 2106 then (if i.val < 2105 then 2029262889 else 284713) else (if i.val < 2107 then 1074026537 else 1610897449)) else (if i.val < 2110 then (if i.val < 2109 then 1879332905 else 2013550633) else (if i.val < 2111 then 17061929 else 1090803753)))))) else (if i.val < 2144 then (if i.val < 2128 then (if i.val < 2120 then (if i.val < 2116 then (if i.val < 2114 then (if i.val < 2113 then 1627674665 else 1896110121) else (if i.val < 2115 then 2030327849 else 1333289)) else (if i.val < 2118 then (if i.val < 2117 then 1075075113 else 1611946025) else (if i.val < 2119 then 1880381481 else 2014599209))) else (if i.val < 2124 then (if i.val < 2122 then (if i.val < 2121 then 5527593 else 1079269417) else (if i.val < 2123 then 1616140329 else 1884575785)) else (if i.val < 2126 then (if i.val < 2125 then 2018793513 else 3430441) else (if i.val < 2127 then 1077172265 else 1614043177)))) else (if i.val < 2136 then (if i.val < 2132 then (if i.val < 2130 then (if i.val < 2129 then 1882478633 else 2016696361) else (if i.val < 2131 then 7624745 else 1081366569)) else (if i.val < 2134 then (if i.val < 2133 then 1618237481 else 1886672937) else (if i.val < 2135 then 2020890665 else 268345))) else (if i.val < 2140 then (if i.val < 2138 then (if i.val < 2137 then 1074010169 else 1610881081) else (if i.val < 2139 then 1879316537 else 2013534265)) else (if i.val < 2142 then (if i.val < 2141 then 17045561 else 1090787385) else (if i.val < 2143 then 1627658297 else 1896093753))))) else (if i.val < 2160 then (if i.val < 2152 then (if i.val < 2148 then (if i.val < 2146 then (if i.val < 2145 then 2030311481 else 284729) else (if i.val < 2147 then 1074026553 else 1610897465)) else (if i.val < 2150 then (if i.val < 2149 then 1879332921 else 2013550649) else (if i.val < 2151 then 17061945 else 1090803769))) else (if i.val < 2156 then (if i.val < 2154 then (if i.val < 2153 then 1627674681 else 1896110137) else (if i.val < 2155 then 2030327865 else 3)) else (if i.val < 2158 then (if i.val < 2157 then 1073741827 else 1610612739) else (if i.val < 2159 then 1879048195 else 2013265923)))) else (if i.val < 2168 then (if i.val < 2164 then (if i.val < 2162 then (if i.val < 2161 then 16777219 else 1090519043) else (if i.val < 2163 then 1627389955 else 1895825411)) else (if i.val < 2166 then (if i.val < 2165 then 2030043139 else 262147) else (if i.val < 2167 then 1074003971 else 1610874883))) else (if i.val < 2172 then (if i.val < 2170 then (if i.val < 2169 then 1879310339 else 2013528067) else (if i.val < 2171 then 17039363 else 1090781187)) else (if i.val < 2174 then (if i.val < 2173 then 1627652099 else 1896087555) else (if i.val < 2175 then 2030305283 else 1310723)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 17 of `rowValue` covering candidate indices `2176` to `2303`. -/
def rowValueChunk17 (i : Fin 3420) : Nat := (if i.val < 2240 then (if i.val < 2208 then (if i.val < 2192 then (if i.val < 2184 then (if i.val < 2180 then (if i.val < 2178 then (if i.val < 2177 then 1075052547 else 1611923459) else (if i.val < 2179 then 1880358915 else 2014576643)) else (if i.val < 2182 then (if i.val < 2181 then 5505027 else 1079246851) else (if i.val < 2183 then 1616117763 else 1884553219))) else (if i.val < 2188 then (if i.val < 2186 then (if i.val < 2185 then 2018770947 else 3407875) else (if i.val < 2187 then 1077149699 else 1614020611)) else (if i.val < 2190 then (if i.val < 2189 then 1882456067 else 2016673795) else (if i.val < 2191 then 11796483 else 1085538307)))) else (if i.val < 2200 then (if i.val < 2196 then (if i.val < 2194 then (if i.val < 2193 then 1622409219 else 1890844675) else (if i.val < 2195 then 2025062403 else 7602179)) else (if i.val < 2198 then (if i.val < 2197 then 1081344003 else 1618214915) else (if i.val < 2199 then 1886650371 else 2020868099))) else (if i.val < 2204 then (if i.val < 2202 then (if i.val < 2201 then 15990787 else 1089732611) else (if i.val < 2203 then 1626603523 else 1895038979)) else (if i.val < 2206 then (if i.val < 2205 then 2029256707 else 131075) else (if i.val < 2207 then 1073872899 else 1610743811))))) else (if i.val < 2224 then (if i.val < 2216 then (if i.val < 2212 then (if i.val < 2210 then (if i.val < 2209 then 1879179267 else 2013396995) else (if i.val < 2211 then 16908291 else 1090650115)) else (if i.val < 2214 then (if i.val < 2213 then 1627521027 else 1895956483) else (if i.val < 2215 then 2030174211 else 196611))) else (if i.val < 2220 then (if i.val < 2218 then (if i.val < 2217 then 1073938435 else 1610809347) else (if i.val < 2219 then 1879244803 else 2013462531)) else (if i.val < 2222 then (if i.val < 2221 then 16973827 else 1090715651) else (if i.val < 2223 then 1627586563 else 1896022019)))) else (if i.val < 2232 then (if i.val < 2228 then (if i.val < 2226 then (if i.val < 2225 then 2030239747 else 1245187) else (if i.val < 2227 then 1074987011 else 1611857923)) else (if i.val < 2230 then (if i.val < 2229 then 1880293379 else 2014511107) else (if i.val < 2231 then 3342339 else 1077084163))) else (if i.val < 2236 then (if i.val < 2234 then (if i.val < 2233 then 1613955075 else 1882390531) else (if i.val < 2235 then 2016608259 else 11730947)) else (if i.val < 2238 then (if i.val < 2237 then 1085472771 else 1622343683) else (if i.val < 2239 then 1890779139 else 2024996867)))))) else (if i.val < 2272 then (if i.val < 2256 then (if i.val < 2248 then (if i.val < 2244 then (if i.val < 2242 then (if i.val < 2241 then 229379 else 1073971203) else (if i.val < 2243 then 1610842115 else 1879277571)) else (if i.val < 2246 then (if i.val < 2245 then 2013495299 else 17006595) else (if i.val < 2247 then 1090748419 else 1627619331))) else (if i.val < 2252 then (if i.val < 2250 then (if i.val < 2249 then 1896054787 else 2030272515) else (if i.val < 2251 then 1277955 else 1075019779)) else (if i.val < 2254 then (if i.val < 2253 then 1611890691 else 1880326147) else (if i.val < 2255 then 2014543875 else 3375107)))) else (if i.val < 2264 then (if i.val < 2260 then (if i.val < 2258 then (if i.val < 2257 then 1077116931 else 1613987843) else (if i.val < 2259 then 1882423299 else 2016641027)) else (if i.val < 2262 then (if i.val < 2261 then 11763715 else 1085505539) else (if i.val < 2263 then 1622376451 else 1890811907))) else (if i.val < 2268 then (if i.val < 2266 then (if i.val < 2265 then 2025029635 else 16387) else (if i.val < 2267 then 1073758211 else 1610629123)) else (if i.val < 2270 then (if i.val < 2269 then 1879064579 else 2013282307) else (if i.val < 2271 then 16793603 else 1090535427))))) else (if i.val < 2288 then (if i.val < 2280 then (if i.val < 2276 then (if i.val < 2274 then (if i.val < 2273 then 1627406339 else 1895841795) else (if i.val < 2275 then 2030059523 else 278531)) else (if i.val < 2278 then (if i.val < 2277 then 1074020355 else 1610891267) else (if i.val < 2279 then 1879326723 else 2013544451))) else (if i.val < 2284 then (if i.val < 2282 then (if i.val < 2281 then 17055747 else 1090797571) else (if i.val < 2283 then 1627668483 else 1896103939)) else (if i.val < 2286 then (if i.val < 2285 then 2030321667 else 1327107) else (if i.val < 2287 then 1075068931 else 1611939843)))) else (if i.val < 2296 then (if i.val < 2292 then (if i.val < 2290 then (if i.val < 2289 then 1880375299 else 2014593027) else (if i.val < 2291 then 5521411 else 1079263235)) else (if i.val < 2294 then (if i.val < 2293 then 1616134147 else 1884569603) else (if i.val < 2295 then 2018787331 else 3424259))) else (if i.val < 2300 then (if i.val < 2298 then (if i.val < 2297 then 1077166083 else 1614036995) else (if i.val < 2299 then 1882472451 else 2016690179)) else (if i.val < 2302 then (if i.val < 2301 then 7618563 else 1081360387) else (if i.val < 2303 then 1618231299 else 1886666755)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 18 of `rowValue` covering candidate indices `2304` to `2431`. -/
def rowValueChunk18 (i : Fin 3420) : Nat := (if i.val < 2368 then (if i.val < 2336 then (if i.val < 2320 then (if i.val < 2312 then (if i.val < 2308 then (if i.val < 2306 then (if i.val < 2305 then 2020884483 else 147459) else (if i.val < 2307 then 1073889283 else 1610760195)) else (if i.val < 2310 then (if i.val < 2309 then 1879195651 else 2013413379) else (if i.val < 2311 then 16924675 else 1090666499))) else (if i.val < 2316 then (if i.val < 2314 then (if i.val < 2313 then 1627537411 else 1895972867) else (if i.val < 2315 then 2030190595 else 212995)) else (if i.val < 2318 then (if i.val < 2317 then 1073954819 else 1610825731) else (if i.val < 2319 then 1879261187 else 2013478915)))) else (if i.val < 2328 then (if i.val < 2324 then (if i.val < 2322 then (if i.val < 2321 then 16990211 else 1090732035) else (if i.val < 2323 then 1627602947 else 1896038403)) else (if i.val < 2326 then (if i.val < 2325 then 2030256131 else 1261571) else (if i.val < 2327 then 1075003395 else 1611874307))) else (if i.val < 2332 then (if i.val < 2330 then (if i.val < 2329 then 1880309763 else 2014527491) else (if i.val < 2331 then 3358723 else 1077100547)) else (if i.val < 2334 then (if i.val < 2333 then 1613971459 else 1882406915) else (if i.val < 2335 then 2016624643 else 245763))))) else (if i.val < 2352 then (if i.val < 2344 then (if i.val < 2340 then (if i.val < 2338 then (if i.val < 2337 then 1073987587 else 1610858499) else (if i.val < 2339 then 1879293955 else 2013511683)) else (if i.val < 2342 then (if i.val < 2341 then 17022979 else 1090764803) else (if i.val < 2343 then 1627635715 else 1896071171))) else (if i.val < 2348 then (if i.val < 2346 then (if i.val < 2345 then 2030288899 else 1294339) else (if i.val < 2347 then 1075036163 else 1611907075)) else (if i.val < 2350 then (if i.val < 2349 then 1880342531 else 2014560259) else (if i.val < 2351 then 3391491 else 1077133315)))) else (if i.val < 2360 then (if i.val < 2356 then (if i.val < 2354 then (if i.val < 2353 then 1614004227 else 1882439683) else (if i.val < 2355 then 2016657411 else 8195)) else (if i.val < 2358 then (if i.val < 2357 then 1073750019 else 1610620931) else (if i.val < 2359 then 1879056387 else 2013274115))) else (if i.val < 2364 then (if i.val < 2362 then (if i.val < 2361 then 16785411 else 1090527235) else (if i.val < 2363 then 1627398147 else 1895833603)) else (if i.val < 2366 then (if i.val < 2365 then 2030051331 else 270339) else (if i.val < 2367 then 1074012163 else 1610883075)))))) else (if i.val < 2400 then (if i.val < 2384 then (if i.val < 2376 then (if i.val < 2372 then (if i.val < 2370 then (if i.val < 2369 then 1879318531 else 2013536259) else (if i.val < 2371 then 17047555 else 1090789379)) else (if i.val < 2374 then (if i.val < 2373 then 1627660291 else 1896095747) else (if i.val < 2375 then 2030313475 else 1318915))) else (if i.val < 2380 then (if i.val < 2378 then (if i.val < 2377 then 1075060739 else 1611931651) else (if i.val < 2379 then 1880367107 else 2014584835)) else (if i.val < 2382 then (if i.val < 2381 then 5513219 else 1079255043) else (if i.val < 2383 then 1616125955 else 1884561411)))) else (if i.val < 2392 then (if i.val < 2388 then (if i.val < 2386 then (if i.val < 2385 then 2018779139 else 3416067) else (if i.val < 2387 then 1077157891 else 1614028803)) else (if i.val < 2390 then (if i.val < 2389 then 1882464259 else 2016681987) else (if i.val < 2391 then 11804675 else 1085546499))) else (if i.val < 2396 then (if i.val < 2394 then (if i.val < 2393 then 1622417411 else 1890852867) else (if i.val < 2395 then 2025070595 else 7610371)) else (if i.val < 2398 then (if i.val < 2397 then 1081352195 else 1618223107) else (if i.val < 2399 then 1886658563 else 2020876291))))) else (if i.val < 2416 then (if i.val < 2408 then (if i.val < 2404 then (if i.val < 2402 then (if i.val < 2401 then 15998979 else 1089740803) else (if i.val < 2403 then 1626611715 else 1895047171)) else (if i.val < 2406 then (if i.val < 2405 then 2029264899 else 139267) else (if i.val < 2407 then 1073881091 else 1610752003))) else (if i.val < 2412 then (if i.val < 2410 then (if i.val < 2409 then 1879187459 else 2013405187) else (if i.val < 2411 then 16916483 else 1090658307)) else (if i.val < 2414 then (if i.val < 2413 then 1627529219 else 1895964675) else (if i.val < 2415 then 2030182403 else 204803)))) else (if i.val < 2424 then (if i.val < 2420 then (if i.val < 2418 then (if i.val < 2417 then 1073946627 else 1610817539) else (if i.val < 2419 then 1879252995 else 2013470723)) else (if i.val < 2422 then (if i.val < 2421 then 16982019 else 1090723843) else (if i.val < 2423 then 1627594755 else 1896030211))) else (if i.val < 2428 then (if i.val < 2426 then (if i.val < 2425 then 2030247939 else 1253379) else (if i.val < 2427 then 1074995203 else 1611866115)) else (if i.val < 2430 then (if i.val < 2429 then 1880301571 else 2014519299) else (if i.val < 2431 then 3350531 else 1077092355)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 19 of `rowValue` covering candidate indices `2432` to `2559`. -/
def rowValueChunk19 (i : Fin 3420) : Nat := (if i.val < 2496 then (if i.val < 2464 then (if i.val < 2448 then (if i.val < 2440 then (if i.val < 2436 then (if i.val < 2434 then (if i.val < 2433 then 1613963267 else 1882398723) else (if i.val < 2435 then 2016616451 else 11739139)) else (if i.val < 2438 then (if i.val < 2437 then 1085480963 else 1622351875) else (if i.val < 2439 then 1890787331 else 2025005059))) else (if i.val < 2444 then (if i.val < 2442 then (if i.val < 2441 then 237571 else 1073979395) else (if i.val < 2443 then 1610850307 else 1879285763)) else (if i.val < 2446 then (if i.val < 2445 then 2013503491 else 17014787) else (if i.val < 2447 then 1090756611 else 1627627523)))) else (if i.val < 2456 then (if i.val < 2452 then (if i.val < 2450 then (if i.val < 2449 then 1896062979 else 2030280707) else (if i.val < 2451 then 1286147 else 1075027971)) else (if i.val < 2454 then (if i.val < 2453 then 1611898883 else 1880334339) else (if i.val < 2455 then 2014552067 else 3383299))) else (if i.val < 2460 then (if i.val < 2458 then (if i.val < 2457 then 1077125123 else 1613996035) else (if i.val < 2459 then 1882431491 else 2016649219)) else (if i.val < 2462 then (if i.val < 2461 then 11771907 else 1085513731) else (if i.val < 2463 then 1622384643 else 1890820099))))) else (if i.val < 2480 then (if i.val < 2472 then (if i.val < 2468 then (if i.val < 2466 then (if i.val < 2465 then 2025037827 else 24579) else (if i.val < 2467 then 1073766403 else 1610637315)) else (if i.val < 2470 then (if i.val < 2469 then 1879072771 else 2013290499) else (if i.val < 2471 then 16801795 else 1090543619))) else (if i.val < 2476 then (if i.val < 2474 then (if i.val < 2473 then 1627414531 else 1895849987) else (if i.val < 2475 then 2030067715 else 286723)) else (if i.val < 2478 then (if i.val < 2477 then 1074028547 else 1610899459) else (if i.val < 2479 then 1879334915 else 2013552643)))) else (if i.val < 2488 then (if i.val < 2484 then (if i.val < 2482 then (if i.val < 2481 then 17063939 else 1090805763) else (if i.val < 2483 then 1627676675 else 1896112131)) else (if i.val < 2486 then (if i.val < 2485 then 2030329859 else 1335299) else (if i.val < 2487 then 1075077123 else 1611948035))) else (if i.val < 2492 then (if i.val < 2490 then (if i.val < 2489 then 1880383491 else 2014601219) else (if i.val < 2491 then 5529603 else 1079271427)) else (if i.val < 2494 then (if i.val < 2493 then 1616142339 else 1884577795) else (if i.val < 2495 then 2018795523 else 3432451)))))) else (if i.val < 2528 then (if i.val < 2512 then (if i.val < 2504 then (if i.val < 2500 then (if i.val < 2498 then (if i.val < 2497 then 1077174275 else 1614045187) else (if i.val < 2499 then 1882480643 else 2016698371)) else (if i.val < 2502 then (if i.val < 2501 then 7626755 else 1081368579) else (if i.val < 2503 then 1618239491 else 1886674947))) else (if i.val < 2508 then (if i.val < 2506 then (if i.val < 2505 then 2020892675 else 155651) else (if i.val < 2507 then 1073897475 else 1610768387)) else (if i.val < 2510 then (if i.val < 2509 then 1879203843 else 2013421571) else (if i.val < 2511 then 16932867 else 1090674691)))) else (if i.val < 2520 then (if i.val < 2516 then (if i.val < 2514 then (if i.val < 2513 then 1627545603 else 1895981059) else (if i.val < 2515 then 2030198787 else 221187)) else (if i.val < 2518 then (if i.val < 2517 then 1073963011 else 1610833923) else (if i.val < 2519 then 1879269379 else 2013487107))) else (if i.val < 2524 then (if i.val < 2522 then (if i.val < 2521 then 16998403 else 1090740227) else (if i.val < 2523 then 1627611139 else 1896046595)) else (if i.val < 2526 then (if i.val < 2525 then 2030264323 else 1269763) else (if i.val < 2527 then 1075011587 else 1611882499))))) else (if i.val < 2544 then (if i.val < 2536 then (if i.val < 2532 then (if i.val < 2530 then (if i.val < 2529 then 1880317955 else 2014535683) else (if i.val < 2531 then 3366915 else 1077108739)) else (if i.val < 2534 then (if i.val < 2533 then 1613979651 else 1882415107) else (if i.val < 2535 then 2016632835 else 253955))) else (if i.val < 2540 then (if i.val < 2538 then (if i.val < 2537 then 1073995779 else 1610866691) else (if i.val < 2539 then 1879302147 else 2013519875)) else (if i.val < 2542 then (if i.val < 2541 then 17031171 else 1090772995) else (if i.val < 2543 then 1627643907 else 1896079363)))) else (if i.val < 2552 then (if i.val < 2548 then (if i.val < 2546 then (if i.val < 2545 then 2030297091 else 1302531) else (if i.val < 2547 then 1075044355 else 1611915267)) else (if i.val < 2550 then (if i.val < 2549 then 1880350723 else 2014568451) else (if i.val < 2551 then 3399683 else 1077141507))) else (if i.val < 2556 then (if i.val < 2554 then (if i.val < 2553 then 1614012419 else 1882447875) else (if i.val < 2555 then 2016665603 else 4099)) else (if i.val < 2558 then (if i.val < 2557 then 1073745923 else 1610616835) else (if i.val < 2559 then 1879052291 else 2013270019)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 20 of `rowValue` covering candidate indices `2560` to `2687`. -/
def rowValueChunk20 (i : Fin 3420) : Nat := (if i.val < 2624 then (if i.val < 2592 then (if i.val < 2576 then (if i.val < 2568 then (if i.val < 2564 then (if i.val < 2562 then (if i.val < 2561 then 16781315 else 1090523139) else (if i.val < 2563 then 1627394051 else 1895829507)) else (if i.val < 2566 then (if i.val < 2565 then 2030047235 else 266243) else (if i.val < 2567 then 1074008067 else 1610878979))) else (if i.val < 2572 then (if i.val < 2570 then (if i.val < 2569 then 1879314435 else 2013532163) else (if i.val < 2571 then 17043459 else 1090785283)) else (if i.val < 2574 then (if i.val < 2573 then 1627656195 else 1896091651) else (if i.val < 2575 then 2030309379 else 1314819)))) else (if i.val < 2584 then (if i.val < 2580 then (if i.val < 2578 then (if i.val < 2577 then 1075056643 else 1611927555) else (if i.val < 2579 then 1880363011 else 2014580739)) else (if i.val < 2582 then (if i.val < 2581 then 5509123 else 1079250947) else (if i.val < 2583 then 1616121859 else 1884557315))) else (if i.val < 2588 then (if i.val < 2586 then (if i.val < 2585 then 2018775043 else 3411971) else (if i.val < 2587 then 1077153795 else 1614024707)) else (if i.val < 2590 then (if i.val < 2589 then 1882460163 else 2016677891) else (if i.val < 2591 then 11800579 else 1085542403))))) else (if i.val < 2608 then (if i.val < 2600 then (if i.val < 2596 then (if i.val < 2594 then (if i.val < 2593 then 1622413315 else 1890848771) else (if i.val < 2595 then 2025066499 else 7606275)) else (if i.val < 2598 then (if i.val < 2597 then 1081348099 else 1618219011) else (if i.val < 2599 then 1886654467 else 2020872195))) else (if i.val < 2604 then (if i.val < 2602 then (if i.val < 2601 then 15994883 else 1089736707) else (if i.val < 2603 then 1626607619 else 1895043075)) else (if i.val < 2606 then (if i.val < 2605 then 2029260803 else 2013401091) else (if i.val < 2607 then 2030178307 else 2013466627)))) else (if i.val < 2616 then (if i.val < 2612 then (if i.val < 2610 then (if i.val < 2609 then 2030243843 else 2014515203) else (if i.val < 2611 then 2016612355 else 2025000963)) else (if i.val < 2614 then (if i.val < 2613 then 2013499395 else 2030276611) else (if i.val < 2615 then 2014547971 else 2016645123))) else (if i.val < 2620 then (if i.val < 2618 then (if i.val < 2617 then 2025033731 else 20483) else (if i.val < 2619 then 1073762307 else 1610633219)) else (if i.val < 2622 then (if i.val < 2621 then 1879068675 else 2013286403) else (if i.val < 2623 then 16797699 else 1090539523)))))) else (if i.val < 2656 then (if i.val < 2640 then (if i.val < 2632 then (if i.val < 2628 then (if i.val < 2626 then (if i.val < 2625 then 1627410435 else 1895845891) else (if i.val < 2627 then 2030063619 else 282627)) else (if i.val < 2630 then (if i.val < 2629 then 1074024451 else 1610895363) else (if i.val < 2631 then 1879330819 else 2013548547))) else (if i.val < 2636 then (if i.val < 2634 then (if i.val < 2633 then 17059843 else 1090801667) else (if i.val < 2635 then 1627672579 else 1896108035)) else (if i.val < 2638 then (if i.val < 2637 then 2030325763 else 1331203) else (if i.val < 2639 then 1075073027 else 1611943939)))) else (if i.val < 2648 then (if i.val < 2644 then (if i.val < 2642 then (if i.val < 2641 then 1880379395 else 2014597123) else (if i.val < 2643 then 5525507 else 1079267331)) else (if i.val < 2646 then (if i.val < 2645 then 1616138243 else 1884573699) else (if i.val < 2647 then 2018791427 else 3428355))) else (if i.val < 2652 then (if i.val < 2650 then (if i.val < 2649 then 1077170179 else 1614041091) else (if i.val < 2651 then 1882476547 else 2016694275)) else (if i.val < 2654 then (if i.val < 2653 then 7622659 else 1081364483) else (if i.val < 2655 then 1618235395 else 1886670851))))) else (if i.val < 2672 then (if i.val < 2664 then (if i.val < 2660 then (if i.val < 2658 then (if i.val < 2657 then 2020888579 else 2013417475) else (if i.val < 2659 then 2030194691 else 2013483011)) else (if i.val < 2662 then (if i.val < 2661 then 2030260227 else 2014531587) else (if i.val < 2663 then 2016628739 else 2013515779))) else (if i.val < 2668 then (if i.val < 2666 then (if i.val < 2665 then 2030292995 else 2014564355) else (if i.val < 2667 then 2016661507 else 12291)) else (if i.val < 2670 then (if i.val < 2669 then 1073754115 else 1610625027) else (if i.val < 2671 then 1879060483 else 2013278211)))) else (if i.val < 2680 then (if i.val < 2676 then (if i.val < 2674 then (if i.val < 2673 then 16789507 else 1090531331) else (if i.val < 2675 then 1627402243 else 1895837699)) else (if i.val < 2678 then (if i.val < 2677 then 2030055427 else 274435) else (if i.val < 2679 then 1074016259 else 1610887171))) else (if i.val < 2684 then (if i.val < 2682 then (if i.val < 2681 then 1879322627 else 2013540355) else (if i.val < 2683 then 17051651 else 1090793475)) else (if i.val < 2686 then (if i.val < 2685 then 1627664387 else 1896099843) else (if i.val < 2687 then 2030317571 else 1323011)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 21 of `rowValue` covering candidate indices `2688` to `2815`. -/
def rowValueChunk21 (i : Fin 3420) : Nat := (if i.val < 2752 then (if i.val < 2720 then (if i.val < 2704 then (if i.val < 2696 then (if i.val < 2692 then (if i.val < 2690 then (if i.val < 2689 then 1075064835 else 1611935747) else (if i.val < 2691 then 1880371203 else 2014588931)) else (if i.val < 2694 then (if i.val < 2693 then 5517315 else 1079259139) else (if i.val < 2695 then 1616130051 else 1884565507))) else (if i.val < 2700 then (if i.val < 2698 then (if i.val < 2697 then 2018783235 else 3420163) else (if i.val < 2699 then 1077161987 else 1614032899)) else (if i.val < 2702 then (if i.val < 2701 then 1882468355 else 2016686083) else (if i.val < 2703 then 11808771 else 1085550595)))) else (if i.val < 2712 then (if i.val < 2708 then (if i.val < 2706 then (if i.val < 2705 then 1622421507 else 1890856963) else (if i.val < 2707 then 2025074691 else 7614467)) else (if i.val < 2710 then (if i.val < 2709 then 1081356291 else 1618227203) else (if i.val < 2711 then 1886662659 else 2020880387))) else (if i.val < 2716 then (if i.val < 2714 then (if i.val < 2713 then 16003075 else 1089744899) else (if i.val < 2715 then 1626615811 else 1895051267)) else (if i.val < 2718 then (if i.val < 2717 then 2029268995 else 2013409283) else (if i.val < 2719 then 2030186499 else 2013474819))))) else (if i.val < 2736 then (if i.val < 2728 then (if i.val < 2724 then (if i.val < 2722 then (if i.val < 2721 then 2030252035 else 2014523395) else (if i.val < 2723 then 2016620547 else 2025009155)) else (if i.val < 2726 then (if i.val < 2725 then 2013507587 else 2030284803) else (if i.val < 2727 then 2014556163 else 2016653315))) else (if i.val < 2732 then (if i.val < 2730 then (if i.val < 2729 then 2025041923 else 28675) else (if i.val < 2731 then 1073770499 else 1610641411)) else (if i.val < 2734 then (if i.val < 2733 then 1879076867 else 2013294595) else (if i.val < 2735 then 16805891 else 1090547715)))) else (if i.val < 2744 then (if i.val < 2740 then (if i.val < 2738 then (if i.val < 2737 then 1627418627 else 1895854083) else (if i.val < 2739 then 2030071811 else 290819)) else (if i.val < 2742 then (if i.val < 2741 then 1074032643 else 1610903555) else (if i.val < 2743 then 1879339011 else 2013556739))) else (if i.val < 2748 then (if i.val < 2746 then (if i.val < 2745 then 17068035 else 1090809859) else (if i.val < 2747 then 1627680771 else 1896116227)) else (if i.val < 2750 then (if i.val < 2749 then 2030333955 else 1339395) else (if i.val < 2751 then 1075081219 else 1611952131)))))) else (if i.val < 2784 then (if i.val < 2768 then (if i.val < 2760 then (if i.val < 2756 then (if i.val < 2754 then (if i.val < 2753 then 1880387587 else 2014605315) else (if i.val < 2755 then 5533699 else 1079275523)) else (if i.val < 2758 then (if i.val < 2757 then 1616146435 else 1884581891) else (if i.val < 2759 then 2018799619 else 3436547))) else (if i.val < 2764 then (if i.val < 2762 then (if i.val < 2761 then 1077178371 else 1614049283) else (if i.val < 2763 then 1882484739 else 2016702467)) else (if i.val < 2766 then (if i.val < 2765 then 7630851 else 1081372675) else (if i.val < 2767 then 1618243587 else 1886679043)))) else (if i.val < 2776 then (if i.val < 2772 then (if i.val < 2770 then (if i.val < 2769 then 2020896771 else 2013425667) else (if i.val < 2771 then 2030202883 else 2013491203)) else (if i.val < 2774 then (if i.val < 2773 then 2030268419 else 2014539779) else (if i.val < 2775 then 2016636931 else 2013523971))) else (if i.val < 2780 then (if i.val < 2778 then (if i.val < 2777 then 2030301187 else 2014572547) else (if i.val < 2779 then 2016669699 else 7)) else (if i.val < 2782 then (if i.val < 2781 then 1073741831 else 1610612743) else (if i.val < 2783 then 1879048199 else 2013265927))))) else (if i.val < 2800 then (if i.val < 2792 then (if i.val < 2788 then (if i.val < 2786 then (if i.val < 2785 then 16777223 else 1090519047) else (if i.val < 2787 then 1627389959 else 1895825415)) else (if i.val < 2790 then (if i.val < 2789 then 2030043143 else 262151) else (if i.val < 2791 then 1074003975 else 1610874887))) else (if i.val < 2796 then (if i.val < 2794 then (if i.val < 2793 then 1879310343 else 2013528071) else (if i.val < 2795 then 17039367 else 1090781191)) else (if i.val < 2798 then (if i.val < 2797 then 1627652103 else 1896087559) else (if i.val < 2799 then 2030305287 else 1310727)))) else (if i.val < 2808 then (if i.val < 2804 then (if i.val < 2802 then (if i.val < 2801 then 1075052551 else 1611923463) else (if i.val < 2803 then 1880358919 else 2014576647)) else (if i.val < 2806 then (if i.val < 2805 then 5505031 else 1079246855) else (if i.val < 2807 then 1616117767 else 1884553223))) else (if i.val < 2812 then (if i.val < 2810 then (if i.val < 2809 then 2018770951 else 3407879) else (if i.val < 2811 then 1077149703 else 1614020615)) else (if i.val < 2814 then (if i.val < 2813 then 1882456071 else 2016673799) else (if i.val < 2815 then 11796487 else 1085538311)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 22 of `rowValue` covering candidate indices `2816` to `2943`. -/
def rowValueChunk22 (i : Fin 3420) : Nat := (if i.val < 2880 then (if i.val < 2848 then (if i.val < 2832 then (if i.val < 2824 then (if i.val < 2820 then (if i.val < 2818 then (if i.val < 2817 then 1622409223 else 1890844679) else (if i.val < 2819 then 2025062407 else 7602183)) else (if i.val < 2822 then (if i.val < 2821 then 1081344007 else 1618214919) else (if i.val < 2823 then 1886650375 else 2020868103))) else (if i.val < 2828 then (if i.val < 2826 then (if i.val < 2825 then 15990791 else 1089732615) else (if i.val < 2827 then 1626603527 else 1895038983)) else (if i.val < 2830 then (if i.val < 2829 then 2029256711 else 131079) else (if i.val < 2831 then 1073872903 else 1610743815)))) else (if i.val < 2840 then (if i.val < 2836 then (if i.val < 2834 then (if i.val < 2833 then 1879179271 else 2013396999) else (if i.val < 2835 then 16908295 else 1090650119)) else (if i.val < 2838 then (if i.val < 2837 then 1627521031 else 1895956487) else (if i.val < 2839 then 2030174215 else 196615))) else (if i.val < 2844 then (if i.val < 2842 then (if i.val < 2841 then 1073938439 else 1610809351) else (if i.val < 2843 then 1879244807 else 2013462535)) else (if i.val < 2846 then (if i.val < 2845 then 16973831 else 1090715655) else (if i.val < 2847 then 1627586567 else 1896022023))))) else (if i.val < 2864 then (if i.val < 2856 then (if i.val < 2852 then (if i.val < 2850 then (if i.val < 2849 then 2030239751 else 1245191) else (if i.val < 2851 then 1074987015 else 1611857927)) else (if i.val < 2854 then (if i.val < 2853 then 1880293383 else 2014511111) else (if i.val < 2855 then 3342343 else 1077084167))) else (if i.val < 2860 then (if i.val < 2858 then (if i.val < 2857 then 1613955079 else 1882390535) else (if i.val < 2859 then 2016608263 else 11730951)) else (if i.val < 2862 then (if i.val < 2861 then 1085472775 else 1622343687) else (if i.val < 2863 then 1890779143 else 2024996871)))) else (if i.val < 2872 then (if i.val < 2868 then (if i.val < 2866 then (if i.val < 2865 then 7536647 else 1081278471) else (if i.val < 2867 then 1618149383 else 1886584839)) else (if i.val < 2870 then (if i.val < 2869 then 2020802567 else 15925255) else (if i.val < 2871 then 1089667079 else 1626537991))) else (if i.val < 2876 then (if i.val < 2874 then (if i.val < 2873 then 1894973447 else 2029191175) else (if i.val < 2875 then 229383 else 1073971207)) else (if i.val < 2878 then (if i.val < 2877 then 1610842119 else 1879277575) else (if i.val < 2879 then 2013495303 else 17006599)))))) else (if i.val < 2912 then (if i.val < 2896 then (if i.val < 2888 then (if i.val < 2884 then (if i.val < 2882 then (if i.val < 2881 then 1090748423 else 1627619335) else (if i.val < 2883 then 1896054791 else 2030272519)) else (if i.val < 2886 then (if i.val < 2885 then 1277959 else 1075019783) else (if i.val < 2887 then 1611890695 else 1880326151))) else (if i.val < 2892 then (if i.val < 2890 then (if i.val < 2889 then 2014543879 else 3375111) else (if i.val < 2891 then 1077116935 else 1613987847)) else (if i.val < 2894 then (if i.val < 2893 then 1882423303 else 2016641031) else (if i.val < 2895 then 11763719 else 1085505543)))) else (if i.val < 2904 then (if i.val < 2900 then (if i.val < 2898 then (if i.val < 2897 then 1622376455 else 1890811911) else (if i.val < 2899 then 2025029639 else 7569415)) else (if i.val < 2902 then (if i.val < 2901 then 1081311239 else 1618182151) else (if i.val < 2903 then 1886617607 else 2020835335))) else (if i.val < 2908 then (if i.val < 2906 then (if i.val < 2905 then 15958023 else 1089699847) else (if i.val < 2907 then 1626570759 else 1895006215)) else (if i.val < 2910 then (if i.val < 2909 then 2029223943 else 16391) else (if i.val < 2911 then 1073758215 else 1610629127))))) else (if i.val < 2928 then (if i.val < 2920 then (if i.val < 2916 then (if i.val < 2914 then (if i.val < 2913 then 1879064583 else 2013282311) else (if i.val < 2915 then 16793607 else 1090535431)) else (if i.val < 2918 then (if i.val < 2917 then 1627406343 else 1895841799) else (if i.val < 2919 then 2030059527 else 278535))) else (if i.val < 2924 then (if i.val < 2922 then (if i.val < 2921 then 1074020359 else 1610891271) else (if i.val < 2923 then 1879326727 else 2013544455)) else (if i.val < 2926 then (if i.val < 2925 then 17055751 else 1090797575) else (if i.val < 2927 then 1627668487 else 1896103943)))) else (if i.val < 2936 then (if i.val < 2932 then (if i.val < 2930 then (if i.val < 2929 then 2030321671 else 1327111) else (if i.val < 2931 then 1075068935 else 1611939847)) else (if i.val < 2934 then (if i.val < 2933 then 1880375303 else 2014593031) else (if i.val < 2935 then 5521415 else 1079263239))) else (if i.val < 2940 then (if i.val < 2938 then (if i.val < 2937 then 1616134151 else 1884569607) else (if i.val < 2939 then 2018787335 else 3424263)) else (if i.val < 2942 then (if i.val < 2941 then 1077166087 else 1614036999) else (if i.val < 2943 then 1882472455 else 2016690183)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 23 of `rowValue` covering candidate indices `2944` to `3071`. -/
def rowValueChunk23 (i : Fin 3420) : Nat := (if i.val < 3008 then (if i.val < 2976 then (if i.val < 2960 then (if i.val < 2952 then (if i.val < 2948 then (if i.val < 2946 then (if i.val < 2945 then 7618567 else 1081360391) else (if i.val < 2947 then 1618231303 else 1886666759)) else (if i.val < 2950 then (if i.val < 2949 then 2020884487 else 147463) else (if i.val < 2951 then 1073889287 else 1610760199))) else (if i.val < 2956 then (if i.val < 2954 then (if i.val < 2953 then 1879195655 else 2013413383) else (if i.val < 2955 then 16924679 else 1090666503)) else (if i.val < 2958 then (if i.val < 2957 then 1627537415 else 1895972871) else (if i.val < 2959 then 2030190599 else 245767)))) else (if i.val < 2968 then (if i.val < 2964 then (if i.val < 2962 then (if i.val < 2961 then 1073987591 else 1610858503) else (if i.val < 2963 then 1879293959 else 2013511687)) else (if i.val < 2966 then (if i.val < 2965 then 17022983 else 1090764807) else (if i.val < 2967 then 1627635719 else 1896071175))) else (if i.val < 2972 then (if i.val < 2970 then (if i.val < 2969 then 2030288903 else 1294343) else (if i.val < 2971 then 1075036167 else 1611907079)) else (if i.val < 2974 then (if i.val < 2973 then 1880342535 else 2014560263) else (if i.val < 2975 then 3391495 else 1077133319))))) else (if i.val < 2992 then (if i.val < 2984 then (if i.val < 2980 then (if i.val < 2978 then (if i.val < 2977 then 1614004231 else 1882439687) else (if i.val < 2979 then 2016657415 else 7585799)) else (if i.val < 2982 then (if i.val < 2981 then 1081327623 else 1618198535) else (if i.val < 2983 then 1886633991 else 2020851719))) else (if i.val < 2988 then (if i.val < 2986 then (if i.val < 2985 then 8199 else 1073750023) else (if i.val < 2987 then 1610620935 else 1879056391)) else (if i.val < 2990 then (if i.val < 2989 then 2013274119 else 16785415) else (if i.val < 2991 then 1090527239 else 1627398151)))) else (if i.val < 3000 then (if i.val < 2996 then (if i.val < 2994 then (if i.val < 2993 then 1895833607 else 2030051335) else (if i.val < 2995 then 270343 else 1074012167)) else (if i.val < 2998 then (if i.val < 2997 then 1610883079 else 1879318535) else (if i.val < 2999 then 2013536263 else 17047559))) else (if i.val < 3004 then (if i.val < 3002 then (if i.val < 3001 then 1090789383 else 1627660295) else (if i.val < 3003 then 1896095751 else 2030313479)) else (if i.val < 3006 then (if i.val < 3005 then 1318919 else 1075060743) else (if i.val < 3007 then 1611931655 else 1880367111)))))) else (if i.val < 3040 then (if i.val < 3024 then (if i.val < 3016 then (if i.val < 3012 then (if i.val < 3010 then (if i.val < 3009 then 2014584839 else 5513223) else (if i.val < 3011 then 1079255047 else 1616125959)) else (if i.val < 3014 then (if i.val < 3013 then 1884561415 else 2018779143) else (if i.val < 3015 then 3416071 else 1077157895))) else (if i.val < 3020 then (if i.val < 3018 then (if i.val < 3017 then 1614028807 else 1882464263) else (if i.val < 3019 then 2016681991 else 11804679)) else (if i.val < 3022 then (if i.val < 3021 then 1085546503 else 1622417415) else (if i.val < 3023 then 1890852871 else 2025070599)))) else (if i.val < 3032 then (if i.val < 3028 then (if i.val < 3026 then (if i.val < 3025 then 7610375 else 1081352199) else (if i.val < 3027 then 1618223111 else 1886658567)) else (if i.val < 3030 then (if i.val < 3029 then 2020876295 else 15998983) else (if i.val < 3031 then 1089740807 else 1626611719))) else (if i.val < 3036 then (if i.val < 3034 then (if i.val < 3033 then 1895047175 else 2029264903) else (if i.val < 3035 then 139271 else 1073881095)) else (if i.val < 3038 then (if i.val < 3037 then 1610752007 else 1879187463) else (if i.val < 3039 then 2013405191 else 16916487))))) else (if i.val < 3056 then (if i.val < 3048 then (if i.val < 3044 then (if i.val < 3042 then (if i.val < 3041 then 1090658311 else 1627529223) else (if i.val < 3043 then 1895964679 else 2030182407)) else (if i.val < 3046 then (if i.val < 3045 then 204807 else 1073946631) else (if i.val < 3047 then 1610817543 else 1879252999))) else (if i.val < 3052 then (if i.val < 3050 then (if i.val < 3049 then 2013470727 else 16982023) else (if i.val < 3051 then 1090723847 else 1627594759)) else (if i.val < 3054 then (if i.val < 3053 then 1896030215 else 2030247943) else (if i.val < 3055 then 1253383 else 1074995207)))) else (if i.val < 3064 then (if i.val < 3060 then (if i.val < 3058 then (if i.val < 3057 then 1611866119 else 1880301575) else (if i.val < 3059 then 2014519303 else 3350535)) else (if i.val < 3062 then (if i.val < 3061 then 1077092359 else 1613963271) else (if i.val < 3063 then 1882398727 else 2016616455))) else (if i.val < 3068 then (if i.val < 3066 then (if i.val < 3065 then 11739143 else 1085480967) else (if i.val < 3067 then 1622351879 else 1890787335)) else (if i.val < 3070 then (if i.val < 3069 then 2025005063 else 7544839) else (if i.val < 3071 then 1081286663 else 1618157575)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 24 of `rowValue` covering candidate indices `3072` to `3199`. -/
def rowValueChunk24 (i : Fin 3420) : Nat := (if i.val < 3136 then (if i.val < 3104 then (if i.val < 3088 then (if i.val < 3080 then (if i.val < 3076 then (if i.val < 3074 then (if i.val < 3073 then 1886593031 else 2020810759) else (if i.val < 3075 then 15933447 else 1089675271)) else (if i.val < 3078 then (if i.val < 3077 then 1626546183 else 1894981639) else (if i.val < 3079 then 2029199367 else 237575))) else (if i.val < 3084 then (if i.val < 3082 then (if i.val < 3081 then 1073979399 else 1610850311) else (if i.val < 3083 then 1879285767 else 2013503495)) else (if i.val < 3086 then (if i.val < 3085 then 17014791 else 1090756615) else (if i.val < 3087 then 1627627527 else 1896062983)))) else (if i.val < 3096 then (if i.val < 3092 then (if i.val < 3090 then (if i.val < 3089 then 2030280711 else 1286151) else (if i.val < 3091 then 1075027975 else 1611898887)) else (if i.val < 3094 then (if i.val < 3093 then 1880334343 else 2014552071) else (if i.val < 3095 then 3383303 else 1077125127))) else (if i.val < 3100 then (if i.val < 3098 then (if i.val < 3097 then 1613996039 else 1882431495) else (if i.val < 3099 then 2016649223 else 11771911)) else (if i.val < 3102 then (if i.val < 3101 then 1085513735 else 1622384647) else (if i.val < 3103 then 1890820103 else 2025037831))))) else (if i.val < 3120 then (if i.val < 3112 then (if i.val < 3108 then (if i.val < 3106 then (if i.val < 3105 then 7577607 else 1081319431) else (if i.val < 3107 then 1618190343 else 1886625799)) else (if i.val < 3110 then (if i.val < 3109 then 2020843527 else 15966215) else (if i.val < 3111 then 1089708039 else 1626578951))) else (if i.val < 3116 then (if i.val < 3114 then (if i.val < 3113 then 1895014407 else 2029232135) else (if i.val < 3115 then 24583 else 1073766407)) else (if i.val < 3118 then (if i.val < 3117 then 1610637319 else 1879072775) else (if i.val < 3119 then 2013290503 else 16801799)))) else (if i.val < 3128 then (if i.val < 3124 then (if i.val < 3122 then (if i.val < 3121 then 1090543623 else 1627414535) else (if i.val < 3123 then 1895849991 else 2030067719)) else (if i.val < 3126 then (if i.val < 3125 then 286727 else 1074028551) else (if i.val < 3127 then 1610899463 else 1879334919))) else (if i.val < 3132 then (if i.val < 3130 then (if i.val < 3129 then 2013552647 else 17063943) else (if i.val < 3131 then 1090805767 else 1627676679)) else (if i.val < 3134 then (if i.val < 3133 then 1896112135 else 2030329863) else (if i.val < 3135 then 1335303 else 1075077127)))))) else (if i.val < 3168 then (if i.val < 3152 then (if i.val < 3144 then (if i.val < 3140 then (if i.val < 3138 then (if i.val < 3137 then 1611948039 else 1880383495) else (if i.val < 3139 then 2014601223 else 5529607)) else (if i.val < 3142 then (if i.val < 3141 then 1079271431 else 1616142343) else (if i.val < 3143 then 1884577799 else 2018795527))) else (if i.val < 3148 then (if i.val < 3146 then (if i.val < 3145 then 3432455 else 1077174279) else (if i.val < 3147 then 1614045191 else 1882480647)) else (if i.val < 3150 then (if i.val < 3149 then 2016698375 else 7626759) else (if i.val < 3151 then 1081368583 else 1618239495)))) else (if i.val < 3160 then (if i.val < 3156 then (if i.val < 3154 then (if i.val < 3153 then 1886674951 else 2020892679) else (if i.val < 3155 then 155655 else 1073897479)) else (if i.val < 3158 then (if i.val < 3157 then 1610768391 else 1879203847) else (if i.val < 3159 then 2013421575 else 16932871))) else (if i.val < 3164 then (if i.val < 3162 then (if i.val < 3161 then 1090674695 else 1627545607) else (if i.val < 3163 then 1895981063 else 2030198791)) else (if i.val < 3166 then (if i.val < 3165 then 253959 else 1073995783) else (if i.val < 3167 then 1610866695 else 1879302151))))) else (if i.val < 3184 then (if i.val < 3176 then (if i.val < 3172 then (if i.val < 3170 then (if i.val < 3169 then 2013519879 else 17031175) else (if i.val < 3171 then 1090772999 else 1627643911)) else (if i.val < 3174 then (if i.val < 3173 then 1896079367 else 2030297095) else (if i.val < 3175 then 1302535 else 1075044359))) else (if i.val < 3180 then (if i.val < 3178 then (if i.val < 3177 then 1611915271 else 1880350727) else (if i.val < 3179 then 2014568455 else 3399687)) else (if i.val < 3182 then (if i.val < 3181 then 1077141511 else 1614012423) else (if i.val < 3183 then 1882447879 else 2016665607)))) else (if i.val < 3192 then (if i.val < 3188 then (if i.val < 3186 then (if i.val < 3185 then 7593991 else 1081335815) else (if i.val < 3187 then 1618206727 else 1886642183)) else (if i.val < 3190 then (if i.val < 3189 then 2020859911 else 4103) else (if i.val < 3191 then 1073745927 else 1610616839))) else (if i.val < 3196 then (if i.val < 3194 then (if i.val < 3193 then 1879052295 else 2013270023) else (if i.val < 3195 then 16781319 else 1090523143)) else (if i.val < 3198 then (if i.val < 3197 then 1627394055 else 1895829511) else (if i.val < 3199 then 2030047239 else 266247)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 25 of `rowValue` covering candidate indices `3200` to `3327`. -/
def rowValueChunk25 (i : Fin 3420) : Nat := (if i.val < 3264 then (if i.val < 3232 then (if i.val < 3216 then (if i.val < 3208 then (if i.val < 3204 then (if i.val < 3202 then (if i.val < 3201 then 1074008071 else 1610878983) else (if i.val < 3203 then 1879314439 else 2013532167)) else (if i.val < 3206 then (if i.val < 3205 then 17043463 else 1090785287) else (if i.val < 3207 then 1627656199 else 1896091655))) else (if i.val < 3212 then (if i.val < 3210 then (if i.val < 3209 then 2030309383 else 1314823) else (if i.val < 3211 then 1075056647 else 1611927559)) else (if i.val < 3214 then (if i.val < 3213 then 1880363015 else 2014580743) else (if i.val < 3215 then 5509127 else 1079250951)))) else (if i.val < 3224 then (if i.val < 3220 then (if i.val < 3218 then (if i.val < 3217 then 1616121863 else 1884557319) else (if i.val < 3219 then 2018775047 else 3411975)) else (if i.val < 3222 then (if i.val < 3221 then 1077153799 else 1614024711) else (if i.val < 3223 then 1882460167 else 2016677895))) else (if i.val < 3228 then (if i.val < 3226 then (if i.val < 3225 then 11800583 else 1085542407) else (if i.val < 3227 then 1622413319 else 1890848775)) else (if i.val < 3230 then (if i.val < 3229 then 2025066503 else 7606279) else (if i.val < 3231 then 1081348103 else 1618219015))))) else (if i.val < 3248 then (if i.val < 3240 then (if i.val < 3236 then (if i.val < 3234 then (if i.val < 3233 then 1886654471 else 2020872199) else (if i.val < 3235 then 15994887 else 1089736711)) else (if i.val < 3238 then (if i.val < 3237 then 1626607623 else 1895043079) else (if i.val < 3239 then 2029260807 else 2013401095))) else (if i.val < 3244 then (if i.val < 3242 then (if i.val < 3241 then 2030178311 else 2013466631) else (if i.val < 3243 then 2030243847 else 2014515207)) else (if i.val < 3246 then (if i.val < 3245 then 2016612359 else 2025000967) else (if i.val < 3247 then 2020806663 else 2029195271)))) else (if i.val < 3256 then (if i.val < 3252 then (if i.val < 3250 then (if i.val < 3249 then 2013499399 else 2030276615) else (if i.val < 3251 then 2014547975 else 2016645127)) else (if i.val < 3254 then (if i.val < 3253 then 2025033735 else 2020839431) else (if i.val < 3255 then 2029228039 else 20487))) else (if i.val < 3260 then (if i.val < 3258 then (if i.val < 3257 then 1073762311 else 1610633223) else (if i.val < 3259 then 1879068679 else 2013286407)) else (if i.val < 3262 then (if i.val < 3261 then 16797703 else 1090539527) else (if i.val < 3263 then 1627410439 else 1895845895)))))) else (if i.val < 3296 then (if i.val < 3280 then (if i.val < 3272 then (if i.val < 3268 then (if i.val < 3266 then (if i.val < 3265 then 2030063623 else 282631) else (if i.val < 3267 then 1074024455 else 1610895367)) else (if i.val < 3270 then (if i.val < 3269 then 1879330823 else 2013548551) else (if i.val < 3271 then 17059847 else 1090801671))) else (if i.val < 3276 then (if i.val < 3274 then (if i.val < 3273 then 1627672583 else 1896108039) else (if i.val < 3275 then 2030325767 else 1331207)) else (if i.val < 3278 then (if i.val < 3277 then 1075073031 else 1611943943) else (if i.val < 3279 then 1880379399 else 2014597127)))) else (if i.val < 3288 then (if i.val < 3284 then (if i.val < 3282 then (if i.val < 3281 then 5525511 else 1079267335) else (if i.val < 3283 then 1616138247 else 1884573703)) else (if i.val < 3286 then (if i.val < 3285 then 2018791431 else 3428359) else (if i.val < 3287 then 1077170183 else 1614041095))) else (if i.val < 3292 then (if i.val < 3290 then (if i.val < 3289 then 1882476551 else 2016694279) else (if i.val < 3291 then 7622663 else 1081364487)) else (if i.val < 3294 then (if i.val < 3293 then 1618235399 else 1886670855) else (if i.val < 3295 then 2020888583 else 2013417479))))) else (if i.val < 3312 then (if i.val < 3304 then (if i.val < 3300 then (if i.val < 3298 then (if i.val < 3297 then 2030194695 else 2013515783) else (if i.val < 3299 then 2030292999 else 2014564359)) else (if i.val < 3302 then (if i.val < 3301 then 2016661511 else 2020855815) else (if i.val < 3303 then 12295 else 1073754119))) else (if i.val < 3308 then (if i.val < 3306 then (if i.val < 3305 then 1610625031 else 1879060487) else (if i.val < 3307 then 2013278215 else 16789511)) else (if i.val < 3310 then (if i.val < 3309 then 1090531335 else 1627402247) else (if i.val < 3311 then 1895837703 else 2030055431)))) else (if i.val < 3320 then (if i.val < 3316 then (if i.val < 3314 then (if i.val < 3313 then 274439 else 1074016263) else (if i.val < 3315 then 1610887175 else 1879322631)) else (if i.val < 3318 then (if i.val < 3317 then 2013540359 else 17051655) else (if i.val < 3319 then 1090793479 else 1627664391))) else (if i.val < 3324 then (if i.val < 3322 then (if i.val < 3321 then 1896099847 else 2030317575) else (if i.val < 3323 then 1323015 else 1075064839)) else (if i.val < 3326 then (if i.val < 3325 then 1611935751 else 1880371207) else (if i.val < 3327 then 2014588935 else 5517319)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 26 of `rowValue` covering candidate indices `3328` to `3419`. -/
def rowValueChunk26 (i : Fin 3420) : Nat := (if i.val < 3374 then (if i.val < 3351 then (if i.val < 3339 then (if i.val < 3333 then (if i.val < 3330 then (if i.val < 3329 then 1079259143 else 1616130055) else (if i.val < 3331 then 1884565511 else (if i.val < 3332 then 2018783239 else 3420167))) else (if i.val < 3336 then (if i.val < 3334 then 1077161991 else (if i.val < 3335 then 1614032903 else 1882468359)) else (if i.val < 3337 then 2016686087 else (if i.val < 3338 then 11808775 else 1085550599)))) else (if i.val < 3345 then (if i.val < 3342 then (if i.val < 3340 then 1622421511 else (if i.val < 3341 then 1890856967 else 2025074695)) else (if i.val < 3343 then 7614471 else (if i.val < 3344 then 1081356295 else 1618227207))) else (if i.val < 3348 then (if i.val < 3346 then 1886662663 else (if i.val < 3347 then 2020880391 else 16003079)) else (if i.val < 3349 then 1089744903 else (if i.val < 3350 then 1626615815 else 1895051271))))) else (if i.val < 3362 then (if i.val < 3356 then (if i.val < 3353 then (if i.val < 3352 then 2029268999 else 2013409287) else (if i.val < 3354 then 2030186503 else (if i.val < 3355 then 2013474823 else 2114138119))) else (if i.val < 3359 then (if i.val < 3357 then 2030252039 else (if i.val < 3358 then 2014523399 else 2016620551)) else (if i.val < 3360 then 2025009159 else (if i.val < 3361 then 2020814855 else 2029203463)))) else (if i.val < 3368 then (if i.val < 3365 then (if i.val < 3363 then 2129866759 else (if i.val < 3364 then 2013507591 else 2030284807)) else (if i.val < 3366 then 2014556167 else (if i.val < 3367 then 2016653319 else 2025041927))) else (if i.val < 3371 then (if i.val < 3369 then 2020847623 else (if i.val < 3370 then 2029236231 else 28679)) else (if i.val < 3372 then 1073770503 else (if i.val < 3373 then 1610641415 else 1879076871)))))) else (if i.val < 3397 then (if i.val < 3385 then (if i.val < 3379 then (if i.val < 3376 then (if i.val < 3375 then 2013294599 else 16805895) else (if i.val < 3377 then 1090547719 else (if i.val < 3378 then 1627418631 else 1895854087))) else (if i.val < 3382 then (if i.val < 3380 then 2030071815 else (if i.val < 3381 then 290823 else 1074032647)) else (if i.val < 3383 then 1610903559 else (if i.val < 3384 then 1879339015 else 2013556743)))) else (if i.val < 3391 then (if i.val < 3388 then (if i.val < 3386 then 17068039 else (if i.val < 3387 then 1090809863 else 1627680775)) else (if i.val < 3389 then 1896116231 else (if i.val < 3390 then 2030333959 else 1339399))) else (if i.val < 3394 then (if i.val < 3392 then 1075081223 else (if i.val < 3393 then 1611952135 else 1880387591)) else (if i.val < 3395 then 2014605319 else (if i.val < 3396 then 5533703 else 1079275527))))) else (if i.val < 3408 then (if i.val < 3402 then (if i.val < 3399 then (if i.val < 3398 then 1616146439 else 1884581895) else (if i.val < 3400 then 2018799623 else (if i.val < 3401 then 3436551 else 1077178375))) else (if i.val < 3405 then (if i.val < 3403 then 1614049287 else (if i.val < 3404 then 1882484743 else 2016702471)) else (if i.val < 3406 then 7630855 else (if i.val < 3407 then 1081372679 else 1618243591)))) else (if i.val < 3414 then (if i.val < 3411 then (if i.val < 3409 then 1886679047 else (if i.val < 3410 then 2020896775 else 2013425671)) else (if i.val < 3412 then 2030202887 else (if i.val < 3413 then 2013523975 else 2114187271))) else (if i.val < 3417 then (if i.val < 3415 then 2030301191 else (if i.val < 3416 then 2014572551 else 2016669703)) else (if i.val < 3418 then 2020864007 else (if i.val < 3419 then 2138546159 else 2147221503)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The natural-number encoding of each candidate, with the first coordinate as bit zero. -/
def rowValue (i : Fin 3420) : Nat := (if i.val < 1664 then (if i.val < 768 then (if i.val < 384 then (if i.val < 128 then rowValueChunk0 i else (if i.val < 256 then rowValueChunk1 i else rowValueChunk2 i)) else (if i.val < 512 then rowValueChunk3 i else (if i.val < 640 then rowValueChunk4 i else rowValueChunk5 i))) else (if i.val < 1152 then (if i.val < 896 then rowValueChunk6 i else (if i.val < 1024 then rowValueChunk7 i else rowValueChunk8 i)) else (if i.val < 1408 then (if i.val < 1280 then rowValueChunk9 i else rowValueChunk10 i) else (if i.val < 1536 then rowValueChunk11 i else rowValueChunk12 i)))) else (if i.val < 2560 then (if i.val < 2048 then (if i.val < 1792 then rowValueChunk13 i else (if i.val < 1920 then rowValueChunk14 i else rowValueChunk15 i)) else (if i.val < 2304 then (if i.val < 2176 then rowValueChunk16 i else rowValueChunk17 i) else (if i.val < 2432 then rowValueChunk18 i else rowValueChunk19 i))) else (if i.val < 2944 then (if i.val < 2688 then rowValueChunk20 i else (if i.val < 2816 then rowValueChunk21 i else rowValueChunk22 i)) else (if i.val < 3200 then (if i.val < 3072 then rowValueChunk23 i else rowValueChunk24 i) else (if i.val < 3328 then rowValueChunk25 i else rowValueChunk26 i)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The finite table of candidate assignments to the projected study coordinates. -/
def candidates (i : Fin 3420) (j : Fin 31) : Bool := (rowValue i).testBit j.val
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The inclusion of the ordered study coordinates into the full Boolean theory. -/
def projection (i : Fin 31) : Fin 135 := (if i.val < 15 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then ⟨24, of_decide_eq_true rfl⟩ else (if i.val < 2 then ⟨89, of_decide_eq_true rfl⟩ else ⟨77, of_decide_eq_true rfl⟩)) else (if i.val < 5 then (if i.val < 4 then ⟨8, of_decide_eq_true rfl⟩ else ⟨60, of_decide_eq_true rfl⟩) else (if i.val < 6 then ⟨122, of_decide_eq_true rfl⟩ else ⟨121, of_decide_eq_true rfl⟩))) else (if i.val < 11 then (if i.val < 9 then (if i.val < 8 then ⟨123, of_decide_eq_true rfl⟩ else ⟨132, of_decide_eq_true rfl⟩) else (if i.val < 10 then ⟨98, of_decide_eq_true rfl⟩ else ⟨41, of_decide_eq_true rfl⟩)) else (if i.val < 13 then (if i.val < 12 then ⟨92, of_decide_eq_true rfl⟩ else ⟨59, of_decide_eq_true rfl⟩) else (if i.val < 14 then ⟨26, of_decide_eq_true rfl⟩ else ⟨53, of_decide_eq_true rfl⟩)))) else (if i.val < 23 then (if i.val < 19 then (if i.val < 17 then (if i.val < 16 then ⟨19, of_decide_eq_true rfl⟩ else ⟨76, of_decide_eq_true rfl⟩) else (if i.val < 18 then ⟨107, of_decide_eq_true rfl⟩ else ⟨84, of_decide_eq_true rfl⟩)) else (if i.val < 21 then (if i.val < 20 then ⟨61, of_decide_eq_true rfl⟩ else ⟨68, of_decide_eq_true rfl⟩) else (if i.val < 22 then ⟨9, of_decide_eq_true rfl⟩ else ⟨30, of_decide_eq_true rfl⟩))) else (if i.val < 27 then (if i.val < 25 then (if i.val < 24 then ⟨1, of_decide_eq_true rfl⟩ else ⟨97, of_decide_eq_true rfl⟩) else (if i.val < 26 then ⟨74, of_decide_eq_true rfl⟩ else ⟨44, of_decide_eq_true rfl⟩)) else (if i.val < 29 then (if i.val < 28 then ⟨40, of_decide_eq_true rfl⟩ else ⟨48, of_decide_eq_true rfl⟩) else (if i.val < 30 then ⟨31, of_decide_eq_true rfl⟩ else ⟨128, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 890) : List (Literal 135) := (if i.val < 445 then (if i.val < 222 then (if i.val < 111 then (if i.val < 55 then (if i.val < 27 then (if i.val < 13 then (if i.val < 6 then (if i.val < 3 then (if i.val < 1 then [(⟨1, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 2 then [(⟨1, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨1, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 4 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else (if i.val < 5 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 9 then (if i.val < 7 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 8 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 11 then (if i.val < 10 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 12 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 20 then (if i.val < 16 then (if i.val < 14 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 15 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])) else (if i.val < 18 then (if i.val < 17 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 19 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 23 then (if i.val < 21 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 22 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 25 then (if i.val < 24 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]) else (if i.val < 26 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨115, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 41 then (if i.val < 34 then (if i.val < 30 then (if i.val < 28 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 29 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 32 then (if i.val < 31 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨98, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 33 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨98, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨22, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 37 then (if i.val < 35 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 36 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 39 then (if i.val < 38 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 40 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 48 then (if i.val < 44 then (if i.val < 42 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 43 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)])) else (if i.val < 46 then (if i.val < 45 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]) else (if i.val < 47 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨12, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 51 then (if i.val < 49 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 50 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 53 then (if i.val < 52 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)]) else (if i.val < 54 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 83 then (if i.val < 69 then (if i.val < 62 then (if i.val < 58 then (if i.val < 56 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 57 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])) else (if i.val < 60 then (if i.val < 59 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 61 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 65 then (if i.val < 63 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 64 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 67 then (if i.val < 66 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 68 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 76 then (if i.val < 72 then (if i.val < 70 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 71 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 74 then (if i.val < 73 then [(⟨17, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)]) else (if i.val < 75 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 79 then (if i.val < 77 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 78 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 81 then (if i.val < 80 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 82 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 97 then (if i.val < 90 then (if i.val < 86 then (if i.val < 84 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 85 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 88 then (if i.val < 87 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]) else (if i.val < 89 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 93 then (if i.val < 91 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 92 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 95 then (if i.val < 94 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨30, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)]) else (if i.val < 96 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 104 then (if i.val < 100 then (if i.val < 98 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 99 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 102 then (if i.val < 101 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]) else (if i.val < 103 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 107 then (if i.val < 105 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 106 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])) else (if i.val < 109 then (if i.val < 108 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 110 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 166 then (if i.val < 138 then (if i.val < 124 then (if i.val < 117 then (if i.val < 114 then (if i.val < 112 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 113 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 115 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 116 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 120 then (if i.val < 118 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 119 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 122 then (if i.val < 121 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]) else (if i.val < 123 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 131 then (if i.val < 127 then (if i.val < 125 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 126 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)])) else (if i.val < 129 then (if i.val < 128 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]) else (if i.val < 130 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true), (⟨115, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 134 then (if i.val < 132 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 133 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 136 then (if i.val < 135 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false)]) else (if i.val < 137 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 152 then (if i.val < 145 then (if i.val < 141 then (if i.val < 139 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 140 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])) else (if i.val < 143 then (if i.val < 142 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 144 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 148 then (if i.val < 146 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else (if i.val < 147 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 150 then (if i.val < 149 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 151 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 159 then (if i.val < 155 then (if i.val < 153 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 154 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])) else (if i.val < 157 then (if i.val < 156 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 158 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 162 then (if i.val < 160 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 161 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])) else (if i.val < 164 then (if i.val < 163 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]) else (if i.val < 165 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 194 then (if i.val < 180 then (if i.val < 173 then (if i.val < 169 then (if i.val < 167 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true), (⟨30, of_decide_eq_true rfl⟩, false)] else (if i.val < 168 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 171 then (if i.val < 170 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 172 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 176 then (if i.val < 174 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 175 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 178 then (if i.val < 177 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]) else (if i.val < 179 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 187 then (if i.val < 183 then (if i.val < 181 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 182 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)])) else (if i.val < 185 then (if i.val < 184 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 186 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 190 then (if i.val < 188 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 189 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])) else (if i.val < 192 then (if i.val < 191 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 193 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 208 then (if i.val < 201 then (if i.val < 197 then (if i.val < 195 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)] else (if i.val < 196 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 199 then (if i.val < 198 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 200 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 204 then (if i.val < 202 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 203 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 206 then (if i.val < 205 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]) else (if i.val < 207 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 215 then (if i.val < 211 then (if i.val < 209 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 210 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 213 then (if i.val < 212 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]) else (if i.val < 214 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 218 then (if i.val < 216 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 217 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)])) else (if i.val < 220 then (if i.val < 219 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 221 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 333 then (if i.val < 277 then (if i.val < 249 then (if i.val < 235 then (if i.val < 228 then (if i.val < 225 then (if i.val < 223 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else (if i.val < 224 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])) else (if i.val < 226 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 227 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 231 then (if i.val < 229 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else (if i.val < 230 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 233 then (if i.val < 232 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)]) else (if i.val < 234 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 242 then (if i.val < 238 then (if i.val < 236 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 237 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, true)])) else (if i.val < 240 then (if i.val < 239 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨19, of_decide_eq_true rfl⟩, false)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)]) else (if i.val < 241 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 245 then (if i.val < 243 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, false)] else (if i.val < 244 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 247 then (if i.val < 246 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 248 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 263 then (if i.val < 256 then (if i.val < 252 then (if i.val < 250 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 251 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)])) else (if i.val < 254 then (if i.val < 253 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false)]) else (if i.val < 255 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 259 then (if i.val < 257 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 258 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)])) else (if i.val < 261 then (if i.val < 260 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]) else (if i.val < 262 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 270 then (if i.val < 266 then (if i.val < 264 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 265 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 268 then (if i.val < 267 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 269 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 273 then (if i.val < 271 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 272 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])) else (if i.val < 275 then (if i.val < 274 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]) else (if i.val < 276 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 305 then (if i.val < 291 then (if i.val < 284 then (if i.val < 280 then (if i.val < 278 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 279 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)])) else (if i.val < 282 then (if i.val < 281 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 283 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 287 then (if i.val < 285 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else (if i.val < 286 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨54, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 289 then (if i.val < 288 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]) else (if i.val < 290 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 298 then (if i.val < 294 then (if i.val < 292 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else (if i.val < 293 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 296 then (if i.val < 295 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 297 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 301 then (if i.val < 299 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else (if i.val < 300 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)])) else (if i.val < 303 then (if i.val < 302 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 304 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 319 then (if i.val < 312 then (if i.val < 308 then (if i.val < 306 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 307 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 310 then (if i.val < 309 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 311 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 315 then (if i.val < 313 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 314 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 317 then (if i.val < 316 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 318 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 326 then (if i.val < 322 then (if i.val < 320 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 321 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])) else (if i.val < 324 then (if i.val < 323 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]) else (if i.val < 325 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 329 then (if i.val < 327 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 328 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)])) else (if i.val < 331 then (if i.val < 330 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]) else (if i.val < 332 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 389 then (if i.val < 361 then (if i.val < 347 then (if i.val < 340 then (if i.val < 336 then (if i.val < 334 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 335 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)])) else (if i.val < 338 then (if i.val < 337 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]) else (if i.val < 339 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 343 then (if i.val < 341 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 342 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)])) else (if i.val < 345 then (if i.val < 344 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]) else (if i.val < 346 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 354 then (if i.val < 350 then (if i.val < 348 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 349 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false)])) else (if i.val < 352 then (if i.val < 351 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)]) else (if i.val < 353 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 357 then (if i.val < 355 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 356 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, false)])) else (if i.val < 359 then (if i.val < 358 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]) else (if i.val < 360 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 375 then (if i.val < 368 then (if i.val < 364 then (if i.val < 362 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 363 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 366 then (if i.val < 365 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]) else (if i.val < 367 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 371 then (if i.val < 369 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 370 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 373 then (if i.val < 372 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 374 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 382 then (if i.val < 378 then (if i.val < 376 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 377 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 380 then (if i.val < 379 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 381 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 385 then (if i.val < 383 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else (if i.val < 384 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 387 then (if i.val < 386 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]) else (if i.val < 388 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 417 then (if i.val < 403 then (if i.val < 396 then (if i.val < 392 then (if i.val < 390 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 391 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 394 then (if i.val < 393 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 395 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 399 then (if i.val < 397 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 398 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 401 then (if i.val < 400 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 402 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 410 then (if i.val < 406 then (if i.val < 404 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 405 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])) else (if i.val < 408 then (if i.val < 407 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)]) else (if i.val < 409 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 413 then (if i.val < 411 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 412 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)])) else (if i.val < 415 then (if i.val < 414 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]) else (if i.val < 416 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 431 then (if i.val < 424 then (if i.val < 420 then (if i.val < 418 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else (if i.val < 419 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])) else (if i.val < 422 then (if i.val < 421 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)]) else (if i.val < 423 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 427 then (if i.val < 425 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else (if i.val < 426 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)])) else (if i.val < 429 then (if i.val < 428 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 430 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 438 then (if i.val < 434 then (if i.val < 432 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else (if i.val < 433 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)])) else (if i.val < 436 then (if i.val < 435 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 437 then [(⟨118, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 441 then (if i.val < 439 then [(⟨118, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 440 then [(⟨118, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨89, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 443 then (if i.val < 442 then [(⟨118, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨89, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]) else (if i.val < 444 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 667 then (if i.val < 556 then (if i.val < 500 then (if i.val < 472 then (if i.val < 458 then (if i.val < 451 then (if i.val < 448 then (if i.val < 446 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 447 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 449 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 450 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 454 then (if i.val < 452 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else (if i.val < 453 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])) else (if i.val < 456 then (if i.val < 455 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 457 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 465 then (if i.val < 461 then (if i.val < 459 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 460 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 463 then (if i.val < 462 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 464 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 468 then (if i.val < 466 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 467 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 470 then (if i.val < 469 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 471 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 486 then (if i.val < 479 then (if i.val < 475 then (if i.val < 473 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else (if i.val < 474 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, false)])) else (if i.val < 477 then (if i.val < 476 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 478 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 482 then (if i.val < 480 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 481 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])) else (if i.val < 484 then (if i.val < 483 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 485 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 493 then (if i.val < 489 then (if i.val < 487 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 488 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 491 then (if i.val < 490 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]) else (if i.val < 492 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 496 then (if i.val < 494 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else (if i.val < 495 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 498 then (if i.val < 497 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]) else (if i.val < 499 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 528 then (if i.val < 514 then (if i.val < 507 then (if i.val < 503 then (if i.val < 501 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)] else (if i.val < 502 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, false)])) else (if i.val < 505 then (if i.val < 504 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 506 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 510 then (if i.val < 508 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 509 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨26, of_decide_eq_true rfl⟩, false)])) else (if i.val < 512 then (if i.val < 511 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨60, of_decide_eq_true rfl⟩, false)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, false)]) else (if i.val < 513 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, false)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 521 then (if i.val < 517 then (if i.val < 515 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 516 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])) else (if i.val < 519 then (if i.val < 518 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]) else (if i.val < 520 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 524 then (if i.val < 522 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else (if i.val < 523 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 526 then (if i.val < 525 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 527 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 542 then (if i.val < 535 then (if i.val < 531 then (if i.val < 529 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 530 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])) else (if i.val < 533 then (if i.val < 532 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true), (⟨13, of_decide_eq_true rfl⟩, true)]) else (if i.val < 534 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 538 then (if i.val < 536 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 537 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])) else (if i.val < 540 then (if i.val < 539 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 541 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 549 then (if i.val < 545 then (if i.val < 543 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else (if i.val < 544 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)])) else (if i.val < 547 then (if i.val < 546 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 548 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 552 then (if i.val < 550 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 551 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 554 then (if i.val < 553 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]) else (if i.val < 555 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 611 then (if i.val < 583 then (if i.val < 569 then (if i.val < 562 then (if i.val < 559 then (if i.val < 557 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false)] else (if i.val < 558 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 560 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 561 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 565 then (if i.val < 563 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 564 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])) else (if i.val < 567 then (if i.val < 566 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 568 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 576 then (if i.val < 572 then (if i.val < 570 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 571 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 574 then (if i.val < 573 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]) else (if i.val < 575 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true), (⟨122, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 579 then (if i.val < 577 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 578 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 581 then (if i.val < 580 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]) else (if i.val < 582 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 597 then (if i.val < 590 then (if i.val < 586 then (if i.val < 584 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 585 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 588 then (if i.val < 587 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]) else (if i.val < 589 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 593 then (if i.val < 591 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else (if i.val < 592 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 595 then (if i.val < 594 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)]) else (if i.val < 596 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 604 then (if i.val < 600 then (if i.val < 598 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 599 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)])) else (if i.val < 602 then (if i.val < 601 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]) else (if i.val < 603 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 607 then (if i.val < 605 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 606 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 609 then (if i.val < 608 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 610 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 639 then (if i.val < 625 then (if i.val < 618 then (if i.val < 614 then (if i.val < 612 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else (if i.val < 613 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 616 then (if i.val < 615 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)]) else (if i.val < 617 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 621 then (if i.val < 619 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else (if i.val < 620 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)])) else (if i.val < 623 then (if i.val < 622 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 624 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 632 then (if i.val < 628 then (if i.val < 626 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else (if i.val < 627 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 630 then (if i.val < 629 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 631 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 635 then (if i.val < 633 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 634 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])) else (if i.val < 637 then (if i.val < 636 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 638 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 653 then (if i.val < 646 then (if i.val < 642 then (if i.val < 640 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else (if i.val < 641 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 644 then (if i.val < 643 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]) else (if i.val < 645 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 649 then (if i.val < 647 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else (if i.val < 648 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)])) else (if i.val < 651 then (if i.val < 650 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]) else (if i.val < 652 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 660 then (if i.val < 656 then (if i.val < 654 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 655 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 658 then (if i.val < 657 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]) else (if i.val < 659 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 663 then (if i.val < 661 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 662 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])) else (if i.val < 665 then (if i.val < 664 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 666 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 778 then (if i.val < 722 then (if i.val < 694 then (if i.val < 680 then (if i.val < 673 then (if i.val < 670 then (if i.val < 668 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 669 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)])) else (if i.val < 671 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 672 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 676 then (if i.val < 674 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 675 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 678 then (if i.val < 677 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)]) else (if i.val < 679 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 687 then (if i.val < 683 then (if i.val < 681 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else (if i.val < 682 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])) else (if i.val < 685 then (if i.val < 684 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false)]) else (if i.val < 686 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 690 then (if i.val < 688 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else (if i.val < 689 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)])) else (if i.val < 692 then (if i.val < 691 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 693 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 708 then (if i.val < 701 then (if i.val < 697 then (if i.val < 695 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 696 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)])) else (if i.val < 699 then (if i.val < 698 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 700 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 704 then (if i.val < 702 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 703 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 706 then (if i.val < 705 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]) else (if i.val < 707 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 715 then (if i.val < 711 then (if i.val < 709 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 710 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 713 then (if i.val < 712 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 714 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 718 then (if i.val < 716 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else (if i.val < 717 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 720 then (if i.val < 719 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 721 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 750 then (if i.val < 736 then (if i.val < 729 then (if i.val < 725 then (if i.val < 723 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 724 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 727 then (if i.val < 726 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 728 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 732 then (if i.val < 730 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 731 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)])) else (if i.val < 734 then (if i.val < 733 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]) else (if i.val < 735 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 743 then (if i.val < 739 then (if i.val < 737 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else (if i.val < 738 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])) else (if i.val < 741 then (if i.val < 740 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]) else (if i.val < 742 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 746 then (if i.val < 744 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 745 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])) else (if i.val < 748 then (if i.val < 747 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 749 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 764 then (if i.val < 757 then (if i.val < 753 then (if i.val < 751 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 752 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 755 then (if i.val < 754 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 756 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 760 then (if i.val < 758 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 759 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)])) else (if i.val < 762 then (if i.val < 761 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 763 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 771 then (if i.val < 767 then (if i.val < 765 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 766 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 769 then (if i.val < 768 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]) else (if i.val < 770 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 774 then (if i.val < 772 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else (if i.val < 773 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 776 then (if i.val < 775 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 777 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 834 then (if i.val < 806 then (if i.val < 792 then (if i.val < 785 then (if i.val < 781 then (if i.val < 779 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 780 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)])) else (if i.val < 783 then (if i.val < 782 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 784 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 788 then (if i.val < 786 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 787 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)])) else (if i.val < 790 then (if i.val < 789 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 791 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 799 then (if i.val < 795 then (if i.val < 793 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 794 then [(⟨52, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 797 then (if i.val < 796 then [(⟨103, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 798 then [(⟨81, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 802 then (if i.val < 800 then [(⟨19, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 801 then [(⟨107, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 804 then (if i.val < 803 then [(⟨105, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 805 then [(⟨117, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 820 then (if i.val < 813 then (if i.val < 809 then (if i.val < 807 then [(⟨127, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 808 then [(⟨96, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 811 then (if i.val < 810 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 812 then [(⟨90, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 816 then (if i.val < 814 then [(⟨89, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 815 then [(⟨77, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 818 then (if i.val < 817 then [(⟨121, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 819 then [(⟨132, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 827 then (if i.val < 823 then (if i.val < 821 then [(⟨29, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 822 then [(⟨41, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 825 then (if i.val < 824 then [(⟨102, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 826 then [(⟨79, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 830 then (if i.val < 828 then [(⟨88, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 829 then [(⟨38, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 832 then (if i.val < 831 then [(⟨124, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 833 then [(⟨122, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 862 then (if i.val < 848 then (if i.val < 841 then (if i.val < 837 then (if i.val < 835 then [(⟨98, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 836 then [(⟨21, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 839 then (if i.val < 838 then [(⟨2, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 840 then [(⟨4, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 844 then (if i.val < 842 then [(⟨52, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 843 then [(⟨101, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 846 then (if i.val < 845 then [(⟨73, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 847 then [(⟨119, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 855 then (if i.val < 851 then (if i.val < 849 then [(⟨107, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 850 then [(⟨36, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 853 then (if i.val < 852 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 854 then [(⟨118, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 858 then (if i.val < 856 then [(⟨96, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 857 then [(⟨23, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 860 then (if i.val < 859 then [(⟨22, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 861 then [(⟨24, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 876 then (if i.val < 869 then (if i.val < 865 then (if i.val < 863 then [(⟨77, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 864 then [(⟨78, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 867 then (if i.val < 866 then [(⟨123, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 868 then [(⟨72, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 872 then (if i.val < 870 then [(⟨41, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 871 then [(⟨57, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨102, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 874 then (if i.val < 873 then [(⟨91, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 875 then [(⟨108, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 883 then (if i.val < 879 then (if i.val < 877 then [(⟨38, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 878 then [(⟨69, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 881 then (if i.val < 880 then [(⟨112, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 882 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 886 then (if i.val < 884 then [(⟨21, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 885 then [(⟨2, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 888 then (if i.val < 887 then [(⟨4, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 889 then [(⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, true)]))))))))))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 135 3420 890 := (.reject ⟨888, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 2097152 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 135 3420 890 := (.reject ⟨99, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 2097152 128 cert4 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 135 3420 890 := (.reject ⟨100, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 2097280 2417851639229258349412352 cert6 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 135 3420 890 := (.reject ⟨397, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 2417851639229258351509632 4503599627370496 cert8 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 135 3420 890 := (.reject ⟨279, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 2417851643732857978880128 18014398509481984 cert10 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 135 3420 890 := (.reject ⟨285, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 2417851661747256488362112 19807040628566084398385987584 cert12 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 135 3420 890 := (.reject ⟨286, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 19809458480227831654874349696 20282409603651670423947251286016 cert14 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 135 3420 890 := (.reject ⟨398, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 20302219062131898255602125635712 36893488147419103232 cert16 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 135 3420 890 := (.reject ⟨308, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 20302219062168791743749544738944 309485009821345068724781056 cert18 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 135 3420 890 := (.reject ⟨400, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 20302528547178613088818269520000 1237940039285380274899124224 cert20 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 135 3420 890 := (.reject ⟨401, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 20303766487217898469093168644224 79228162514264337593543950336 cert22 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 135 3420 890 := (.reject ⟨402, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 20382994649732162806686712594560 649037107316853453566312041152512 cert24 = true := by
  decide +kernel
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 135 3420 890 := (.reject ⟨403, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 669420101966585616372998753747072 20769187434139310514121985316880384 cert26 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 135 3420 890 := (.reject ⟨404, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 21438607536105896130494984070627456 664613997892457936451903530140172288 cert28 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 135 3420 890 := (.reject ⟨309, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 686052605428563832582398514210799744 4194304 cert30 = true := by
  decide +kernel
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 135 3420 890 := (.reject ⟨103, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 686052605428563832582398514214994048 9671406556917033397649408 cert32 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 135 3420 890 := (.reject ⟨430, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 686052605438235239139315547612643456 72057594071482368 cert35 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 135 3420 890 := (.reject ⟨289, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 686052605438235239211373141650571392 274911461376 cert37 = true := by
  decide +kernel
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 135 3420 890 := (.reject ⟨182, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 686052605438235239211373416528478336 137472507904 cert39 = true := by
  decide +kernel
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 135 3420 890 := (.reject ⟨461, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 686052605438235239211373553967431808 1208925819614629208260608 cert41 = true := by
  decide +kernel
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 135 3420 890 := (.reject ⟨472, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 686052605439444165030988183142137984 9903520314283042199226548224 cert43 = true := by
  decide +kernel
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 135 3420 890 := (.reject ⟨432, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 686052615342964479314030382335131776 41943040 cert45 = true := by
  decide +kernel
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 135 3420 890 := (.reject ⟨485, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 686052615342964479314030382343520384 5070602400912917605986846375936 cert47 = true := by
  decide +kernel
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 135 3420 890 := (.reject ⟨542, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 686057685945365392231636369156341888 17213423616 cert49 = true := by
  decide +kernel
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 135 3420 890 := (.reject ⟨583, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 686057685945365392231636386336211072 144115188109410304 cert51 = true := by
  decide +kernel
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 135 3420 890 := (.reject ⟨292, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 686057685945365392375751574412066944 170141183460469231731687303715917660160 cert53 = true := by
  decide +kernel
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 135 3420 890 := (.reject ⟨622, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 170827241146414597124063055290296172672 2361183241434856161280 cert55 = true := by
  decide +kernel
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 135 3420 890 := (.reject ⟨351, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 170827241146414599485246296725118779520 33619968 cert57 = true := by
  decide +kernel
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 135 3420 890 := (.reject ⟨352, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 170827241146414599485246296725118845056 42535295865117307932921825929004580864 cert59 = true := by
  decide +kernel
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 135 3420 890 := (.reject ⟨353, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 213362537011531907418168122654089871488 2722258935367507707706996859454179246080 cert61 = true := by
  decide +kernel
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 135 3420 890 := (.reject ⟨623, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 2935621472379039615125164982108235563136 1298074214633706907132624115859456 cert63 = true := by
  decide +kernel
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 135 3420 890 := (.reject ⟨570, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 2935622770453254248832072114732317868160 166153499473114484112975882568597504 cert65 = true := by
  decide +kernel
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 135 3420 890 := (.reject ⟨477, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 2935788923952727363316185090614852911232 332306998946228968225951765103640576 cert67 = true := by
  decide +kernel
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 135 3420 890 := (.reject ⟨291, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 2936121230951673592284411042379922997376 36028797052518400 cert69 = true := by
  decide +kernel
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 135 3420 890 := (.reject ⟨614, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 2936121230951673592284447071176941961344 549789368320 cert71 = true := by
  decide +kernel
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 135 3420 890 := (.reject ⟨616, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 2936121230951673592284447071726697775232 83076749736557242056487941301075968 cert73 = true := by
  decide +kernel
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 135 3420 890 := (.reject ⟨889, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 2936204307701410149526503559667965296768 10141204801825835211973659197440 cert75 = true := by
  decide +kernel
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 135 3420 890 := (.reject ⟨533, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 2936204317842614951352338771641590939776 9444732965739324014592 cert78 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 135 3420 890 := (.reject ⟨108, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 2936204317842614960797071737380881367168 39614081257132168796805562368 cert80 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 135 3420 890 := (.reject ⟨361, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 2936204317882229042054203906177653342336 4328554496 cert82 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 135 3420 890 := (.reject ⟨363, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 2936204317882229042054203906181948309632 18446744073743138816 cert84 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 135 3420 890 := (.reject ⟨303, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 2936204317882229042072650650255657861248 570458112 cert86 = true := by
  decide +kernel
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 135 3420 890 := (.reject ⟨151, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 2936204317882229042072650650256194732160 2535301200456458802993439997952 cert88 = true := by
  decide +kernel
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 135 3420 890 := (.reject ⟨524, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 2936204320417530242529109453249601142912 73786976294871793664 cert90 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 135 3420 890 := (.reject ⟨528, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 2936204320417530242602896429544439349376 1361129467683753853853498429727106433024 cert92 = true := by
  decide +kernel
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 135 3420 890 := (.reject ⟨530, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512195200 33589248 cert94 = true := by
  decide +kernel
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 135 3420 890 := (.reject ⟨531, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512197248 33591296 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 135 3420 890 := (.reject ⟨434, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201344 81129797994599594549623545430036 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 135 3420 890 := (.reject ⟨26, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 4297333788101284096461006545289939589248 46813069175408271869039568784228372 cert114 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 135 3420 890 := (.reject ⟨821, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 4297333789368934696689235946786642794624 10910350201837939592952202689601500906580 cert120 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 135 3420 890 := (.reject ⟨620, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 15186369530838965527517223384603225561216 21314460367908762124503482161069851732 cert122 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 135 3420 890 := (.reject ⟨869, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 15186369530838965527517511614979377272960 21799385943307970423780190127418083673172 cert124 = true := by
  decide +kernel
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 135 3420 890 := (.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨1, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨15, of_decide_eq_true rfl⟩)
(.accept ⟨16, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨215, of_decide_eq_true rfl⟩)
(.accept ⟨216, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨233, of_decide_eq_true rfl⟩)
(.accept ⟨234, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨17, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨217, of_decide_eq_true rfl⟩)
(.accept ⟨235, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨10, of_decide_eq_true rfl⟩)
(.accept ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨26, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨227, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨245, of_decide_eq_true rfl⟩)
(.accept ⟨246, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨12, of_decide_eq_true rfl⟩)
(.accept ⟨27, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨247, of_decide_eq_true rfl⟩)))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨30, of_decide_eq_true rfl⟩)
(.accept ⟨31, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨251, of_decide_eq_true rfl⟩)
(.accept ⟨252, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨32, of_decide_eq_true rfl⟩)
(.accept ⟨253, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨40, of_decide_eq_true rfl⟩)
(.accept ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨261, of_decide_eq_true rfl⟩)
(.accept ⟨262, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨42, of_decide_eq_true rfl⟩)
(.accept ⟨263, of_decide_eq_true rfl⟩))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨294, of_decide_eq_true rfl⟩)))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨338, of_decide_eq_true rfl⟩)
(.accept ⟨339, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨353, of_decide_eq_true rfl⟩)
(.accept ⟨354, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨553, of_decide_eq_true rfl⟩)
(.accept ⟨554, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨568, of_decide_eq_true rfl⟩)
(.accept ⟨569, of_decide_eq_true rfl⟩))))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨656, of_decide_eq_true rfl⟩)
(.accept ⟨657, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨671, of_decide_eq_true rfl⟩)
(.accept ⟨672, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨731, of_decide_eq_true rfl⟩)
(.accept ⟨732, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨746, of_decide_eq_true rfl⟩)
(.accept ⟨747, of_decide_eq_true rfl⟩)))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨340, of_decide_eq_true rfl⟩)
(.accept ⟨355, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨555, of_decide_eq_true rfl⟩)
(.accept ⟨570, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨658, of_decide_eq_true rfl⟩)
(.accept ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨733, of_decide_eq_true rfl⟩)
(.accept ⟨748, of_decide_eq_true rfl⟩))))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨348, of_decide_eq_true rfl⟩)
(.accept ⟨349, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨363, of_decide_eq_true rfl⟩)
(.accept ⟨364, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨563, of_decide_eq_true rfl⟩)
(.accept ⟨564, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨578, of_decide_eq_true rfl⟩)
(.accept ⟨579, of_decide_eq_true rfl⟩))))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨666, of_decide_eq_true rfl⟩)
(.accept ⟨667, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨681, of_decide_eq_true rfl⟩)
(.accept ⟨682, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨741, of_decide_eq_true rfl⟩)
(.accept ⟨742, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨756, of_decide_eq_true rfl⟩)
(.accept ⟨757, of_decide_eq_true rfl⟩)))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨350, of_decide_eq_true rfl⟩)
(.accept ⟨365, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨565, of_decide_eq_true rfl⟩)
(.accept ⟨580, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨668, of_decide_eq_true rfl⟩)
(.accept ⟨683, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨743, of_decide_eq_true rfl⟩)
(.accept ⟨758, of_decide_eq_true rfl⟩))))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨368, of_decide_eq_true rfl⟩)
(.accept ⟨369, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨583, of_decide_eq_true rfl⟩)
(.accept ⟨584, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨686, of_decide_eq_true rfl⟩)
(.accept ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨761, of_decide_eq_true rfl⟩)
(.accept ⟨762, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨370, of_decide_eq_true rfl⟩)
(.accept ⟨585, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨688, of_decide_eq_true rfl⟩)
(.accept ⟨763, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨378, of_decide_eq_true rfl⟩)
(.accept ⟨379, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨593, of_decide_eq_true rfl⟩)
(.accept ⟨594, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨696, of_decide_eq_true rfl⟩)
(.accept ⟨697, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨771, of_decide_eq_true rfl⟩)
(.accept ⟨772, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨380, of_decide_eq_true rfl⟩)
(.accept ⟨595, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨698, of_decide_eq_true rfl⟩)
(.accept ⟨773, of_decide_eq_true rfl⟩)))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨294, of_decide_eq_true rfl⟩))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3, of_decide_eq_true rfl⟩)
(.accept ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨18, of_decide_eq_true rfl⟩)
(.accept ⟨19, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨218, of_decide_eq_true rfl⟩)
(.accept ⟨219, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨236, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨13, of_decide_eq_true rfl⟩)
(.accept ⟨14, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨28, of_decide_eq_true rfl⟩)
(.accept ⟨29, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨230, of_decide_eq_true rfl⟩)
(.accept ⟨231, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨248, of_decide_eq_true rfl⟩)
(.accept ⟨249, of_decide_eq_true rfl⟩))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨33, of_decide_eq_true rfl⟩)
(.accept ⟨34, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨254, of_decide_eq_true rfl⟩)
(.accept ⟨255, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.accept ⟨44, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨264, of_decide_eq_true rfl⟩)
(.accept ⟨265, of_decide_eq_true rfl⟩)))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨294, of_decide_eq_true rfl⟩)))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨341, of_decide_eq_true rfl⟩)
(.accept ⟨342, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨356, of_decide_eq_true rfl⟩)
(.accept ⟨357, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨556, of_decide_eq_true rfl⟩)
(.accept ⟨557, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨571, of_decide_eq_true rfl⟩)
(.accept ⟨572, of_decide_eq_true rfl⟩))))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨659, of_decide_eq_true rfl⟩)
(.accept ⟨660, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨674, of_decide_eq_true rfl⟩)
(.accept ⟨675, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨734, of_decide_eq_true rfl⟩)
(.accept ⟨735, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨749, of_decide_eq_true rfl⟩)
(.accept ⟨750, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨351, of_decide_eq_true rfl⟩)
(.accept ⟨352, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨366, of_decide_eq_true rfl⟩)
(.accept ⟨367, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨566, of_decide_eq_true rfl⟩)
(.accept ⟨567, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨581, of_decide_eq_true rfl⟩)
(.accept ⟨582, of_decide_eq_true rfl⟩))))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨669, of_decide_eq_true rfl⟩)
(.accept ⟨670, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨684, of_decide_eq_true rfl⟩)
(.accept ⟨685, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨744, of_decide_eq_true rfl⟩)
(.accept ⟨745, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨759, of_decide_eq_true rfl⟩)
(.accept ⟨760, of_decide_eq_true rfl⟩)))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨371, of_decide_eq_true rfl⟩)
(.accept ⟨372, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨586, of_decide_eq_true rfl⟩)
(.accept ⟨587, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨689, of_decide_eq_true rfl⟩)
(.accept ⟨690, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨764, of_decide_eq_true rfl⟩)
(.accept ⟨765, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨381, of_decide_eq_true rfl⟩)
(.accept ⟨382, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨596, of_decide_eq_true rfl⟩)
(.accept ⟨597, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨699, of_decide_eq_true rfl⟩)
(.accept ⟨700, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨774, of_decide_eq_true rfl⟩)
(.accept ⟨775, of_decide_eq_true rfl⟩))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨294, of_decide_eq_true rfl⟩)))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨972, of_decide_eq_true rfl⟩)
(.accept ⟨973, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨987, of_decide_eq_true rfl⟩)
(.accept ⟨988, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1187, of_decide_eq_true rfl⟩)
(.accept ⟨1188, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1202, of_decide_eq_true rfl⟩)
(.accept ⟨1203, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨974, of_decide_eq_true rfl⟩)
(.accept ⟨989, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1189, of_decide_eq_true rfl⟩)
(.accept ⟨1204, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨982, of_decide_eq_true rfl⟩)
(.accept ⟨983, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨997, of_decide_eq_true rfl⟩)
(.accept ⟨998, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1197, of_decide_eq_true rfl⟩)
(.accept ⟨1198, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1212, of_decide_eq_true rfl⟩)
(.accept ⟨1213, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨984, of_decide_eq_true rfl⟩)
(.accept ⟨999, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1199, of_decide_eq_true rfl⟩)
(.accept ⟨1214, of_decide_eq_true rfl⟩)))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1002, of_decide_eq_true rfl⟩)
(.accept ⟨1003, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1217, of_decide_eq_true rfl⟩)
(.accept ⟨1218, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1004, of_decide_eq_true rfl⟩)
(.accept ⟨1219, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1012, of_decide_eq_true rfl⟩)
(.accept ⟨1013, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1227, of_decide_eq_true rfl⟩)
(.accept ⟨1228, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1014, of_decide_eq_true rfl⟩)
(.accept ⟨1229, of_decide_eq_true rfl⟩))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨294, of_decide_eq_true rfl⟩)))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨975, of_decide_eq_true rfl⟩)
(.accept ⟨976, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨990, of_decide_eq_true rfl⟩)
(.accept ⟨991, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1190, of_decide_eq_true rfl⟩)
(.accept ⟨1191, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1205, of_decide_eq_true rfl⟩)
(.accept ⟨1206, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨985, of_decide_eq_true rfl⟩)
(.accept ⟨986, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1000, of_decide_eq_true rfl⟩)
(.accept ⟨1001, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1200, of_decide_eq_true rfl⟩)
(.accept ⟨1201, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1215, of_decide_eq_true rfl⟩)
(.accept ⟨1216, of_decide_eq_true rfl⟩))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1005, of_decide_eq_true rfl⟩)
(.accept ⟨1006, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1220, of_decide_eq_true rfl⟩)
(.accept ⟨1221, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1015, of_decide_eq_true rfl⟩)
(.accept ⟨1016, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1230, of_decide_eq_true rfl⟩)
(.accept ⟨1231, of_decide_eq_true rfl⟩)))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨294, of_decide_eq_true rfl⟩))))))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨384, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨75, of_decide_eq_true rfl⟩)
(.accept ⟨76, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨85, of_decide_eq_true rfl⟩)
(.accept ⟨86, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨413, of_decide_eq_true rfl⟩)
(.accept ⟨414, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨423, of_decide_eq_true rfl⟩)
(.accept ⟨424, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨77, of_decide_eq_true rfl⟩)
(.accept ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨88, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨415, of_decide_eq_true rfl⟩)
(.accept ⟨416, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨425, of_decide_eq_true rfl⟩)
(.accept ⟨426, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨79, of_decide_eq_true rfl⟩)
(.accept ⟨89, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨296, of_decide_eq_true rfl⟩)
(.accept ⟨300, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨417, of_decide_eq_true rfl⟩)
(.accept ⟨427, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨628, of_decide_eq_true rfl⟩)
(.accept ⟨630, of_decide_eq_true rfl⟩))))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1047, of_decide_eq_true rfl⟩)
(.accept ⟨1048, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1057, of_decide_eq_true rfl⟩)
(.accept ⟨1058, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1049, of_decide_eq_true rfl⟩)
(.accept ⟨1050, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1059, of_decide_eq_true rfl⟩)
(.accept ⟨1060, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1051, of_decide_eq_true rfl⟩)
(.accept ⟨1061, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1262, of_decide_eq_true rfl⟩)
(.accept ⟨1264, of_decide_eq_true rfl⟩)))))))
(.reject ⟨384, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨558, of_decide_eq_true rfl⟩))
(.reject ⟨553, of_decide_eq_true rfl⟩))
(.reject ⟨552, of_decide_eq_true rfl⟩)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 6244762898343190226942664901786013960062 cert163 = true := by
  decide +kernel
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 135 3420 890 := (.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨5, of_decide_eq_true rfl⟩)
(.accept ⟨6, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨21, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨223, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨240, of_decide_eq_true rfl⟩)
(.accept ⟨241, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨7, of_decide_eq_true rfl⟩)
(.accept ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨224, of_decide_eq_true rfl⟩)
(.accept ⟨242, of_decide_eq_true rfl⟩)))))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨35, of_decide_eq_true rfl⟩)
(.accept ⟨36, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨256, of_decide_eq_true rfl⟩)
(.accept ⟨257, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨37, of_decide_eq_true rfl⟩)
(.accept ⟨258, of_decide_eq_true rfl⟩))))
(.reject ⟨294, of_decide_eq_true rfl⟩)))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨344, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨358, of_decide_eq_true rfl⟩)
(.accept ⟨359, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨558, of_decide_eq_true rfl⟩)
(.accept ⟨559, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨573, of_decide_eq_true rfl⟩)
(.accept ⟨574, of_decide_eq_true rfl⟩))))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨661, of_decide_eq_true rfl⟩)
(.accept ⟨662, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨676, of_decide_eq_true rfl⟩)
(.accept ⟨677, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨736, of_decide_eq_true rfl⟩)
(.accept ⟨737, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨751, of_decide_eq_true rfl⟩)
(.accept ⟨752, of_decide_eq_true rfl⟩)))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨345, of_decide_eq_true rfl⟩)
(.accept ⟨360, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨560, of_decide_eq_true rfl⟩)
(.accept ⟨575, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨663, of_decide_eq_true rfl⟩)
(.accept ⟨678, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨738, of_decide_eq_true rfl⟩)
(.accept ⟨753, of_decide_eq_true rfl⟩))))))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨373, of_decide_eq_true rfl⟩)
(.accept ⟨374, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨588, of_decide_eq_true rfl⟩)
(.accept ⟨589, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨691, of_decide_eq_true rfl⟩)
(.accept ⟨692, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨766, of_decide_eq_true rfl⟩)
(.accept ⟨767, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨375, of_decide_eq_true rfl⟩)
(.accept ⟨590, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨693, of_decide_eq_true rfl⟩)
(.accept ⟨768, of_decide_eq_true rfl⟩)))))
(.reject ⟨294, of_decide_eq_true rfl⟩))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨8, of_decide_eq_true rfl⟩)
(.accept ⟨9, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨23, of_decide_eq_true rfl⟩)
(.accept ⟨24, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨226, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨243, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩))))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨38, of_decide_eq_true rfl⟩)
(.accept ⟨39, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨259, of_decide_eq_true rfl⟩)
(.accept ⟨260, of_decide_eq_true rfl⟩)))
(.reject ⟨294, of_decide_eq_true rfl⟩)))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨347, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨361, of_decide_eq_true rfl⟩)
(.accept ⟨362, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨561, of_decide_eq_true rfl⟩)
(.accept ⟨562, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨576, of_decide_eq_true rfl⟩)
(.accept ⟨577, of_decide_eq_true rfl⟩))))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨664, of_decide_eq_true rfl⟩)
(.accept ⟨665, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨679, of_decide_eq_true rfl⟩)
(.accept ⟨680, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨739, of_decide_eq_true rfl⟩)
(.accept ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨754, of_decide_eq_true rfl⟩)
(.accept ⟨755, of_decide_eq_true rfl⟩)))))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨376, of_decide_eq_true rfl⟩)
(.accept ⟨377, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨591, of_decide_eq_true rfl⟩)
(.accept ⟨592, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨694, of_decide_eq_true rfl⟩)
(.accept ⟨695, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨769, of_decide_eq_true rfl⟩)
(.accept ⟨770, of_decide_eq_true rfl⟩))))
(.reject ⟨294, of_decide_eq_true rfl⟩)))))))
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨81, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨90, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨418, of_decide_eq_true rfl⟩)
(.accept ⟨419, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨428, of_decide_eq_true rfl⟩)
(.accept ⟨429, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨82, of_decide_eq_true rfl⟩)
(.accept ⟨83, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨92, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨420, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨430, of_decide_eq_true rfl⟩)
(.accept ⟨431, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨84, of_decide_eq_true rfl⟩)
(.accept ⟨94, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨299, of_decide_eq_true rfl⟩)
(.accept ⟨303, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨422, of_decide_eq_true rfl⟩)
(.accept ⟨432, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨629, of_decide_eq_true rfl⟩)
(.accept ⟨631, of_decide_eq_true rfl⟩))))))))
(.reject ⟨558, of_decide_eq_true rfl⟩))
(.reject ⟨552, of_decide_eq_true rfl⟩)))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨977, of_decide_eq_true rfl⟩)
(.accept ⟨978, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨992, of_decide_eq_true rfl⟩)
(.accept ⟨993, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1052, of_decide_eq_true rfl⟩)
(.accept ⟨1053, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1062, of_decide_eq_true rfl⟩)
(.accept ⟨1063, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨979, of_decide_eq_true rfl⟩)
(.accept ⟨994, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1054, of_decide_eq_true rfl⟩)
(.accept ⟨1064, of_decide_eq_true rfl⟩)))))
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1192, of_decide_eq_true rfl⟩)
(.accept ⟨1193, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1207, of_decide_eq_true rfl⟩)
(.accept ⟨1208, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1194, of_decide_eq_true rfl⟩)
(.accept ⟨1209, of_decide_eq_true rfl⟩))))
(.reject ⟨551, of_decide_eq_true rfl⟩)))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨980, of_decide_eq_true rfl⟩)
(.accept ⟨981, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨995, of_decide_eq_true rfl⟩)
(.accept ⟨996, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1055, of_decide_eq_true rfl⟩)
(.accept ⟨1056, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1065, of_decide_eq_true rfl⟩)
(.accept ⟨1066, of_decide_eq_true rfl⟩))))
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1195, of_decide_eq_true rfl⟩)
(.accept ⟨1196, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1210, of_decide_eq_true rfl⟩)
(.accept ⟨1211, of_decide_eq_true rfl⟩)))
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1263, of_decide_eq_true rfl⟩)
(.accept ⟨1265, of_decide_eq_true rfl⟩))))))))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1007, of_decide_eq_true rfl⟩)
(.accept ⟨1008, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1222, of_decide_eq_true rfl⟩)
(.accept ⟨1223, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1009, of_decide_eq_true rfl⟩)
(.accept ⟨1224, of_decide_eq_true rfl⟩))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1010, of_decide_eq_true rfl⟩)
(.accept ⟨1011, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1225, of_decide_eq_true rfl⟩)
(.accept ⟨1226, of_decide_eq_true rfl⟩))))))
(.reject ⟨558, of_decide_eq_true rfl⟩))
(.reject ⟨294, of_decide_eq_true rfl⟩)))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨384, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨565, of_decide_eq_true rfl⟩))))))))
(.reject ⟨445, of_decide_eq_true rfl⟩))
(.reject ⟨278, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 36964441013937483514202015165799630706816 6244762898184733901914136226598926059390 cert164 = true := by
  decide +kernel
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 135 3420 890 := .split ⟨97, of_decide_eq_true rfl⟩ cert163 cert164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 6244762898184733901914136226598926059390 cert162 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 6244762898184733901914136226598926059390 36964441013937483514202015165799630706816 6244762898343190226942664901786013960062 ⟨97, of_decide_eq_true rfl⟩ cert163 cert164 (by decide +kernel) checked163 checked164
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 135 3420 890 := (.reject ⟨569, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612677023872 6244762898184733901914136226598791841662 cert165 = true := by
  decide +kernel
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 135 3420 890 := .split ⟨27, of_decide_eq_true rfl⟩ cert162 cert165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 6244762898184733901914136226598791841662 cert161 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 6244762898184733901914136226598791841662 36964441013779027189173486490612677023872 6244762898184733901914136226598926059390 ⟨27, of_decide_eq_true rfl⟩ cert162 cert165 (by decide +kernel) checked162 checked165
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 135 3420 890 := (.reject ⟨563, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 36964441338297580847600213273768563382400 6244762573666180243487409443442771265406 cert166 = true := by
  decide +kernel
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 135 3420 890 := .split ⟨108, of_decide_eq_true rfl⟩ cert161 cert166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 6244762573666180243487409443442771265406 cert160 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 6244762573666180243487409443442771265406 36964441338297580847600213273768563382400 6244762898184733901914136226598791841662 ⟨108, of_decide_eq_true rfl⟩ cert161 cert166 (by decide +kernel) checked161 checked166
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 135 3420 890 := (.reject ⟨393, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 36964441013779027793636396297927130159232 6244762573666179639024499636128183912318 cert167 = true := by
  decide +kernel
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 135 3420 890 := .split ⟨79, of_decide_eq_true rfl⟩ cert160 cert167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 6244762573666179639024499636128183912318 cert159 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 6244762573666179639024499636128183912318 36964441013779027793636396297927130159232 6244762573666180243487409443442771265406 ⟨79, of_decide_eq_true rfl⟩ cert160 cert167 (by decide +kernel) checked160 checked167
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 135 3420 890 := (.reject ⟨497, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 37645005747620904116100235705476079229056 5564197839824302712097750421264647489406 cert168 = true := by
  decide +kernel
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 135 3420 890 := .split ⟨129, of_decide_eq_true rfl⟩ cert159 cert168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 5564197839824302712097750421264647489406 cert158 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 5564197839824302712097750421264647489406 37645005747620904116100235705476079229056 6244762573666179639024499636128183912318 ⟨129, of_decide_eq_true rfl⟩ cert159 cert168 (by decide +kernel) checked159 checked168
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 135 3420 890 := (.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨379, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨380, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨498, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨561, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨95, of_decide_eq_true rfl⟩)
(.accept ⟨96, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨140, of_decide_eq_true rfl⟩)
(.accept ⟨141, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨433, of_decide_eq_true rfl⟩)
(.accept ⟨434, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨479, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨105, of_decide_eq_true rfl⟩)
(.accept ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨150, of_decide_eq_true rfl⟩)
(.accept ⟨151, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨488, of_decide_eq_true rfl⟩)
(.accept ⟨489, of_decide_eq_true rfl⟩))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨97, of_decide_eq_true rfl⟩)
(.accept ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨142, of_decide_eq_true rfl⟩)
(.accept ⟨143, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨435, of_decide_eq_true rfl⟩)
(.accept ⟨436, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨480, of_decide_eq_true rfl⟩)
(.accept ⟨481, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨107, of_decide_eq_true rfl⟩)
(.accept ⟨108, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨152, of_decide_eq_true rfl⟩)
(.accept ⟨153, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨490, of_decide_eq_true rfl⟩)
(.accept ⟨491, of_decide_eq_true rfl⟩))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.accept ⟨144, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨304, of_decide_eq_true rfl⟩)
(.accept ⟨317, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨437, of_decide_eq_true rfl⟩)
(.accept ⟨482, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨632, of_decide_eq_true rfl⟩)
(.accept ⟨641, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨109, of_decide_eq_true rfl⟩)
(.accept ⟨154, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨308, of_decide_eq_true rfl⟩)
(.accept ⟨321, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨447, of_decide_eq_true rfl⟩)
(.accept ⟨492, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨634, of_decide_eq_true rfl⟩)
(.accept ⟨643, of_decide_eq_true rfl⟩))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨381, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1067, of_decide_eq_true rfl⟩)
(.accept ⟨1068, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1112, of_decide_eq_true rfl⟩)
(.accept ⟨1113, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1077, of_decide_eq_true rfl⟩)
(.accept ⟨1078, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1122, of_decide_eq_true rfl⟩)
(.accept ⟨1123, of_decide_eq_true rfl⟩)))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1069, of_decide_eq_true rfl⟩)
(.accept ⟨1070, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1114, of_decide_eq_true rfl⟩)
(.accept ⟨1115, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1079, of_decide_eq_true rfl⟩)
(.accept ⟨1080, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1124, of_decide_eq_true rfl⟩)
(.accept ⟨1125, of_decide_eq_true rfl⟩)))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1071, of_decide_eq_true rfl⟩)
(.accept ⟨1116, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1266, of_decide_eq_true rfl⟩)
(.accept ⟨1278, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1081, of_decide_eq_true rfl⟩)
(.accept ⟨1126, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1270, of_decide_eq_true rfl⟩)
(.accept ⟨1282, of_decide_eq_true rfl⟩)))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.reject ⟨384, of_decide_eq_true rfl⟩))))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨100, of_decide_eq_true rfl⟩)
(.accept ⟨101, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨145, of_decide_eq_true rfl⟩)
(.accept ⟨146, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨438, of_decide_eq_true rfl⟩)
(.accept ⟨439, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨484, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨102, of_decide_eq_true rfl⟩)
(.accept ⟨103, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨147, of_decide_eq_true rfl⟩)
(.accept ⟨148, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨440, of_decide_eq_true rfl⟩)
(.accept ⟨441, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨486, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨104, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨307, of_decide_eq_true rfl⟩)
(.accept ⟨320, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨442, of_decide_eq_true rfl⟩)
(.accept ⟨487, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨633, of_decide_eq_true rfl⟩)
(.accept ⟨642, of_decide_eq_true rfl⟩))))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1072, of_decide_eq_true rfl⟩)
(.accept ⟨1073, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1117, of_decide_eq_true rfl⟩)
(.accept ⟨1118, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1074, of_decide_eq_true rfl⟩)
(.accept ⟨1075, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1119, of_decide_eq_true rfl⟩)
(.accept ⟨1120, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1076, of_decide_eq_true rfl⟩)
(.accept ⟨1121, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1269, of_decide_eq_true rfl⟩)
(.accept ⟨1281, of_decide_eq_true rfl⟩)))))))
(.reject ⟨384, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨565, of_decide_eq_true rfl⟩))))))))
(.reject ⟨445, of_decide_eq_true rfl⟩))
(.reject ⟨278, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩))))
(.reject ⟨558, of_decide_eq_true rfl⟩)))
(.reject ⟨382, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 36964441013779027264731350216526866225280 5564197839824302636539886695350324070270 cert169 = true := by
  decide +kernel
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 135 3420 890 := .split ⟨76, of_decide_eq_true rfl⟩ cert158 cert169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 5564197839824302636539886695350324070270 cert157 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 5564197839824302636539886695350324070270 36964441013779027264731350216526866225280 5564197839824302712097750421264647489406 ⟨76, of_decide_eq_true rfl⟩ cert158 cert169 (by decide +kernel) checked158 checked169
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 135 3420 890 := (.reject ⟨529, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 36964441013779027208062952422091123660928 5564197839824302617650420763871743215486 cert170 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 135 3420 890 := .split ⟨74, of_decide_eq_true rfl⟩ cert157 cert170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 5564197839824302617650420763871743215486 cert156 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 5564197839824302617650420763871743215486 36964441013779027208062952422091123660928 5564197839824302636539886695350324070270 ⟨74, of_decide_eq_true rfl⟩ cert157 cert170 (by decide +kernel) checked157 checked170
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 135 3420 890 := (.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨239, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨240, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨221, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨238, of_decide_eq_true rfl⟩)
(.accept ⟨239, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨297, of_decide_eq_true rfl⟩)
(.accept ⟨298, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨301, of_decide_eq_true rfl⟩)
(.accept ⟨302, of_decide_eq_true rfl⟩))))
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨232, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩))
(.reject ⟨553, of_decide_eq_true rfl⟩))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))))
(.reject ⟨569, of_decide_eq_true rfl⟩))
(.reject ⟨563, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.reject ⟨386, of_decide_eq_true rfl⟩))
(.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨379, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨380, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨498, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨561, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨305, of_decide_eq_true rfl⟩)
(.accept ⟨306, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨318, of_decide_eq_true rfl⟩)
(.accept ⟨319, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨309, of_decide_eq_true rfl⟩)
(.accept ⟨310, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨322, of_decide_eq_true rfl⟩)
(.accept ⟨323, of_decide_eq_true rfl⟩)))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨381, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨1267, of_decide_eq_true rfl⟩)
(.accept ⟨1268, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨1279, of_decide_eq_true rfl⟩)
(.accept ⟨1280, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨385, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨1283, of_decide_eq_true rfl⟩)
(.accept ⟨1284, of_decide_eq_true rfl⟩))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))))))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨242, of_decide_eq_true rfl⟩))
(.reject ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 36964441013779027189173486508204728850560 5564197839824302617650420746279557171070 cert171 = true := by
  decide +kernel
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 135 3420 890 := .split ⟨44, of_decide_eq_true rfl⟩ cert156 cert171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 5564197839824302617650420746279557171070 cert155 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 5564197839824302617650420746279557171070 36964441013779027189173486508204728850560 5564197839824302617650420763871743215486 ⟨44, of_decide_eq_true rfl⟩ cert156 cert171 (by decide +kernel) checked156 checked171
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 135 3420 890 := (.reject ⟨639, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 36975074837745306516156716947094785562752 5553564015858023290667190289797314414462 cert172 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 135 3420 890 := .split ⟨123, of_decide_eq_true rfl⟩ cert155 cert172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 5553564015858023290667190289797314414462 cert154 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 5553564015858023290667190289797314414462 36975074837745306516156716947094785562752 5564197839824302617650420746279557171070 ⟨123, of_decide_eq_true rfl⟩ cert155 cert172 (by decide +kernel) checked155 checked172
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 135 3420 890 := (.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨806, of_decide_eq_true rfl⟩)
(.accept ⟨807, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨821, of_decide_eq_true rfl⟩)
(.accept ⟨822, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨881, of_decide_eq_true rfl⟩)
(.accept ⟨882, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨896, of_decide_eq_true rfl⟩)
(.accept ⟨897, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨808, of_decide_eq_true rfl⟩)
(.accept ⟨823, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨883, of_decide_eq_true rfl⟩)
(.accept ⟨898, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨816, of_decide_eq_true rfl⟩)
(.accept ⟨817, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨831, of_decide_eq_true rfl⟩)
(.accept ⟨832, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨891, of_decide_eq_true rfl⟩)
(.accept ⟨892, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨906, of_decide_eq_true rfl⟩)
(.accept ⟨907, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨818, of_decide_eq_true rfl⟩)
(.accept ⟨833, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨893, of_decide_eq_true rfl⟩)
(.accept ⟨908, of_decide_eq_true rfl⟩)))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨836, of_decide_eq_true rfl⟩)
(.accept ⟨837, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨911, of_decide_eq_true rfl⟩)
(.accept ⟨912, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.accept ⟨838, of_decide_eq_true rfl⟩)
(.accept ⟨913, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨846, of_decide_eq_true rfl⟩)
(.accept ⟨847, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨921, of_decide_eq_true rfl⟩)
(.accept ⟨922, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.accept ⟨848, of_decide_eq_true rfl⟩)
(.accept ⟨923, of_decide_eq_true rfl⟩))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨294, of_decide_eq_true rfl⟩)))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨809, of_decide_eq_true rfl⟩)
(.accept ⟨810, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨824, of_decide_eq_true rfl⟩)
(.accept ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨884, of_decide_eq_true rfl⟩)
(.accept ⟨885, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨899, of_decide_eq_true rfl⟩)
(.accept ⟨900, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨819, of_decide_eq_true rfl⟩)
(.accept ⟨820, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨834, of_decide_eq_true rfl⟩)
(.accept ⟨835, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨894, of_decide_eq_true rfl⟩)
(.accept ⟨895, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨909, of_decide_eq_true rfl⟩)
(.accept ⟨910, of_decide_eq_true rfl⟩))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨839, of_decide_eq_true rfl⟩)
(.accept ⟨840, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨914, of_decide_eq_true rfl⟩)
(.accept ⟨915, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨849, of_decide_eq_true rfl⟩)
(.accept ⟨850, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨924, of_decide_eq_true rfl⟩)
(.accept ⟨925, of_decide_eq_true rfl⟩)))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨294, of_decide_eq_true rfl⟩))))))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨811, of_decide_eq_true rfl⟩)
(.accept ⟨812, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨826, of_decide_eq_true rfl⟩)
(.accept ⟨827, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨886, of_decide_eq_true rfl⟩)
(.accept ⟨887, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨901, of_decide_eq_true rfl⟩)
(.accept ⟨902, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨813, of_decide_eq_true rfl⟩)
(.accept ⟨828, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨888, of_decide_eq_true rfl⟩)
(.accept ⟨903, of_decide_eq_true rfl⟩)))))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨841, of_decide_eq_true rfl⟩)
(.accept ⟨842, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨916, of_decide_eq_true rfl⟩)
(.accept ⟨917, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.accept ⟨843, of_decide_eq_true rfl⟩)
(.accept ⟨918, of_decide_eq_true rfl⟩))))
(.reject ⟨294, of_decide_eq_true rfl⟩)))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨814, of_decide_eq_true rfl⟩)
(.accept ⟨815, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨829, of_decide_eq_true rfl⟩)
(.accept ⟨830, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨889, of_decide_eq_true rfl⟩)
(.accept ⟨890, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨904, of_decide_eq_true rfl⟩)
(.accept ⟨905, of_decide_eq_true rfl⟩))))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨844, of_decide_eq_true rfl⟩)
(.accept ⟨845, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨919, of_decide_eq_true rfl⟩)
(.accept ⟨920, of_decide_eq_true rfl⟩)))
(.reject ⟨294, of_decide_eq_true rfl⟩))))))
(.reject ⟨565, of_decide_eq_true rfl⟩))))))))
(.reject ⟨445, of_decide_eq_true rfl⟩))
(.reject ⟨278, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨529, of_decide_eq_true rfl⟩)))
(.reject ⟨244, of_decide_eq_true rfl⟩))))
(.reject ⟨569, of_decide_eq_true rfl⟩))
(.reject ⟨562, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 36967099469770597020919294104733103495296 5550905559866453458921382675676753725310 cert173 = true := by
  decide +kernel
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 135 3420 890 := .split ⟨121, of_decide_eq_true rfl⟩ cert154 cert173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 5550905559866453458921382675676753725310 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 5550905559866453458921382675676753725310 36967099469770597020919294104733103495296 5553564015858023290667190289797314414462 ⟨121, of_decide_eq_true rfl⟩ cert154 cert173 (by decide +kernel) checked154 checked173
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 135 3420 890 := (.reject ⟨655, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 37049511605509261805039330142470484859008 5465834968136218843055539023818811672446 cert174 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 135 3420 890 := .split ⟨126, of_decide_eq_true rfl⟩ cert153 cert174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 5465834968136218843055539023818811672446 cert152 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 5465834968136218843055539023818811672446 37049511605509261805039330142470484859008 5550905559866453458921382675676753725310 ⟨126, of_decide_eq_true rfl⟩ cert153 cert174 (by decide +kernel) checked153 checked174
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 135 3420 890 := (.reject ⟨573, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 36964443609927456456587300755860707416192 5465832371987789575641724758570647062398 cert175 = true := by
  decide +kernel
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 135 3420 890 := .split ⟨111, of_decide_eq_true rfl⟩ cert152 cert175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 5465832371987789575641724758570647062398 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 5465832371987789575641724758570647062398 36964443609927456456587300755860707416192 5465834968136218843055539023818811672446 ⟨111, of_decide_eq_true rfl⟩ cert152 cert175 (by decide +kernel) checked152 checked175
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 135 3420 890 := (.reject ⟨2, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806146 5465832371987789575641724758570647062396 cert176 = true := by
  decide +kernel
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 135 3420 890 := .split ⟨1, of_decide_eq_true rfl⟩ cert151 cert176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 5465832371987789575641724758570647062396 cert150 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 5465832371987789575641724758570647062396 36964441013779027189173486490612542806146 5465832371987789575641724758570647062398 ⟨1, of_decide_eq_true rfl⟩ cert151 cert176 (by decide +kernel) checked151 checked176
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 135 3420 890 := (.reject ⟨42, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806656 5465832371987789575641724758570647061884 cert177 = true := by
  decide +kernel
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 135 3420 890 := .split ⟨9, of_decide_eq_true rfl⟩ cert150 cert177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 5465832371987789575641724758570647061884 cert149 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 5465832371987789575641724758570647061884 36964441013779027189173486490612542806656 5465832371987789575641724758570647062396 ⟨9, of_decide_eq_true rfl⟩ cert150 cert177 (by decide +kernel) checked150 checked177
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 135 3420 890 := (.reject ⟨317, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 36964441013779027189468634395791895632000 5465832371987789575348885511158864971132 cert182 = true := by
  decide +kernel
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 135 3420 890 := (.reject ⟨318, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 36964441013779027189468636647591709317248 5465832372146323271629867270813320381820 cert185 = true := by
  decide +kernel
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 135 3420 890 := (.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨322, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨45, of_decide_eq_true rfl⟩)
(.accept ⟨46, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨266, of_decide_eq_true rfl⟩)
(.accept ⟨267, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨55, of_decide_eq_true rfl⟩)
(.accept ⟨56, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨276, of_decide_eq_true rfl⟩)
(.accept ⟨277, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨47, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨57, of_decide_eq_true rfl⟩)
(.accept ⟨278, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨50, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨271, of_decide_eq_true rfl⟩)
(.accept ⟨272, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨52, of_decide_eq_true rfl⟩)
(.accept ⟨273, of_decide_eq_true rfl⟩))))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨65, of_decide_eq_true rfl⟩)
(.accept ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨286, of_decide_eq_true rfl⟩)
(.accept ⟨287, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨288, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨383, of_decide_eq_true rfl⟩)
(.accept ⟨384, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨598, of_decide_eq_true rfl⟩)
(.accept ⟨599, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨701, of_decide_eq_true rfl⟩)
(.accept ⟨702, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨776, of_decide_eq_true rfl⟩)
(.accept ⟨777, of_decide_eq_true rfl⟩))))
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨393, of_decide_eq_true rfl⟩)
(.accept ⟨394, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨608, of_decide_eq_true rfl⟩)
(.accept ⟨609, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨711, of_decide_eq_true rfl⟩)
(.accept ⟨712, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨786, of_decide_eq_true rfl⟩)
(.accept ⟨787, of_decide_eq_true rfl⟩)))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨385, of_decide_eq_true rfl⟩)
(.accept ⟨600, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨703, of_decide_eq_true rfl⟩)
(.accept ⟨778, of_decide_eq_true rfl⟩)))
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨395, of_decide_eq_true rfl⟩)
(.accept ⟨610, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨713, of_decide_eq_true rfl⟩)
(.accept ⟨788, of_decide_eq_true rfl⟩))))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨388, of_decide_eq_true rfl⟩)
(.accept ⟨389, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨603, of_decide_eq_true rfl⟩)
(.accept ⟨604, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨706, of_decide_eq_true rfl⟩)
(.accept ⟨707, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨781, of_decide_eq_true rfl⟩)
(.accept ⟨782, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨390, of_decide_eq_true rfl⟩)
(.accept ⟨605, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨708, of_decide_eq_true rfl⟩)
(.accept ⟨783, of_decide_eq_true rfl⟩)))))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨403, of_decide_eq_true rfl⟩)
(.accept ⟨404, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨618, of_decide_eq_true rfl⟩)
(.accept ⟨619, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨721, of_decide_eq_true rfl⟩)
(.accept ⟨722, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨796, of_decide_eq_true rfl⟩)
(.accept ⟨797, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨405, of_decide_eq_true rfl⟩)
(.accept ⟨620, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨723, of_decide_eq_true rfl⟩)
(.accept ⟨798, of_decide_eq_true rfl⟩)))))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨48, of_decide_eq_true rfl⟩)
(.accept ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨269, of_decide_eq_true rfl⟩)
(.accept ⟨270, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨58, of_decide_eq_true rfl⟩)
(.accept ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨279, of_decide_eq_true rfl⟩)
(.accept ⟨280, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨53, of_decide_eq_true rfl⟩)
(.accept ⟨54, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨274, of_decide_eq_true rfl⟩)
(.accept ⟨275, of_decide_eq_true rfl⟩)))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨68, of_decide_eq_true rfl⟩)
(.accept ⟨69, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨289, of_decide_eq_true rfl⟩)
(.accept ⟨290, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨386, of_decide_eq_true rfl⟩)
(.accept ⟨387, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨601, of_decide_eq_true rfl⟩)
(.accept ⟨602, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨704, of_decide_eq_true rfl⟩)
(.accept ⟨705, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨779, of_decide_eq_true rfl⟩)
(.accept ⟨780, of_decide_eq_true rfl⟩))))
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨396, of_decide_eq_true rfl⟩)
(.accept ⟨397, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨611, of_decide_eq_true rfl⟩)
(.accept ⟨612, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨714, of_decide_eq_true rfl⟩)
(.accept ⟨715, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨789, of_decide_eq_true rfl⟩)
(.accept ⟨790, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨391, of_decide_eq_true rfl⟩)
(.accept ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨606, of_decide_eq_true rfl⟩)
(.accept ⟨607, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨709, of_decide_eq_true rfl⟩)
(.accept ⟨710, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨784, of_decide_eq_true rfl⟩)
(.accept ⟨785, of_decide_eq_true rfl⟩))))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨406, of_decide_eq_true rfl⟩)
(.accept ⟨407, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨621, of_decide_eq_true rfl⟩)
(.accept ⟨622, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨724, of_decide_eq_true rfl⟩)
(.accept ⟨725, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨799, of_decide_eq_true rfl⟩)
(.accept ⟨800, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨61, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨281, of_decide_eq_true rfl⟩)
(.accept ⟨282, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.accept ⟨283, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨70, of_decide_eq_true rfl⟩)
(.accept ⟨71, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨291, of_decide_eq_true rfl⟩)
(.accept ⟨292, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨72, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨398, of_decide_eq_true rfl⟩)
(.accept ⟨399, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨613, of_decide_eq_true rfl⟩)
(.accept ⟨614, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨716, of_decide_eq_true rfl⟩)
(.accept ⟨717, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨791, of_decide_eq_true rfl⟩)
(.accept ⟨792, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨400, of_decide_eq_true rfl⟩)
(.accept ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨718, of_decide_eq_true rfl⟩)
(.accept ⟨793, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨408, of_decide_eq_true rfl⟩)
(.accept ⟨409, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨623, of_decide_eq_true rfl⟩)
(.accept ⟨624, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨726, of_decide_eq_true rfl⟩)
(.accept ⟨727, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨801, of_decide_eq_true rfl⟩)
(.accept ⟨802, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨410, of_decide_eq_true rfl⟩)
(.accept ⟨625, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨728, of_decide_eq_true rfl⟩)
(.accept ⟨803, of_decide_eq_true rfl⟩)))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨63, of_decide_eq_true rfl⟩)
(.accept ⟨64, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨284, of_decide_eq_true rfl⟩)
(.accept ⟨285, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨73, of_decide_eq_true rfl⟩)
(.accept ⟨74, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨294, of_decide_eq_true rfl⟩)
(.accept ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨401, of_decide_eq_true rfl⟩)
(.accept ⟨402, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨616, of_decide_eq_true rfl⟩)
(.accept ⟨617, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨719, of_decide_eq_true rfl⟩)
(.accept ⟨720, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨794, of_decide_eq_true rfl⟩)
(.accept ⟨795, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨411, of_decide_eq_true rfl⟩)
(.accept ⟨412, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨626, of_decide_eq_true rfl⟩)
(.accept ⟨627, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨729, of_decide_eq_true rfl⟩)
(.accept ⟨730, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨804, of_decide_eq_true rfl⟩)
(.accept ⟨805, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))))))))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1017, of_decide_eq_true rfl⟩)
(.accept ⟨1018, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1232, of_decide_eq_true rfl⟩)
(.accept ⟨1233, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1027, of_decide_eq_true rfl⟩)
(.accept ⟨1028, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1242, of_decide_eq_true rfl⟩)
(.accept ⟨1243, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1019, of_decide_eq_true rfl⟩)
(.accept ⟨1234, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1029, of_decide_eq_true rfl⟩)
(.accept ⟨1244, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1022, of_decide_eq_true rfl⟩)
(.accept ⟨1023, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1237, of_decide_eq_true rfl⟩)
(.accept ⟨1238, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1024, of_decide_eq_true rfl⟩)
(.accept ⟨1239, of_decide_eq_true rfl⟩))))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1037, of_decide_eq_true rfl⟩)
(.accept ⟨1038, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1252, of_decide_eq_true rfl⟩)
(.accept ⟨1253, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1039, of_decide_eq_true rfl⟩)
(.accept ⟨1254, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1020, of_decide_eq_true rfl⟩)
(.accept ⟨1021, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1235, of_decide_eq_true rfl⟩)
(.accept ⟨1236, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1030, of_decide_eq_true rfl⟩)
(.accept ⟨1031, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1245, of_decide_eq_true rfl⟩)
(.accept ⟨1246, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1025, of_decide_eq_true rfl⟩)
(.accept ⟨1026, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1240, of_decide_eq_true rfl⟩)
(.accept ⟨1241, of_decide_eq_true rfl⟩)))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1040, of_decide_eq_true rfl⟩)
(.accept ⟨1041, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1255, of_decide_eq_true rfl⟩)
(.accept ⟨1256, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1032, of_decide_eq_true rfl⟩)
(.accept ⟨1033, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1247, of_decide_eq_true rfl⟩)
(.accept ⟨1248, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1034, of_decide_eq_true rfl⟩)
(.accept ⟨1249, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1042, of_decide_eq_true rfl⟩)
(.accept ⟨1043, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1257, of_decide_eq_true rfl⟩)
(.accept ⟨1258, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1044, of_decide_eq_true rfl⟩)
(.accept ⟨1259, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1035, of_decide_eq_true rfl⟩)
(.accept ⟨1036, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1250, of_decide_eq_true rfl⟩)
(.accept ⟨1251, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1045, of_decide_eq_true rfl⟩)
(.accept ⟨1046, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1260, of_decide_eq_true rfl⟩)
(.accept ⟨1261, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨384, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨569, of_decide_eq_true rfl⟩))
(.reject ⟨562, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨364, of_decide_eq_true rfl⟩)))
(.reject ⟨321, of_decide_eq_true rfl⟩))
(.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨379, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨380, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨498, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨561, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨448, of_decide_eq_true rfl⟩)
(.accept ⟨449, of_decide_eq_true rfl⟩)))
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨120, of_decide_eq_true rfl⟩)
(.accept ⟨121, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨458, of_decide_eq_true rfl⟩)
(.accept ⟨459, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨115, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨453, of_decide_eq_true rfl⟩)
(.accept ⟨454, of_decide_eq_true rfl⟩)))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨130, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨468, of_decide_eq_true rfl⟩)
(.accept ⟨469, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨112, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨450, of_decide_eq_true rfl⟩)
(.accept ⟨451, of_decide_eq_true rfl⟩)))
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨122, of_decide_eq_true rfl⟩)
(.accept ⟨123, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨460, of_decide_eq_true rfl⟩)
(.accept ⟨461, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨117, of_decide_eq_true rfl⟩)
(.accept ⟨118, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨455, of_decide_eq_true rfl⟩)
(.accept ⟨456, of_decide_eq_true rfl⟩)))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨132, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨470, of_decide_eq_true rfl⟩)
(.accept ⟨471, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨114, of_decide_eq_true rfl⟩)
(.accept ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨452, of_decide_eq_true rfl⟩)
(.accept ⟨635, of_decide_eq_true rfl⟩)))
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨124, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨462, of_decide_eq_true rfl⟩)
(.accept ⟨637, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨119, of_decide_eq_true rfl⟩)
(.accept ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨457, of_decide_eq_true rfl⟩)
(.accept ⟨636, of_decide_eq_true rfl⟩)))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨134, of_decide_eq_true rfl⟩)
(.accept ⟨315, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨472, of_decide_eq_true rfl⟩)
(.accept ⟨639, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨125, of_decide_eq_true rfl⟩)
(.accept ⟨126, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨464, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨135, of_decide_eq_true rfl⟩)
(.accept ⟨136, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨473, of_decide_eq_true rfl⟩)
(.accept ⟨474, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨127, of_decide_eq_true rfl⟩)
(.accept ⟨128, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨465, of_decide_eq_true rfl⟩)
(.accept ⟨466, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨137, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨475, of_decide_eq_true rfl⟩)
(.accept ⟨476, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨129, of_decide_eq_true rfl⟩)
(.accept ⟨314, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨467, of_decide_eq_true rfl⟩)
(.accept ⟨638, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨139, of_decide_eq_true rfl⟩)
(.accept ⟨316, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨477, of_decide_eq_true rfl⟩)
(.accept ⟨640, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))))))))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨381, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1082, of_decide_eq_true rfl⟩)
(.accept ⟨1083, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1092, of_decide_eq_true rfl⟩)
(.accept ⟨1093, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1087, of_decide_eq_true rfl⟩)
(.accept ⟨1088, of_decide_eq_true rfl⟩))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1102, of_decide_eq_true rfl⟩)
(.accept ⟨1103, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1084, of_decide_eq_true rfl⟩)
(.accept ⟨1085, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1094, of_decide_eq_true rfl⟩)
(.accept ⟨1095, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1089, of_decide_eq_true rfl⟩)
(.accept ⟨1090, of_decide_eq_true rfl⟩))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1104, of_decide_eq_true rfl⟩)
(.accept ⟨1105, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1086, of_decide_eq_true rfl⟩)
(.accept ⟨1271, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1096, of_decide_eq_true rfl⟩)
(.accept ⟨1273, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1091, of_decide_eq_true rfl⟩)
(.accept ⟨1272, of_decide_eq_true rfl⟩))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1106, of_decide_eq_true rfl⟩)
(.accept ⟨1275, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1097, of_decide_eq_true rfl⟩)
(.accept ⟨1098, of_decide_eq_true rfl⟩))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1107, of_decide_eq_true rfl⟩)
(.accept ⟨1108, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1099, of_decide_eq_true rfl⟩)
(.accept ⟨1100, of_decide_eq_true rfl⟩))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1109, of_decide_eq_true rfl⟩)
(.accept ⟨1110, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1101, of_decide_eq_true rfl⟩)
(.accept ⟨1274, of_decide_eq_true rfl⟩))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1111, of_decide_eq_true rfl⟩)
(.accept ⟨1276, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))))))))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨384, of_decide_eq_true rfl⟩))))
(.reject ⟨377, of_decide_eq_true rfl⟩))))))
(.reject ⟨558, of_decide_eq_true rfl⟩)))
(.reject ⟨382, of_decide_eq_true rfl⟩))))))
(.reject ⟨529, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨234, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨235, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨237, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨239, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨240, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨379, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨380, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨1277, of_decide_eq_true rfl⟩)))))
(.reject ⟨377, of_decide_eq_true rfl⟩)))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨0, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 36964441013779104560721091983858890512512 5479127248252524326520264270397107242364 cert189 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 135 3420 890 := (.reject ⟨574, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 36964443609927533828134906249107055122560 5479124652104095059106450005148942632316 cert190 = true := by
  decide +kernel
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 135 3420 890 := .split ⟨111, of_decide_eq_true rfl⟩ cert189 cert190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 36964441013779104560721091983858890512512 5479124652104095059106450005148942632316 cert188 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779104560721091983858890512512 5479124652104095059106450005148942632316 36964443609927533828134906249107055122560 5479127248252524326520264270397107242364 ⟨111, of_decide_eq_true rfl⟩ cert189 cert190 (by decide +kernel) checked189 checked190
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 135 3420 890 := (.reject ⟨639, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 36975074837745383887704322440341133269120 5468490828137815732123219548666699875708 cert191 = true := by
  decide +kernel
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 135 3420 890 := .split ⟨123, of_decide_eq_true rfl⟩ cert188 cert191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 36964441013779104560721091983858890512512 5468490828137815732123219548666699875708 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779104560721091983858890512512 5468490828137815732123219548666699875708 36975074837745383887704322440341133269120 5479124652104095059106450005148942632316 ⟨123, of_decide_eq_true rfl⟩ cert188 cert191 (by decide +kernel) checked188 checked191
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 135 3420 890 := (.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨322, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨851, of_decide_eq_true rfl⟩)
(.accept ⟨852, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨926, of_decide_eq_true rfl⟩)
(.accept ⟨927, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.accept ⟨853, of_decide_eq_true rfl⟩)
(.accept ⟨928, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨856, of_decide_eq_true rfl⟩)
(.accept ⟨857, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨931, of_decide_eq_true rfl⟩)
(.accept ⟨932, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.accept ⟨858, of_decide_eq_true rfl⟩)
(.accept ⟨933, of_decide_eq_true rfl⟩))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨854, of_decide_eq_true rfl⟩)
(.accept ⟨855, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨929, of_decide_eq_true rfl⟩)
(.accept ⟨930, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨859, of_decide_eq_true rfl⟩)
(.accept ⟨860, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨934, of_decide_eq_true rfl⟩)
(.accept ⟨935, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩))))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨861, of_decide_eq_true rfl⟩)
(.accept ⟨862, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨863, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨866, of_decide_eq_true rfl⟩)
(.accept ⟨867, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨868, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨871, of_decide_eq_true rfl⟩)
(.accept ⟨872, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨873, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨876, of_decide_eq_true rfl⟩)
(.accept ⟨877, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨878, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨936, of_decide_eq_true rfl⟩)
(.accept ⟨937, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨938, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨941, of_decide_eq_true rfl⟩)
(.accept ⟨942, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨943, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨946, of_decide_eq_true rfl⟩)
(.accept ⟨947, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨948, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨951, of_decide_eq_true rfl⟩)
(.accept ⟨952, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨953, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨864, of_decide_eq_true rfl⟩)
(.accept ⟨865, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨869, of_decide_eq_true rfl⟩)
(.accept ⟨870, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨874, of_decide_eq_true rfl⟩)
(.accept ⟨875, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨879, of_decide_eq_true rfl⟩)
(.accept ⟨880, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨939, of_decide_eq_true rfl⟩)
(.accept ⟨940, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨944, of_decide_eq_true rfl⟩)
(.accept ⟨945, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨949, of_decide_eq_true rfl⟩)
(.accept ⟨950, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨954, of_decide_eq_true rfl⟩)
(.accept ⟨955, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨569, of_decide_eq_true rfl⟩))
(.reject ⟨562, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩)))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 36967099469770674392466899597979451201664 5465832372146245900377411934546139186556 cert192 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 135 3420 890 := .split ⟨121, of_decide_eq_true rfl⟩ cert187 cert192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 36964441013779104560721091983858890512512 5465832372146245900377411934546139186556 cert186 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779104560721091983858890512512 5465832372146245900377411934546139186556 36967099469770674392466899597979451201664 5468490828137815732123219548666699875708 ⟨121, of_decide_eq_true rfl⟩ cert187 cert192 (by decide +kernel) checked187 checked192
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 135 3420 890 := .split ⟨86, of_decide_eq_true rfl⟩ cert185 cert186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 36964441013779027189468636647591709317248 5465832372146245900377411934546139186556 cert184 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189468636647591709317248 5465832372146245900377411934546139186556 36964441013779104560721091983858890512512 5465832372146323271629867270813320381820 ⟨86, of_decide_eq_true rfl⟩ cert185 cert186 (by decide +kernel) checked185 checked186
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 135 3420 890 := (.reject ⟨278, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 36964441013937483514497165322778797217920 5465832371987789575348883259359051285884 cert193 = true := by
  decide +kernel
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 135 3420 890 := .split ⟨97, of_decide_eq_true rfl⟩ cert184 cert193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 36964441013779027189468636647591709317248 5465832371987789575348883259359051285884 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189468636647591709317248 5465832371987789575348883259359051285884 36964441013937483514497165322778797217920 5465832372146245900377411934546139186556 ⟨97, of_decide_eq_true rfl⟩ cert184 cert193 (by decide +kernel) checked184 checked193
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 135 3420 890 := .split ⟨51, of_decide_eq_true rfl⟩ cert182 cert183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 36964441013779027189468634395791895632000 5465832371987789575348883259359051285884 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189468634395791895632000 5465832371987789575348883259359051285884 36964441013779027189468636647591709317248 5465832371987789575348885511158864971132 ⟨51, of_decide_eq_true rfl⟩ cert182 cert183 (by decide +kernel) checked182 checked183
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 135 3420 890 := (.reject ⟨316, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 36964441013779027189470940238801109325952 5465832371987789575346577416349837591932 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 135 3420 890 := .split ⟨61, of_decide_eq_true rfl⟩ cert181 cert194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 36964441013779027189468634395791895632000 5465832371987789575346577416349837591932 cert180 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189468634395791895632000 5465832371987789575346577416349837591932 36964441013779027189470940238801109325952 5465832371987789575348883259359051285884 ⟨61, of_decide_eq_true rfl⟩ cert181 cert194 (by decide +kernel) checked181 checked194
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 135 3420 890 := (.reject ⟨257, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 36964441013779027189468634958741849053312 5465832371987789575346576853399884170620 cert195 = true := by
  decide +kernel
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 135 3420 890 := .split ⟨49, of_decide_eq_true rfl⟩ cert180 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 36964441013779027189468634395791895632000 5465832371987789575346576853399884170620 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189468634395791895632000 5465832371987789575346576853399884170620 36964441013779027189468634958741849053312 5465832371987789575346577416349837591932 ⟨49, of_decide_eq_true rfl⟩ cert180 cert195 (by decide +kernel) checked180 checked195
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 135 3420 890 := (.reject ⟨313, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 36964441013779027189468634395800485566592 5465832371987789575346576853391294236028 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 135 3420 890 := .split ⟨33, of_decide_eq_true rfl⟩ cert179 cert196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 36964441013779027189468634395791895632000 5465832371987789575346576853391294236028 cert178 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189468634395791895632000 5465832371987789575346576853391294236028 36964441013779027189468634395800485566592 5465832371987789575346576853399884170620 ⟨33, of_decide_eq_true rfl⟩ cert179 cert196 (by decide +kernel) checked179 checked196
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 135 3420 890 := .split ⟨68, of_decide_eq_true rfl⟩ cert149 cert178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 5465832371987789575346576853391294236028 cert148 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 5465832371987789575346576853391294236028 36964441013779027189468634395791895632000 5465832371987789575641724758570647061884 ⟨68, of_decide_eq_true rfl⟩ cert149 cert178 (by decide +kernel) checked149 checked178
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 135 3420 890 := (.reject ⟨350, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542937216 5465832371987789575346576853391294104956 cert197 = true := by
  decide +kernel
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 135 3420 890 := .split ⟨17, of_decide_eq_true rfl⟩ cert148 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 5465832371987789575346576853391294104956 cert147 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 5465832371987789575346576853391294104956 36964441013779027189173486490612542937216 5465832371987789575346576853391294236028 ⟨17, of_decide_eq_true rfl⟩ cert148 cert197 (by decide +kernel) checked148 checked197
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 135 3420 890 := (.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨666, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨667, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨669, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨670, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨671, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨639, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨956, of_decide_eq_true rfl⟩)
(.accept ⟨958, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨961, of_decide_eq_true rfl⟩)
(.accept ⟨962, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨957, of_decide_eq_true rfl⟩)
(.accept ⟨959, of_decide_eq_true rfl⟩))
(.reject ⟨553, of_decide_eq_true rfl⟩))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨42, of_decide_eq_true rfl⟩))
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨317, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨318, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨322, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨960, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩)))))
(.reject ⟨321, of_decide_eq_true rfl⟩))))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩)))
(.reject ⟨569, of_decide_eq_true rfl⟩))
(.reject ⟨563, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.reject ⟨72, of_decide_eq_true rfl⟩))
(.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨379, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨380, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨498, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨561, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨668, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨964, of_decide_eq_true rfl⟩)
(.accept ⟨965, of_decide_eq_true rfl⟩))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.reject ⟨573, of_decide_eq_true rfl⟩)))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨42, of_decide_eq_true rfl⟩))
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨317, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨318, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨354, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨963, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))))))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩)))))
(.reject ⟨558, of_decide_eq_true rfl⟩))))))))))))))))))
(.reject ⟨664, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.reject ⟨388, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 42408958884514042604587480209520834189440 21314501252774159932583134483002721660 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 135 3420 890 := .split ⟨132, of_decide_eq_true rfl⟩ cert147 cert198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314501252774159932583134483002721660 cert146 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314501252774159932583134483002721660 42408958884514042604587480209520834189440 5465832371987789575346576853391294104956 ⟨132, of_decide_eq_true rfl⟩ cert147 cert198 (by decide +kernel) checked147 checked198
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 135 3420 890 := (.reject ⟨138, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612609915008 21314501252774159932583134482935612796 cert199 = true := by
  decide +kernel
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 135 3420 890 := .split ⟨26, of_decide_eq_true rfl⟩ cert146 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314501252774159932583134482935612796 cert145 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314501252774159932583134482935612796 36964441013779027189173486490612609915008 21314501252774159932583134483002721660 ⟨26, of_decide_eq_true rfl⟩ cert146 cert199 (by decide +kernel) checked146 checked199
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 135 3420 890 := (.reject ⟨19, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806176 21314501252774159932583134482935612764 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 135 3420 890 := .split ⟨5, of_decide_eq_true rfl⟩ cert145 cert200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314501252774159932583134482935612764 cert144 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314501252774159932583134482935612764 36964441013779027189173486490612542806176 21314501252774159932583134482935612796 ⟨5, of_decide_eq_true rfl⟩ cert145 cert200 (by decide +kernel) checked145 checked200
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 135 3420 890 := (.reject ⟨466, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 36964441013779646159193129180749992368256 21314501252155189912940444345486050652 cert201 = true := by
  decide +kernel
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 135 3420 890 := .split ⟨89, of_decide_eq_true rfl⟩ cert144 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189912940444345486050652 cert143 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189912940444345486050652 36964441013779646159193129180749992368256 21314501252774159932583134482935612764 ⟨89, of_decide_eq_true rfl⟩ cert144 cert201 (by decide +kernel) checked144 checked201
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 135 3420 890 := (.reject ⟨283, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 36964441013779027189173495497811797547136 21314501252155189912931437146231309660 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 135 3420 890 := .split ⟨53, of_decide_eq_true rfl⟩ cert143 cert202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189912931437146231309660 cert142 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189912931437146231309660 36964441013779027189173495497811797547136 21314501252155189912940444345486050652 ⟨53, of_decide_eq_true rfl⟩ cert143 cert202 (by decide +kernel) checked143 checked202
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 135 3420 890 := (.reject ⟨214, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 36964441013779027189174639412117149653120 21314501252155189911778515641624462684 cert203 = true := by
  decide +kernel
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 135 3420 890 := .split ⟨60, of_decide_eq_true rfl⟩ cert142 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189911778515641624462684 cert141 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189911778515641624462684 36964441013779027189174639412117149653120 21314501252155189912931437146231309660 ⟨60, of_decide_eq_true rfl⟩ cert142 cert203 (by decide +kernel) checked142 checked203
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 135 3420 890 := (.reject ⟨28, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806400 21314501252155189911778515641624462428 cert204 = true := by
  decide +kernel
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 135 3420 890 := .split ⟨8, of_decide_eq_true rfl⟩ cert141 cert204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189911778515641624462428 cert140 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189911778515641624462428 36964441013779027189173486490612542806400 21314501252155189911778515641624462684 ⟨8, of_decide_eq_true rfl⟩ cert141 cert204 (by decide +kernel) checked141 checked204
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 135 3420 890 := (.reject ⟨48, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559583360 21314501252155189911778515641607709788 cert207 = true := by
  decide +kernel
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 135 3420 890 := (.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1301, of_decide_eq_true rfl⟩)
(.accept ⟨1302, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1311, of_decide_eq_true rfl⟩)
(.accept ⟨1312, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1501, of_decide_eq_true rfl⟩)
(.accept ⟨1502, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1511, of_decide_eq_true rfl⟩)
(.accept ⟨1512, of_decide_eq_true rfl⟩))))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1613, of_decide_eq_true rfl⟩)
(.accept ⟨1614, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1623, of_decide_eq_true rfl⟩)
(.accept ⟨1624, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1813, of_decide_eq_true rfl⟩)
(.accept ⟨1814, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1823, of_decide_eq_true rfl⟩)
(.accept ⟨1824, of_decide_eq_true rfl⟩)))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1303, of_decide_eq_true rfl⟩)
(.accept ⟨1313, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1503, of_decide_eq_true rfl⟩)
(.accept ⟨1513, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1615, of_decide_eq_true rfl⟩)
(.accept ⟨1625, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1815, of_decide_eq_true rfl⟩)
(.accept ⟨1825, of_decide_eq_true rfl⟩))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1411, of_decide_eq_true rfl⟩)
(.accept ⟨1412, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1421, of_decide_eq_true rfl⟩)
(.accept ⟨1422, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1563, of_decide_eq_true rfl⟩)
(.accept ⟨1564, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1573, of_decide_eq_true rfl⟩)
(.accept ⟨1574, of_decide_eq_true rfl⟩))))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1723, of_decide_eq_true rfl⟩)
(.accept ⟨1724, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1733, of_decide_eq_true rfl⟩)
(.accept ⟨1734, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1875, of_decide_eq_true rfl⟩)
(.accept ⟨1876, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1885, of_decide_eq_true rfl⟩)
(.accept ⟨1886, of_decide_eq_true rfl⟩)))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1413, of_decide_eq_true rfl⟩)
(.accept ⟨1423, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1565, of_decide_eq_true rfl⟩)
(.accept ⟨1575, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1725, of_decide_eq_true rfl⟩)
(.accept ⟨1735, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1877, of_decide_eq_true rfl⟩)
(.accept ⟨1887, of_decide_eq_true rfl⟩))))))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1304, of_decide_eq_true rfl⟩)
(.accept ⟨1305, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1314, of_decide_eq_true rfl⟩)
(.accept ⟨1315, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1504, of_decide_eq_true rfl⟩)
(.accept ⟨1505, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1514, of_decide_eq_true rfl⟩)
(.accept ⟨1515, of_decide_eq_true rfl⟩))))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1616, of_decide_eq_true rfl⟩)
(.accept ⟨1617, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1626, of_decide_eq_true rfl⟩)
(.accept ⟨1627, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1816, of_decide_eq_true rfl⟩)
(.accept ⟨1817, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1826, of_decide_eq_true rfl⟩)
(.accept ⟨1827, of_decide_eq_true rfl⟩)))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1414, of_decide_eq_true rfl⟩)
(.accept ⟨1415, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1424, of_decide_eq_true rfl⟩)
(.accept ⟨1425, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1566, of_decide_eq_true rfl⟩)
(.accept ⟨1567, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1576, of_decide_eq_true rfl⟩)
(.accept ⟨1577, of_decide_eq_true rfl⟩))))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1726, of_decide_eq_true rfl⟩)
(.accept ⟨1727, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1736, of_decide_eq_true rfl⟩)
(.accept ⟨1737, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1878, of_decide_eq_true rfl⟩)
(.accept ⟨1879, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1888, of_decide_eq_true rfl⟩)
(.accept ⟨1889, of_decide_eq_true rfl⟩))))))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1351, of_decide_eq_true rfl⟩)
(.accept ⟨1352, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1663, of_decide_eq_true rfl⟩)
(.accept ⟨1664, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1451, of_decide_eq_true rfl⟩)
(.accept ⟨1452, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1763, of_decide_eq_true rfl⟩)
(.accept ⟨1764, of_decide_eq_true rfl⟩)))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1353, of_decide_eq_true rfl⟩)
(.accept ⟨1354, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1665, of_decide_eq_true rfl⟩)
(.accept ⟨1666, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1453, of_decide_eq_true rfl⟩)
(.accept ⟨1454, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1765, of_decide_eq_true rfl⟩)
(.accept ⟨1766, of_decide_eq_true rfl⟩)))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1355, of_decide_eq_true rfl⟩)
(.accept ⟨1551, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1667, of_decide_eq_true rfl⟩)
(.accept ⟨1863, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1455, of_decide_eq_true rfl⟩)
(.accept ⟨1603, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1767, of_decide_eq_true rfl⟩)
(.accept ⟨1915, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨558, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨130, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1925, of_decide_eq_true rfl⟩)
(.accept ⟨1926, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1995, of_decide_eq_true rfl⟩)
(.accept ⟨1996, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1927, of_decide_eq_true rfl⟩)
(.accept ⟨1997, of_decide_eq_true rfl⟩))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1965, of_decide_eq_true rfl⟩)
(.accept ⟨1966, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2035, of_decide_eq_true rfl⟩)
(.accept ⟨2036, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1967, of_decide_eq_true rfl⟩)
(.accept ⟨2037, of_decide_eq_true rfl⟩))))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1928, of_decide_eq_true rfl⟩)
(.accept ⟨1929, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1998, of_decide_eq_true rfl⟩)
(.accept ⟨1999, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1968, of_decide_eq_true rfl⟩)
(.accept ⟨1969, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2038, of_decide_eq_true rfl⟩)
(.accept ⟨2039, of_decide_eq_true rfl⟩))))))))
(.reject ⟨552, of_decide_eq_true rfl⟩)))))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1306, of_decide_eq_true rfl⟩)
(.accept ⟨1307, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1316, of_decide_eq_true rfl⟩)
(.accept ⟨1317, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1416, of_decide_eq_true rfl⟩)
(.accept ⟨1417, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1426, of_decide_eq_true rfl⟩)
(.accept ⟨1427, of_decide_eq_true rfl⟩))))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1506, of_decide_eq_true rfl⟩)
(.accept ⟨1507, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1516, of_decide_eq_true rfl⟩)
(.accept ⟨1517, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1568, of_decide_eq_true rfl⟩)
(.accept ⟨1569, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1578, of_decide_eq_true rfl⟩)
(.accept ⟨1579, of_decide_eq_true rfl⟩)))))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1618, of_decide_eq_true rfl⟩)
(.accept ⟨1619, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1628, of_decide_eq_true rfl⟩)
(.accept ⟨1629, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1728, of_decide_eq_true rfl⟩)
(.accept ⟨1729, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1738, of_decide_eq_true rfl⟩)
(.accept ⟨1739, of_decide_eq_true rfl⟩))))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1818, of_decide_eq_true rfl⟩)
(.accept ⟨1819, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1828, of_decide_eq_true rfl⟩)
(.accept ⟨1829, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1880, of_decide_eq_true rfl⟩)
(.accept ⟨1881, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1890, of_decide_eq_true rfl⟩)
(.accept ⟨1891, of_decide_eq_true rfl⟩))))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1308, of_decide_eq_true rfl⟩)
(.accept ⟨1318, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1418, of_decide_eq_true rfl⟩)
(.accept ⟨1428, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1508, of_decide_eq_true rfl⟩)
(.accept ⟨1518, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1570, of_decide_eq_true rfl⟩)
(.accept ⟨1580, of_decide_eq_true rfl⟩))))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1620, of_decide_eq_true rfl⟩)
(.accept ⟨1630, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1730, of_decide_eq_true rfl⟩)
(.accept ⟨1740, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1820, of_decide_eq_true rfl⟩)
(.accept ⟨1830, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1882, of_decide_eq_true rfl⟩)
(.accept ⟨1892, of_decide_eq_true rfl⟩)))))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1309, of_decide_eq_true rfl⟩)
(.accept ⟨1310, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1319, of_decide_eq_true rfl⟩)
(.accept ⟨1320, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1419, of_decide_eq_true rfl⟩)
(.accept ⟨1420, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1429, of_decide_eq_true rfl⟩)
(.accept ⟨1430, of_decide_eq_true rfl⟩))))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1509, of_decide_eq_true rfl⟩)
(.accept ⟨1510, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1519, of_decide_eq_true rfl⟩)
(.accept ⟨1520, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1571, of_decide_eq_true rfl⟩)
(.accept ⟨1572, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1581, of_decide_eq_true rfl⟩)
(.accept ⟨1582, of_decide_eq_true rfl⟩)))))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1621, of_decide_eq_true rfl⟩)
(.accept ⟨1622, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1631, of_decide_eq_true rfl⟩)
(.accept ⟨1632, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1731, of_decide_eq_true rfl⟩)
(.accept ⟨1732, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1741, of_decide_eq_true rfl⟩)
(.accept ⟨1742, of_decide_eq_true rfl⟩))))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1821, of_decide_eq_true rfl⟩)
(.accept ⟨1822, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1831, of_decide_eq_true rfl⟩)
(.accept ⟨1832, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1883, of_decide_eq_true rfl⟩)
(.accept ⟨1884, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1893, of_decide_eq_true rfl⟩)
(.accept ⟨1894, of_decide_eq_true rfl⟩)))))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1356, of_decide_eq_true rfl⟩)
(.accept ⟨1357, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1456, of_decide_eq_true rfl⟩)
(.accept ⟨1457, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1668, of_decide_eq_true rfl⟩)
(.accept ⟨1669, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1768, of_decide_eq_true rfl⟩)
(.accept ⟨1769, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1358, of_decide_eq_true rfl⟩)
(.accept ⟨1359, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1458, of_decide_eq_true rfl⟩)
(.accept ⟨1459, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1670, of_decide_eq_true rfl⟩)
(.accept ⟨1671, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1770, of_decide_eq_true rfl⟩)
(.accept ⟨1771, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨1360, of_decide_eq_true rfl⟩)
(.accept ⟨1460, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨1552, of_decide_eq_true rfl⟩)
(.accept ⟨1604, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨1672, of_decide_eq_true rfl⟩)
(.accept ⟨1772, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨1864, of_decide_eq_true rfl⟩)
(.accept ⟨1916, of_decide_eq_true rfl⟩))))))))
(.reject ⟨558, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨130, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1930, of_decide_eq_true rfl⟩)
(.accept ⟨1931, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1970, of_decide_eq_true rfl⟩)
(.accept ⟨1971, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2000, of_decide_eq_true rfl⟩)
(.accept ⟨2001, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2040, of_decide_eq_true rfl⟩)
(.accept ⟨2041, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨1932, of_decide_eq_true rfl⟩)
(.accept ⟨1972, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2002, of_decide_eq_true rfl⟩)
(.accept ⟨2042, of_decide_eq_true rfl⟩)))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1933, of_decide_eq_true rfl⟩)
(.accept ⟨1934, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1973, of_decide_eq_true rfl⟩)
(.accept ⟨1974, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2003, of_decide_eq_true rfl⟩)
(.accept ⟨2004, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2043, of_decide_eq_true rfl⟩)
(.accept ⟨2044, of_decide_eq_true rfl⟩)))))))
(.reject ⟨552, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨278, of_decide_eq_true rfl⟩)))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨101, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨121, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 6244773282778528342824145459669714519902 cert231 = true := by
  decide +kernel
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 135 3420 890 := (.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2155, of_decide_eq_true rfl⟩)
(.accept ⟨2156, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2165, of_decide_eq_true rfl⟩)
(.accept ⟨2166, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2355, of_decide_eq_true rfl⟩)
(.accept ⟨2356, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2365, of_decide_eq_true rfl⟩)
(.accept ⟨2366, of_decide_eq_true rfl⟩))))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2555, of_decide_eq_true rfl⟩)
(.accept ⟨2556, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2565, of_decide_eq_true rfl⟩)
(.accept ⟨2566, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2667, of_decide_eq_true rfl⟩)
(.accept ⟨2668, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2677, of_decide_eq_true rfl⟩)
(.accept ⟨2678, of_decide_eq_true rfl⟩)))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2157, of_decide_eq_true rfl⟩)
(.accept ⟨2167, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2357, of_decide_eq_true rfl⟩)
(.accept ⟨2367, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2557, of_decide_eq_true rfl⟩)
(.accept ⟨2567, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2669, of_decide_eq_true rfl⟩)
(.accept ⟨2679, of_decide_eq_true rfl⟩))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2265, of_decide_eq_true rfl⟩)
(.accept ⟨2266, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2275, of_decide_eq_true rfl⟩)
(.accept ⟨2276, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2465, of_decide_eq_true rfl⟩)
(.accept ⟨2466, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2475, of_decide_eq_true rfl⟩)
(.accept ⟨2476, of_decide_eq_true rfl⟩))))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2617, of_decide_eq_true rfl⟩)
(.accept ⟨2618, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2627, of_decide_eq_true rfl⟩)
(.accept ⟨2628, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2729, of_decide_eq_true rfl⟩)
(.accept ⟨2730, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2739, of_decide_eq_true rfl⟩)
(.accept ⟨2740, of_decide_eq_true rfl⟩)))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2267, of_decide_eq_true rfl⟩)
(.accept ⟨2277, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2467, of_decide_eq_true rfl⟩)
(.accept ⟨2477, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2619, of_decide_eq_true rfl⟩)
(.accept ⟨2629, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2731, of_decide_eq_true rfl⟩)
(.accept ⟨2741, of_decide_eq_true rfl⟩))))))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2158, of_decide_eq_true rfl⟩)
(.accept ⟨2159, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2168, of_decide_eq_true rfl⟩)
(.accept ⟨2169, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2358, of_decide_eq_true rfl⟩)
(.accept ⟨2359, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2368, of_decide_eq_true rfl⟩)
(.accept ⟨2369, of_decide_eq_true rfl⟩))))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2558, of_decide_eq_true rfl⟩)
(.accept ⟨2559, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2568, of_decide_eq_true rfl⟩)
(.accept ⟨2569, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2670, of_decide_eq_true rfl⟩)
(.accept ⟨2671, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2680, of_decide_eq_true rfl⟩)
(.accept ⟨2681, of_decide_eq_true rfl⟩)))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2268, of_decide_eq_true rfl⟩)
(.accept ⟨2269, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2278, of_decide_eq_true rfl⟩)
(.accept ⟨2279, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2468, of_decide_eq_true rfl⟩)
(.accept ⟨2469, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2478, of_decide_eq_true rfl⟩)
(.accept ⟨2479, of_decide_eq_true rfl⟩))))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2620, of_decide_eq_true rfl⟩)
(.accept ⟨2621, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2630, of_decide_eq_true rfl⟩)
(.accept ⟨2631, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2732, of_decide_eq_true rfl⟩)
(.accept ⟨2733, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2742, of_decide_eq_true rfl⟩)
(.accept ⟨2743, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2779, of_decide_eq_true rfl⟩)
(.accept ⟨2780, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2789, of_decide_eq_true rfl⟩)
(.accept ⟨2790, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2984, of_decide_eq_true rfl⟩)
(.accept ⟨2985, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2994, of_decide_eq_true rfl⟩)
(.accept ⟨2995, of_decide_eq_true rfl⟩))))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3189, of_decide_eq_true rfl⟩)
(.accept ⟨3190, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3199, of_decide_eq_true rfl⟩)
(.accept ⟨3200, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3302, of_decide_eq_true rfl⟩)
(.accept ⟨3303, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3312, of_decide_eq_true rfl⟩)
(.accept ⟨3313, of_decide_eq_true rfl⟩)))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2781, of_decide_eq_true rfl⟩)
(.accept ⟨2791, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2986, of_decide_eq_true rfl⟩)
(.accept ⟨2996, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨3191, of_decide_eq_true rfl⟩)
(.accept ⟨3201, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨3304, of_decide_eq_true rfl⟩)
(.accept ⟨3314, of_decide_eq_true rfl⟩))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2909, of_decide_eq_true rfl⟩)
(.accept ⟨2910, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2919, of_decide_eq_true rfl⟩)
(.accept ⟨2920, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3114, of_decide_eq_true rfl⟩)
(.accept ⟨3115, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3124, of_decide_eq_true rfl⟩)
(.accept ⟨3125, of_decide_eq_true rfl⟩))))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3255, of_decide_eq_true rfl⟩)
(.accept ⟨3256, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3265, of_decide_eq_true rfl⟩)
(.accept ⟨3266, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3370, of_decide_eq_true rfl⟩)
(.accept ⟨3371, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3380, of_decide_eq_true rfl⟩)
(.accept ⟨3381, of_decide_eq_true rfl⟩)))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2911, of_decide_eq_true rfl⟩)
(.accept ⟨2921, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨3116, of_decide_eq_true rfl⟩)
(.accept ⟨3126, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨3257, of_decide_eq_true rfl⟩)
(.accept ⟨3267, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨3372, of_decide_eq_true rfl⟩)
(.accept ⟨3382, of_decide_eq_true rfl⟩))))))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2782, of_decide_eq_true rfl⟩)
(.accept ⟨2783, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2792, of_decide_eq_true rfl⟩)
(.accept ⟨2793, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2987, of_decide_eq_true rfl⟩)
(.accept ⟨2988, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2997, of_decide_eq_true rfl⟩)
(.accept ⟨2998, of_decide_eq_true rfl⟩))))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3192, of_decide_eq_true rfl⟩)
(.accept ⟨3193, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3202, of_decide_eq_true rfl⟩)
(.accept ⟨3203, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3305, of_decide_eq_true rfl⟩)
(.accept ⟨3306, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3315, of_decide_eq_true rfl⟩)
(.accept ⟨3316, of_decide_eq_true rfl⟩)))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2912, of_decide_eq_true rfl⟩)
(.accept ⟨2913, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2922, of_decide_eq_true rfl⟩)
(.accept ⟨2923, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3117, of_decide_eq_true rfl⟩)
(.accept ⟨3118, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3127, of_decide_eq_true rfl⟩)
(.accept ⟨3128, of_decide_eq_true rfl⟩))))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3258, of_decide_eq_true rfl⟩)
(.accept ⟨3259, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3268, of_decide_eq_true rfl⟩)
(.accept ⟨3269, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3373, of_decide_eq_true rfl⟩)
(.accept ⟨3374, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3383, of_decide_eq_true rfl⟩)
(.accept ⟨3384, of_decide_eq_true rfl⟩)))))))))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2205, of_decide_eq_true rfl⟩)
(.accept ⟨2206, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2405, of_decide_eq_true rfl⟩)
(.accept ⟨2406, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2305, of_decide_eq_true rfl⟩)
(.accept ⟨2306, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2505, of_decide_eq_true rfl⟩)
(.accept ⟨2506, of_decide_eq_true rfl⟩)))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2207, of_decide_eq_true rfl⟩)
(.accept ⟨2208, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2407, of_decide_eq_true rfl⟩)
(.accept ⟨2408, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2307, of_decide_eq_true rfl⟩)
(.accept ⟨2308, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2507, of_decide_eq_true rfl⟩)
(.accept ⟨2508, of_decide_eq_true rfl⟩)))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2209, of_decide_eq_true rfl⟩)
(.accept ⟨2409, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2605, of_decide_eq_true rfl⟩)
(.accept ⟨2717, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2309, of_decide_eq_true rfl⟩)
(.accept ⟨2509, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2657, of_decide_eq_true rfl⟩)
(.accept ⟨2769, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2829, of_decide_eq_true rfl⟩)
(.accept ⟨2830, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3034, of_decide_eq_true rfl⟩)
(.accept ⟨3035, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2949, of_decide_eq_true rfl⟩)
(.accept ⟨2950, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3154, of_decide_eq_true rfl⟩)
(.accept ⟨3155, of_decide_eq_true rfl⟩)))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2831, of_decide_eq_true rfl⟩)
(.accept ⟨2832, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3036, of_decide_eq_true rfl⟩)
(.accept ⟨3037, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2951, of_decide_eq_true rfl⟩)
(.accept ⟨2952, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3156, of_decide_eq_true rfl⟩)
(.accept ⟨3157, of_decide_eq_true rfl⟩)))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2833, of_decide_eq_true rfl⟩)
(.accept ⟨3038, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3239, of_decide_eq_true rfl⟩)
(.accept ⟨3352, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2953, of_decide_eq_true rfl⟩)
(.accept ⟨3158, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3295, of_decide_eq_true rfl⟩)
(.accept ⟨3410, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨558, of_decide_eq_true rfl⟩)))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2160, of_decide_eq_true rfl⟩)
(.accept ⟨2161, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2170, of_decide_eq_true rfl⟩)
(.accept ⟨2171, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2270, of_decide_eq_true rfl⟩)
(.accept ⟨2271, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2280, of_decide_eq_true rfl⟩)
(.accept ⟨2281, of_decide_eq_true rfl⟩))))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2360, of_decide_eq_true rfl⟩)
(.accept ⟨2361, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2370, of_decide_eq_true rfl⟩)
(.accept ⟨2371, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2470, of_decide_eq_true rfl⟩)
(.accept ⟨2471, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2480, of_decide_eq_true rfl⟩)
(.accept ⟨2481, of_decide_eq_true rfl⟩)))))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2560, of_decide_eq_true rfl⟩)
(.accept ⟨2561, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2570, of_decide_eq_true rfl⟩)
(.accept ⟨2571, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2622, of_decide_eq_true rfl⟩)
(.accept ⟨2623, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2632, of_decide_eq_true rfl⟩)
(.accept ⟨2633, of_decide_eq_true rfl⟩))))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2672, of_decide_eq_true rfl⟩)
(.accept ⟨2673, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2682, of_decide_eq_true rfl⟩)
(.accept ⟨2683, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2734, of_decide_eq_true rfl⟩)
(.accept ⟨2735, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2744, of_decide_eq_true rfl⟩)
(.accept ⟨2745, of_decide_eq_true rfl⟩))))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2162, of_decide_eq_true rfl⟩)
(.accept ⟨2172, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2272, of_decide_eq_true rfl⟩)
(.accept ⟨2282, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2362, of_decide_eq_true rfl⟩)
(.accept ⟨2372, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2472, of_decide_eq_true rfl⟩)
(.accept ⟨2482, of_decide_eq_true rfl⟩))))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2562, of_decide_eq_true rfl⟩)
(.accept ⟨2572, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2624, of_decide_eq_true rfl⟩)
(.accept ⟨2634, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2674, of_decide_eq_true rfl⟩)
(.accept ⟨2684, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2736, of_decide_eq_true rfl⟩)
(.accept ⟨2746, of_decide_eq_true rfl⟩)))))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2163, of_decide_eq_true rfl⟩)
(.accept ⟨2164, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2173, of_decide_eq_true rfl⟩)
(.accept ⟨2174, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2273, of_decide_eq_true rfl⟩)
(.accept ⟨2274, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2283, of_decide_eq_true rfl⟩)
(.accept ⟨2284, of_decide_eq_true rfl⟩))))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2363, of_decide_eq_true rfl⟩)
(.accept ⟨2364, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2373, of_decide_eq_true rfl⟩)
(.accept ⟨2374, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2473, of_decide_eq_true rfl⟩)
(.accept ⟨2474, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2483, of_decide_eq_true rfl⟩)
(.accept ⟨2484, of_decide_eq_true rfl⟩)))))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2563, of_decide_eq_true rfl⟩)
(.accept ⟨2564, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2573, of_decide_eq_true rfl⟩)
(.accept ⟨2574, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2625, of_decide_eq_true rfl⟩)
(.accept ⟨2626, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2635, of_decide_eq_true rfl⟩)
(.accept ⟨2636, of_decide_eq_true rfl⟩))))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2675, of_decide_eq_true rfl⟩)
(.accept ⟨2676, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2685, of_decide_eq_true rfl⟩)
(.accept ⟨2686, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2737, of_decide_eq_true rfl⟩)
(.accept ⟨2738, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2747, of_decide_eq_true rfl⟩)
(.accept ⟨2748, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2784, of_decide_eq_true rfl⟩)
(.accept ⟨2785, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2794, of_decide_eq_true rfl⟩)
(.accept ⟨2795, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2914, of_decide_eq_true rfl⟩)
(.accept ⟨2915, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2924, of_decide_eq_true rfl⟩)
(.accept ⟨2925, of_decide_eq_true rfl⟩))))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2989, of_decide_eq_true rfl⟩)
(.accept ⟨2990, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2999, of_decide_eq_true rfl⟩)
(.accept ⟨3000, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3119, of_decide_eq_true rfl⟩)
(.accept ⟨3120, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3129, of_decide_eq_true rfl⟩)
(.accept ⟨3130, of_decide_eq_true rfl⟩)))))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3194, of_decide_eq_true rfl⟩)
(.accept ⟨3195, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3204, of_decide_eq_true rfl⟩)
(.accept ⟨3205, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3260, of_decide_eq_true rfl⟩)
(.accept ⟨3261, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3270, of_decide_eq_true rfl⟩)
(.accept ⟨3271, of_decide_eq_true rfl⟩))))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3307, of_decide_eq_true rfl⟩)
(.accept ⟨3308, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3317, of_decide_eq_true rfl⟩)
(.accept ⟨3318, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3375, of_decide_eq_true rfl⟩)
(.accept ⟨3376, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3385, of_decide_eq_true rfl⟩)
(.accept ⟨3386, of_decide_eq_true rfl⟩))))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2786, of_decide_eq_true rfl⟩)
(.accept ⟨2796, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2916, of_decide_eq_true rfl⟩)
(.accept ⟨2926, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨2991, of_decide_eq_true rfl⟩)
(.accept ⟨3001, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨3121, of_decide_eq_true rfl⟩)
(.accept ⟨3131, of_decide_eq_true rfl⟩))))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨3196, of_decide_eq_true rfl⟩)
(.accept ⟨3206, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨3262, of_decide_eq_true rfl⟩)
(.accept ⟨3272, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨3309, of_decide_eq_true rfl⟩)
(.accept ⟨3319, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨3377, of_decide_eq_true rfl⟩)
(.accept ⟨3387, of_decide_eq_true rfl⟩)))))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2787, of_decide_eq_true rfl⟩)
(.accept ⟨2788, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2797, of_decide_eq_true rfl⟩)
(.accept ⟨2798, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2917, of_decide_eq_true rfl⟩)
(.accept ⟨2918, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2927, of_decide_eq_true rfl⟩)
(.accept ⟨2928, of_decide_eq_true rfl⟩))))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2992, of_decide_eq_true rfl⟩)
(.accept ⟨2993, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3002, of_decide_eq_true rfl⟩)
(.accept ⟨3003, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3122, of_decide_eq_true rfl⟩)
(.accept ⟨3123, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3132, of_decide_eq_true rfl⟩)
(.accept ⟨3133, of_decide_eq_true rfl⟩)))))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3197, of_decide_eq_true rfl⟩)
(.accept ⟨3198, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3207, of_decide_eq_true rfl⟩)
(.accept ⟨3208, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3263, of_decide_eq_true rfl⟩)
(.accept ⟨3264, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3273, of_decide_eq_true rfl⟩)
(.accept ⟨3274, of_decide_eq_true rfl⟩))))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3310, of_decide_eq_true rfl⟩)
(.accept ⟨3311, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3320, of_decide_eq_true rfl⟩)
(.accept ⟨3321, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3378, of_decide_eq_true rfl⟩)
(.accept ⟨3379, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3388, of_decide_eq_true rfl⟩)
(.accept ⟨3389, of_decide_eq_true rfl⟩))))))))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2210, of_decide_eq_true rfl⟩)
(.accept ⟨2211, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2310, of_decide_eq_true rfl⟩)
(.accept ⟨2311, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2410, of_decide_eq_true rfl⟩)
(.accept ⟨2411, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2510, of_decide_eq_true rfl⟩)
(.accept ⟨2511, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2212, of_decide_eq_true rfl⟩)
(.accept ⟨2213, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2312, of_decide_eq_true rfl⟩)
(.accept ⟨2313, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2412, of_decide_eq_true rfl⟩)
(.accept ⟨2413, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2512, of_decide_eq_true rfl⟩)
(.accept ⟨2513, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2214, of_decide_eq_true rfl⟩)
(.accept ⟨2314, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2414, of_decide_eq_true rfl⟩)
(.accept ⟨2514, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2606, of_decide_eq_true rfl⟩)
(.accept ⟨2658, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2718, of_decide_eq_true rfl⟩)
(.accept ⟨2770, of_decide_eq_true rfl⟩))))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2834, of_decide_eq_true rfl⟩)
(.accept ⟨2835, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2954, of_decide_eq_true rfl⟩)
(.accept ⟨2955, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3039, of_decide_eq_true rfl⟩)
(.accept ⟨3040, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3159, of_decide_eq_true rfl⟩)
(.accept ⟨3160, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2836, of_decide_eq_true rfl⟩)
(.accept ⟨2837, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2956, of_decide_eq_true rfl⟩)
(.accept ⟨2957, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3041, of_decide_eq_true rfl⟩)
(.accept ⟨3042, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3161, of_decide_eq_true rfl⟩)
(.accept ⟨3162, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2838, of_decide_eq_true rfl⟩)
(.accept ⟨2958, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨3043, of_decide_eq_true rfl⟩)
(.accept ⟨3163, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨3240, of_decide_eq_true rfl⟩)
(.accept ⟨3296, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨3353, of_decide_eq_true rfl⟩)
(.accept ⟨3411, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨558, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨278, of_decide_eq_true rfl⟩)))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 36964441013779646159193129180750009153664 6244773282777909372804502769532264957790 cert232 = true := by
  decide +kernel
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 135 3420 890 := .split ⟨89, of_decide_eq_true rfl⟩ cert231 cert232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 6244773282777909372804502769532264957790 cert230 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 6244773282777909372804502769532264957790 36964441013779646159193129180750009153664 6244773282778528342824145459669714519902 ⟨89, of_decide_eq_true rfl⟩ cert231 cert232 (by decide +kernel) checked231 checked232
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 135 3420 890 := (.reject ⟨569, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612693809280 6244773282777909372804502769532130740062 cert233 = true := by
  decide +kernel
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 135 3420 890 := .split ⟨27, of_decide_eq_true rfl⟩ cert230 cert233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 6244773282777909372804502769532130740062 cert229 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 6244773282777909372804502769532130740062 36964441013779027189173486490612693809280 6244773282777909372804502769532264957790 ⟨27, of_decide_eq_true rfl⟩ cert230 cert233 (by decide +kernel) checked230 checked233
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 135 3420 890 := (.reject ⟨563, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 36964441338297580847600213273768580167808 6244772958259355714377775986376110163806 cert234 = true := by
  decide +kernel
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 135 3420 890 := .split ⟨108, of_decide_eq_true rfl⟩ cert229 cert234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 6244772958259355714377775986376110163806 cert228 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 6244772958259355714377775986376110163806 36964441338297580847600213273768580167808 6244773282777909372804502769532130740062 ⟨108, of_decide_eq_true rfl⟩ cert229 cert234 (by decide +kernel) checked229 checked234
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 135 3420 890 := (.reject ⟨393, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 36964441013779027793636396297927146944640 6244772958259355109914866179061522810718 cert235 = true := by
  decide +kernel
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 135 3420 890 := .split ⟨79, of_decide_eq_true rfl⟩ cert228 cert235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 6244772958259355109914866179061522810718 cert227 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 6244772958259355109914866179061522810718 36964441013779027793636396297927146944640 6244772958259355714377775986376110163806 ⟨79, of_decide_eq_true rfl⟩ cert228 cert235 (by decide +kernel) checked228 checked235
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 135 3420 890 := (.reject ⟨497, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 37645005747620904116100235705476096014464 5564208224417478182988116964197986387806 cert236 = true := by
  decide +kernel
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 135 3420 890 := .split ⟨129, of_decide_eq_true rfl⟩ cert227 cert236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5564208224417478182988116964197986387806 cert226 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5564208224417478182988116964197986387806 37645005747620904116100235705476096014464 6244772958259355109914866179061522810718 ⟨129, of_decide_eq_true rfl⟩ cert227 cert236 (by decide +kernel) checked227 checked236
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 135 3420 890 := (.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨379, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨380, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨498, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨561, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1361, of_decide_eq_true rfl⟩)
(.accept ⟨1362, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1673, of_decide_eq_true rfl⟩)
(.accept ⟨1674, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1461, of_decide_eq_true rfl⟩)
(.accept ⟨1462, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1773, of_decide_eq_true rfl⟩)
(.accept ⟨1774, of_decide_eq_true rfl⟩)))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1363, of_decide_eq_true rfl⟩)
(.accept ⟨1364, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1675, of_decide_eq_true rfl⟩)
(.accept ⟨1676, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1463, of_decide_eq_true rfl⟩)
(.accept ⟨1464, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1775, of_decide_eq_true rfl⟩)
(.accept ⟨1776, of_decide_eq_true rfl⟩)))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1365, of_decide_eq_true rfl⟩)
(.accept ⟨1553, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1677, of_decide_eq_true rfl⟩)
(.accept ⟨1865, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1465, of_decide_eq_true rfl⟩)
(.accept ⟨1605, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1777, of_decide_eq_true rfl⟩)
(.accept ⟨1917, of_decide_eq_true rfl⟩)))))))))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1366, of_decide_eq_true rfl⟩)
(.accept ⟨1367, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1466, of_decide_eq_true rfl⟩)
(.accept ⟨1467, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1678, of_decide_eq_true rfl⟩)
(.accept ⟨1679, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1778, of_decide_eq_true rfl⟩)
(.accept ⟨1779, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1368, of_decide_eq_true rfl⟩)
(.accept ⟨1369, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1468, of_decide_eq_true rfl⟩)
(.accept ⟨1469, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1680, of_decide_eq_true rfl⟩)
(.accept ⟨1681, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1780, of_decide_eq_true rfl⟩)
(.accept ⟨1781, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨1370, of_decide_eq_true rfl⟩)
(.accept ⟨1470, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨1554, of_decide_eq_true rfl⟩)
(.accept ⟨1606, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨1682, of_decide_eq_true rfl⟩)
(.accept ⟨1782, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨1866, of_decide_eq_true rfl⟩)
(.accept ⟨1918, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨278, of_decide_eq_true rfl⟩)))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨101, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨121, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2215, of_decide_eq_true rfl⟩)
(.accept ⟨2216, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2415, of_decide_eq_true rfl⟩)
(.accept ⟨2416, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2315, of_decide_eq_true rfl⟩)
(.accept ⟨2316, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2515, of_decide_eq_true rfl⟩)
(.accept ⟨2516, of_decide_eq_true rfl⟩)))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2217, of_decide_eq_true rfl⟩)
(.accept ⟨2218, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2417, of_decide_eq_true rfl⟩)
(.accept ⟨2418, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2317, of_decide_eq_true rfl⟩)
(.accept ⟨2318, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2517, of_decide_eq_true rfl⟩)
(.accept ⟨2518, of_decide_eq_true rfl⟩)))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2219, of_decide_eq_true rfl⟩)
(.accept ⟨2419, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2607, of_decide_eq_true rfl⟩)
(.accept ⟨2719, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2319, of_decide_eq_true rfl⟩)
(.accept ⟨2519, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2659, of_decide_eq_true rfl⟩)
(.accept ⟨2771, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨381, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2839, of_decide_eq_true rfl⟩)
(.accept ⟨2840, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3044, of_decide_eq_true rfl⟩)
(.accept ⟨3045, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2841, of_decide_eq_true rfl⟩)
(.accept ⟨2842, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3046, of_decide_eq_true rfl⟩)
(.accept ⟨3047, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2843, of_decide_eq_true rfl⟩)
(.accept ⟨3048, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3241, of_decide_eq_true rfl⟩)
(.accept ⟨3354, of_decide_eq_true rfl⟩)))))))
(.reject ⟨474, of_decide_eq_true rfl⟩))))))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2220, of_decide_eq_true rfl⟩)
(.accept ⟨2221, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2320, of_decide_eq_true rfl⟩)
(.accept ⟨2321, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2420, of_decide_eq_true rfl⟩)
(.accept ⟨2421, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2520, of_decide_eq_true rfl⟩)
(.accept ⟨2521, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2222, of_decide_eq_true rfl⟩)
(.accept ⟨2223, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2322, of_decide_eq_true rfl⟩)
(.accept ⟨2323, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2422, of_decide_eq_true rfl⟩)
(.accept ⟨2423, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2522, of_decide_eq_true rfl⟩)
(.accept ⟨2523, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2224, of_decide_eq_true rfl⟩)
(.accept ⟨2324, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2424, of_decide_eq_true rfl⟩)
(.accept ⟨2524, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2608, of_decide_eq_true rfl⟩)
(.accept ⟨2660, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2720, of_decide_eq_true rfl⟩)
(.accept ⟨2772, of_decide_eq_true rfl⟩))))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2844, of_decide_eq_true rfl⟩)
(.accept ⟨2845, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3049, of_decide_eq_true rfl⟩)
(.accept ⟨3050, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2846, of_decide_eq_true rfl⟩)
(.accept ⟨2847, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3051, of_decide_eq_true rfl⟩)
(.accept ⟨3052, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2848, of_decide_eq_true rfl⟩)
(.accept ⟨3053, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3242, of_decide_eq_true rfl⟩)
(.accept ⟨3356, of_decide_eq_true rfl⟩)))))))
(.reject ⟨474, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨278, of_decide_eq_true rfl⟩)))
(.reject ⟨636, of_decide_eq_true rfl⟩)))))
(.reject ⟨558, of_decide_eq_true rfl⟩)))
(.reject ⟨382, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 36964441013779027264731350216526883010688 5564208224417478107430253238283662968670 cert237 = true := by
  decide +kernel
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 135 3420 890 := .split ⟨76, of_decide_eq_true rfl⟩ cert226 cert237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5564208224417478107430253238283662968670 cert225 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5564208224417478107430253238283662968670 36964441013779027264731350216526883010688 5564208224417478182988116964197986387806 ⟨76, of_decide_eq_true rfl⟩ cert226 cert237 (by decide +kernel) checked226 checked237
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 135 3420 890 := (.reject ⟨655, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 37049511605509261805039330142470501644416 5479137632687243491564409586425720915806 cert238 = true := by
  decide +kernel
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 135 3420 890 := .split ⟨126, of_decide_eq_true rfl⟩ cert225 cert238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5479137632687243491564409586425720915806 cert224 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5479137632687243491564409586425720915806 37049511605509261805039330142470501644416 5564208224417478107430253238283662968670 ⟨126, of_decide_eq_true rfl⟩ cert225 cert238 (by decide +kernel) checked225 checked238
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 135 3420 890 := (.reject ⟨573, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 36964443609927456456587300755860724201600 5479135036538814224150595321177556305758 cert239 = true := by
  decide +kernel
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 135 3420 890 := .split ⟨111, of_decide_eq_true rfl⟩ cert224 cert239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5479135036538814224150595321177556305758 cert223 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5479135036538814224150595321177556305758 36964443609927456456587300755860724201600 5479137632687243491564409586425720915806 ⟨111, of_decide_eq_true rfl⟩ cert224 cert239 (by decide +kernel) checked224 checked239
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 135 3420 890 := (.reject ⟨566, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 36964451398372744258828743551605218031744 5479124651945097154495338260184897865566 cert240 = true := by
  decide +kernel
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 135 3420 890 := .split ⟨113, of_decide_eq_true rfl⟩ cert223 cert240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5479124651945097154495338260184897865566 cert222 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5479124651945097154495338260184897865566 36964451398372744258828743551605218031744 5479135036538814224150595321177556305758 ⟨113, of_decide_eq_true rfl⟩ cert223 cert240 (by decide +kernel) checked223 checked240
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 135 3420 890 := (.reject ⟨444, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 36964441013779104560425941826879740786816 5479124651945019783242882923917716670302 cert241 = true := by
  decide +kernel
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 135 3420 890 := .split ⟨86, of_decide_eq_true rfl⟩ cert222 cert241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019783242882923917716670302 cert221 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019783242882923917716670302 36964441013779104560425941826879740786816 5479124651945097154495338260184897865566 ⟨86, of_decide_eq_true rfl⟩ cert222 cert241 (by decide +kernel) checked222 checked241
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 135 3420 890 := (.reject ⟨128, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490613633333376 5479124651945019783242882923916642928478 cert242 = true := by
  decide +kernel
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 135 3420 890 := .split ⟨30, of_decide_eq_true rfl⟩ cert221 cert242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019783242882923916642928478 cert220 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019783242882923916642928478 36964441013779027189173486490613633333376 5479124651945019783242882923917716670302 ⟨30, of_decide_eq_true rfl⟩ cert221 cert242 (by decide +kernel) checked221 checked242
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 135 3420 890 := (.reject ⟨2, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591554 5479124651945019783242882923916642928476 cert243 = true := by
  decide +kernel
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 135 3420 890 := .split ⟨1, of_decide_eq_true rfl⟩ cert220 cert243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019783242882923916642928476 cert219 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019783242882923916642928476 36964441013779027189173486490612559591554 5479124651945019783242882923916642928478 ⟨1, of_decide_eq_true rfl⟩ cert220 cert243 (by decide +kernel) checked220 checked243
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 135 3420 890 := (.reject ⟨42, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559592064 5479124651945019783242882923916642927964 cert244 = true := by
  decide +kernel
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 135 3420 890 := .split ⟨9, of_decide_eq_true rfl⟩ cert219 cert244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019783242882923916642927964 cert218 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019783242882923916642927964 36964441013779027189173486490612559592064 5479124651945019783242882923916642928476 ⟨9, of_decide_eq_true rfl⟩ cert219 cert244 (by decide +kernel) checked219 checked244
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 135 3420 890 := (.reject ⟨317, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 36964441013779027189468634395791912417408 5479124651945019782947737833495647143260 cert248 = true := by
  decide +kernel
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 135 3420 890 := (.reject ⟨318, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 36964441013779027189468636647591726102656 5479124652103553479228719593150102553948 cert251 = true := by
  decide +kernel
/-- The coverage subtree at node 255; `checked255` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert255 : Certificate 135 3420 890 := (.reject ⟨322, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked255 : Certificate.checkMask projection candidates clauses 36964441013779104560721091983858907297920 5479124814362772355560605208442050364764 cert255 = true := by
  decide +kernel
/-- The coverage subtree at node 261; `checked261` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert261 : Certificate 135 3420 890 := (.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1321, of_decide_eq_true rfl⟩)
(.accept ⟨1322, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1521, of_decide_eq_true rfl⟩)
(.accept ⟨1522, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1331, of_decide_eq_true rfl⟩)
(.accept ⟨1332, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1531, of_decide_eq_true rfl⟩)
(.accept ⟨1532, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1323, of_decide_eq_true rfl⟩)
(.accept ⟨1523, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1333, of_decide_eq_true rfl⟩)
(.accept ⟨1533, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1326, of_decide_eq_true rfl⟩)
(.accept ⟨1327, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1526, of_decide_eq_true rfl⟩)
(.accept ⟨1527, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1328, of_decide_eq_true rfl⟩)
(.accept ⟨1528, of_decide_eq_true rfl⟩))))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1341, of_decide_eq_true rfl⟩)
(.accept ⟨1342, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1541, of_decide_eq_true rfl⟩)
(.accept ⟨1542, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1343, of_decide_eq_true rfl⟩)
(.accept ⟨1543, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1431, of_decide_eq_true rfl⟩)
(.accept ⟨1432, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1441, of_decide_eq_true rfl⟩)
(.accept ⟨1442, of_decide_eq_true rfl⟩)))
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1583, of_decide_eq_true rfl⟩)
(.accept ⟨1584, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1593, of_decide_eq_true rfl⟩)
(.accept ⟨1594, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.accept ⟨1433, of_decide_eq_true rfl⟩)
(.accept ⟨1443, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.accept ⟨1585, of_decide_eq_true rfl⟩)
(.accept ⟨1595, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1436, of_decide_eq_true rfl⟩)
(.accept ⟨1437, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1446, of_decide_eq_true rfl⟩)
(.accept ⟨1447, of_decide_eq_true rfl⟩)))
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1588, of_decide_eq_true rfl⟩)
(.accept ⟨1589, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1598, of_decide_eq_true rfl⟩)
(.accept ⟨1599, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.accept ⟨1438, of_decide_eq_true rfl⟩)
(.accept ⟨1448, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.accept ⟨1590, of_decide_eq_true rfl⟩)
(.accept ⟨1600, of_decide_eq_true rfl⟩)))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1324, of_decide_eq_true rfl⟩)
(.accept ⟨1325, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1524, of_decide_eq_true rfl⟩)
(.accept ⟨1525, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1334, of_decide_eq_true rfl⟩)
(.accept ⟨1335, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1534, of_decide_eq_true rfl⟩)
(.accept ⟨1535, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1329, of_decide_eq_true rfl⟩)
(.accept ⟨1330, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1529, of_decide_eq_true rfl⟩)
(.accept ⟨1530, of_decide_eq_true rfl⟩)))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1344, of_decide_eq_true rfl⟩)
(.accept ⟨1345, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1544, of_decide_eq_true rfl⟩)
(.accept ⟨1545, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1434, of_decide_eq_true rfl⟩)
(.accept ⟨1435, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1444, of_decide_eq_true rfl⟩)
(.accept ⟨1445, of_decide_eq_true rfl⟩)))
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1586, of_decide_eq_true rfl⟩)
(.accept ⟨1587, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1596, of_decide_eq_true rfl⟩)
(.accept ⟨1597, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1439, of_decide_eq_true rfl⟩)
(.accept ⟨1440, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1449, of_decide_eq_true rfl⟩)
(.accept ⟨1450, of_decide_eq_true rfl⟩)))
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1591, of_decide_eq_true rfl⟩)
(.accept ⟨1592, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1601, of_decide_eq_true rfl⟩)
(.accept ⟨1602, of_decide_eq_true rfl⟩))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1336, of_decide_eq_true rfl⟩)
(.accept ⟨1337, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1536, of_decide_eq_true rfl⟩)
(.accept ⟨1537, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1338, of_decide_eq_true rfl⟩)
(.accept ⟨1538, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1346, of_decide_eq_true rfl⟩)
(.accept ⟨1347, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1546, of_decide_eq_true rfl⟩)
(.accept ⟨1547, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1348, of_decide_eq_true rfl⟩)
(.accept ⟨1548, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1339, of_decide_eq_true rfl⟩)
(.accept ⟨1340, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1539, of_decide_eq_true rfl⟩)
(.accept ⟨1540, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1349, of_decide_eq_true rfl⟩)
(.accept ⟨1350, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1549, of_decide_eq_true rfl⟩)
(.accept ⟨1550, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨575, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1633, of_decide_eq_true rfl⟩)
(.accept ⟨1634, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1833, of_decide_eq_true rfl⟩)
(.accept ⟨1834, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1935, of_decide_eq_true rfl⟩)
(.accept ⟨1936, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2005, of_decide_eq_true rfl⟩)
(.accept ⟨2006, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1635, of_decide_eq_true rfl⟩)
(.accept ⟨1835, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1937, of_decide_eq_true rfl⟩)
(.accept ⟨2007, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1638, of_decide_eq_true rfl⟩)
(.accept ⟨1639, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1838, of_decide_eq_true rfl⟩)
(.accept ⟨1839, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1940, of_decide_eq_true rfl⟩)
(.accept ⟨1941, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2010, of_decide_eq_true rfl⟩)
(.accept ⟨2011, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1640, of_decide_eq_true rfl⟩)
(.accept ⟨1840, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1942, of_decide_eq_true rfl⟩)
(.accept ⟨2012, of_decide_eq_true rfl⟩)))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1743, of_decide_eq_true rfl⟩)
(.accept ⟨1744, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1895, of_decide_eq_true rfl⟩)
(.accept ⟨1896, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1975, of_decide_eq_true rfl⟩)
(.accept ⟨1976, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2045, of_decide_eq_true rfl⟩)
(.accept ⟨2046, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1745, of_decide_eq_true rfl⟩)
(.accept ⟨1897, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1977, of_decide_eq_true rfl⟩)
(.accept ⟨2047, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1748, of_decide_eq_true rfl⟩)
(.accept ⟨1749, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1900, of_decide_eq_true rfl⟩)
(.accept ⟨1901, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1980, of_decide_eq_true rfl⟩)
(.accept ⟨1981, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2050, of_decide_eq_true rfl⟩)
(.accept ⟨2051, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1750, of_decide_eq_true rfl⟩)
(.accept ⟨1902, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1982, of_decide_eq_true rfl⟩)
(.accept ⟨2052, of_decide_eq_true rfl⟩)))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1643, of_decide_eq_true rfl⟩)
(.accept ⟨1644, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1843, of_decide_eq_true rfl⟩)
(.accept ⟨1844, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1945, of_decide_eq_true rfl⟩)
(.accept ⟨1946, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2015, of_decide_eq_true rfl⟩)
(.accept ⟨2016, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1645, of_decide_eq_true rfl⟩)
(.accept ⟨1845, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1947, of_decide_eq_true rfl⟩)
(.accept ⟨2017, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1653, of_decide_eq_true rfl⟩)
(.accept ⟨1654, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1853, of_decide_eq_true rfl⟩)
(.accept ⟨1854, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1955, of_decide_eq_true rfl⟩)
(.accept ⟨1956, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2025, of_decide_eq_true rfl⟩)
(.accept ⟨2026, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1655, of_decide_eq_true rfl⟩)
(.accept ⟨1855, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1957, of_decide_eq_true rfl⟩)
(.accept ⟨2027, of_decide_eq_true rfl⟩)))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1753, of_decide_eq_true rfl⟩)
(.accept ⟨1754, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1905, of_decide_eq_true rfl⟩)
(.accept ⟨1906, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1985, of_decide_eq_true rfl⟩)
(.accept ⟨1986, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2055, of_decide_eq_true rfl⟩)
(.accept ⟨2056, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1755, of_decide_eq_true rfl⟩)
(.accept ⟨1907, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1987, of_decide_eq_true rfl⟩)
(.accept ⟨2057, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1758, of_decide_eq_true rfl⟩)
(.accept ⟨1759, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1910, of_decide_eq_true rfl⟩)
(.accept ⟨1911, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1990, of_decide_eq_true rfl⟩)
(.accept ⟨1991, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2060, of_decide_eq_true rfl⟩)
(.accept ⟨2061, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1760, of_decide_eq_true rfl⟩)
(.accept ⟨1912, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1992, of_decide_eq_true rfl⟩)
(.accept ⟨2062, of_decide_eq_true rfl⟩)))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1636, of_decide_eq_true rfl⟩)
(.accept ⟨1637, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1836, of_decide_eq_true rfl⟩)
(.accept ⟨1837, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1938, of_decide_eq_true rfl⟩)
(.accept ⟨1939, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2008, of_decide_eq_true rfl⟩)
(.accept ⟨2009, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1641, of_decide_eq_true rfl⟩)
(.accept ⟨1642, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1841, of_decide_eq_true rfl⟩)
(.accept ⟨1842, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1943, of_decide_eq_true rfl⟩)
(.accept ⟨1944, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2013, of_decide_eq_true rfl⟩)
(.accept ⟨2014, of_decide_eq_true rfl⟩))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1746, of_decide_eq_true rfl⟩)
(.accept ⟨1747, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1898, of_decide_eq_true rfl⟩)
(.accept ⟨1899, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1978, of_decide_eq_true rfl⟩)
(.accept ⟨1979, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2048, of_decide_eq_true rfl⟩)
(.accept ⟨2049, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1751, of_decide_eq_true rfl⟩)
(.accept ⟨1752, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1903, of_decide_eq_true rfl⟩)
(.accept ⟨1904, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1983, of_decide_eq_true rfl⟩)
(.accept ⟨1984, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2053, of_decide_eq_true rfl⟩)
(.accept ⟨2054, of_decide_eq_true rfl⟩))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1646, of_decide_eq_true rfl⟩)
(.accept ⟨1647, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1846, of_decide_eq_true rfl⟩)
(.accept ⟨1847, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1948, of_decide_eq_true rfl⟩)
(.accept ⟨1949, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2018, of_decide_eq_true rfl⟩)
(.accept ⟨2019, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1656, of_decide_eq_true rfl⟩)
(.accept ⟨1657, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1856, of_decide_eq_true rfl⟩)
(.accept ⟨1857, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1958, of_decide_eq_true rfl⟩)
(.accept ⟨1959, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2028, of_decide_eq_true rfl⟩)
(.accept ⟨2029, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1756, of_decide_eq_true rfl⟩)
(.accept ⟨1757, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1908, of_decide_eq_true rfl⟩)
(.accept ⟨1909, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1988, of_decide_eq_true rfl⟩)
(.accept ⟨1989, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2058, of_decide_eq_true rfl⟩)
(.accept ⟨2059, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1761, of_decide_eq_true rfl⟩)
(.accept ⟨1762, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1913, of_decide_eq_true rfl⟩)
(.accept ⟨1914, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1993, of_decide_eq_true rfl⟩)
(.accept ⟨1994, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2063, of_decide_eq_true rfl⟩)
(.accept ⟨2064, of_decide_eq_true rfl⟩))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1648, of_decide_eq_true rfl⟩)
(.accept ⟨1649, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1848, of_decide_eq_true rfl⟩)
(.accept ⟨1849, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1950, of_decide_eq_true rfl⟩)
(.accept ⟨1951, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2020, of_decide_eq_true rfl⟩)
(.accept ⟨2021, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1650, of_decide_eq_true rfl⟩)
(.accept ⟨1850, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1952, of_decide_eq_true rfl⟩)
(.accept ⟨2022, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1658, of_decide_eq_true rfl⟩)
(.accept ⟨1659, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1858, of_decide_eq_true rfl⟩)
(.accept ⟨1859, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1960, of_decide_eq_true rfl⟩)
(.accept ⟨1961, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2030, of_decide_eq_true rfl⟩)
(.accept ⟨2031, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1660, of_decide_eq_true rfl⟩)
(.accept ⟨1860, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1962, of_decide_eq_true rfl⟩)
(.accept ⟨2032, of_decide_eq_true rfl⟩)))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1651, of_decide_eq_true rfl⟩)
(.accept ⟨1652, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1851, of_decide_eq_true rfl⟩)
(.accept ⟨1852, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1953, of_decide_eq_true rfl⟩)
(.accept ⟨1954, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2023, of_decide_eq_true rfl⟩)
(.accept ⟨2024, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1661, of_decide_eq_true rfl⟩)
(.accept ⟨1662, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1861, of_decide_eq_true rfl⟩)
(.accept ⟨1862, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨1963, of_decide_eq_true rfl⟩)
(.accept ⟨1964, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2033, of_decide_eq_true rfl⟩)
(.accept ⟨2034, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨101, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨121, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked261 : Certificate.checkMask projection candidates clauses 36964441013779123903534205817925702596736 6159689872723803172583519869846983198044 cert261 = true := by
  decide +kernel
/-- The coverage subtree at node 262; `checked262` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert262 : Certificate 135 3420 890 := (.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2175, of_decide_eq_true rfl⟩)
(.accept ⟨2176, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2375, of_decide_eq_true rfl⟩)
(.accept ⟨2376, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2575, of_decide_eq_true rfl⟩)
(.accept ⟨2576, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2687, of_decide_eq_true rfl⟩)
(.accept ⟨2688, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2177, of_decide_eq_true rfl⟩)
(.accept ⟨2377, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2577, of_decide_eq_true rfl⟩)
(.accept ⟨2689, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2180, of_decide_eq_true rfl⟩)
(.accept ⟨2181, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2380, of_decide_eq_true rfl⟩)
(.accept ⟨2381, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2580, of_decide_eq_true rfl⟩)
(.accept ⟨2581, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2692, of_decide_eq_true rfl⟩)
(.accept ⟨2693, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2182, of_decide_eq_true rfl⟩)
(.accept ⟨2382, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2582, of_decide_eq_true rfl⟩)
(.accept ⟨2694, of_decide_eq_true rfl⟩)))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2285, of_decide_eq_true rfl⟩)
(.accept ⟨2286, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2485, of_decide_eq_true rfl⟩)
(.accept ⟨2486, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2637, of_decide_eq_true rfl⟩)
(.accept ⟨2638, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2749, of_decide_eq_true rfl⟩)
(.accept ⟨2750, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2287, of_decide_eq_true rfl⟩)
(.accept ⟨2487, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2639, of_decide_eq_true rfl⟩)
(.accept ⟨2751, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2290, of_decide_eq_true rfl⟩)
(.accept ⟨2291, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2490, of_decide_eq_true rfl⟩)
(.accept ⟨2491, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2642, of_decide_eq_true rfl⟩)
(.accept ⟨2643, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2754, of_decide_eq_true rfl⟩)
(.accept ⟨2755, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2292, of_decide_eq_true rfl⟩)
(.accept ⟨2492, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2644, of_decide_eq_true rfl⟩)
(.accept ⟨2756, of_decide_eq_true rfl⟩)))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2185, of_decide_eq_true rfl⟩)
(.accept ⟨2186, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2385, of_decide_eq_true rfl⟩)
(.accept ⟨2386, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2585, of_decide_eq_true rfl⟩)
(.accept ⟨2586, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2697, of_decide_eq_true rfl⟩)
(.accept ⟨2698, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2187, of_decide_eq_true rfl⟩)
(.accept ⟨2387, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2587, of_decide_eq_true rfl⟩)
(.accept ⟨2699, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2195, of_decide_eq_true rfl⟩)
(.accept ⟨2196, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2395, of_decide_eq_true rfl⟩)
(.accept ⟨2396, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2595, of_decide_eq_true rfl⟩)
(.accept ⟨2596, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2707, of_decide_eq_true rfl⟩)
(.accept ⟨2708, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2197, of_decide_eq_true rfl⟩)
(.accept ⟨2397, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2597, of_decide_eq_true rfl⟩)
(.accept ⟨2709, of_decide_eq_true rfl⟩)))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2295, of_decide_eq_true rfl⟩)
(.accept ⟨2296, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2495, of_decide_eq_true rfl⟩)
(.accept ⟨2496, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2647, of_decide_eq_true rfl⟩)
(.accept ⟨2648, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2759, of_decide_eq_true rfl⟩)
(.accept ⟨2760, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2297, of_decide_eq_true rfl⟩)
(.accept ⟨2497, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2649, of_decide_eq_true rfl⟩)
(.accept ⟨2761, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2300, of_decide_eq_true rfl⟩)
(.accept ⟨2301, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2500, of_decide_eq_true rfl⟩)
(.accept ⟨2501, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2652, of_decide_eq_true rfl⟩)
(.accept ⟨2653, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2764, of_decide_eq_true rfl⟩)
(.accept ⟨2765, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2302, of_decide_eq_true rfl⟩)
(.accept ⟨2502, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2654, of_decide_eq_true rfl⟩)
(.accept ⟨2766, of_decide_eq_true rfl⟩)))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2178, of_decide_eq_true rfl⟩)
(.accept ⟨2179, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2378, of_decide_eq_true rfl⟩)
(.accept ⟨2379, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2578, of_decide_eq_true rfl⟩)
(.accept ⟨2579, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2690, of_decide_eq_true rfl⟩)
(.accept ⟨2691, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2183, of_decide_eq_true rfl⟩)
(.accept ⟨2184, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2383, of_decide_eq_true rfl⟩)
(.accept ⟨2384, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2583, of_decide_eq_true rfl⟩)
(.accept ⟨2584, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2695, of_decide_eq_true rfl⟩)
(.accept ⟨2696, of_decide_eq_true rfl⟩))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2288, of_decide_eq_true rfl⟩)
(.accept ⟨2289, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2488, of_decide_eq_true rfl⟩)
(.accept ⟨2489, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2640, of_decide_eq_true rfl⟩)
(.accept ⟨2641, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2752, of_decide_eq_true rfl⟩)
(.accept ⟨2753, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2293, of_decide_eq_true rfl⟩)
(.accept ⟨2294, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2493, of_decide_eq_true rfl⟩)
(.accept ⟨2494, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2645, of_decide_eq_true rfl⟩)
(.accept ⟨2646, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2757, of_decide_eq_true rfl⟩)
(.accept ⟨2758, of_decide_eq_true rfl⟩))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2188, of_decide_eq_true rfl⟩)
(.accept ⟨2189, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2388, of_decide_eq_true rfl⟩)
(.accept ⟨2389, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2588, of_decide_eq_true rfl⟩)
(.accept ⟨2589, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2700, of_decide_eq_true rfl⟩)
(.accept ⟨2701, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2198, of_decide_eq_true rfl⟩)
(.accept ⟨2199, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2398, of_decide_eq_true rfl⟩)
(.accept ⟨2399, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2598, of_decide_eq_true rfl⟩)
(.accept ⟨2599, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2710, of_decide_eq_true rfl⟩)
(.accept ⟨2711, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2298, of_decide_eq_true rfl⟩)
(.accept ⟨2299, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2498, of_decide_eq_true rfl⟩)
(.accept ⟨2499, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2650, of_decide_eq_true rfl⟩)
(.accept ⟨2651, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2762, of_decide_eq_true rfl⟩)
(.accept ⟨2763, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2303, of_decide_eq_true rfl⟩)
(.accept ⟨2304, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2503, of_decide_eq_true rfl⟩)
(.accept ⟨2504, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2655, of_decide_eq_true rfl⟩)
(.accept ⟨2656, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2767, of_decide_eq_true rfl⟩)
(.accept ⟨2768, of_decide_eq_true rfl⟩))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2799, of_decide_eq_true rfl⟩)
(.accept ⟨2800, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3004, of_decide_eq_true rfl⟩)
(.accept ⟨3005, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3209, of_decide_eq_true rfl⟩)
(.accept ⟨3210, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3322, of_decide_eq_true rfl⟩)
(.accept ⟨3323, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2801, of_decide_eq_true rfl⟩)
(.accept ⟨3006, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3211, of_decide_eq_true rfl⟩)
(.accept ⟨3324, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2804, of_decide_eq_true rfl⟩)
(.accept ⟨2805, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3009, of_decide_eq_true rfl⟩)
(.accept ⟨3010, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3214, of_decide_eq_true rfl⟩)
(.accept ⟨3215, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3327, of_decide_eq_true rfl⟩)
(.accept ⟨3328, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2806, of_decide_eq_true rfl⟩)
(.accept ⟨3011, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3216, of_decide_eq_true rfl⟩)
(.accept ⟨3329, of_decide_eq_true rfl⟩)))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2929, of_decide_eq_true rfl⟩)
(.accept ⟨2930, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3134, of_decide_eq_true rfl⟩)
(.accept ⟨3135, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3275, of_decide_eq_true rfl⟩)
(.accept ⟨3276, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3390, of_decide_eq_true rfl⟩)
(.accept ⟨3391, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2931, of_decide_eq_true rfl⟩)
(.accept ⟨3136, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3277, of_decide_eq_true rfl⟩)
(.accept ⟨3392, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2934, of_decide_eq_true rfl⟩)
(.accept ⟨2935, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3139, of_decide_eq_true rfl⟩)
(.accept ⟨3140, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3280, of_decide_eq_true rfl⟩)
(.accept ⟨3281, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3395, of_decide_eq_true rfl⟩)
(.accept ⟨3396, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2936, of_decide_eq_true rfl⟩)
(.accept ⟨3141, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3282, of_decide_eq_true rfl⟩)
(.accept ⟨3397, of_decide_eq_true rfl⟩)))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2809, of_decide_eq_true rfl⟩)
(.accept ⟨2810, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3014, of_decide_eq_true rfl⟩)
(.accept ⟨3015, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3219, of_decide_eq_true rfl⟩)
(.accept ⟨3220, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3332, of_decide_eq_true rfl⟩)
(.accept ⟨3333, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2811, of_decide_eq_true rfl⟩)
(.accept ⟨3016, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3221, of_decide_eq_true rfl⟩)
(.accept ⟨3334, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2819, of_decide_eq_true rfl⟩)
(.accept ⟨2820, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3024, of_decide_eq_true rfl⟩)
(.accept ⟨3025, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3229, of_decide_eq_true rfl⟩)
(.accept ⟨3230, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3342, of_decide_eq_true rfl⟩)
(.accept ⟨3343, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2821, of_decide_eq_true rfl⟩)
(.accept ⟨3026, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3231, of_decide_eq_true rfl⟩)
(.accept ⟨3344, of_decide_eq_true rfl⟩)))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2939, of_decide_eq_true rfl⟩)
(.accept ⟨2940, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3144, of_decide_eq_true rfl⟩)
(.accept ⟨3145, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3285, of_decide_eq_true rfl⟩)
(.accept ⟨3286, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3400, of_decide_eq_true rfl⟩)
(.accept ⟨3401, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2941, of_decide_eq_true rfl⟩)
(.accept ⟨3146, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3287, of_decide_eq_true rfl⟩)
(.accept ⟨3402, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2944, of_decide_eq_true rfl⟩)
(.accept ⟨2945, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3149, of_decide_eq_true rfl⟩)
(.accept ⟨3150, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3290, of_decide_eq_true rfl⟩)
(.accept ⟨3291, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3405, of_decide_eq_true rfl⟩)
(.accept ⟨3406, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2946, of_decide_eq_true rfl⟩)
(.accept ⟨3151, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3292, of_decide_eq_true rfl⟩)
(.accept ⟨3407, of_decide_eq_true rfl⟩)))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2802, of_decide_eq_true rfl⟩)
(.accept ⟨2803, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3007, of_decide_eq_true rfl⟩)
(.accept ⟨3008, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3212, of_decide_eq_true rfl⟩)
(.accept ⟨3213, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3325, of_decide_eq_true rfl⟩)
(.accept ⟨3326, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2807, of_decide_eq_true rfl⟩)
(.accept ⟨2808, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3012, of_decide_eq_true rfl⟩)
(.accept ⟨3013, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3217, of_decide_eq_true rfl⟩)
(.accept ⟨3218, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3330, of_decide_eq_true rfl⟩)
(.accept ⟨3331, of_decide_eq_true rfl⟩))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2932, of_decide_eq_true rfl⟩)
(.accept ⟨2933, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3137, of_decide_eq_true rfl⟩)
(.accept ⟨3138, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3278, of_decide_eq_true rfl⟩)
(.accept ⟨3279, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3393, of_decide_eq_true rfl⟩)
(.accept ⟨3394, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2937, of_decide_eq_true rfl⟩)
(.accept ⟨2938, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3142, of_decide_eq_true rfl⟩)
(.accept ⟨3143, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3283, of_decide_eq_true rfl⟩)
(.accept ⟨3284, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3398, of_decide_eq_true rfl⟩)
(.accept ⟨3399, of_decide_eq_true rfl⟩))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2812, of_decide_eq_true rfl⟩)
(.accept ⟨2813, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3017, of_decide_eq_true rfl⟩)
(.accept ⟨3018, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3222, of_decide_eq_true rfl⟩)
(.accept ⟨3223, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3335, of_decide_eq_true rfl⟩)
(.accept ⟨3336, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2822, of_decide_eq_true rfl⟩)
(.accept ⟨2823, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3027, of_decide_eq_true rfl⟩)
(.accept ⟨3028, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3232, of_decide_eq_true rfl⟩)
(.accept ⟨3233, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3345, of_decide_eq_true rfl⟩)
(.accept ⟨3346, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2942, of_decide_eq_true rfl⟩)
(.accept ⟨2943, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3147, of_decide_eq_true rfl⟩)
(.accept ⟨3148, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3288, of_decide_eq_true rfl⟩)
(.accept ⟨3289, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3403, of_decide_eq_true rfl⟩)
(.accept ⟨3404, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2947, of_decide_eq_true rfl⟩)
(.accept ⟨2948, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3152, of_decide_eq_true rfl⟩)
(.accept ⟨3153, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3293, of_decide_eq_true rfl⟩)
(.accept ⟨3294, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3408, of_decide_eq_true rfl⟩)
(.accept ⟨3409, of_decide_eq_true rfl⟩))))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))))))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2190, of_decide_eq_true rfl⟩)
(.accept ⟨2191, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2390, of_decide_eq_true rfl⟩)
(.accept ⟨2391, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2590, of_decide_eq_true rfl⟩)
(.accept ⟨2591, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2702, of_decide_eq_true rfl⟩)
(.accept ⟨2703, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2192, of_decide_eq_true rfl⟩)
(.accept ⟨2392, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2592, of_decide_eq_true rfl⟩)
(.accept ⟨2704, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2200, of_decide_eq_true rfl⟩)
(.accept ⟨2201, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2400, of_decide_eq_true rfl⟩)
(.accept ⟨2401, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2600, of_decide_eq_true rfl⟩)
(.accept ⟨2601, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2712, of_decide_eq_true rfl⟩)
(.accept ⟨2713, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2202, of_decide_eq_true rfl⟩)
(.accept ⟨2402, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2602, of_decide_eq_true rfl⟩)
(.accept ⟨2714, of_decide_eq_true rfl⟩)))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2193, of_decide_eq_true rfl⟩)
(.accept ⟨2194, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2393, of_decide_eq_true rfl⟩)
(.accept ⟨2394, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2593, of_decide_eq_true rfl⟩)
(.accept ⟨2594, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2705, of_decide_eq_true rfl⟩)
(.accept ⟨2706, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2203, of_decide_eq_true rfl⟩)
(.accept ⟨2204, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2403, of_decide_eq_true rfl⟩)
(.accept ⟨2404, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2603, of_decide_eq_true rfl⟩)
(.accept ⟨2604, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2715, of_decide_eq_true rfl⟩)
(.accept ⟨2716, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2814, of_decide_eq_true rfl⟩)
(.accept ⟨2815, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3019, of_decide_eq_true rfl⟩)
(.accept ⟨3020, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3224, of_decide_eq_true rfl⟩)
(.accept ⟨3225, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3337, of_decide_eq_true rfl⟩)
(.accept ⟨3338, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2816, of_decide_eq_true rfl⟩)
(.accept ⟨3021, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3226, of_decide_eq_true rfl⟩)
(.accept ⟨3339, of_decide_eq_true rfl⟩)))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2824, of_decide_eq_true rfl⟩)
(.accept ⟨2825, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3029, of_decide_eq_true rfl⟩)
(.accept ⟨3030, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3234, of_decide_eq_true rfl⟩)
(.accept ⟨3235, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3347, of_decide_eq_true rfl⟩)
(.accept ⟨3348, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2826, of_decide_eq_true rfl⟩)
(.accept ⟨3031, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3236, of_decide_eq_true rfl⟩)
(.accept ⟨3349, of_decide_eq_true rfl⟩)))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2817, of_decide_eq_true rfl⟩)
(.accept ⟨2818, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3022, of_decide_eq_true rfl⟩)
(.accept ⟨3023, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3227, of_decide_eq_true rfl⟩)
(.accept ⟨3228, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3340, of_decide_eq_true rfl⟩)
(.accept ⟨3341, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2827, of_decide_eq_true rfl⟩)
(.accept ⟨2828, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3032, of_decide_eq_true rfl⟩)
(.accept ⟨3033, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3237, of_decide_eq_true rfl⟩)
(.accept ⟨3238, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨3350, of_decide_eq_true rfl⟩)
(.accept ⟨3351, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked262 : Certificate.checkMask projection candidates clauses 36964441013779742873553848508063152158848 6159689872723184202563877179709533635932 cert262 = true := by
  decide +kernel
/-- The coverage subtree at node 260; `checked260` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert260 : Certificate 135 3420 890 := .split ⟨89, of_decide_eq_true rfl⟩ cert261 cert262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked260 : Certificate.checkMask projection candidates clauses 36964441013779123903534205817925702596736 6159689872723184202563877179709533635932 cert260 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779123903534205817925702596736 6159689872723184202563877179709533635932 36964441013779742873553848508063152158848 6159689872723803172583519869846983198044 ⟨89, of_decide_eq_true rfl⟩ cert261 cert262 (by decide +kernel) checked261 checked262
/-- The coverage subtree at node 263; `checked263` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert263 : Certificate 135 3420 890 := (.reject ⟨569, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked263 : Certificate.checkMask projection candidates clauses 36964441013779123903534205817925836814464 6159689872723184202563877179709399418204 cert263 = true := by
  decide +kernel
/-- The coverage subtree at node 259; `checked259` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert259 : Certificate 135 3420 890 := .split ⟨27, of_decide_eq_true rfl⟩ cert260 cert263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked259 : Certificate.checkMask projection candidates clauses 36964441013779123903534205817925702596736 6159689872723184202563877179709399418204 cert259 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779123903534205817925702596736 6159689872723184202563877179709399418204 36964441013779123903534205817925836814464 6159689872723184202563877179709533635932 ⟨27, of_decide_eq_true rfl⟩ cert260 cert263 (by decide +kernel) checked260 checked263
/-- The coverage subtree at node 264; `checked264` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert264 : Certificate 135 3420 890 := (.reject ⟨562, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked264 : Certificate.checkMask projection candidates clauses 36964441338297677561960932601081723172992 6159689548204630544137150396553378841948 cert264 = true := by
  decide +kernel
/-- The coverage subtree at node 258; `checked258` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert258 : Certificate 135 3420 890 := .split ⟨108, of_decide_eq_true rfl⟩ cert259 cert264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked258 : Certificate.checkMask projection candidates clauses 36964441013779123903534205817925702596736 6159689548204630544137150396553378841948 cert258 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779123903534205817925702596736 6159689548204630544137150396553378841948 36964441338297677561960932601081723172992 6159689872723184202563877179709399418204 ⟨108, of_decide_eq_true rfl⟩ cert259 cert264 (by decide +kernel) checked259 checked264
/-- The coverage subtree at node 265; `checked265` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert265 : Certificate 135 3420 890 := (.reject ⟨393, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked265 : Certificate.checkMask projection candidates clauses 36964441013779124507997115625240289949824 6159689548204629939674240589238791488860 cert265 = true := by
  decide +kernel
/-- The coverage subtree at node 257; `checked257` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert257 : Certificate 135 3420 890 := .split ⟨79, of_decide_eq_true rfl⟩ cert258 cert265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked257 : Certificate.checkMask projection candidates clauses 36964441013779123903534205817925702596736 6159689548204629939674240589238791488860 cert257 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779123903534205817925702596736 6159689548204629939674240589238791488860 36964441013779124507997115625240289949824 6159689548204630544137150396553378841948 ⟨79, of_decide_eq_true rfl⟩ cert258 cert265 (by decide +kernel) checked258 checked265
/-- The coverage subtree at node 266; `checked266` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert266 : Certificate 135 3420 890 := (.reject ⟨364, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked266 : Certificate.checkMask projection candidates clauses 37645005747621000830460955032789239019648 5479124814362753012747491374375255065948 cert266 = true := by
  decide +kernel
/-- The coverage subtree at node 256; `checked256` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert256 : Certificate 135 3420 890 := .split ⟨129, of_decide_eq_true rfl⟩ cert257 cert266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked256 : Certificate.checkMask projection candidates clauses 36964441013779123903534205817925702596736 5479124814362753012747491374375255065948 cert256 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779123903534205817925702596736 5479124814362753012747491374375255065948 37645005747621000830460955032789239019648 6159689548204629939674240589238791488860 ⟨129, of_decide_eq_true rfl⟩ cert257 cert266 (by decide +kernel) checked257 checked266
/-- The coverage subtree at node 254; `checked254` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert254 : Certificate 135 3420 890 := .split ⟨84, of_decide_eq_true rfl⟩ cert255 cert256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked254 : Certificate.checkMask projection candidates clauses 36964441013779104560721091983858907297920 5479124814362753012747491374375255065948 cert254 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779104560721091983858907297920 5479124814362753012747491374375255065948 36964441013779123903534205817925702596736 5479124814362772355560605208442050364764 ⟨84, of_decide_eq_true rfl⟩ cert255 cert256 (by decide +kernel) checked255 checked256
/-- The coverage subtree at node 267; `checked267` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert267 : Certificate 135 3420 890 := (.reject ⟨321, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked267 : Certificate.checkMask projection candidates clauses 36964441176038381389934455375436917586048 5479124652103476183534127982797244777820 cert267 = true := by
  decide +kernel
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 135 3420 890 := .split ⟨107, of_decide_eq_true rfl⟩ cert254 cert267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 36964441013779104560721091983858907297920 5479124652103476183534127982797244777820 cert253 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779104560721091983858907297920 5479124652103476183534127982797244777820 36964441176038381389934455375436917586048 5479124814362753012747491374375255065948 ⟨107, of_decide_eq_true rfl⟩ cert254 cert267 (by decide +kernel) checked254 checked267
/-- The coverage subtree at node 268; `checked268` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert268 : Certificate 135 3420 890 := (.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨379, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨380, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨498, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨561, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1371, of_decide_eq_true rfl⟩)
(.accept ⟨1372, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1376, of_decide_eq_true rfl⟩)
(.accept ⟨1377, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1471, of_decide_eq_true rfl⟩)
(.accept ⟨1472, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1476, of_decide_eq_true rfl⟩)
(.accept ⟨1477, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1373, of_decide_eq_true rfl⟩)
(.accept ⟨1374, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1378, of_decide_eq_true rfl⟩)
(.accept ⟨1379, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1473, of_decide_eq_true rfl⟩)
(.accept ⟨1474, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1478, of_decide_eq_true rfl⟩)
(.accept ⟨1479, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1375, of_decide_eq_true rfl⟩)
(.accept ⟨1555, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1380, of_decide_eq_true rfl⟩)
(.accept ⟨1556, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.accept ⟨1475, of_decide_eq_true rfl⟩)
(.accept ⟨1480, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.accept ⟨1607, of_decide_eq_true rfl⟩)
(.accept ⟨1608, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))))))
(.reject ⟨575, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1683, of_decide_eq_true rfl⟩)
(.accept ⟨1684, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1783, of_decide_eq_true rfl⟩)
(.accept ⟨1784, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1688, of_decide_eq_true rfl⟩)
(.accept ⟨1689, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1788, of_decide_eq_true rfl⟩)
(.accept ⟨1789, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1685, of_decide_eq_true rfl⟩)
(.accept ⟨1686, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1785, of_decide_eq_true rfl⟩)
(.accept ⟨1786, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1690, of_decide_eq_true rfl⟩)
(.accept ⟨1691, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1790, of_decide_eq_true rfl⟩)
(.accept ⟨1791, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1687, of_decide_eq_true rfl⟩)
(.accept ⟨1867, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1787, of_decide_eq_true rfl⟩)
(.accept ⟨1919, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1692, of_decide_eq_true rfl⟩)
(.accept ⟨1868, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1792, of_decide_eq_true rfl⟩)
(.accept ⟨1920, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1381, of_decide_eq_true rfl⟩)
(.accept ⟨1382, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1383, of_decide_eq_true rfl⟩)
(.accept ⟨1384, of_decide_eq_true rfl⟩))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1385, of_decide_eq_true rfl⟩)
(.accept ⟨1557, of_decide_eq_true rfl⟩))))))
(.reject ⟨575, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1693, of_decide_eq_true rfl⟩)
(.accept ⟨1694, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1695, of_decide_eq_true rfl⟩)
(.accept ⟨1696, of_decide_eq_true rfl⟩))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1697, of_decide_eq_true rfl⟩)
(.accept ⟨1869, of_decide_eq_true rfl⟩))))))))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))
(.reject ⟨101, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨121, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2225, of_decide_eq_true rfl⟩)
(.accept ⟨2226, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2425, of_decide_eq_true rfl⟩)
(.accept ⟨2426, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2325, of_decide_eq_true rfl⟩)
(.accept ⟨2326, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2525, of_decide_eq_true rfl⟩)
(.accept ⟨2526, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2230, of_decide_eq_true rfl⟩)
(.accept ⟨2231, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2430, of_decide_eq_true rfl⟩)
(.accept ⟨2431, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2330, of_decide_eq_true rfl⟩)
(.accept ⟨2331, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2530, of_decide_eq_true rfl⟩)
(.accept ⟨2531, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2227, of_decide_eq_true rfl⟩)
(.accept ⟨2228, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2427, of_decide_eq_true rfl⟩)
(.accept ⟨2428, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2327, of_decide_eq_true rfl⟩)
(.accept ⟨2328, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2527, of_decide_eq_true rfl⟩)
(.accept ⟨2528, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2232, of_decide_eq_true rfl⟩)
(.accept ⟨2233, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2432, of_decide_eq_true rfl⟩)
(.accept ⟨2433, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2332, of_decide_eq_true rfl⟩)
(.accept ⟨2333, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2532, of_decide_eq_true rfl⟩)
(.accept ⟨2533, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2229, of_decide_eq_true rfl⟩)
(.accept ⟨2429, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2609, of_decide_eq_true rfl⟩)
(.accept ⟨2721, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2329, of_decide_eq_true rfl⟩)
(.accept ⟨2529, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2661, of_decide_eq_true rfl⟩)
(.accept ⟨2773, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2234, of_decide_eq_true rfl⟩)
(.accept ⟨2434, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2610, of_decide_eq_true rfl⟩)
(.accept ⟨2722, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2334, of_decide_eq_true rfl⟩)
(.accept ⟨2534, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2662, of_decide_eq_true rfl⟩)
(.accept ⟨2774, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2235, of_decide_eq_true rfl⟩)
(.accept ⟨2236, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2435, of_decide_eq_true rfl⟩)
(.accept ⟨2436, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2237, of_decide_eq_true rfl⟩)
(.accept ⟨2238, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2437, of_decide_eq_true rfl⟩)
(.accept ⟨2438, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2239, of_decide_eq_true rfl⟩)
(.accept ⟨2439, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2611, of_decide_eq_true rfl⟩)
(.accept ⟨2723, of_decide_eq_true rfl⟩))))))))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨381, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2849, of_decide_eq_true rfl⟩)
(.accept ⟨2850, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3054, of_decide_eq_true rfl⟩)
(.accept ⟨3055, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2851, of_decide_eq_true rfl⟩)
(.accept ⟨2852, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3056, of_decide_eq_true rfl⟩)
(.accept ⟨3057, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2853, of_decide_eq_true rfl⟩)
(.accept ⟨3058, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3243, of_decide_eq_true rfl⟩)
(.accept ⟨3357, of_decide_eq_true rfl⟩)))))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2854, of_decide_eq_true rfl⟩)
(.accept ⟨2855, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3059, of_decide_eq_true rfl⟩)
(.accept ⟨3060, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2859, of_decide_eq_true rfl⟩)
(.accept ⟨2860, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3064, of_decide_eq_true rfl⟩)
(.accept ⟨3065, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2864, of_decide_eq_true rfl⟩)
(.accept ⟨2865, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3069, of_decide_eq_true rfl⟩)
(.accept ⟨3070, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2869, of_decide_eq_true rfl⟩)
(.accept ⟨2870, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3074, of_decide_eq_true rfl⟩)
(.accept ⟨3075, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2856, of_decide_eq_true rfl⟩)
(.accept ⟨2857, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3061, of_decide_eq_true rfl⟩)
(.accept ⟨3062, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2861, of_decide_eq_true rfl⟩)
(.accept ⟨2862, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3066, of_decide_eq_true rfl⟩)
(.accept ⟨3067, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2866, of_decide_eq_true rfl⟩)
(.accept ⟨2867, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3071, of_decide_eq_true rfl⟩)
(.accept ⟨3072, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2871, of_decide_eq_true rfl⟩)
(.accept ⟨2872, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3076, of_decide_eq_true rfl⟩)
(.accept ⟨3077, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2858, of_decide_eq_true rfl⟩)
(.accept ⟨3063, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3244, of_decide_eq_true rfl⟩)
(.accept ⟨3358, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2863, of_decide_eq_true rfl⟩)
(.accept ⟨3068, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3245, of_decide_eq_true rfl⟩)
(.accept ⟨3359, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2868, of_decide_eq_true rfl⟩)
(.accept ⟨3073, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3246, of_decide_eq_true rfl⟩)
(.accept ⟨3360, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2873, of_decide_eq_true rfl⟩)
(.accept ⟨3078, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3247, of_decide_eq_true rfl⟩)
(.accept ⟨3361, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))))))))
(.reject ⟨474, of_decide_eq_true rfl⟩))))))
(.reject ⟨636, of_decide_eq_true rfl⟩)))))
(.reject ⟨558, of_decide_eq_true rfl⟩)))
(.reject ⟨382, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked268 : Certificate.checkMask projection candidates clauses 36964441013779104636278955709773230717056 5479124652103476107976264256882921358684 cert268 = true := by
  decide +kernel
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 135 3420 890 := .split ⟨76, of_decide_eq_true rfl⟩ cert253 cert268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 36964441013779104560721091983858907297920 5479124652103476107976264256882921358684 cert252 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779104560721091983858907297920 5479124652103476107976264256882921358684 36964441013779104636278955709773230717056 5479124652103476183534127982797244777820 ⟨76, of_decide_eq_true rfl⟩ cert253 cert268 (by decide +kernel) checked253 checked268
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 135 3420 890 := .split ⟨86, of_decide_eq_true rfl⟩ cert251 cert252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 36964441013779027189468636647591726102656 5479124652103476107976264256882921358684 cert250 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189468636647591726102656 5479124652103476107976264256882921358684 36964441013779104560721091983858907297920 5479124652103553479228719593150102553948 ⟨86, of_decide_eq_true rfl⟩ cert251 cert252 (by decide +kernel) checked251 checked252
/-- The coverage subtree at node 269; `checked269` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert269 : Certificate 135 3420 890 := (.reject ⟨278, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked269 : Certificate.checkMask projection candidates clauses 36964441013937483514497165322778814003328 5479124651945019782947735581695833458012 cert269 = true := by
  decide +kernel
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 135 3420 890 := .split ⟨97, of_decide_eq_true rfl⟩ cert250 cert269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 36964441013779027189468636647591726102656 5479124651945019782947735581695833458012 cert249 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189468636647591726102656 5479124651945019782947735581695833458012 36964441013937483514497165322778814003328 5479124652103476107976264256882921358684 ⟨97, of_decide_eq_true rfl⟩ cert250 cert269 (by decide +kernel) checked250 checked269
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 135 3420 890 := .split ⟨51, of_decide_eq_true rfl⟩ cert248 cert249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 36964441013779027189468634395791912417408 5479124651945019782947735581695833458012 cert247 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189468634395791912417408 5479124651945019782947735581695833458012 36964441013779027189468636647591726102656 5479124651945019782947737833495647143260 ⟨51, of_decide_eq_true rfl⟩ cert248 cert249 (by decide +kernel) checked248 checked249
/-- The coverage subtree at node 270; `checked270` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert270 : Certificate 135 3420 890 := (.reject ⟨257, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked270 : Certificate.checkMask projection candidates clauses 36964441013779027189468634958741865838720 5479124651945019782947735018745880036700 cert270 = true := by
  decide +kernel
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 135 3420 890 := .split ⟨49, of_decide_eq_true rfl⟩ cert247 cert270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 36964441013779027189468634395791912417408 5479124651945019782947735018745880036700 cert246 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189468634395791912417408 5479124651945019782947735018745880036700 36964441013779027189468634958741865838720 5479124651945019782947735581695833458012 ⟨49, of_decide_eq_true rfl⟩ cert247 cert270 (by decide +kernel) checked247 checked270
/-- The coverage subtree at node 271; `checked271` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert271 : Certificate 135 3420 890 := (.reject ⟨313, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked271 : Certificate.checkMask projection candidates clauses 36964441013779027189468634395800502352000 5479124651945019782947735018737290102108 cert271 = true := by
  decide +kernel
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 135 3420 890 := .split ⟨33, of_decide_eq_true rfl⟩ cert246 cert271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 36964441013779027189468634395791912417408 5479124651945019782947735018737290102108 cert245 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189468634395791912417408 5479124651945019782947735018737290102108 36964441013779027189468634395800502352000 5479124651945019782947735018745880036700 ⟨33, of_decide_eq_true rfl⟩ cert246 cert271 (by decide +kernel) checked246 checked271
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 135 3420 890 := .split ⟨68, of_decide_eq_true rfl⟩ cert218 cert245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019782947735018737290102108 cert217 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019782947735018737290102108 36964441013779027189468634395791912417408 5479124651945019783242882923916642927964 ⟨68, of_decide_eq_true rfl⟩ cert218 cert245 (by decide +kernel) checked218 checked245
/-- The coverage subtree at node 272; `checked272` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert272 : Certificate 135 3420 890 := (.reject ⟨214, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked272 : Certificate.checkMask projection candidates clauses 36964441013779027189174639412117166438528 5479124651945019782946582097232683255132 cert272 = true := by
  decide +kernel
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 135 3420 890 := .split ⟨60, of_decide_eq_true rfl⟩ cert217 cert272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019782946582097232683255132 cert216 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019782946582097232683255132 36964441013779027189174639412117166438528 5479124651945019782947735018737290102108 ⟨60, of_decide_eq_true rfl⟩ cert217 cert272 (by decide +kernel) checked217 checked272
/-- The coverage subtree at node 273; `checked273` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert273 : Certificate 135 3420 890 := (.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨130, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨473, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2065, of_decide_eq_true rfl⟩)
(.accept ⟨2066, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2135, of_decide_eq_true rfl⟩)
(.accept ⟨2136, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.accept ⟨2067, of_decide_eq_true rfl⟩)
(.accept ⟨2137, of_decide_eq_true rfl⟩))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2105, of_decide_eq_true rfl⟩)
(.accept ⟨2106, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2145, of_decide_eq_true rfl⟩)
(.accept ⟨2146, of_decide_eq_true rfl⟩)))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.accept ⟨2107, of_decide_eq_true rfl⟩)
(.accept ⟨2147, of_decide_eq_true rfl⟩))))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2068, of_decide_eq_true rfl⟩)
(.accept ⟨2069, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2138, of_decide_eq_true rfl⟩)
(.accept ⟨2139, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2108, of_decide_eq_true rfl⟩)
(.accept ⟨2109, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2148, of_decide_eq_true rfl⟩)
(.accept ⟨2149, of_decide_eq_true rfl⟩))))))))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2070, of_decide_eq_true rfl⟩)
(.accept ⟨2071, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2110, of_decide_eq_true rfl⟩)
(.accept ⟨2111, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2140, of_decide_eq_true rfl⟩)
(.accept ⟨2141, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2150, of_decide_eq_true rfl⟩)
(.accept ⟨2151, of_decide_eq_true rfl⟩))))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2072, of_decide_eq_true rfl⟩)
(.accept ⟨2112, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2142, of_decide_eq_true rfl⟩)
(.accept ⟨2152, of_decide_eq_true rfl⟩)))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2073, of_decide_eq_true rfl⟩)
(.accept ⟨2074, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2113, of_decide_eq_true rfl⟩)
(.accept ⟨2114, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2143, of_decide_eq_true rfl⟩)
(.accept ⟨2144, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2153, of_decide_eq_true rfl⟩)
(.accept ⟨2154, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨278, of_decide_eq_true rfl⟩)))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨128, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨42, of_decide_eq_true rfl⟩))
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨317, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨318, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2075, of_decide_eq_true rfl⟩)
(.accept ⟨2076, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨2077, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2080, of_decide_eq_true rfl⟩)
(.accept ⟨2081, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨2082, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2115, of_decide_eq_true rfl⟩)
(.accept ⟨2116, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨2117, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2120, of_decide_eq_true rfl⟩)
(.accept ⟨2121, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨2122, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2085, of_decide_eq_true rfl⟩)
(.accept ⟨2086, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨2087, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2095, of_decide_eq_true rfl⟩)
(.accept ⟨2096, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨2097, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2125, of_decide_eq_true rfl⟩)
(.accept ⟨2126, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨2127, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2130, of_decide_eq_true rfl⟩)
(.accept ⟨2131, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨2132, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2078, of_decide_eq_true rfl⟩)
(.accept ⟨2079, of_decide_eq_true rfl⟩))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2083, of_decide_eq_true rfl⟩)
(.accept ⟨2084, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2118, of_decide_eq_true rfl⟩)
(.accept ⟨2119, of_decide_eq_true rfl⟩))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2123, of_decide_eq_true rfl⟩)
(.accept ⟨2124, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2088, of_decide_eq_true rfl⟩)
(.accept ⟨2089, of_decide_eq_true rfl⟩))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2098, of_decide_eq_true rfl⟩)
(.accept ⟨2099, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2128, of_decide_eq_true rfl⟩)
(.accept ⟨2129, of_decide_eq_true rfl⟩))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2133, of_decide_eq_true rfl⟩)
(.accept ⟨2134, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2090, of_decide_eq_true rfl⟩)
(.accept ⟨2091, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨2092, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2100, of_decide_eq_true rfl⟩)
(.accept ⟨2101, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨2102, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2093, of_decide_eq_true rfl⟩)
(.accept ⟨2094, of_decide_eq_true rfl⟩))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.accept ⟨2103, of_decide_eq_true rfl⟩)
(.accept ⟨2104, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))))
(.reject ⟨278, of_decide_eq_true rfl⟩)))
(.reject ⟨315, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩)))
(.reject ⟨569, of_decide_eq_true rfl⟩))
(.reject ⟨562, of_decide_eq_true rfl⟩))
(.reject ⟨552, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩)))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩)))
(.reject ⟨125, of_decide_eq_true rfl⟩))))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨30, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨27, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked273 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591808 5479124651945019782946582097232683254876 cert273 = true := by
  decide +kernel
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 135 3420 890 := .split ⟨8, of_decide_eq_true rfl⟩ cert216 cert273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019782946582097232683254876 cert215 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019782946582097232683254876 36964441013779027189173486490612559591808 5479124651945019782946582097232683255132 ⟨8, of_decide_eq_true rfl⟩ cert216 cert273 (by decide +kernel) checked216 checked273
/-- The coverage subtree at node 274; `checked274` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert274 : Certificate 135 3420 890 := (.reject ⟨120, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked274 : Certificate.checkMask projection candidates clauses 36964441013779027208062952422091140446336 5479124651945019764057116165754102400092 cert274 = true := by
  decide +kernel
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 135 3420 890 := .split ⟨74, of_decide_eq_true rfl⟩ cert215 cert274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019764057116165754102400092 cert214 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019764057116165754102400092 36964441013779027208062952422091140446336 5479124651945019782946582097232683254876 ⟨74, of_decide_eq_true rfl⟩ cert215 cert274 (by decide +kernel) checked215 checked274
/-- The coverage subtree at node 275; `checked275` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert275 : Certificate 135 3420 890 := (.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨116, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨117, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨118, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨125, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨126, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨239, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨240, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨121, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨379, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨380, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨381, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨498, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨561, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨3355, of_decide_eq_true rfl⟩)
(.reject ⟨122, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨42, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨122, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨234, of_decide_eq_true rfl⟩)
(.accept ⟨3362, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨242, of_decide_eq_true rfl⟩))
(.reject ⟨130, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩)))))))
(.reject ⟨214, of_decide_eq_true rfl⟩)))))
(.reject ⟨30, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked275 : Certificate.checkMask projection candidates clauses 36964441013779027189173486508204745635968 5479124651945019764057116148161916355676 cert275 = true := by
  decide +kernel
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 135 3420 890 := .split ⟨44, of_decide_eq_true rfl⟩ cert214 cert275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019764057116148161916355676 cert213 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5479124651945019764057116148161916355676 36964441013779027189173486508204745635968 5479124651945019764057116165754102400092 ⟨44, of_decide_eq_true rfl⟩ cert214 cert275 (by decide +kernel) checked214 checked275
/-- The coverage subtree at node 276; `checked276` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert276 : Certificate 135 3420 890 := (.reject ⟨639, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked276 : Certificate.checkMask projection candidates clauses 36975074837745306516156716947094802348160 5468490827978740437073885691679673599068 cert276 = true := by
  decide +kernel
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 135 3420 890 := .split ⟨123, of_decide_eq_true rfl⟩ cert213 cert276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5468490827978740437073885691679673599068 cert212 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5468490827978740437073885691679673599068 36975074837745306516156716947094802348160 5479124651945019764057116148161916355676 ⟨123, of_decide_eq_true rfl⟩ cert213 cert276 (by decide +kernel) checked213 checked276
/-- The coverage subtree at node 277; `checked277` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert277 : Certificate 135 3420 890 := (.reject ⟨350, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked277 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559722624 5468490827978740437073885691679673467996 cert277 = true := by
  decide +kernel
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 135 3420 890 := .split ⟨17, of_decide_eq_true rfl⟩ cert212 cert277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 5468490827978740437073885691679673467996 cert211 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 5468490827978740437073885691679673467996 36964441013779027189173486490612559722624 5468490827978740437073885691679673599068 ⟨17, of_decide_eq_true rfl⟩ cert212 cert277 (by decide +kernel) checked212 checked277
/-- The coverage subtree at node 278; `checked278` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert278 : Certificate 135 3420 890 := (.reject ⟨133, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked278 : Certificate.checkMask projection candidates clauses 42408958884514042604587480209520850974848 23972957243725021659891972771382084700 cert278 = true := by
  decide +kernel
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 135 3420 890 := .split ⟨132, of_decide_eq_true rfl⟩ cert211 cert278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 23972957243725021659891972771382084700 cert210 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 23972957243725021659891972771382084700 42408958884514042604587480209520850974848 5468490827978740437073885691679673467996 ⟨132, of_decide_eq_true rfl⟩ cert211 cert278 (by decide +kernel) checked211 checked278
/-- The coverage subtree at node 279; `checked279` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert279 : Certificate 135 3420 890 := (.reject ⟨131, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked279 : Certificate.checkMask projection candidates clauses 36967099469770597020919294104733120280704 21314501252155189914084358650821395548 cert279 = true := by
  decide +kernel
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 135 3420 890 := .split ⟨121, of_decide_eq_true rfl⟩ cert210 cert279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 21314501252155189914084358650821395548 cert209 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 21314501252155189914084358650821395548 36967099469770597020919294104733120280704 23972957243725021659891972771382084700 ⟨121, of_decide_eq_true rfl⟩ cert210 cert279 (by decide +kernel) checked210 checked279
/-- The coverage subtree at node 280; `checked280` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert280 : Certificate 135 3420 890 := (.reject ⟨129, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked280 : Certificate.checkMask projection candidates clauses 36964441013779027189175792333621773285504 21314501252155189911778515641607701596 cert280 = true := by
  decide +kernel
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 135 3420 890 := .split ⟨61, of_decide_eq_true rfl⟩ cert209 cert280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559591552 21314501252155189911778515641607701596 cert208 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559591552 21314501252155189911778515641607701596 36964441013779027189175792333621773285504 21314501252155189914084358650821395548 ⟨61, of_decide_eq_true rfl⟩ cert209 cert280 (by decide +kernel) checked209 checked280
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 135 3420 890 := .split ⟨13, of_decide_eq_true rfl⟩ cert207 cert208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559583360 21314501252155189911778515641607701596 cert206 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559583360 21314501252155189911778515641607701596 36964441013779027189173486490612559591552 21314501252155189911778515641607709788 ⟨13, of_decide_eq_true rfl⟩ cert207 cert208 (by decide +kernel) checked207 checked208
/-- The coverage subtree at node 281; `checked281` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert281 : Certificate 135 3420 890 := (.reject ⟨119, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked281 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559599744 21314501252155189911778515641607685212 cert281 = true := by
  decide +kernel
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 135 3420 890 := .split ⟨14, of_decide_eq_true rfl⟩ cert206 cert281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612559583360 21314501252155189911778515641607685212 cert205 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612559583360 21314501252155189911778515641607685212 36964441013779027189173486490612559599744 21314501252155189911778515641607701596 ⟨14, of_decide_eq_true rfl⟩ cert206 cert281 (by decide +kernel) checked206 checked281
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 135 3420 890 := .split ⟨24, of_decide_eq_true rfl⟩ cert140 cert205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189911778515641607685212 cert139 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189911778515641607685212 36964441013779027189173486490612559583360 21314501252155189911778515641624462428 ⟨24, of_decide_eq_true rfl⟩ cert140 cert205 (by decide +kernel) checked140 checked205
/-- The coverage subtree at node 282; `checked282` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert282 : Certificate 135 3420 890 := (.reject ⟨254, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked282 : Certificate.checkMask projection candidates clauses 36964441013779027189173486631350031161472 21314501252155189911778374904119329884 cert282 = true := by
  decide +kernel
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 135 3420 890 := .split ⟨47, of_decide_eq_true rfl⟩ cert139 cert282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189911778374904119329884 cert138 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189911778374904119329884 36964441013779027189173486631350031161472 21314501252155189911778515641607685212 ⟨47, of_decide_eq_true rfl⟩ cert139 cert282 (by decide +kernel) checked139 checked282
/-- The coverage subtree at node 283; `checked283` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert283 : Certificate 135 3420 890 := (.reject ⟨98, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked283 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490646902544512 21314501252155189911778374869759591516 cert283 = true := by
  decide +kernel
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 135 3420 890 := .split ⟨35, of_decide_eq_true rfl⟩ cert138 cert283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189911778374869759591516 cert137 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189911778374869759591516 36964441013779027189173486490646902544512 21314501252155189911778374904119329884 ⟨35, of_decide_eq_true rfl⟩ cert138 cert283 (by decide +kernel) checked138 checked283
/-- The coverage subtree at node 284; `checked284` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert284 : Certificate 135 3420 890 := (.reject ⟨12, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked284 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806152 21314501252155189911778374869759591508 cert284 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 135 3420 890 := .split ⟨3, of_decide_eq_true rfl⟩ cert137 cert284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189911778374869759591508 cert136 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314501252155189911778374869759591508 36964441013779027189173486490612542806152 21314501252155189911778374869759591516 ⟨3, of_decide_eq_true rfl⟩ cert137 cert284 (by decide +kernel) checked137 checked284
/-- The coverage subtree at node 285; `checked285` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert285 : Certificate 135 3420 890 := (.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨306, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨152, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨158, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨163, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨173, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨518, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨669, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨670, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨671, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨969, of_decide_eq_true rfl⟩)
(.accept ⟨970, of_decide_eq_true rfl⟩)))))
(.reject ⟨655, of_decide_eq_true rfl⟩)))
(.reject ⟨573, of_decide_eq_true rfl⟩))))))
(.reject ⟨519, of_decide_eq_true rfl⟩)))
(.reject ⟨101, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨42, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨294, of_decide_eq_true rfl⟩))))
(.reject ⟨166, of_decide_eq_true rfl⟩))))
(.reject ⟨51, of_decide_eq_true rfl⟩)))))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨283, of_decide_eq_true rfl⟩))
(.reject ⟨214, of_decide_eq_true rfl⟩))
(.reject ⟨102, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked285 : Certificate.checkMask projection candidates clauses 36964441014095939839230543840986718607488 21314500935242539854721024495583790164 cert285 = true := by
  decide +kernel
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 135 3420 890 := .split ⟨98, of_decide_eq_true rfl⟩ cert136 cert285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314500935242539854721024495583790164 cert135 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314500935242539854721024495583790164 36964441014095939839230543840986718607488 21314501252155189911778374869759591508 ⟨98, of_decide_eq_true rfl⟩ cert136 cert285 (by decide +kernel) checked136 checked285
/-- The coverage subtree at node 286; `checked286` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert286 : Certificate 135 3420 890 := (.reject ⟨618, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked286 : Certificate.checkMask projection candidates clauses 36964441013779027193895852973482188019840 21314500935242535132354541625938576468 cert286 = true := by
  decide +kernel
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 135 3420 890 := .split ⟨72, of_decide_eq_true rfl⟩ cert135 cert286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314500935242535132354541625938576468 cert134 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314500935242535132354541625938576468 36964441013779027193895852973482188019840 21314500935242539854721024495583790164 ⟨72, of_decide_eq_true rfl⟩ cert135 cert286 (by decide +kernel) checked135 checked286
/-- The coverage subtree at node 287; `checked287` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert287 : Certificate 135 3420 890 := (.reject ⟨475, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked287 : Certificate.checkMask projection candidates clauses 36964441013781503069252057251162341054592 21314500932766655053783781076140328020 cert287 = true := by
  decide +kernel
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 135 3420 890 := .split ⟨91, of_decide_eq_true rfl⟩ cert134 cert287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314500932766655053783781076140328020 cert133 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314500932766655053783781076140328020 36964441013781503069252057251162341054592 21314500935242535132354541625938576468 ⟨91, of_decide_eq_true rfl⟩ cert134 cert287 (by decide +kernel) checked134 checked287
/-- The coverage subtree at node 288; `checked288` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert288 : Certificate 135 3420 890 := (.reject ⟨442, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked288 : Certificate.checkMask projection candidates clauses 36964441013779065874799714158746133403776 21314500932727969427556112942549730388 cert288 = true := by
  decide +kernel
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 135 3420 890 := .split ⟨85, of_decide_eq_true rfl⟩ cert133 cert288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314500932727969427556112942549730388 cert132 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314500932727969427556112942549730388 36964441013779065874799714158746133403776 21314500932766655053783781076140328020 ⟨85, of_decide_eq_true rfl⟩ cert133 cert288 (by decide +kernel) checked133 checked288
/-- The coverage subtree at node 289; `checked289` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert289 : Certificate 135 3420 890 := (.reject ⟨405, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked289 : Certificate.checkMask projection candidates clauses 36964441054343846396476827338507045378176 21314460367908762124215265048047158356 cert289 = true := by
  decide +kernel
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 135 3420 890 := .split ⟨105, of_decide_eq_true rfl⟩ cert132 cert289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314460367908762124215265048047158356 cert131 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314460367908762124215265048047158356 36964441054343846396476827338507045378176 21314500932727969427556112942549730388 ⟨105, of_decide_eq_true rfl⟩ cert132 cert289 (by decide +kernel) checked132 checked289
/-- The coverage subtree at node 290; `checked290` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert290 : Certificate 135 3420 890 := (.reject ⟨232, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked290 : Certificate.checkMask projection candidates clauses 36964441013779027189173486499408635828352 21314460367908762124215256251954136148 cert290 = true := by
  decide +kernel
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 135 3420 890 := .split ⟨43, of_decide_eq_true rfl⟩ cert131 cert290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314460367908762124215256251954136148 cert130 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314460367908762124215256251954136148 36964441013779027189173486499408635828352 21314460367908762124215265048047158356 ⟨43, of_decide_eq_true rfl⟩ cert131 cert290 (by decide +kernel) checked131 checked290
/-- The coverage subtree at node 291; `checked291` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert291 : Certificate 135 3420 890 := (.reject ⟨224, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked291 : Certificate.checkMask projection candidates clauses 36964441013779027189173486495010589317248 21314460367908762124215251853907625044 cert291 = true := by
  decide +kernel
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 135 3420 890 := .split ⟨42, of_decide_eq_true rfl⟩ cert130 cert291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314460367908762124215251853907625044 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314460367908762124215251853907625044 36964441013779027189173486495010589317248 21314460367908762124215256251954136148 ⟨42, of_decide_eq_true rfl⟩ cert130 cert291 (by decide +kernel) checked130 checked291
/-- The coverage subtree at node 292; `checked292` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert292 : Certificate 135 3420 890 := (.reject ⟨174, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked292 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490681262282880 21314460367908762124215251785188148308 cert292 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 135 3420 890 := .split ⟨36, of_decide_eq_true rfl⟩ cert129 cert292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314460367908762124215251785188148308 cert128 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314460367908762124215251785188148308 36964441013779027189173486490681262282880 21314460367908762124215251853907625044 ⟨36, of_decide_eq_true rfl⟩ cert129 cert292 (by decide +kernel) checked129 checked292
/-- The coverage subtree at node 293; `checked293` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert293 : Certificate 135 3420 890 := (.reject ⟨140, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked293 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612811241600 21314460367908762124215251784919712852 cert293 = true := by
  decide +kernel
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 135 3420 890 := .split ⟨28, of_decide_eq_true rfl⟩ cert128 cert293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314460367908762124215251784919712852 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314460367908762124215251784919712852 36964441013779027189173486490612811241600 21314460367908762124215251785188148308 ⟨28, of_decide_eq_true rfl⟩ cert128 cert293 (by decide +kernel) checked128 checked293
/-- The coverage subtree at node 294; `checked294` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert294 : Certificate 135 3420 890 := (.reject ⟨96, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked294 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612543854720 21314460367908762124215251784918664276 cert294 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 135 3420 890 := .split ⟨20, of_decide_eq_true rfl⟩ cert127 cert294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314460367908762124215251784918664276 cert126 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314460367908762124215251784918664276 36964441013779027189173486490612543854720 21314460367908762124215251784919712852 ⟨20, of_decide_eq_true rfl⟩ cert127 cert294 (by decide +kernel) checked127 checked294
/-- The coverage subtree at node 296; `checked296` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert296 : Certificate 135 3420 890 := (.reject ⟨61, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked296 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612543330432 21314460367908762124215251853637616724 cert296 = true := by
  decide +kernel
/-- The coverage subtree at node 298; `checked298` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert298 : Certificate 135 3420 890 := (.reject ⟨62, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked298 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490681262807168 21314460367909366587125059099505493076 cert298 = true := by
  decide +kernel
/-- The coverage subtree at node 300; `checked300` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert300 : Certificate 135 3420 890 := (.reject ⟨64, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked300 : Certificate.checkMask projection candidates clauses 36964441013779027793636396297995850160256 21314622627185591337578643362928428116 cert300 = true := by
  decide +kernel
/-- The coverage subtree at node 302; `checked302` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert302 : Certificate 135 3420 890 := (.reject ⟨65, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked302 : Certificate.checkMask projection candidates clauses 36964441176038304622849759689573860448384 701879194209785689050964466648454562900 cert302 = true := by
  decide +kernel
/-- The coverage subtree at node 304; `checked304` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert304 : Certificate 135 3420 890 := (.reject ⟨69, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked304 : Certificate.checkMask projection candidates clauses 37645005909880181549776508904437396871296 21314460367908762124215256182964651092 cert304 = true := by
  decide +kernel
/-- The coverage subtree at node 306; `checked306` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert306 : Certificate 135 3420 890 := (.reject ⟨70, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked306 : Certificate.checkMask projection candidates clauses 37645005909880181549776508908835443382400 21314460367908762124215260581011162196 cert306 = true := by
  decide +kernel
/-- The coverage subtree at node 309; `checked309` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert309 : Certificate 135 3420 890 := (.reject ⟨84, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked309 : Certificate.checkMask projection candidates clauses 37645005909880181549776508917631536404608 21314460367908762124215251784918402388 cert309 = true := by
  decide +kernel
/-- The coverage subtree at node 311; `checked311` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert311 : Certificate 135 3420 890 := (.reject ⟨176, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked311 : Certificate.checkMask projection candidates clauses 37645005909880181549776508917631536666752 21314460367908766846581734654563353940 cert311 = true := by
  decide +kernel
/-- The coverage subtree at node 313; `checked313` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert313 : Certificate 135 3420 890 := (.reject ⟨177, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked313 : Certificate.checkMask projection candidates clauses 37645005909880181554498875400501181880448 21314460370384642202786012334716388692 cert313 = true := by
  decide +kernel
/-- The coverage subtree at node 316; `checked316` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert316 : Certificate 135 3420 890 := (.reject ⟨232, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked316 : Certificate.checkMask projection candidates clauses 37645005909882657434577446161050980128896 21314460367908762125368173289793422676 cert316 = true := by
  decide +kernel
/-- The coverage subtree at node 318; `checked318` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert318 : Certificate 135 3420 890 := (.reject ⟨478, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked318 : Certificate.checkMask projection candidates clauses 37645005909882657434577446161051248564352 21314500932727969428709021184027559252 cert318 = true := by
  decide +kernel
/-- The coverage subtree at node 320; `checked320` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert320 : Certificate 135 3420 890 := (.reject ⟨497, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked320 : Certificate.checkMask projection candidates clauses 37645005950447476641880787008945751136384 21314460367908837683231899203848406356 cert320 = true := by
  decide +kernel
/-- The coverage subtree at node 322; `checked322` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert322 : Certificate 135 3420 890 := (.reject ⟨379, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked322 : Certificate.checkMask projection candidates clauses 37645005950447476717438650734860074555520 21314460367908762125368173289659204948 cert322 = true := by
  decide +kernel
/-- The coverage subtree at node 325; `checked325` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert325 : Certificate 135 3420 890 := (.reject ⟨561, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked325 : Certificate.checkMask projection candidates clauses 37645005950447476717438650734860208773248 21314784886481763365208790512340862292 cert325 = true := by
  decide +kernel
/-- The coverage subtree at node 339; `checked339` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert339 : Certificate 135 3420 890 := (.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨155, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨200, of_decide_eq_true rfl⟩)
(.accept ⟨201, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨493, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨538, of_decide_eq_true rfl⟩)
(.accept ⟨539, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨165, of_decide_eq_true rfl⟩)
(.accept ⟨166, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨210, of_decide_eq_true rfl⟩)
(.accept ⟨211, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨503, of_decide_eq_true rfl⟩)
(.accept ⟨504, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨548, of_decide_eq_true rfl⟩)
(.accept ⟨549, of_decide_eq_true rfl⟩))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨157, of_decide_eq_true rfl⟩)
(.accept ⟨158, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨202, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨495, of_decide_eq_true rfl⟩)
(.accept ⟨496, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨540, of_decide_eq_true rfl⟩)
(.accept ⟨541, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨167, of_decide_eq_true rfl⟩)
(.accept ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨212, of_decide_eq_true rfl⟩)
(.accept ⟨213, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨505, of_decide_eq_true rfl⟩)
(.accept ⟨506, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨550, of_decide_eq_true rfl⟩)
(.accept ⟨551, of_decide_eq_true rfl⟩))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.accept ⟨204, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨334, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨497, of_decide_eq_true rfl⟩)
(.accept ⟨542, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨644, of_decide_eq_true rfl⟩)
(.accept ⟨653, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨169, of_decide_eq_true rfl⟩)
(.accept ⟨214, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨327, of_decide_eq_true rfl⟩)
(.accept ⟨337, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨507, of_decide_eq_true rfl⟩)
(.accept ⟨552, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨646, of_decide_eq_true rfl⟩)
(.accept ⟨655, of_decide_eq_true rfl⟩))))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1127, of_decide_eq_true rfl⟩)
(.accept ⟨1128, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1172, of_decide_eq_true rfl⟩)
(.accept ⟨1173, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1137, of_decide_eq_true rfl⟩)
(.accept ⟨1138, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1182, of_decide_eq_true rfl⟩)
(.accept ⟨1183, of_decide_eq_true rfl⟩)))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1129, of_decide_eq_true rfl⟩)
(.accept ⟨1130, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1174, of_decide_eq_true rfl⟩)
(.accept ⟨1175, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1139, of_decide_eq_true rfl⟩)
(.accept ⟨1140, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1184, of_decide_eq_true rfl⟩)
(.accept ⟨1185, of_decide_eq_true rfl⟩)))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1131, of_decide_eq_true rfl⟩)
(.accept ⟨1176, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1285, of_decide_eq_true rfl⟩)
(.accept ⟨1295, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1141, of_decide_eq_true rfl⟩)
(.accept ⟨1186, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1288, of_decide_eq_true rfl⟩)
(.accept ⟨1298, of_decide_eq_true rfl⟩)))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.reject ⟨384, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨160, of_decide_eq_true rfl⟩)
(.accept ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨205, of_decide_eq_true rfl⟩)
(.accept ⟨206, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨498, of_decide_eq_true rfl⟩)
(.accept ⟨499, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨543, of_decide_eq_true rfl⟩)
(.accept ⟨544, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨162, of_decide_eq_true rfl⟩)
(.accept ⟨163, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.accept ⟨208, of_decide_eq_true rfl⟩)))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨500, of_decide_eq_true rfl⟩)
(.accept ⟨501, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨545, of_decide_eq_true rfl⟩)
(.accept ⟨546, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨164, of_decide_eq_true rfl⟩)
(.accept ⟨209, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨326, of_decide_eq_true rfl⟩)
(.accept ⟨336, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨502, of_decide_eq_true rfl⟩)
(.accept ⟨547, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨645, of_decide_eq_true rfl⟩)
(.accept ⟨654, of_decide_eq_true rfl⟩))))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1132, of_decide_eq_true rfl⟩)
(.accept ⟨1133, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1177, of_decide_eq_true rfl⟩)
(.accept ⟨1178, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1134, of_decide_eq_true rfl⟩)
(.accept ⟨1135, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1179, of_decide_eq_true rfl⟩)
(.accept ⟨1180, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1136, of_decide_eq_true rfl⟩)
(.accept ⟨1181, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1287, of_decide_eq_true rfl⟩)
(.accept ⟨1297, of_decide_eq_true rfl⟩)))))))
(.reject ⟨384, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨565, of_decide_eq_true rfl⟩)))))))
(.reject ⟨443, of_decide_eq_true rfl⟩))
(.reject ⟨278, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨466, of_decide_eq_true rfl⟩))
(.reject ⟨283, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1386, of_decide_eq_true rfl⟩)
(.accept ⟨1387, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1698, of_decide_eq_true rfl⟩)
(.accept ⟨1699, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1481, of_decide_eq_true rfl⟩)
(.accept ⟨1482, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1793, of_decide_eq_true rfl⟩)
(.accept ⟨1794, of_decide_eq_true rfl⟩)))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1388, of_decide_eq_true rfl⟩)
(.accept ⟨1389, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1700, of_decide_eq_true rfl⟩)
(.accept ⟨1701, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1483, of_decide_eq_true rfl⟩)
(.accept ⟨1484, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1795, of_decide_eq_true rfl⟩)
(.accept ⟨1796, of_decide_eq_true rfl⟩)))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1390, of_decide_eq_true rfl⟩)
(.accept ⟨1558, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1702, of_decide_eq_true rfl⟩)
(.accept ⟨1870, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1485, of_decide_eq_true rfl⟩)
(.accept ⟨1609, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1797, of_decide_eq_true rfl⟩)
(.accept ⟨1921, of_decide_eq_true rfl⟩)))))))))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1391, of_decide_eq_true rfl⟩)
(.accept ⟨1392, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1486, of_decide_eq_true rfl⟩)
(.accept ⟨1487, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1703, of_decide_eq_true rfl⟩)
(.accept ⟨1704, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1798, of_decide_eq_true rfl⟩)
(.accept ⟨1799, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1393, of_decide_eq_true rfl⟩)
(.accept ⟨1394, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1488, of_decide_eq_true rfl⟩)
(.accept ⟨1489, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1705, of_decide_eq_true rfl⟩)
(.accept ⟨1706, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1800, of_decide_eq_true rfl⟩)
(.accept ⟨1801, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨1395, of_decide_eq_true rfl⟩)
(.accept ⟨1490, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨1559, of_decide_eq_true rfl⟩)
(.accept ⟨1610, of_decide_eq_true rfl⟩)))
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨1707, of_decide_eq_true rfl⟩)
(.accept ⟨1802, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨1871, of_decide_eq_true rfl⟩)
(.accept ⟨1922, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨278, of_decide_eq_true rfl⟩)))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨101, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨121, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2240, of_decide_eq_true rfl⟩)
(.accept ⟨2241, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2440, of_decide_eq_true rfl⟩)
(.accept ⟨2441, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2335, of_decide_eq_true rfl⟩)
(.accept ⟨2336, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2535, of_decide_eq_true rfl⟩)
(.accept ⟨2536, of_decide_eq_true rfl⟩)))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2242, of_decide_eq_true rfl⟩)
(.accept ⟨2243, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2442, of_decide_eq_true rfl⟩)
(.accept ⟨2443, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2337, of_decide_eq_true rfl⟩)
(.accept ⟨2338, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2537, of_decide_eq_true rfl⟩)
(.accept ⟨2538, of_decide_eq_true rfl⟩)))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2244, of_decide_eq_true rfl⟩)
(.accept ⟨2444, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2612, of_decide_eq_true rfl⟩)
(.accept ⟨2724, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2339, of_decide_eq_true rfl⟩)
(.accept ⟨2539, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2663, of_decide_eq_true rfl⟩)
(.accept ⟨2775, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2874, of_decide_eq_true rfl⟩)
(.accept ⟨2875, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3079, of_decide_eq_true rfl⟩)
(.accept ⟨3080, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2959, of_decide_eq_true rfl⟩)
(.accept ⟨2960, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3164, of_decide_eq_true rfl⟩)
(.accept ⟨3165, of_decide_eq_true rfl⟩)))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2876, of_decide_eq_true rfl⟩)
(.accept ⟨2877, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3081, of_decide_eq_true rfl⟩)
(.accept ⟨3082, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2961, of_decide_eq_true rfl⟩)
(.accept ⟨2962, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3166, of_decide_eq_true rfl⟩)
(.accept ⟨3167, of_decide_eq_true rfl⟩)))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2878, of_decide_eq_true rfl⟩)
(.accept ⟨3083, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3248, of_decide_eq_true rfl⟩)
(.accept ⟨3363, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2963, of_decide_eq_true rfl⟩)
(.accept ⟨3168, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3297, of_decide_eq_true rfl⟩)
(.accept ⟨3412, of_decide_eq_true rfl⟩))))))))))))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2245, of_decide_eq_true rfl⟩)
(.accept ⟨2246, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2340, of_decide_eq_true rfl⟩)
(.accept ⟨2341, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2445, of_decide_eq_true rfl⟩)
(.accept ⟨2446, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2540, of_decide_eq_true rfl⟩)
(.accept ⟨2541, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2247, of_decide_eq_true rfl⟩)
(.accept ⟨2248, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2342, of_decide_eq_true rfl⟩)
(.accept ⟨2343, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2447, of_decide_eq_true rfl⟩)
(.accept ⟨2448, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2542, of_decide_eq_true rfl⟩)
(.accept ⟨2543, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2249, of_decide_eq_true rfl⟩)
(.accept ⟨2344, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2449, of_decide_eq_true rfl⟩)
(.accept ⟨2544, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2613, of_decide_eq_true rfl⟩)
(.accept ⟨2664, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2725, of_decide_eq_true rfl⟩)
(.accept ⟨2776, of_decide_eq_true rfl⟩))))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2879, of_decide_eq_true rfl⟩)
(.accept ⟨2880, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2964, of_decide_eq_true rfl⟩)
(.accept ⟨2965, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3084, of_decide_eq_true rfl⟩)
(.accept ⟨3085, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3169, of_decide_eq_true rfl⟩)
(.accept ⟨3170, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2881, of_decide_eq_true rfl⟩)
(.accept ⟨2882, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2966, of_decide_eq_true rfl⟩)
(.accept ⟨2967, of_decide_eq_true rfl⟩)))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3086, of_decide_eq_true rfl⟩)
(.accept ⟨3087, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3171, of_decide_eq_true rfl⟩)
(.accept ⟨3172, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨2883, of_decide_eq_true rfl⟩)
(.accept ⟨2968, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨3088, of_decide_eq_true rfl⟩)
(.accept ⟨3173, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨3249, of_decide_eq_true rfl⟩)
(.accept ⟨3298, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨3364, of_decide_eq_true rfl⟩)
(.accept ⟨3414, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨278, of_decide_eq_true rfl⟩)))
(.reject ⟨636, of_decide_eq_true rfl⟩))))
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨129, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨119, of_decide_eq_true rfl⟩)))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨42, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked339 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349504 5479124611382657108480326663363156411740 cert339 = true := by
  decide +kernel
/-- The coverage subtree at node 344; `checked344` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert344 : Certificate 135 3420 890 := (.reject ⟨317, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked344 : Certificate.checkMask projection candidates clauses 37645006274966030376160525423195582175360 5479124611382657108187487415951374320988 cert344 = true := by
  decide +kernel
/-- The coverage subtree at node 347; `checked347` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert347 : Certificate 135 3420 890 := (.reject ⟨318, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked347 : Certificate.checkMask projection candidates clauses 37645006274966030376160527674995395860608 5479124611541190804468469175605829731676 cert347 = true := by
  decide +kernel
/-- The coverage subtree at node 349; `checked349` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert349 : Certificate 135 3420 890 := (.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨170, of_decide_eq_true rfl⟩)
(.accept ⟨171, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨508, of_decide_eq_true rfl⟩)
(.accept ⟨509, of_decide_eq_true rfl⟩)))
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.accept ⟨181, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨518, of_decide_eq_true rfl⟩)
(.accept ⟨519, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨176, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨513, of_decide_eq_true rfl⟩)
(.accept ⟨514, of_decide_eq_true rfl⟩)))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨190, of_decide_eq_true rfl⟩)
(.accept ⟨191, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨528, of_decide_eq_true rfl⟩)
(.accept ⟨529, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨172, of_decide_eq_true rfl⟩)
(.accept ⟨173, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨510, of_decide_eq_true rfl⟩)
(.accept ⟨511, of_decide_eq_true rfl⟩)))
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨182, of_decide_eq_true rfl⟩)
(.accept ⟨183, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨520, of_decide_eq_true rfl⟩)
(.accept ⟨521, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨177, of_decide_eq_true rfl⟩)
(.accept ⟨178, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨515, of_decide_eq_true rfl⟩)
(.accept ⟨516, of_decide_eq_true rfl⟩)))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨192, of_decide_eq_true rfl⟩)
(.accept ⟨193, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨530, of_decide_eq_true rfl⟩)
(.accept ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨174, of_decide_eq_true rfl⟩)
(.accept ⟨328, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨512, of_decide_eq_true rfl⟩)
(.accept ⟨647, of_decide_eq_true rfl⟩)))
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨330, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨522, of_decide_eq_true rfl⟩)
(.accept ⟨649, of_decide_eq_true rfl⟩))))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨179, of_decide_eq_true rfl⟩)
(.accept ⟨329, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨517, of_decide_eq_true rfl⟩)
(.accept ⟨648, of_decide_eq_true rfl⟩)))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨194, of_decide_eq_true rfl⟩)
(.accept ⟨332, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨532, of_decide_eq_true rfl⟩)
(.accept ⟨651, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨185, of_decide_eq_true rfl⟩)
(.accept ⟨186, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨523, of_decide_eq_true rfl⟩)
(.accept ⟨524, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨195, of_decide_eq_true rfl⟩)
(.accept ⟨196, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨533, of_decide_eq_true rfl⟩)
(.accept ⟨534, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨187, of_decide_eq_true rfl⟩)
(.accept ⟨188, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨525, of_decide_eq_true rfl⟩)
(.accept ⟨526, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨197, of_decide_eq_true rfl⟩)
(.accept ⟨198, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨535, of_decide_eq_true rfl⟩)
(.accept ⟨536, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨189, of_decide_eq_true rfl⟩)
(.accept ⟨331, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨527, of_decide_eq_true rfl⟩)
(.accept ⟨650, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨199, of_decide_eq_true rfl⟩)
(.accept ⟨333, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨537, of_decide_eq_true rfl⟩)
(.accept ⟨652, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))))))))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1142, of_decide_eq_true rfl⟩)
(.accept ⟨1143, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1152, of_decide_eq_true rfl⟩)
(.accept ⟨1153, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1147, of_decide_eq_true rfl⟩)
(.accept ⟨1148, of_decide_eq_true rfl⟩))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1162, of_decide_eq_true rfl⟩)
(.accept ⟨1163, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1144, of_decide_eq_true rfl⟩)
(.accept ⟨1145, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1154, of_decide_eq_true rfl⟩)
(.accept ⟨1155, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1149, of_decide_eq_true rfl⟩)
(.accept ⟨1150, of_decide_eq_true rfl⟩))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1164, of_decide_eq_true rfl⟩)
(.accept ⟨1165, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1146, of_decide_eq_true rfl⟩)
(.accept ⟨1289, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1156, of_decide_eq_true rfl⟩)
(.accept ⟨1291, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1151, of_decide_eq_true rfl⟩)
(.accept ⟨1290, of_decide_eq_true rfl⟩))
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1166, of_decide_eq_true rfl⟩)
(.accept ⟨1293, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1157, of_decide_eq_true rfl⟩)
(.accept ⟨1158, of_decide_eq_true rfl⟩))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1167, of_decide_eq_true rfl⟩)
(.accept ⟨1168, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1159, of_decide_eq_true rfl⟩)
(.accept ⟨1160, of_decide_eq_true rfl⟩))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1169, of_decide_eq_true rfl⟩)
(.accept ⟨1170, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1161, of_decide_eq_true rfl⟩)
(.accept ⟨1292, of_decide_eq_true rfl⟩))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1171, of_decide_eq_true rfl⟩)
(.accept ⟨1294, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))))))))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨384, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨466, of_decide_eq_true rfl⟩))
(.reject ⟨283, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked349 : Certificate.checkMask projection candidates clauses 37645006274966107747412983011262577055872 5479124611541113433216013839338665313628 cert349 = true := by
  decide +kernel
/-- The coverage subtree at node 350; `checked350` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert350 : Certificate 135 3420 890 := (.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1396, of_decide_eq_true rfl⟩)
(.accept ⟨1397, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1401, of_decide_eq_true rfl⟩)
(.accept ⟨1402, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1491, of_decide_eq_true rfl⟩)
(.accept ⟨1492, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1496, of_decide_eq_true rfl⟩)
(.accept ⟨1497, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1398, of_decide_eq_true rfl⟩)
(.accept ⟨1399, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1403, of_decide_eq_true rfl⟩)
(.accept ⟨1404, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1493, of_decide_eq_true rfl⟩)
(.accept ⟨1494, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1498, of_decide_eq_true rfl⟩)
(.accept ⟨1499, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1400, of_decide_eq_true rfl⟩)
(.accept ⟨1560, of_decide_eq_true rfl⟩))
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1405, of_decide_eq_true rfl⟩)
(.accept ⟨1561, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.accept ⟨1495, of_decide_eq_true rfl⟩)
(.accept ⟨1500, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.accept ⟨1611, of_decide_eq_true rfl⟩)
(.accept ⟨1612, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))))))
(.reject ⟨575, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1708, of_decide_eq_true rfl⟩)
(.accept ⟨1709, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1803, of_decide_eq_true rfl⟩)
(.accept ⟨1804, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1713, of_decide_eq_true rfl⟩)
(.accept ⟨1714, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1808, of_decide_eq_true rfl⟩)
(.accept ⟨1809, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1710, of_decide_eq_true rfl⟩)
(.accept ⟨1711, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1805, of_decide_eq_true rfl⟩)
(.accept ⟨1806, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1715, of_decide_eq_true rfl⟩)
(.accept ⟨1716, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1810, of_decide_eq_true rfl⟩)
(.accept ⟨1811, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1712, of_decide_eq_true rfl⟩)
(.accept ⟨1872, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1807, of_decide_eq_true rfl⟩)
(.accept ⟨1923, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1717, of_decide_eq_true rfl⟩)
(.accept ⟨1873, of_decide_eq_true rfl⟩))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1812, of_decide_eq_true rfl⟩)
(.accept ⟨1924, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))))))))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1406, of_decide_eq_true rfl⟩)
(.accept ⟨1407, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1408, of_decide_eq_true rfl⟩)
(.accept ⟨1409, of_decide_eq_true rfl⟩))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1410, of_decide_eq_true rfl⟩)
(.accept ⟨1562, of_decide_eq_true rfl⟩))))))
(.reject ⟨575, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨1718, of_decide_eq_true rfl⟩)
(.accept ⟨1719, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨1720, of_decide_eq_true rfl⟩)
(.accept ⟨1721, of_decide_eq_true rfl⟩))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.accept ⟨1722, of_decide_eq_true rfl⟩)
(.accept ⟨1874, of_decide_eq_true rfl⟩))))))))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))
(.reject ⟨101, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨121, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2250, of_decide_eq_true rfl⟩)
(.accept ⟨2251, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2450, of_decide_eq_true rfl⟩)
(.accept ⟨2451, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2345, of_decide_eq_true rfl⟩)
(.accept ⟨2346, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2545, of_decide_eq_true rfl⟩)
(.accept ⟨2546, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2252, of_decide_eq_true rfl⟩)
(.accept ⟨2253, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2452, of_decide_eq_true rfl⟩)
(.accept ⟨2453, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2347, of_decide_eq_true rfl⟩)
(.accept ⟨2348, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2547, of_decide_eq_true rfl⟩)
(.accept ⟨2548, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2254, of_decide_eq_true rfl⟩)
(.accept ⟨2454, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2614, of_decide_eq_true rfl⟩)
(.accept ⟨2726, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2349, of_decide_eq_true rfl⟩)
(.accept ⟨2549, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2665, of_decide_eq_true rfl⟩)
(.accept ⟨2777, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2884, of_decide_eq_true rfl⟩)
(.accept ⟨2885, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3089, of_decide_eq_true rfl⟩)
(.accept ⟨3090, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2969, of_decide_eq_true rfl⟩)
(.accept ⟨2970, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3174, of_decide_eq_true rfl⟩)
(.accept ⟨3175, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2886, of_decide_eq_true rfl⟩)
(.accept ⟨2887, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3091, of_decide_eq_true rfl⟩)
(.accept ⟨3092, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2971, of_decide_eq_true rfl⟩)
(.accept ⟨2972, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3176, of_decide_eq_true rfl⟩)
(.accept ⟨3177, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2888, of_decide_eq_true rfl⟩)
(.accept ⟨3093, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3250, of_decide_eq_true rfl⟩)
(.accept ⟨3365, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2973, of_decide_eq_true rfl⟩)
(.accept ⟨3178, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3299, of_decide_eq_true rfl⟩)
(.accept ⟨3415, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2255, of_decide_eq_true rfl⟩)
(.accept ⟨2256, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2455, of_decide_eq_true rfl⟩)
(.accept ⟨2456, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2260, of_decide_eq_true rfl⟩)
(.accept ⟨2261, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2460, of_decide_eq_true rfl⟩)
(.accept ⟨2461, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2257, of_decide_eq_true rfl⟩)
(.accept ⟨2258, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2457, of_decide_eq_true rfl⟩)
(.accept ⟨2458, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2262, of_decide_eq_true rfl⟩)
(.accept ⟨2263, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2462, of_decide_eq_true rfl⟩)
(.accept ⟨2463, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2259, of_decide_eq_true rfl⟩)
(.accept ⟨2459, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2615, of_decide_eq_true rfl⟩)
(.accept ⟨2727, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2264, of_decide_eq_true rfl⟩)
(.accept ⟨2464, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2616, of_decide_eq_true rfl⟩)
(.accept ⟨2728, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2350, of_decide_eq_true rfl⟩)
(.accept ⟨2351, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2550, of_decide_eq_true rfl⟩)
(.accept ⟨2551, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2352, of_decide_eq_true rfl⟩)
(.accept ⟨2353, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2552, of_decide_eq_true rfl⟩)
(.accept ⟨2553, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2354, of_decide_eq_true rfl⟩)
(.accept ⟨2554, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2666, of_decide_eq_true rfl⟩)
(.accept ⟨2778, of_decide_eq_true rfl⟩)))))))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))
(.reject ⟨1, of_decide_eq_true rfl⟩)))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2889, of_decide_eq_true rfl⟩)
(.accept ⟨2890, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3094, of_decide_eq_true rfl⟩)
(.accept ⟨3095, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2894, of_decide_eq_true rfl⟩)
(.accept ⟨2895, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3099, of_decide_eq_true rfl⟩)
(.accept ⟨3100, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2899, of_decide_eq_true rfl⟩)
(.accept ⟨2900, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3104, of_decide_eq_true rfl⟩)
(.accept ⟨3105, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2904, of_decide_eq_true rfl⟩)
(.accept ⟨2905, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3109, of_decide_eq_true rfl⟩)
(.accept ⟨3110, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2891, of_decide_eq_true rfl⟩)
(.accept ⟨2892, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3096, of_decide_eq_true rfl⟩)
(.accept ⟨3097, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2896, of_decide_eq_true rfl⟩)
(.accept ⟨2897, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3101, of_decide_eq_true rfl⟩)
(.accept ⟨3102, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2901, of_decide_eq_true rfl⟩)
(.accept ⟨2902, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3106, of_decide_eq_true rfl⟩)
(.accept ⟨3107, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2906, of_decide_eq_true rfl⟩)
(.accept ⟨2907, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3111, of_decide_eq_true rfl⟩)
(.accept ⟨3112, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2893, of_decide_eq_true rfl⟩)
(.accept ⟨3098, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3251, of_decide_eq_true rfl⟩)
(.accept ⟨3366, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2898, of_decide_eq_true rfl⟩)
(.accept ⟨3103, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3252, of_decide_eq_true rfl⟩)
(.accept ⟨3367, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2903, of_decide_eq_true rfl⟩)
(.accept ⟨3108, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3253, of_decide_eq_true rfl⟩)
(.accept ⟨3368, of_decide_eq_true rfl⟩)))
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2908, of_decide_eq_true rfl⟩)
(.accept ⟨3113, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3254, of_decide_eq_true rfl⟩)
(.accept ⟨3369, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2974, of_decide_eq_true rfl⟩)
(.accept ⟨2975, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3179, of_decide_eq_true rfl⟩)
(.accept ⟨3180, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨2979, of_decide_eq_true rfl⟩)
(.accept ⟨2980, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.accept ⟨3184, of_decide_eq_true rfl⟩)
(.accept ⟨3185, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2976, of_decide_eq_true rfl⟩)
(.accept ⟨2977, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3181, of_decide_eq_true rfl⟩)
(.accept ⟨3182, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨2981, of_decide_eq_true rfl⟩)
(.accept ⟨2982, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.accept ⟨3186, of_decide_eq_true rfl⟩)
(.accept ⟨3187, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2978, of_decide_eq_true rfl⟩)
(.accept ⟨3183, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3300, of_decide_eq_true rfl⟩)
(.accept ⟨3416, of_decide_eq_true rfl⟩)))
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨2983, of_decide_eq_true rfl⟩)
(.accept ⟨3188, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨3301, of_decide_eq_true rfl⟩)
(.accept ⟨3417, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩)))))))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩)))
(.reject ⟨1, of_decide_eq_true rfl⟩)))))))
(.reject ⟨636, of_decide_eq_true rfl⟩)))))
(.reject ⟨119, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked350 : Certificate.checkMask projection candidates clauses 37645006274966107747412983011262593833088 5479124611541113433216013839338648536412 cert350 = true := by
  decide +kernel
/-- The coverage subtree at node 348; `checked348` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert348 : Certificate 135 3420 890 := .split ⟨24, of_decide_eq_true rfl⟩ cert349 cert350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked348 : Certificate.checkMask projection candidates clauses 37645006274966107747412983011262577055872 5479124611541113433216013839338648536412 cert348 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966107747412983011262577055872 5479124611541113433216013839338648536412 37645006274966107747412983011262593833088 5479124611541113433216013839338665313628 ⟨24, of_decide_eq_true rfl⟩ cert349 cert350 (by decide +kernel) checked349 checked350
/-- The coverage subtree at node 346; `checked346` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert346 : Certificate 135 3420 890 := .split ⟨86, of_decide_eq_true rfl⟩ cert347 cert348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked346 : Certificate.checkMask projection candidates clauses 37645006274966030376160527674995395860608 5479124611541113433216013839338648536412 cert346 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030376160527674995395860608 5479124611541113433216013839338648536412 37645006274966107747412983011262577055872 5479124611541190804468469175605829731676 ⟨86, of_decide_eq_true rfl⟩ cert347 cert348 (by decide +kernel) checked347 checked348
/-- The coverage subtree at node 351; `checked351` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert351 : Certificate 135 3420 890 := (.reject ⟨278, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked351 : Certificate.checkMask projection candidates clauses 37645006275124486701189056350182483761280 5479124611382657108187485164151560635740 cert351 = true := by
  decide +kernel
/-- The coverage subtree at node 345; `checked345` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert345 : Certificate 135 3420 890 := .split ⟨97, of_decide_eq_true rfl⟩ cert346 cert351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked345 : Certificate.checkMask projection candidates clauses 37645006274966030376160527674995395860608 5479124611382657108187485164151560635740 cert345 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030376160527674995395860608 5479124611382657108187485164151560635740 37645006275124486701189056350182483761280 5479124611541113433216013839338648536412 ⟨97, of_decide_eq_true rfl⟩ cert346 cert351 (by decide +kernel) checked346 checked351
/-- The coverage subtree at node 343; `checked343` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert343 : Certificate 135 3420 890 := .split ⟨51, of_decide_eq_true rfl⟩ cert344 cert345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked343 : Certificate.checkMask projection candidates clauses 37645006274966030376160525423195582175360 5479124611382657108187485164151560635740 cert343 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030376160525423195582175360 5479124611382657108187485164151560635740 37645006274966030376160527674995395860608 5479124611382657108187487415951374320988 ⟨51, of_decide_eq_true rfl⟩ cert344 cert345 (by decide +kernel) checked344 checked345
/-- The coverage subtree at node 352; `checked352` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert352 : Certificate 135 3420 890 := (.reject ⟨316, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked352 : Certificate.checkMask projection candidates clauses 37645006274966030376162831266204795869312 5479124611382657108185179321142346941788 cert352 = true := by
  decide +kernel
/-- The coverage subtree at node 342; `checked342` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert342 : Certificate 135 3420 890 := .split ⟨61, of_decide_eq_true rfl⟩ cert343 cert352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked342 : Certificate.checkMask projection candidates clauses 37645006274966030376160525423195582175360 5479124611382657108185179321142346941788 cert342 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030376160525423195582175360 5479124611382657108185179321142346941788 37645006274966030376162831266204795869312 5479124611382657108187485164151560635740 ⟨61, of_decide_eq_true rfl⟩ cert343 cert352 (by decide +kernel) checked343 checked352
/-- The coverage subtree at node 353; `checked353` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert353 : Certificate 135 3420 890 := (.reject ⟨257, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked353 : Certificate.checkMask projection candidates clauses 37645006274966030376160525986145535596672 5479124611382657108185178758192393520476 cert353 = true := by
  decide +kernel
/-- The coverage subtree at node 341; `checked341` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert341 : Certificate 135 3420 890 := .split ⟨49, of_decide_eq_true rfl⟩ cert342 cert353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked341 : Certificate.checkMask projection candidates clauses 37645006274966030376160525423195582175360 5479124611382657108185178758192393520476 cert341 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030376160525423195582175360 5479124611382657108185178758192393520476 37645006274966030376160525986145535596672 5479124611382657108185179321142346941788 ⟨49, of_decide_eq_true rfl⟩ cert342 cert353 (by decide +kernel) checked342 checked353
/-- The coverage subtree at node 354; `checked354` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert354 : Certificate 135 3420 890 := (.reject ⟨83, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked354 : Certificate.checkMask projection candidates clauses 37645006274966030376160525423204172109952 5479124611382657108185178758183803585884 cert354 = true := by
  decide +kernel
/-- The coverage subtree at node 340; `checked340` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert340 : Certificate 135 3420 890 := .split ⟨33, of_decide_eq_true rfl⟩ cert341 cert354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked340 : Certificate.checkMask projection candidates clauses 37645006274966030376160525423195582175360 5479124611382657108185178758183803585884 cert340 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030376160525423195582175360 5479124611382657108185178758183803585884 37645006274966030376160525423204172109952 5479124611382657108185178758192393520476 ⟨33, of_decide_eq_true rfl⟩ cert341 cert354 (by decide +kernel) checked341 checked354
/-- The coverage subtree at node 338; `checked338` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert338 : Certificate 135 3420 890 := .split ⟨68, of_decide_eq_true rfl⟩ cert339 cert340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked338 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349504 5479124611382657108185178758183803585884 cert338 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030375865377518016229349504 5479124611382657108185178758183803585884 37645006274966030376160525423195582175360 5479124611382657108480326663363156411740 ⟨68, of_decide_eq_true rfl⟩ cert339 cert340 (by decide +kernel) checked339 checked340
/-- The coverage subtree at node 355; `checked355` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert355 : Certificate 135 3420 890 := (.reject ⟨97, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked355 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016230398080 5479124611382657108185178758183802537308 cert355 = true := by
  decide +kernel
/-- The coverage subtree at node 337; `checked337` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert337 : Certificate 135 3420 890 := .split ⟨20, of_decide_eq_true rfl⟩ cert338 cert355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked337 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349504 5479124611382657108185178758183802537308 cert337 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030375865377518016229349504 5479124611382657108185178758183802537308 37645006274966030375865377518016230398080 5479124611382657108185178758183803585884 ⟨20, of_decide_eq_true rfl⟩ cert338 cert355 (by decide +kernel) checked338 checked355
/-- The coverage subtree at node 356; `checked356` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert356 : Certificate 135 3420 890 := (.reject ⟨529, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked356 : Certificate.checkMask projection candidates clauses 37645006274966030394754843449494810204288 5479124611382657089295712826705221682524 cert356 = true := by
  decide +kernel
/-- The coverage subtree at node 336; `checked336` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert336 : Certificate 135 3420 890 := .split ⟨74, of_decide_eq_true rfl⟩ cert337 cert356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked336 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349504 5479124611382657089295712826705221682524 cert336 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030375865377518016229349504 5479124611382657089295712826705221682524 37645006274966030394754843449494810204288 5479124611382657108185178758183802537308 ⟨74, of_decide_eq_true rfl⟩ cert337 cert356 (by decide +kernel) checked337 checked356
/-- The coverage subtree at node 357; `checked357` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert357 : Certificate 135 3420 890 := (.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨68, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨239, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨240, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨325, of_decide_eq_true rfl⟩)
(.accept ⟨335, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨1286, of_decide_eq_true rfl⟩)
(.accept ⟨1296, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨466, of_decide_eq_true rfl⟩))
(.reject ⟨283, of_decide_eq_true rfl⟩))
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨110, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨118, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨125, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨126, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.accept ⟨3413, of_decide_eq_true rfl⟩)
(.reject ⟨129, of_decide_eq_true rfl⟩)))))
(.reject ⟨119, of_decide_eq_true rfl⟩))))))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨242, of_decide_eq_true rfl⟩)))))))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨42, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))))
(.reject ⟨57, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked357 : Certificate.checkMask projection candidates clauses 37645006274966030375865377535608415393920 5479124611382657089295712809113035638108 cert357 = true := by
  decide +kernel
/-- The coverage subtree at node 335; `checked335` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert335 : Certificate 135 3420 890 := .split ⟨44, of_decide_eq_true rfl⟩ cert336 cert357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked335 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349504 5479124611382657089295712809113035638108 cert335 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030375865377518016229349504 5479124611382657089295712809113035638108 37645006274966030375865377535608415393920 5479124611382657089295712826705221682524 ⟨44, of_decide_eq_true rfl⟩ cert336 cert357 (by decide +kernel) checked336 checked357
/-- The coverage subtree at node 358; `checked358` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert358 : Certificate 135 3420 890 := (.reject ⟨639, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked358 : Certificate.checkMask projection candidates clauses 37655640098932309702848607974498472106112 5468490787416377762312482352630792881500 cert358 = true := by
  decide +kernel
/-- The coverage subtree at node 334; `checked334` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert334 : Certificate 135 3420 890 := .split ⟨123, of_decide_eq_true rfl⟩ cert335 cert358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked334 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349504 5468490787416377762312482352630792881500 cert334 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030375865377518016229349504 5468490787416377762312482352630792881500 37655640098932309702848607974498472106112 5479124611382657089295712809113035638108 ⟨123, of_decide_eq_true rfl⟩ cert335 cert358 (by decide +kernel) checked335 checked358
/-- The coverage subtree at node 359; `checked359` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert359 : Certificate 135 3420 890 := (.reject ⟨87, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked359 : Certificate.checkMask projection candidates clauses 37645006274970982136022519039115825846400 5468490787411426002155340831531196384604 cert359 = true := by
  decide +kernel
/-- The coverage subtree at node 333; `checked333` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert333 : Certificate 135 3420 890 := .split ⟨92, of_decide_eq_true rfl⟩ cert334 cert359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked333 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349504 5468490787411426002155340831531196384604 cert333 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030375865377518016229349504 5468490787411426002155340831531196384604 37645006274970982136022519039115825846400 5468490787416377762312482352630792881500 ⟨92, of_decide_eq_true rfl⟩ cert334 cert359 (by decide +kernel) checked334 checked359
/-- The coverage subtree at node 360; `checked360` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert360 : Certificate 135 3420 890 := (.reject ⟨428, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked360 : Certificate.checkMask projection candidates clauses 37647664730957600207611185132136790038656 5465832331419856170409533217410635695452 cert360 = true := by
  decide +kernel
/-- The coverage subtree at node 332; `checked332` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert332 : Certificate 135 3420 890 := .split ⟨121, of_decide_eq_true rfl⟩ cert333 cert360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked332 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349504 5465832331419856170409533217410635695452 cert332 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030375865377518016229349504 5465832331419856170409533217410635695452 37647664730957600207611185132136790038656 5468490787411426002155340831531196384604 ⟨121, of_decide_eq_true rfl⟩ cert333 cert360 (by decide +kernel) checked333 checked360
/-- The coverage subtree at node 361; `checked361` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert361 : Certificate 135 3420 890 := (.reject ⟨350, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked361 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229480576 5465832331419856170409533217410635564380 cert361 = true := by
  decide +kernel
/-- The coverage subtree at node 331; `checked331` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert331 : Certificate 135 3420 890 := .split ⟨17, of_decide_eq_true rfl⟩ cert332 cert361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked331 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349504 5465832331419856170409533217410635564380 cert331 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030375865377518016229349504 5465832331419856170409533217410635564380 37645006274966030375865377518016229480576 5465832331419856170409533217410635695452 ⟨17, of_decide_eq_true rfl⟩ cert332 cert361 (by decide +kernel) checked332 checked361
/-- The coverage subtree at node 362; `checked362` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert362 : Certificate 135 3420 890 := (.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨68, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨239, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨240, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨668, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨671, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨639, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨967, of_decide_eq_true rfl⟩)
(.accept ⟨968, of_decide_eq_true rfl⟩))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.reject ⟨573, of_decide_eq_true rfl⟩)))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨42, of_decide_eq_true rfl⟩))
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨966, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩))
(.reject ⟨83, of_decide_eq_true rfl⟩))))))))
(.reject ⟨664, of_decide_eq_true rfl⟩))))))))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨374, of_decide_eq_true rfl⟩))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.reject ⟨388, of_decide_eq_true rfl⟩))
(.reject ⟨283, of_decide_eq_true rfl⟩))
(.reject ⟨133, of_decide_eq_true rfl⟩))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked362 : Certificate.checkMask projection candidates clauses 43089524145701045791279371236924520732800 21314460684840754995539498502344181084 cert362 = true := by
  decide +kernel
/-- The coverage subtree at node 330; `checked330` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert330 : Certificate 135 3420 890 := .split ⟨132, of_decide_eq_true rfl⟩ cert331 cert362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked330 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349504 21314460684840754995539498502344181084 cert330 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030375865377518016229349504 21314460684840754995539498502344181084 43089524145701045791279371236924520732800 5465832331419856170409533217410635564380 ⟨132, of_decide_eq_true rfl⟩ cert331 cert362 (by decide +kernel) checked331 checked362
/-- The coverage subtree at node 363; `checked363` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert363 : Certificate 135 3420 890 := (.reject ⟨254, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked363 : Certificate.checkMask projection candidates clauses 37645006274966030375865377658753717704832 21314460684840754995539357764855825756 cert363 = true := by
  decide +kernel
/-- The coverage subtree at node 329; `checked329` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert329 : Certificate 135 3420 890 := .split ⟨47, of_decide_eq_true rfl⟩ cert330 cert363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked329 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349504 21314460684840754995539357764855825756 cert329 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030375865377518016229349504 21314460684840754995539357764855825756 37645006274966030375865377658753717704832 21314460684840754995539498502344181084 ⟨47, of_decide_eq_true rfl⟩ cert330 cert363 (by decide +kernel) checked330 checked363
/-- The coverage subtree at node 364; `checked364` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert364 : Certificate 135 3420 890 := (.reject ⟨78, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked364 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518050589087872 21314460684840754995539357730496087388 cert364 = true := by
  decide +kernel
/-- The coverage subtree at node 328; `checked328` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert328 : Certificate 135 3420 890 := .split ⟨35, of_decide_eq_true rfl⟩ cert329 cert364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked328 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349504 21314460684840754995539357730496087388 cert328 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030375865377518016229349504 21314460684840754995539357730496087388 37645006274966030375865377518050589087872 21314460684840754995539357764855825756 ⟨35, of_decide_eq_true rfl⟩ cert329 cert364 (by decide +kernel) checked329 checked364
/-- The coverage subtree at node 365; `checked365` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert365 : Certificate 135 3420 890 := (.reject ⟨12, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked365 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349512 21314460684840754995539357730496087380 cert365 = true := by
  decide +kernel
/-- The coverage subtree at node 327; `checked327` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert327 : Certificate 135 3420 890 := .split ⟨3, of_decide_eq_true rfl⟩ cert328 cert365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked327 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349504 21314460684840754995539357730496087380 cert327 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030375865377518016229349504 21314460684840754995539357730496087380 37645006274966030375865377518016229349512 21314460684840754995539357730496087388 ⟨3, of_decide_eq_true rfl⟩ cert328 cert365 (by decide +kernel) checked328 checked365
/-- The coverage subtree at node 366; `checked366` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert366 : Certificate 135 3420 890 := (.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨152, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨68, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨158, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨518, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨239, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨240, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨671, of_decide_eq_true rfl⟩)
(.accept ⟨971, of_decide_eq_true rfl⟩))
(.reject ⟨655, of_decide_eq_true rfl⟩)))
(.reject ⟨573, of_decide_eq_true rfl⟩)))))))
(.reject ⟨519, of_decide_eq_true rfl⟩)))
(.reject ⟨101, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨42, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨283, of_decide_eq_true rfl⟩)))))
(.reject ⟨166, of_decide_eq_true rfl⟩)))
(.reject ⟨51, of_decide_eq_true rfl⟩)))))))
(.reject ⟨55, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked366 : Certificate.checkMask projection candidates clauses 37645006275282943025922434868390405150848 21314460367928104938482007356320286036 cert366 = true := by
  decide +kernel
/-- The coverage subtree at node 326; `checked326` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert326 : Certificate 135 3420 890 := .split ⟨98, of_decide_eq_true rfl⟩ cert327 cert366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked326 : Certificate.checkMask projection candidates clauses 37645006274966030375865377518016229349504 21314460367928104938482007356320286036 cert326 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645006274966030375865377518016229349504 21314460367928104938482007356320286036 37645006275282943025922434868390405150848 21314460684840754995539357730496087380 ⟨98, of_decide_eq_true rfl⟩ cert327 cert366 (by decide +kernel) checked327 checked366
/-- The coverage subtree at node 324; `checked324` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert324 : Certificate 135 3420 890 := .split ⟨108, of_decide_eq_true rfl⟩ cert325 cert326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked324 : Certificate.checkMask projection candidates clauses 37645005950447476717438650734860208773248 21314460367928104938482007356320286036 cert324 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645005950447476717438650734860208773248 21314460367928104938482007356320286036 37645006274966030375865377518016229349504 21314784886481763365208790512340862292 ⟨108, of_decide_eq_true rfl⟩ cert325 cert326 (by decide +kernel) checked325 checked326
/-- The coverage subtree at node 367; `checked367` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert367 : Certificate 135 3420 890 := (.reject ⟨558, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked367 : Certificate.checkMask projection candidates clauses 37645005950447496060251764568927004072064 21314460367908762125368173289524987220 cert367 = true := by
  decide +kernel
/-- The coverage subtree at node 323; `checked323` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert323 : Certificate 135 3420 890 := .split ⟨84, of_decide_eq_true rfl⟩ cert324 cert367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked323 : Certificate.checkMask projection candidates clauses 37645005950447476717438650734860208773248 21314460367908762125368173289524987220 cert323 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645005950447476717438650734860208773248 21314460367908762125368173289524987220 37645005950447496060251764568927004072064 21314460367928104938482007356320286036 ⟨84, of_decide_eq_true rfl⟩ cert324 cert367 (by decide +kernel) checked324 checked367
/-- The coverage subtree at node 321; `checked321` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert321 : Certificate 135 3420 890 := .split ⟨27, of_decide_eq_true rfl⟩ cert322 cert323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked321 : Certificate.checkMask projection candidates clauses 37645005950447476717438650734860074555520 21314460367908762125368173289524987220 cert321 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645005950447476717438650734860074555520 21314460367908762125368173289524987220 37645005950447476717438650734860208773248 21314460367908762125368173289659204948 ⟨27, of_decide_eq_true rfl⟩ cert322 cert323 (by decide +kernel) checked322 checked323
/-- The coverage subtree at node 319; `checked319` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert319 : Certificate 135 3420 890 := .split ⟨76, of_decide_eq_true rfl⟩ cert320 cert321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked319 : Certificate.checkMask projection candidates clauses 37645005950447476641880787008945751136384 21314460367908762125368173289524987220 cert319 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645005950447476641880787008945751136384 21314460367908762125368173289524987220 37645005950447476717438650734860074555520 21314460367908837683231899203848406356 ⟨76, of_decide_eq_true rfl⟩ cert320 cert321 (by decide +kernel) checked320 checked321
/-- The coverage subtree at node 317; `checked317` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert317 : Certificate 135 3420 890 := .split ⟨105, of_decide_eq_true rfl⟩ cert318 cert319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked317 : Certificate.checkMask projection candidates clauses 37645005909882657434577446161051248564352 21314460367908762125368173289524987220 cert317 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645005909882657434577446161051248564352 21314460367908762125368173289524987220 37645005950447476641880787008945751136384 21314500932727969428709021184027559252 ⟨105, of_decide_eq_true rfl⟩ cert318 cert319 (by decide +kernel) checked318 checked319
/-- The coverage subtree at node 315; `checked315` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert315 : Certificate 135 3420 890 := .split ⟨28, of_decide_eq_true rfl⟩ cert316 cert317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked315 : Certificate.checkMask projection candidates clauses 37645005909882657434577446161050980128896 21314460367908762125368173289524987220 cert315 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645005909882657434577446161050980128896 21314460367908762125368173289524987220 37645005909882657434577446161051248564352 21314460367908762125368173289793422676 ⟨28, of_decide_eq_true rfl⟩ cert316 cert317 (by decide +kernel) checked316 checked317
/-- The coverage subtree at node 368; `checked368` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert368 : Certificate 135 3420 890 := (.reject ⟨214, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked368 : Certificate.checkMask projection candidates clauses 37645005909882657434578599082555586975872 21314460367908762124215251784918140244 cert368 = true := by
  decide +kernel
/-- The coverage subtree at node 314; `checked314` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert314 : Certificate 135 3420 890 := .split ⟨60, of_decide_eq_true rfl⟩ cert315 cert368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked314 : Certificate.checkMask projection candidates clauses 37645005909882657434577446161050980128896 21314460367908762124215251784918140244 cert314 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645005909882657434577446161050980128896 21314460367908762124215251784918140244 37645005909882657434578599082555586975872 21314460367908762125368173289524987220 ⟨60, of_decide_eq_true rfl⟩ cert315 cert368 (by decide +kernel) checked315 checked368
/-- The coverage subtree at node 312; `checked312` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert312 : Certificate 135 3420 890 := .split ⟨91, of_decide_eq_true rfl⟩ cert313 cert314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked312 : Certificate.checkMask projection candidates clauses 37645005909880181554498875400501181880448 21314460367908762124215251784918140244 cert312 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645005909880181554498875400501181880448 21314460367908762124215251784918140244 37645005909882657434577446161050980128896 21314460370384642202786012334716388692 ⟨91, of_decide_eq_true rfl⟩ cert313 cert314 (by decide +kernel) checked313 checked314
/-- The coverage subtree at node 310; `checked310` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert310 : Certificate 135 3420 890 := .split ⟨72, of_decide_eq_true rfl⟩ cert311 cert312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked310 : Certificate.checkMask projection candidates clauses 37645005909880181549776508917631536666752 21314460367908762124215251784918140244 cert310 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645005909880181549776508917631536666752 21314460367908762124215251784918140244 37645005909880181554498875400501181880448 21314460367908766846581734654563353940 ⟨72, of_decide_eq_true rfl⟩ cert311 cert312 (by decide +kernel) checked311 checked312
/-- The coverage subtree at node 308; `checked308` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert308 : Certificate 135 3420 890 := .split ⟨18, of_decide_eq_true rfl⟩ cert309 cert310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked308 : Certificate.checkMask projection candidates clauses 37645005909880181549776508917631536404608 21314460367908762124215251784918140244 cert308 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645005909880181549776508917631536404608 21314460367908762124215251784918140244 37645005909880181549776508917631536666752 21314460367908762124215251784918402388 ⟨18, of_decide_eq_true rfl⟩ cert309 cert310 (by decide +kernel) checked309 checked310
/-- The coverage subtree at node 369; `checked369` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert369 : Certificate 135 3420 890 := (.reject ⟨71, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked369 : Certificate.checkMask projection candidates clauses 37645005909880181549776508917631536404864 21314460367908762124215251784918139988 cert369 = true := by
  decide +kernel
/-- The coverage subtree at node 307; `checked307` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert307 : Certificate 135 3420 890 := .split ⟨8, of_decide_eq_true rfl⟩ cert308 cert369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked307 : Certificate.checkMask projection candidates clauses 37645005909880181549776508917631536404608 21314460367908762124215251784918139988 cert307 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645005909880181549776508917631536404608 21314460367908762124215251784918139988 37645005909880181549776508917631536404864 21314460367908762124215251784918140244 ⟨8, of_decide_eq_true rfl⟩ cert308 cert369 (by decide +kernel) checked308 checked369
/-- The coverage subtree at node 305; `checked305` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert305 : Certificate 135 3420 890 := .split ⟨43, of_decide_eq_true rfl⟩ cert306 cert307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked305 : Certificate.checkMask projection candidates clauses 37645005909880181549776508908835443382400 21314460367908762124215251784918139988 cert305 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645005909880181549776508908835443382400 21314460367908762124215251784918139988 37645005909880181549776508917631536404608 21314460367908762124215260581011162196 ⟨43, of_decide_eq_true rfl⟩ cert306 cert307 (by decide +kernel) checked306 checked307
/-- The coverage subtree at node 303; `checked303` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert303 : Certificate 135 3420 890 := .split ⟨42, of_decide_eq_true rfl⟩ cert304 cert305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked303 : Certificate.checkMask projection candidates clauses 37645005909880181549776508904437396871296 21314460367908762124215251784918139988 cert303 = true := by
  exact Certificate.checkMask_split projection candidates clauses 37645005909880181549776508904437396871296 21314460367908762124215251784918139988 37645005909880181549776508908835443382400 21314460367908762124215256182964651092 ⟨42, of_decide_eq_true rfl⟩ cert304 cert305 (by decide +kernel) checked304 checked305
/-- The coverage subtree at node 301; `checked301` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert301 : Certificate 135 3420 890 := .split ⟨129, of_decide_eq_true rfl⟩ cert302 cert303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked301 : Certificate.checkMask projection candidates clauses 36964441176038304622849759689573860448384 21314460367908762124215251784918139988 cert301 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441176038304622849759689573860448384 21314460367908762124215251784918139988 37645005909880181549776508904437396871296 701879194209785689050964466648454562900 ⟨129, of_decide_eq_true rfl⟩ cert302 cert303 (by decide +kernel) checked302 checked303
/-- The coverage subtree at node 299; `checked299` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert299 : Certificate 135 3420 890 := .split ⟨107, of_decide_eq_true rfl⟩ cert300 cert301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked299 : Certificate.checkMask projection candidates clauses 36964441013779027793636396297995850160256 21314460367908762124215251784918139988 cert299 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027793636396297995850160256 21314460367908762124215251784918139988 36964441176038304622849759689573860448384 21314622627185591337578643362928428116 ⟨107, of_decide_eq_true rfl⟩ cert300 cert301 (by decide +kernel) checked300 checked301
/-- The coverage subtree at node 297; `checked297` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert297 : Certificate 135 3420 890 := .split ⟨79, of_decide_eq_true rfl⟩ cert298 cert299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked297 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490681262807168 21314460367908762124215251784918139988 cert297 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490681262807168 21314460367908762124215251784918139988 36964441013779027793636396297995850160256 21314460367909366587125059099505493076 ⟨79, of_decide_eq_true rfl⟩ cert298 cert299 (by decide +kernel) checked298 checked299
/-- The coverage subtree at node 295; `checked295` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert295 : Certificate 135 3420 890 := .split ⟨36, of_decide_eq_true rfl⟩ cert296 cert297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked295 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612543330432 21314460367908762124215251784918139988 cert295 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612543330432 21314460367908762124215251784918139988 36964441013779027189173486490681262807168 21314460367908762124215251853637616724 ⟨36, of_decide_eq_true rfl⟩ cert296 cert297 (by decide +kernel) checked296 checked297
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 135 3420 890 := .split ⟨19, of_decide_eq_true rfl⟩ cert126 cert295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 36964441013779027189173486490612542806144 21314460367908762124215251784918139988 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36964441013779027189173486490612542806144 21314460367908762124215251784918139988 36964441013779027189173486490612543330432 21314460367908762124215251784918664276 ⟨19, of_decide_eq_true rfl⟩ cert126 cert295 (by decide +kernel) checked126 checked295
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 135 3420 890 := .split ⟨134, of_decide_eq_true rfl⟩ cert124 cert125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 15186369530838965527517511614979377272960 21314460367908762124215251784918139988 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15186369530838965527517511614979377272960 21314460367908762124215251784918139988 36964441013779027189173486490612542806144 21799385943307970423780190127418083673172 ⟨134, of_decide_eq_true rfl⟩ cert124 cert125 (by decide +kernel) checked124 checked125
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 135 3420 890 := .split ⟨58, of_decide_eq_true rfl⟩ cert122 cert123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 15186369530838965527517223384603225561216 21314460367908762124215251784918139988 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15186369530838965527517223384603225561216 21314460367908762124215251784918139988 15186369530838965527517511614979377272960 21314460367908762124503482161069851732 ⟨58, of_decide_eq_true rfl⟩ cert122 cert123 (by decide +kernel) checked122 checked123
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 135 3420 890 := .split ⟨133, of_decide_eq_true rfl⟩ cert120 cert121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 4297333789368934696689235946786642794624 21314460367908762124215251784918139988 cert119 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333789368934696689235946786642794624 21314460367908762124215251784918139988 15186369530838965527517223384603225561216 10910350201837939592952202689601500906580 ⟨133, of_decide_eq_true rfl⟩ cert120 cert121 (by decide +kernel) checked120 checked121
/-- The coverage subtree at node 370; `checked370` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert370 : Certificate 135 3420 890 := (.reject ⟨649, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked370 : Certificate.checkMask projection candidates clauses 4318601437301493350655696859751128307840 46812435350108157754338820432626772 cert370 = true := by
  decide +kernel
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 135 3420 890 := .split ⟨124, of_decide_eq_true rfl⟩ cert119 cert370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 4297333789368934696689235946786642794624 46812435350108157754338820432626772 cert118 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333789368934696689235946786642794624 46812435350108157754338820432626772 4318601437301493350655696859751128307840 21314460367908762124215251784918139988 ⟨124, of_decide_eq_true rfl⟩ cert119 cert370 (by decide +kernel) checked119 checked370
/-- The coverage subtree at node 371; `checked371` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert371 : Certificate 135 3420 890 := (.reject ⟨603, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked371 : Certificate.checkMask projection candidates clauses 4297333790002759996803350647534994397312 46811801524808043639638072081024084 cert371 = true := by
  decide +kernel
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 135 3420 890 := .split ⟨99, of_decide_eq_true rfl⟩ cert118 cert371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 4297333789368934696689235946786642794624 46811801524808043639638072081024084 cert117 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333789368934696689235946786642794624 46811801524808043639638072081024084 4297333790002759996803350647534994397312 46812435350108157754338820432626772 ⟨99, of_decide_eq_true rfl⟩ cert118 cert371 (by decide +kernel) checked118 checked371
/-- The coverage subtree at node 372; `checked372` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert372 : Certificate 135 3420 890 := (.reject ⟨23, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked372 : Certificate.checkMask projection candidates clauses 4297333789368934696689235946786642794688 46811801524808043639638072081024020 cert372 = true := by
  decide +kernel
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 135 3420 890 := .split ⟨6, of_decide_eq_true rfl⟩ cert117 cert372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 4297333789368934696689235946786642794624 46811801524808043639638072081024020 cert116 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333789368934696689235946786642794624 46811801524808043639638072081024020 4297333789368934696689235946786642794688 46811801524808043639638072081024084 ⟨6, of_decide_eq_true rfl⟩ cert117 cert372 (by decide +kernel) checked117 checked372
/-- The coverage subtree at node 373; `checked373` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert373 : Certificate 135 3420 890 := (.reject ⟨601, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked373 : Certificate.checkMask projection candidates clauses 4297333789368934696689235946786642795648 46811801524808043639638072081022996 cert373 = true := by
  decide +kernel
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 135 3420 890 := .split ⟨10, of_decide_eq_true rfl⟩ cert116 cert373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 4297333789368934696689235946786642794624 46811801524808043639638072081022996 cert115 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333789368934696689235946786642794624 46811801524808043639638072081022996 4297333789368934696689235946786642795648 46811801524808043639638072081024020 ⟨10, of_decide_eq_true rfl⟩ cert116 cert373 (by decide +kernel) checked116 checked373
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 135 3420 890 := .split ⟨100, of_decide_eq_true rfl⟩ cert114 cert115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 4297333788101284096461006545289939589248 46811801524808043639638072081022996 cert113 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096461006545289939589248 46811801524808043639638072081022996 4297333789368934696689235946786642794624 46813069175408271869039568784228372 ⟨100, of_decide_eq_true rfl⟩ cert114 cert115 (by decide +kernel) checked114 checked115
/-- The coverage subtree at node 374; `checked374` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert374 : Certificate 135 3420 890 := (.reject ⟨591, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked374 : Certificate.checkMask projection candidates clauses 4297375326476152375082034789260573350016 5273426656529422611394101447262228 cert374 = true := by
  decide +kernel
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 135 3420 890 := .split ⟨115, of_decide_eq_true rfl⟩ cert113 cert374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 4297333788101284096461006545289939589248 5273426656529422611394101447262228 cert112 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096461006545289939589248 5273426656529422611394101447262228 4297375326476152375082034789260573350016 46811801524808043639638072081022996 ⟨115, of_decide_eq_true rfl⟩ cert113 cert374 (by decide +kernel) checked113 checked374
/-- The coverage subtree at node 375; `checked375` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert375 : Certificate 135 3420 890 := (.reject ⟨577, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked375 : Certificate.checkMask projection candidates clauses 4297338980398142631288635075786268809344 81129797994594982863605118042132 cert375 = true := by
  decide +kernel
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 135 3420 890 := .split ⟨112, of_decide_eq_true rfl⟩ cert112 cert375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 4297333788101284096461006545289939589248 81129797994594982863605118042132 cert111 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096461006545289939589248 81129797994594982863605118042132 4297338980398142631288635075786268809344 5273426656529422611394101447262228 ⟨112, of_decide_eq_true rfl⟩ cert112 cert375 (by decide +kernel) checked112 checked375
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 135 3420 890 := .split ⟨62, of_decide_eq_true rfl⟩ cert110 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201344 81129797994594982863605118042132 cert109 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512201344 81129797994594982863605118042132 4297333788101284096461006545289939589248 81129797994599594549623545430036 ⟨62, of_decide_eq_true rfl⟩ cert110 cert111 (by decide +kernel) checked110 checked111
/-- The coverage subtree at node 376; `checked376` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert376 : Certificate 135 3420 890 := (.reject ⟨337, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked376 : Certificate.checkMask projection candidates clauses 4297333788101284097636986479988923504768 81129797993414391242887706738708 cert376 = true := by
  decide +kernel
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 135 3420 890 := .split ⟨70, of_decide_eq_true rfl⟩ cert109 cert376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201344 81129797993414391242887706738708 cert108 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512201344 81129797993414391242887706738708 4297333788101284097636986479988923504768 81129797994594982863605118042132 ⟨70, of_decide_eq_true rfl⟩ cert109 cert376 (by decide +kernel) checked109 checked376
/-- The coverage subtree at node 377; `checked377` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert377 : Certificate 135 3420 890 := (.reject ⟨300, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked377 : Certificate.checkMask projection candidates clauses 4297333788101284096465618231308366977152 81129797993405167870850851962900 cert377 = true := by
  decide +kernel
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 135 3420 890 := .split ⟨63, of_decide_eq_true rfl⟩ cert108 cert377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201344 81129797993405167870850851962900 cert107 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512201344 81129797993405167870850851962900 4297333788101284096465618231308366977152 81129797993414391242887706738708 ⟨63, of_decide_eq_true rfl⟩ cert108 cert377 (by decide +kernel) checked108 checked377
/-- The coverage subtree at node 378; `checked378` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert378 : Certificate 135 3420 890 := (.reject ⟨325, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked378 : Certificate.checkMask projection candidates clauses 4297333788101284097046690669630217853056 81129797992814872060492146311188 cert378 = true := by
  decide +kernel
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 135 3420 890 := .split ⟨69, of_decide_eq_true rfl⟩ cert107 cert378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201344 81129797992814872060492146311188 cert106 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512201344 81129797992814872060492146311188 4297333788101284097046690669630217853056 81129797993405167870850851962900 ⟨69, of_decide_eq_true rfl⟩ cert107 cert378 (by decide +kernel) checked107 checked378
/-- The coverage subtree at node 379; `checked379` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert379 : Certificate 135 3420 890 := (.reject ⟨105, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked379 : Certificate.checkMask projection candidates clauses 4297333788101284096456394929640256379008 81129797992814871990123402133524 cert379 = true := by
  decide +kernel
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 135 3420 890 := .split ⟨46, of_decide_eq_true rfl⟩ cert106 cert379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201344 81129797992814871990123402133524 cert105 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512201344 81129797992814871990123402133524 4297333788101284096456394929640256379008 81129797992814872060492146311188 ⟨46, of_decide_eq_true rfl⟩ cert106 cert379 (by decide +kernel) checked106 checked379
/-- The coverage subtree at node 380; `checked380` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert380 : Certificate 135 3420 890 := (.reject ⟨250, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked380 : Certificate.checkMask projection candidates clauses 4297333788101284096456394894455884290176 81129797992814871954939030044692 cert380 = true := by
  decide +kernel
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 135 3420 890 := .split ⟨45, of_decide_eq_true rfl⟩ cert105 cert380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201344 81129797992814871954939030044692 cert104 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512201344 81129797992814871954939030044692 4297333788101284096456394894455884290176 81129797992814871990123402133524 ⟨45, of_decide_eq_true rfl⟩ cert105 cert380 (by decide +kernel) checked105 checked380
/-- The coverage subtree at node 381; `checked381` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert381 : Certificate 135 3420 890 := (.reject ⟨17, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked381 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201360 81129797992814871954939030044676 cert381 = true := by
  decide +kernel
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 135 3420 890 := .split ⟨4, of_decide_eq_true rfl⟩ cert104 cert381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201344 81129797992814871954939030044676 cert103 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512201344 81129797992814871954939030044676 4297333788101284096456394859271512201360 81129797992814871954939030044692 ⟨4, of_decide_eq_true rfl⟩ cert104 cert381 (by decide +kernel) checked104 checked381
/-- The coverage subtree at node 382; `checked382` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert382 : Certificate 135 3420 890 := (.reject ⟨543, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked382 : Certificate.checkMask projection candidates clauses 4297333869230922511063076555060517345408 159578208190259150024900612 cert382 = true := by
  decide +kernel
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 135 3420 890 := .split ⟨106, of_decide_eq_true rfl⟩ cert103 cert382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201344 159578208190259150024900612 cert102 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512201344 159578208190259150024900612 4297333869230922511063076555060517345408 81129797992814871954939030044676 ⟨106, of_decide_eq_true rfl⟩ cert103 cert382 (by decide +kernel) checked103 checked382
/-- The coverage subtree at node 383; `checked383` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert383 : Certificate 135 3420 890 := (.reject ⟨450, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked383 : Certificate.checkMask projection candidates clauses 4297333788101438838961305531805874591872 4835703279586615662510084 cert383 = true := by
  decide +kernel
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 135 3420 890 := .split ⟨87, of_decide_eq_true rfl⟩ cert102 cert383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201344 4835703279586615662510084 cert101 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512201344 4835703279586615662510084 4297333788101438838961305531805874591872 159578208190259150024900612 ⟨87, of_decide_eq_true rfl⟩ cert102 cert383 (by decide +kernel) checked102 checked383
/-- The coverage subtree at node 384; `checked384` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert384 : Certificate 135 3420 890 := (.reject ⟨415, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked384 : Certificate.checkMask projection candidates clauses 4297333788101288932159673317788211026048 1128098963685380 cert384 = true := by
  decide +kernel
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 135 3420 890 := .split ⟨82, of_decide_eq_true rfl⟩ cert101 cert384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201344 1128098963685380 cert100 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512201344 1128098963685380 4297333788101288932159673317788211026048 4835703279586615662510084 ⟨82, of_decide_eq_true rfl⟩ cert101 cert384 (by decide +kernel) checked101 checked384
/-- The coverage subtree at node 385; `checked385` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert385 : Certificate 135 3420 890 := (.reject ⟨260, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked385 : Certificate.checkMask projection candidates clauses 4297333788101284096456395985171419043968 2199056842756 cert385 = true := by
  decide +kernel
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 135 3420 890 := .split ⟨50, of_decide_eq_true rfl⟩ cert100 cert385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201344 2199056842756 cert99 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512201344 2199056842756 4297333788101284096456395985171419043968 1128098963685380 ⟨50, of_decide_eq_true rfl⟩ cert100 cert385 (by decide +kernel) checked100 checked385
/-- The coverage subtree at node 386; `checked386` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert386 : Certificate 135 3420 890 := (.reject ⟨8, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked386 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201348 2199056842752 cert386 = true := by
  decide +kernel
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 135 3420 890 := .split ⟨2, of_decide_eq_true rfl⟩ cert99 cert386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201344 2199056842752 cert98 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512201344 2199056842752 4297333788101284096456394859271512201348 2199056842756 ⟨2, of_decide_eq_true rfl⟩ cert99 cert386 (by decide +kernel) checked99 checked386
/-- The coverage subtree at node 387; `checked387` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert387 : Certificate 135 3420 890 := (.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨98, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨152, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨158, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨163, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨191, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨194, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨197, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨198, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨200, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨201, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨203, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨206, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨207, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨208, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨250, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.reject ⟨388, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨23, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨24, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨379, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨498, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨518, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨239, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨240, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨561, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨566, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨573, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨317, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨631, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨26, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨173, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨799, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨192, of_decide_eq_true rfl⟩)
(.accept ⟨1299, of_decide_eq_true rfl⟩)))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.reject ⟨294, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩))))
(.reject ⟨586, of_decide_eq_true rfl⟩))
(.reject ⟨577, of_decide_eq_true rfl⟩))
(.reject ⟨475, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨466, of_decide_eq_true rfl⟩))
(.reject ⟨442, of_decide_eq_true rfl⟩))
(.reject ⟨405, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩))
(.reject ⟨298, of_decide_eq_true rfl⟩))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.reject ⟨278, of_decide_eq_true rfl⟩))
(.reject ⟨256, of_decide_eq_true rfl⟩))
(.reject ⟨212, of_decide_eq_true rfl⟩))
(.reject ⟨211, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨171, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨214, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.reject ⟨232, of_decide_eq_true rfl⟩))
(.reject ⟨224, of_decide_eq_true rfl⟩))
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨140, of_decide_eq_true rfl⟩))
(.reject ⟨96, of_decide_eq_true rfl⟩))
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨176, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨177, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨232, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨263, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨26, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨173, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨812, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨68, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨73, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨192, of_decide_eq_true rfl⟩)
(.accept ⟨1300, of_decide_eq_true rfl⟩)))))
(.reject ⟨648, of_decide_eq_true rfl⟩))
(.reject ⟨294, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩)))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨587, of_decide_eq_true rfl⟩))
(.reject ⟨577, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨466, of_decide_eq_true rfl⟩))
(.reject ⟨300, of_decide_eq_true rfl⟩))
(.reject ⟨331, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩))
(.reject ⟨283, of_decide_eq_true rfl⟩))
(.reject ⟨214, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨55, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨109, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨121, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨19, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨323, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨302, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨586, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨312, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨588, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.reject ⟨759, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.accept ⟨3418, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨113, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨114, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨115, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨3419, of_decide_eq_true rfl⟩)
(.reject ⟨294, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))))))))))))))))))))))))))
(.reject ⟨253, of_decide_eq_true rfl⟩))))))))))))))))))))
(.reject ⟨51, of_decide_eq_true rfl⟩))))))
(.reject ⟨11, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked387 : Certificate.checkMask projection candidates clauses 4297333788101284096456394861470535456896 33587200 cert387 = true := by
  decide +kernel
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 135 3420 890 := .split ⟨41, of_decide_eq_true rfl⟩ cert98 cert387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512201344 33587200 cert97 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512201344 33587200 4297333788101284096456394861470535456896 2199056842752 ⟨41, of_decide_eq_true rfl⟩ cert98 cert387 (by decide +kernel) checked98 checked387
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 135 3420 890 := .split ⟨12, of_decide_eq_true rfl⟩ cert96 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512197248 33587200 cert95 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512197248 33587200 4297333788101284096456394859271512201344 33591296 ⟨12, of_decide_eq_true rfl⟩ cert96 cert97 (by decide +kernel) checked96 checked97
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 135 3420 890 := .split ⟨11, of_decide_eq_true rfl⟩ cert94 cert95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 4297333788101284096456394859271512195200 33587200 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4297333788101284096456394859271512195200 33587200 4297333788101284096456394859271512197248 33589248 ⟨11, of_decide_eq_true rfl⟩ cert94 cert95 (by decide +kernel) checked94 checked95
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 135 3420 890 := .split ⟨130, of_decide_eq_true rfl⟩ cert92 cert93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 2936204320417530242602896429544439349376 33587200 cert91 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2936204320417530242602896429544439349376 33587200 4297333788101284096456394859271512195200 1361129467683753853853498429727106433024 ⟨130, of_decide_eq_true rfl⟩ cert92 cert93 (by decide +kernel) checked92 checked93
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 135 3420 890 := .split ⟨66, of_decide_eq_true rfl⟩ cert90 cert91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 2936204320417530242529109453249601142912 33587200 cert89 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2936204320417530242529109453249601142912 33587200 2936204320417530242602896429544439349376 73786976294871793664 ⟨66, of_decide_eq_true rfl⟩ cert90 cert91 (by decide +kernel) checked90 checked91
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 135 3420 890 := .split ⟨101, of_decide_eq_true rfl⟩ cert88 cert89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 2936204317882229042072650650256194732160 33587200 cert87 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2936204317882229042072650650256194732160 33587200 2936204320417530242529109453249601142912 2535301200456458802993439997952 ⟨101, of_decide_eq_true rfl⟩ cert88 cert89 (by decide +kernel) checked88 checked89
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 135 3420 890 := .split ⟨29, of_decide_eq_true rfl⟩ cert86 cert87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 2936204317882229042072650650255657861248 33587200 cert85 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2936204317882229042072650650255657861248 33587200 2936204317882229042072650650256194732160 570458112 ⟨29, of_decide_eq_true rfl⟩ cert86 cert87 (by decide +kernel) checked86 checked87
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 135 3420 890 := .split ⟨64, of_decide_eq_true rfl⟩ cert84 cert85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 2936204317882229042054203906181948309632 33587200 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2936204317882229042054203906181948309632 33587200 2936204317882229042072650650255657861248 18446744073743138816 ⟨64, of_decide_eq_true rfl⟩ cert84 cert85 (by decide +kernel) checked84 checked85
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 135 3420 890 := .split ⟨32, of_decide_eq_true rfl⟩ cert82 cert83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 2936204317882229042054203906177653342336 33587200 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2936204317882229042054203906177653342336 33587200 2936204317882229042054203906181948309632 4328554496 ⟨32, of_decide_eq_true rfl⟩ cert82 cert83 (by decide +kernel) checked82 checked83
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 135 3420 890 := .split ⟨95, of_decide_eq_true rfl⟩ cert80 cert81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 2936204317842614960797071737380881367168 33587200 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2936204317842614960797071737380881367168 33587200 2936204317882229042054203906177653342336 39614081257132168796805562368 ⟨95, of_decide_eq_true rfl⟩ cert80 cert81 (by decide +kernel) checked80 checked81
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 135 3420 890 := .split ⟨73, of_decide_eq_true rfl⟩ cert78 cert79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 2936204317842614951352338771641590939776 33587200 cert77 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2936204317842614951352338771641590939776 33587200 2936204317842614960797071737380881367168 9444732965739324014592 ⟨73, of_decide_eq_true rfl⟩ cert78 cert79 (by decide +kernel) checked78 checked79
/-- The coverage subtree at node 388; `checked388` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert388 : Certificate 135 3420 890 := (.reject ⟨348, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked388 : Certificate.checkMask projection candidates clauses 2936204317842614951352338771641590972544 33554432 cert388 = true := by
  decide +kernel
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 135 3420 890 := .split ⟨15, of_decide_eq_true rfl⟩ cert77 cert388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 2936204317842614951352338771641590939776 33554432 cert76 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2936204317842614951352338771641590939776 33554432 2936204317842614951352338771641590972544 33587200 ⟨15, of_decide_eq_true rfl⟩ cert77 cert388 (by decide +kernel) checked77 checked388
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 135 3420 890 := .split ⟨103, of_decide_eq_true rfl⟩ cert75 cert76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 2936204307701410149526503559667965296768 33554432 cert74 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2936204307701410149526503559667965296768 33554432 2936204317842614951352338771641590939776 10141204801825835211973659197440 ⟨103, of_decide_eq_true rfl⟩ cert75 cert76 (by decide +kernel) checked75 checked76
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 135 3420 890 := .split ⟨116, of_decide_eq_true rfl⟩ cert73 cert74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 2936121230951673592284447071726697775232 33554432 cert72 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2936121230951673592284447071726697775232 33554432 2936204307701410149526503559667965296768 83076749736557242056487941301075968 ⟨116, of_decide_eq_true rfl⟩ cert73 cert74 (by decide +kernel) checked73 checked74
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 135 3420 890 := .split ⟨39, of_decide_eq_true rfl⟩ cert71 cert72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 2936121230951673592284447071176941961344 33554432 cert70 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2936121230951673592284447071176941961344 33554432 2936121230951673592284447071726697775232 549789368320 ⟨39, of_decide_eq_true rfl⟩ cert71 cert72 (by decide +kernel) checked71 checked72
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 135 3420 890 := .split ⟨55, of_decide_eq_true rfl⟩ cert69 cert70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 2936121230951673592284411042379922997376 33554432 cert68 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2936121230951673592284411042379922997376 33554432 2936121230951673592284447071176941961344 36028797052518400 ⟨55, of_decide_eq_true rfl⟩ cert69 cert70 (by decide +kernel) checked69 checked70
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 135 3420 890 := .split ⟨118, of_decide_eq_true rfl⟩ cert67 cert68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 2935788923952727363316185090614852911232 33554432 cert66 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2935788923952727363316185090614852911232 33554432 2936121230951673592284411042379922997376 332306998946228968225951765103640576 ⟨118, of_decide_eq_true rfl⟩ cert67 cert68 (by decide +kernel) checked67 checked68
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 135 3420 890 := .split ⟨117, of_decide_eq_true rfl⟩ cert65 cert66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 2935622770453254248832072114732317868160 33554432 cert64 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2935622770453254248832072114732317868160 33554432 2935788923952727363316185090614852911232 166153499473114484112975882568597504 ⟨117, of_decide_eq_true rfl⟩ cert65 cert66 (by decide +kernel) checked65 checked66
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 135 3420 890 := .split ⟨110, of_decide_eq_true rfl⟩ cert63 cert64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 2935621472379039615125164982108235563136 33554432 cert62 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2935621472379039615125164982108235563136 33554432 2935622770453254248832072114732317868160 1298074214633706907132624115859456 ⟨110, of_decide_eq_true rfl⟩ cert63 cert64 (by decide +kernel) checked63 checked64
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 135 3420 890 := .split ⟨131, of_decide_eq_true rfl⟩ cert61 cert62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 213362537011531907418168122654089871488 33554432 cert60 = true := by
  exact Certificate.checkMask_split projection candidates clauses 213362537011531907418168122654089871488 33554432 2935621472379039615125164982108235563136 2722258935367507707706996859454179246080 ⟨131, of_decide_eq_true rfl⟩ cert61 cert62 (by decide +kernel) checked61 checked62
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 135 3420 890 := .split ⟨125, of_decide_eq_true rfl⟩ cert59 cert60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 170827241146414599485246296725118845056 33554432 cert58 = true := by
  exact Certificate.checkMask_split projection candidates clauses 170827241146414599485246296725118845056 33554432 213362537011531907418168122654089871488 42535295865117307932921825929004580864 ⟨125, of_decide_eq_true rfl⟩ cert59 cert60 (by decide +kernel) checked59 checked60
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 135 3420 890 := .split ⟨16, of_decide_eq_true rfl⟩ cert57 cert58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 170827241146414599485246296725118779520 33554432 cert56 = true := by
  exact Certificate.checkMask_split projection candidates clauses 170827241146414599485246296725118779520 33554432 170827241146414599485246296725118845056 33619968 ⟨16, of_decide_eq_true rfl⟩ cert57 cert58 (by decide +kernel) checked57 checked58
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 135 3420 890 := .split ⟨71, of_decide_eq_true rfl⟩ cert55 cert56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 170827241146414597124063055290296172672 33554432 cert54 = true := by
  exact Certificate.checkMask_split projection candidates clauses 170827241146414597124063055290296172672 33554432 170827241146414599485246296725118779520 2361183241434856161280 ⟨71, of_decide_eq_true rfl⟩ cert55 cert56 (by decide +kernel) checked55 checked56
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 135 3420 890 := .split ⟨127, of_decide_eq_true rfl⟩ cert53 cert54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 686057685945365392375751574412066944 33554432 cert52 = true := by
  exact Certificate.checkMask_split projection candidates clauses 686057685945365392375751574412066944 33554432 170827241146414597124063055290296172672 170141183460469231731687303715917660160 ⟨127, of_decide_eq_true rfl⟩ cert53 cert54 (by decide +kernel) checked53 checked54
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 135 3420 890 := .split ⟨57, of_decide_eq_true rfl⟩ cert51 cert52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 686057685945365392231636386336211072 33554432 cert50 = true := by
  exact Certificate.checkMask_split projection candidates clauses 686057685945365392231636386336211072 33554432 686057685945365392375751574412066944 144115188109410304 ⟨57, of_decide_eq_true rfl⟩ cert51 cert52 (by decide +kernel) checked51 checked52
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 135 3420 890 := .split ⟨34, of_decide_eq_true rfl⟩ cert49 cert50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 686057685945365392231636369156341888 33554432 cert48 = true := by
  exact Certificate.checkMask_split projection candidates clauses 686057685945365392231636369156341888 33554432 686057685945365392231636386336211072 17213423616 ⟨34, of_decide_eq_true rfl⟩ cert49 cert50 (by decide +kernel) checked49 checked50
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 135 3420 890 := .split ⟨102, of_decide_eq_true rfl⟩ cert47 cert48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 686052615342964479314030382343520384 33554432 cert46 = true := by
  exact Certificate.checkMask_split projection candidates clauses 686052615342964479314030382343520384 33554432 686057685945365392231636369156341888 5070602400912917605986846375936 ⟨102, of_decide_eq_true rfl⟩ cert47 cert48 (by decide +kernel) checked47 checked48
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 135 3420 890 := .split ⟨23, of_decide_eq_true rfl⟩ cert45 cert46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 686052615342964479314030382335131776 33554432 cert44 = true := by
  exact Certificate.checkMask_split projection candidates clauses 686052615342964479314030382335131776 33554432 686052615342964479314030382343520384 41943040 ⟨23, of_decide_eq_true rfl⟩ cert45 cert46 (by decide +kernel) checked45 checked46
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 135 3420 890 := .split ⟨93, of_decide_eq_true rfl⟩ cert43 cert44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 686052605439444165030988183142137984 33554432 cert42 = true := by
  exact Certificate.checkMask_split projection candidates clauses 686052605439444165030988183142137984 33554432 686052615342964479314030382335131776 9903520314283042199226548224 ⟨93, of_decide_eq_true rfl⟩ cert43 cert44 (by decide +kernel) checked43 checked44
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 135 3420 890 := .split ⟨80, of_decide_eq_true rfl⟩ cert41 cert42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 686052605438235239211373553967431808 33554432 cert40 = true := by
  exact Certificate.checkMask_split projection candidates clauses 686052605438235239211373553967431808 33554432 686052605439444165030988183142137984 1208925819614629208260608 ⟨80, of_decide_eq_true rfl⟩ cert41 cert42 (by decide +kernel) checked41 checked42
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 135 3420 890 := .split ⟨37, of_decide_eq_true rfl⟩ cert39 cert40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 686052605438235239211373416528478336 33554432 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 686052605438235239211373416528478336 33554432 686052605438235239211373553967431808 137472507904 ⟨37, of_decide_eq_true rfl⟩ cert39 cert40 (by decide +kernel) checked39 checked40
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 135 3420 890 := .split ⟨38, of_decide_eq_true rfl⟩ cert37 cert38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 686052605438235239211373141650571392 33554432 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 686052605438235239211373141650571392 33554432 686052605438235239211373416528478336 274911461376 ⟨38, of_decide_eq_true rfl⟩ cert37 cert38 (by decide +kernel) checked37 checked38
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 135 3420 890 := .split ⟨56, of_decide_eq_true rfl⟩ cert35 cert36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 686052605438235239139315547612643456 33554432 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 686052605438235239139315547612643456 33554432 686052605438235239211373141650571392 72057594071482368 ⟨56, of_decide_eq_true rfl⟩ cert35 cert36 (by decide +kernel) checked35 checked36
/-- The coverage subtree at node 389; `checked389` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert389 : Certificate 135 3420 890 := (.reject ⟨135, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked389 : Certificate.checkMask projection candidates clauses 686052605438235239139315547646197888 0 cert389 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 135 3420 890 := .split ⟨25, of_decide_eq_true rfl⟩ cert34 cert389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 686052605438235239139315547612643456 0 cert33 = true := by
  exact Certificate.checkMask_split projection candidates clauses 686052605438235239139315547612643456 0 686052605438235239139315547646197888 33554432 ⟨25, of_decide_eq_true rfl⟩ cert34 cert389 (by decide +kernel) checked34 checked389
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 135 3420 890 := .split ⟨83, of_decide_eq_true rfl⟩ cert32 cert33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 686052605428563832582398514214994048 0 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 686052605428563832582398514214994048 0 686052605438235239139315547612643456 9671406556917033397649408 ⟨83, of_decide_eq_true rfl⟩ cert32 cert33 (by decide +kernel) checked32 checked33
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 135 3420 890 := .split ⟨22, of_decide_eq_true rfl⟩ cert30 cert31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 686052605428563832582398514210799744 0 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 686052605428563832582398514210799744 0 686052605428563832582398514214994048 4194304 ⟨22, of_decide_eq_true rfl⟩ cert30 cert31 (by decide +kernel) checked30 checked31
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 135 3420 890 := .split ⟨119, of_decide_eq_true rfl⟩ cert28 cert29
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 21438607536105896130494984070627456 0 cert27 = true := by
  exact Certificate.checkMask_split projection candidates clauses 21438607536105896130494984070627456 0 686052605428563832582398514210799744 664613997892457936451903530140172288 ⟨119, of_decide_eq_true rfl⟩ cert28 cert29 (by decide +kernel) checked28 checked29
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 135 3420 890 := .split ⟨114, of_decide_eq_true rfl⟩ cert26 cert27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 669420101966585616372998753747072 0 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 669420101966585616372998753747072 0 21438607536105896130494984070627456 20769187434139310514121985316880384 ⟨114, of_decide_eq_true rfl⟩ cert26 cert27 (by decide +kernel) checked26 checked27
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 135 3420 890 := .split ⟨109, of_decide_eq_true rfl⟩ cert24 cert25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 20382994649732162806686712594560 0 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 20382994649732162806686712594560 0 669420101966585616372998753747072 649037107316853453566312041152512 ⟨109, of_decide_eq_true rfl⟩ cert24 cert25 (by decide +kernel) checked24 checked25
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 135 3420 890 := .split ⟨96, of_decide_eq_true rfl⟩ cert22 cert23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 20303766487217898469093168644224 0 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 20303766487217898469093168644224 0 20382994649732162806686712594560 79228162514264337593543950336 ⟨96, of_decide_eq_true rfl⟩ cert22 cert23 (by decide +kernel) checked22 checked23
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 135 3420 890 := .split ⟨90, of_decide_eq_true rfl⟩ cert20 cert21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 20302528547178613088818269520000 0 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 20302528547178613088818269520000 0 20303766487217898469093168644224 1237940039285380274899124224 ⟨90, of_decide_eq_true rfl⟩ cert20 cert21 (by decide +kernel) checked20 checked21
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 135 3420 890 := .split ⟨88, of_decide_eq_true rfl⟩ cert18 cert19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 20302219062168791743749544738944 0 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 20302219062168791743749544738944 0 20302528547178613088818269520000 309485009821345068724781056 ⟨88, of_decide_eq_true rfl⟩ cert18 cert19 (by decide +kernel) checked18 checked19
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 135 3420 890 := .split ⟨65, of_decide_eq_true rfl⟩ cert16 cert17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 20302219062131898255602125635712 0 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 20302219062131898255602125635712 0 20302219062168791743749544738944 36893488147419103232 ⟨65, of_decide_eq_true rfl⟩ cert16 cert17 (by decide +kernel) checked16 checked17
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 135 3420 890 := .split ⟨104, of_decide_eq_true rfl⟩ cert14 cert15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 19809458480227831654874349696 0 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 19809458480227831654874349696 0 20302219062131898255602125635712 20282409603651670423947251286016 ⟨104, of_decide_eq_true rfl⟩ cert14 cert15 (by decide +kernel) checked14 checked15
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 135 3420 890 := .split ⟨94, of_decide_eq_true rfl⟩ cert12 cert13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 2417851661747256488362112 0 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2417851661747256488362112 0 19809458480227831654874349696 19807040628566084398385987584 ⟨94, of_decide_eq_true rfl⟩ cert12 cert13 (by decide +kernel) checked12 checked13
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 135 3420 890 := .split ⟨54, of_decide_eq_true rfl⟩ cert10 cert11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 2417851643732857978880128 0 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2417851643732857978880128 0 2417851661747256488362112 18014398509481984 ⟨54, of_decide_eq_true rfl⟩ cert10 cert11 (by decide +kernel) checked10 checked11
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 135 3420 890 := .split ⟨52, of_decide_eq_true rfl⟩ cert8 cert9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 2417851639229258351509632 0 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2417851639229258351509632 0 2417851643732857978880128 4503599627370496 ⟨52, of_decide_eq_true rfl⟩ cert8 cert9 (by decide +kernel) checked8 checked9
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 135 3420 890 := .split ⟨81, of_decide_eq_true rfl⟩ cert6 cert7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 2097280 0 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2097280 0 2417851639229258351509632 2417851639229258349412352 ⟨81, of_decide_eq_true rfl⟩ cert6 cert7 (by decide +kernel) checked6 checked7
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 135 3420 890 := .split ⟨7, of_decide_eq_true rfl⟩ cert4 cert5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 2097152 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2097152 0 2097280 128 ⟨7, of_decide_eq_true rfl⟩ cert4 cert5 (by decide +kernel) checked4 checked5
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 135 3420 890 := .split ⟨21, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 2097152 2097152 ⟨21, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 135) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.PolishSpaces.Candidates
