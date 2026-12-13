/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part19

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part19

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint228

private def state229 : ℕ :=
  applyDelta first
    [(436, 393216), (437, 11595643140572184576), (438, 27241), (440, 94575592174780416),
    (892, 262144), (970, 432345564227567848), (972, 1688849860263936), (974,
    4195736371593216), (1011, 114349209288704), (1018, 1152921504606846976), (1032,
    288230376151711744), (1034, 317503773729619968), (1037, 1342177280), (1042, 336),
    (1205, 576460752303423488), (1206, 1688849860263936), (1229, 288230376151711816),
    (1242, 576460752303423488), (1266, 8), (1273, 5242880)]

private def state230 : ℕ :=
  applyDelta state229
    [(440, 432345564227567616), (442, 292469203108102144), (445, 4194304), (981,
    18014398509481984), (1028, 64), (1037, 25773998080), (1039, 27917287424), (1042,
    1024), (1044, 3072), (1046, 274877906944), (1245, 1073741824), (1247, 1073741824),
    (1250, 64), (1268, 274877906944), (1273, 16384)]

private def state231 : ℕ :=
  applyDelta state230
    [(445, 29393682432), (447, 51294427), (981, 5764607523034234880), (982, 2), (983,
    2323857407723175936), (984, 10), (1028, 2048), (1030, 4096), (1037, 134217728), (1046,
    800444465020928), (1048, 2286984185774080), (1250, 4096), (1268, 8796093022208),
    (1273, 524288)]

private def state232 : ℕ :=
  applyDelta state231
    [(447, 201326592), (449, 9223372036854775808), (450, 1520), (451, 968457538326495232),
    (456, 4398046511104), (983, 288230376151711744), (986, 414464344064), (988,
    2181038080), (1030, 1024), (1032, 140737488355328), (1034, 2199023255552), (1039,
    67108864), (1041, 9223372036854775808), (1042, 32), (1043, 144115188075855872), (1044,
    72), (1048, 4398046511104), (1051, 24150016), (1053, 512), (1240, 36028797018963968),
    (1242, 36028797018963968), (1247, 17179869184), (1254, 18155135997837312), (1256,
    2199023255552), (1263, 9223372036854775808), (1270, 4398046511104), (1273, 2129920),
    (1275, 786944)]

private def state233 : ℕ :=
  applyDelta state232
    [(452, 7), (454, 1117653569634304), (456, 4038262784), (991, 22656), (993, 38018),
    (995, 13510798882111488), (997, 30401496508006400), (998, 4398046511104), (1046,
    35734127902720), (1048, 8804682956800), (1051, 524288), (1053, 1310720), (1250, 8192),
    (1252, 2048), (1254, 2251799813685248), (1256, 1125899906842624)]

private def state234 : ℕ :=
  applyDelta state233
    [(456, 3350074490880), (1314, 148618787703226368), (1316, 10299516259401728), (1317,
    51539607552)]

private def state235 : ℕ :=
  applyDelta state234
    [(368, 2611356893184), (369, 144273526356967424), (377, 171137885351706624), (378,
    10376857590926671872), (379, 512), (872, 675104434421760), (873, 5111587917822689280),
    (874, 70), (896, 562949953421312), (933, 564049465049088), (934, 512), (938,
    562949987041280), (947, 2199023255552), (951, 38142208), (952, 75069049020416), (955,
    2738188573441261568), (956, 9007199255789568), (957, 4474464), (969,
    10696049115004928), (970, 6917564212013170688), (971, 17478), (1015,
    72057594037927936), (1016, 2305843009213694054), (1017, 4231168), (1039, 157185),
    (1040, 1083179041), (1052, 72057594037927936), (1053, 2377900603251621990), (1054,
    4231168), (1057, 4294967296), (1058, 40532400941301760), (1059, 2), (1066,
    4611967493404098560), (1067, 144396663052566528), (1068, 131216), (1188, 768), (1192,
    562949953421312), (1193, 512), (1285, 2199023386880), (1289, 144396663052566528),
    (1290, 131072), (1317, 17217433861324013568), (1318, 70), (1336, 8724152320), (1354,
    576460752303423488)]

private def state236 : ℕ :=
  applyDelta state235
    [(1319, 4831838208), (1321, 17592595754752), (1322, 29184)]

private def state237 : ℕ :=
  applyDelta state236
    [(373, 102402), (374, 4301259777), (382, 6711017472), (383, 281887360745472), (423,
    144115188075855872), (437, 562949953421312), (881, 11025374837756395520), (882,
    306526249637904385), (883, 9013600), (892, 1024), (946, 432116659650560), (947,
    9912423054720368640), (948, 136), (952, 262144), (960, 2305843116587876352), (961,
    9838553191715700736), (965, 6400), (966, 586423468096), (1011, 6862012416), (1012,
    141149876518912), (1043, 115125464497913856), (1044, 6917600495896887296), (1045,
    128), (1048, 6862012416), (1049, 141149809475584), (1062, 16777728), (1063,
    1101122240768), (1071, 1649300996096), (1072, 72163164350840832), (1188, 1152), (1228,
    72057594037927936), (1252, 1), (1265, 72057594037927936), (1275, 256), (1322,
    151586314321920), (1324, 528), (1341, 84), (1359, 85899345920)]

private def state238 : ℕ :=
  applyDelta state237
    [(1325, 10907155347537920000), (1326, 62768919808573476)]

private def state239 : ℕ :=
  applyDelta state238
    [(368, 692032619931500544), (369, 2308387573459845120), (377, 10952846652741779456),
    (378, 739865772376983962), (379, 8201), (877, 10559580165120), (878, 54011072121344),
    (896, 18014398509481984), (966, 16384), (978, 6052837899185946624), (979,
    144115188076908550), (980, 286679168), (983, 722834680860114944), (984,
    1612433810723438592), (985, 17), (997, 571773158424576), (998, 1230714718264492032),
    (1006, 1781208836997120), (1007, 6953560023683301376), (1008, 4374), (1020,
    722834629320507392), (1021, 1612433810723438592), (1022, 17), (1034, 571772957097984),
    (1035, 1229588268601835520), (1057, 2252160590938112), (1058, 648523328503414784),
    (1059, 32), (1066, 23643898043695104), (1067, 4902168194392784912), (1068, 2099456),
    (1201, 4096), (1202, 96), (1284, 134217728), (1285, 2097152), (1302,
    576460752303423488), (1326, 9511602413006487552), (1327, 3258336), (1328,
    325455441821696), (1330, 117440512), (1345, 141287244169216)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint240

private def block228 : List (ℕ × ℕ) :=
  [(94, 97), (94, 98), (94, 194), (94, 195), (94, 197), (94, 198), (94, 199), (94, 205),
    (94, 207), (94, 208), (94, 211), (94, 213), (94, 214), (94, 217), (94, 219), (94, 221),
    (94, 222), (95, 92), (95, 94), (95, 96)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step228 :
    FixedPointLRAT.Problem.pruneFrom problem first block228 = state229 := by
  decide +kernel

private def block229 : List (ℕ × ℕ) :=
  [(95, 97), (95, 98), (95, 192), (95, 193), (95, 194), (95, 195), (95, 198), (95, 199),
    (95, 204), (95, 205), (95, 208), (95, 209), (95, 210), (95, 211), (95, 216), (95, 217),
    (95, 218), (95, 219), (95, 226), (96, 86)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step229 :
    FixedPointLRAT.Problem.pruneFrom problem state229 block229 = state230 := by
  decide +kernel

private def block230 : List (ℕ × ℕ) :=
  [(96, 91), (96, 92), (96, 94), (96, 95), (96, 97), (96, 98), (96, 192), (96, 193), (96,
    195), (96, 196), (96, 198), (96, 199), (96, 204), (96, 205), (96, 207), (96, 209), (96,
    210), (96, 211), (96, 216), (96, 217)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step230 :
    FixedPointLRAT.Problem.pruneFrom problem state230 block230 = state231 := by
  decide +kernel

private def block231 : List (ℕ × ℕ) :=
  [(96, 218), (96, 219), (97, 87), (97, 92), (97, 93), (97, 94), (97, 95), (97, 96), (97,
    98), (97, 192), (97, 193), (97, 194), (97, 197), (97, 199), (97, 204), (97, 205), (97,
    206), (97, 208), (97, 210), (97, 211)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step231 :
    FixedPointLRAT.Problem.pruneFrom problem state231 block231 = state232 := by
  decide +kernel

private def block232 : List (ℕ × ℕ) :=
  [(97, 216), (97, 217), (97, 218), (98, 87), (98, 91), (98, 92), (98, 93), (98, 94), (98,
    95), (98, 96), (98, 97), (98, 192), (98, 193), (98, 196), (98, 197), (98, 199), (98,
    204), (98, 205), (98, 206), (98, 207)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step232 :
    FixedPointLRAT.Problem.pruneFrom problem state232 block232 = state233 := by
  decide +kernel

private def block233 : List (ℕ × ℕ) :=
  [(98, 210), (98, 211), (98, 216), (98, 217), (284, 84), (284, 89), (284, 192), (284, 193),
    (284, 195), (284, 196), (284, 198), (284, 200), (284, 201), (284, 202), (284, 204),
    (284, 207), (284, 210), (284, 213), (284, 258), (284, 259)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step233 :
    FixedPointLRAT.Problem.pruneFrom problem state233 block233 = state234 := by
  decide +kernel

private def block234 : List (ℕ × ℕ) :=
  [(284, 261), (284, 262), (284, 263), (284, 266), (284, 267), (284, 268), (284, 271), (284,
    276), (284, 277), (284, 278), (284, 279), (284, 281), (284, 282), (284, 283), (284,
    285), (284, 286), (284, 287), (284, 289), (284, 290), (284, 294)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step234 :
    FixedPointLRAT.Problem.pruneFrom problem state234 block234 = state235 := by
  decide +kernel

private def block235 : List (ℕ × ℕ) :=
  [(285, 85), (285, 88), (285, 192), (285, 193), (285, 194), (285, 195), (285, 197), (285,
    199), (285, 200), (285, 201), (285, 203), (285, 205), (285, 206), (285, 211), (285,
    212), (285, 228), (285, 257), (285, 260), (285, 261), (285, 262)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step235 :
    FixedPointLRAT.Problem.pruneFrom problem state235 block235 = state236 := by
  decide +kernel

private def block236 : List (ℕ × ℕ) :=
  [(285, 264), (285, 265), (285, 267), (285, 269), (285, 270), (285, 276), (285, 277), (285,
    278), (285, 279), (285, 280), (285, 282), (285, 283), (285, 284), (285, 286), (285,
    287), (285, 288), (285, 291), (285, 295), (286, 84), (286, 89)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step236 :
    FixedPointLRAT.Problem.pruneFrom problem state236 block236 = state237 := by
  decide +kernel

private def block237 : List (ℕ × ℕ) :=
  [(286, 193), (286, 194), (286, 195), (286, 196), (286, 198), (286, 200), (286, 201), (286,
    202), (286, 204), (286, 207), (286, 210), (286, 213), (286, 229), (286, 256), (286,
    257), (286, 258), (286, 259), (286, 260), (286, 262), (286, 263)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step237 :
    FixedPointLRAT.Problem.pruneFrom problem state237 block237 = state238 := by
  decide +kernel

private def block238 : List (ℕ × ℕ) :=
  [(286, 266), (286, 271), (286, 277), (286, 278), (286, 279), (286, 280), (286, 281), (286,
    282), (286, 284), (286, 285), (286, 287), (286, 288), (286, 292), (286, 293), (287, 83),
    (287, 85), (287, 88), (287, 192), (287, 193), (287, 194)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step238 :
    FixedPointLRAT.Problem.pruneFrom problem state238 block238 = state239 := by
  decide +kernel

private def block239 : List (ℕ × ℕ) :=
  [(287, 195), (287, 197), (287, 199), (287, 200), (287, 201), (287, 203), (287, 205), (287,
    206), (287, 211), (287, 212), (287, 228), (287, 256), (287, 257), (287, 258), (287,
    259), (287, 260), (287, 261), (287, 264), (287, 265), (287, 270)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step239 :
    FixedPointLRAT.Problem.pruneFrom problem state239 block239 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block228 ++ block229 ++ block230 ++ block231 ++ block232 ++ block233 ++ block234 ++
    block235 ++ block236 ++ block237 ++ block238 ++ block239

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step228]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step229]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step230]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step231]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step232]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step233]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step234]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step235]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step236]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step237]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step238]
  exact step239

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part19
