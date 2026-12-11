/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part14

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part14

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint168

private def state169 : ℕ :=
  applyDelta first
    [(105, 33554432), (106, 26388279066624), (108, 209379655680), (111, 33554432), (113,
    655360), (116, 1), (117, 360287970189639680), (120, 412316860416), (122,
    206208761856), (123, 128), (657, 24), (661, 26388279066624), (666, 33554432), (671,
    1), (675, 2199023255552), (680, 65536), (694, 96), (698, 105553116266496)]

private def state170 : ℕ :=
  applyDelta state169
    [(123, 216172782113783808), (125, 1048576), (127, 140737489010688), (128,
    12884901888), (129, 576460752303423488), (131, 360287970189639680), (132, 8388608),
    (133, 768), (134, 274877906944), (136, 687194767360), (139, 8192), (141, 20480), (703,
    268435456), (708, 8), (712, 17592186044416), (717, 524288), (721,
    4611686018427387904), (726, 137438953472), (731, 16384), (735, 9007199254740992)]

private def state171 : ℕ :=
  applyDelta state170
    [(143, 216172782113783808), (145, 864691128455135232), (146, 48), (148, 10737418240),
    (150, 17639430684672), (153, 384), (155, 2098944), (157, 2251799813685248), (159,
    9007199254740992), (740, 12884901888), (745, 768), (749, 703687441776640), (754,
    25165824), (759, 8), (768, 524288), (795, 9223372036854775808), (796, 1), (800,
    2748779069440)]

private def state172 : ℕ :=
  applyDelta state171
    [(159, 36028797018963968), (160, 216172782113783936), (162, 67108864), (164,
    140738830532608), (165, 12884901888), (167, 96), (169, 8440832), (170, 768), (171,
    17592186044416), (763, 4398046511104), (772, 288230376151711744), (777, 412316860416),
    (782, 24576), (786, 4503599627370496), (809, 1152921504606846976)]

private def state173 : ℕ :=
  applyDelta state172
    [(171, 70368744177664), (173, 9244482660108075008), (174, 844424930131968), (176,
    3145728), (178, 552020738048), (179, 50331648), (786, 18014398509481984), (791,
    805306368), (805, 3145728), (809, 4611686018427387904), (872, 83886080), (873, 16)]

private def state174 : ℕ :=
  applyDelta state173
    [(873, 2097216), (877, 1153009465537069061), (878, 562949953421312), (879,
    4611686019660513280), (880, 1048576), (881, 11557756993536), (882, 2097152), (1137,
    562949953421312), (1139, 1048576), (1140, 4294967296), (1318, 20688410788233728),
    (1319, 17592190238720), (1320, 216172782113783808), (1336, 2199023255552), (1337,
    18014398514298880), (1338, 4096), (1339, 50331648), (1355, 20688410788233728), (1356,
    17592190238720), (1357, 216172782113783808)]

private def state175 : ℕ :=
  applyDelta state174
    [(372, 36028797018963968), (373, 3298534883328), (882, 549814534144), (883,
    9223372036888330384), (884, 1152921779484753993), (886, 11529215046069158656), (1142,
    33554432), (1143, 1152921504606846976), (1145, 256), (1327, 9223372036888330240),
    (1328, 1152921779484753993), (1330, 768), (1345, 144115188075855872), (1346,
    315680096256), (1347, 268435520), (1348, 3298534883328), (1364, 9223372036888330240),
    (1365, 1152921779484753993), (1367, 768)]

private def state176 : ℕ :=
  applyDelta state175
    [(180, 50331648), (457, 1152921504606846976), (459, 260113956864), (460,
    2393636813668352), (461, 8589934592), (462, 68719476736), (464, 7304), (491,
    42784196460019712), (493, 1), (864, 216172782113783808), (887, 16387), (1073, 16),
    (1074, 13194139533312), (1083, 42784196460019712), (1085, 1), (1088, 2550136832),
    (1089, 1099511627776), (1119, 196608), (1120, 42784196460019712), (1122, 1), (1123,
    216172782113783808), (1125, 2550136832), (1126, 1099511627776), (1137,
    281474976710656), (1139, 8912896), (1142, 16777216), (1143, 9799832789158199296)]

private def state177 : ℕ :=
  applyDelta state176
    [(185, 3), (464, 8192), (465, 142671872), (466, 512), (467, 17152), (468,
    271297897083961344), (469, 786432), (496, 2550136832), (497, 1099511627776), (1073,
    64), (1074, 211106232532992), (1151, 3298534883328), (1153, 38912)]

private def state178 : ℕ :=
  applyDelta state177
    [(189, 13194139533312), (194, 786432), (469, 9295429630892703744), (470,
    562949953421320), (471, 18858823439613952), (473, 864691144623652864), (474,
    554050781184), (475, 33554432), (479, 32768), (480, 1), (483, 36028797018963968),
    (484, 1099511627776), (488, 2147483648), (489, 65536), (493, 216172782113783936),
    (497, 140737488355328), (498, 12884901888), (502, 8388608), (503, 768), (506,
    9223372036854775808), (507, 844424930131968), (510, 56623104), (511, 549755813888),
    (512, 50331648), (514, 6917529027641081856), (515, 3), (516, 32768), (517, 3), (520,
    36028797018963968), (521, 3298534883328), (525, 2147483648), (526, 196608), (631,
    36028797018963968), (632, 3298534883328), (636, 2147483648), (637, 196608), (641,
    216172782113783936), (645, 140737488355328), (646, 12884901888), (687, 8388608), (688,
    768), (691, 9223372036854775808), (692, 844424930131968), (696, 549755813888), (697,
    50331648), (701, 32768), (702, 3), (705, 36028797018963968), (706, 3298534883328),
    (710, 2147483648), (711, 196608), (715, 216172782113783936), (719, 140737488355328),
    (720, 12884901888), (761, 8388608), (762, 768), (765, 9223372036854775808), (766,
    844424930131968), (770, 549755813888), (771, 50331648), (775, 32768), (776, 3), (779,
    36028797018963968), (780, 3298534883328), (784, 2147483648), (785, 196608), (789,
    216172782113783936), (793, 140737488355328), (794, 12884901888), (807, 549755813888),
    (808, 50331648), (812, 32768), (813, 3), (816, 36028797018963968), (817,
    1099511627776), (821, 2147483648), (822, 65536), (826, 216172782113783936), (844,
    549755813888), (845, 50331648), (858, 2147483648), (859, 196608), (864,
    864691128455135232), (1076, 2199023255552), (1081, 65536), (1082, 786432), (1083,
    243194379878006784), (1085, 216172782113783936), (1086, 864691128455135232), (1088,
    14495514624), (1089, 140737488355328), (1090, 12884901888), (1120,
    243194379878006784), (1122, 216172782113783936), (1125, 14495514624), (1126,
    140737488355328), (1127, 12884901888), (1137, 3377699720527872), (1139, 56623104),
    (1140, 549755813888), (1141, 50331648), (1142, 201326592), (1143,
    6917529027641081856), (1144, 3), (1145, 32768), (1146, 3), (1154, 2164260864)]

private def state179 : ℕ :=
  applyDelta state178
    [(198, 72057594037927936), (474, 8796093022208), (476, 1006632960), (477,
    8646911284551876662), (478, 63), (501, 136), (1077, 52776558133248), (1079, 3932160),
    (1147, 576520125931323404), (1148, 3710851743744), (1149, 36028797018963968)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint180

private def block168 : List (ℕ × ℕ) :=
  [(22, 233), (23, 19), (23, 20), (23, 134), (23, 135), (23, 140), (23, 141), (24, 25), (24,
    145), (24, 147), (25, 24), (25, 144), (25, 146), (26, 21), (26, 22), (26, 136), (26,
    137), (26, 148), (26, 149), (26, 183)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step168 :
    FixedPointLRAT.Problem.pruneFrom problem first block168 = state169 := by
  decide +kernel

private def block169 : List (ℕ × ℕ) :=
  [(26, 232), (26, 233), (27, 28), (27, 153), (27, 155), (27, 183), (27, 232), (27, 233),
    (28, 27), (28, 152), (28, 154), (28, 183), (28, 232), (28, 233), (29, 30), (29, 157),
    (29, 159), (30, 29), (30, 156), (30, 158)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step169 :
    FixedPointLRAT.Problem.pruneFrom problem state169 block169 = state170 := by
  decide +kernel

private def block170 : List (ℕ × ℕ) :=
  [(31, 32), (31, 33), (31, 162), (31, 163), (31, 172), (31, 173), (32, 31), (32, 33), (32,
    160), (32, 161), (32, 163), (32, 172), (33, 31), (33, 32), (33, 160), (33, 161), (33,
    162), (33, 173), (34, 35), (34, 165)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step170 :
    FixedPointLRAT.Problem.pruneFrom problem state170 block170 = state171 := by
  decide +kernel

private def block171 : List (ℕ × ℕ) :=
  [(34, 167), (34, 183), (34, 232), (34, 233), (35, 34), (35, 164), (35, 166), (35, 183),
    (35, 232), (35, 233), (36, 37), (36, 38), (36, 170), (36, 171), (36, 174), (36, 175),
    (36, 183), (36, 232), (36, 233), (37, 36)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step171 :
    FixedPointLRAT.Problem.pruneFrom problem state171 block171 = state172 := by
  decide +kernel

private def block172 : List (ℕ × ℕ) :=
  [(37, 38), (37, 168), (37, 169), (37, 171), (37, 174), (37, 183), (37, 232), (37, 233),
    (38, 36), (38, 37), (38, 168), (38, 169), (38, 170), (38, 175), (38, 183), (38, 232),
    (38, 233), (188, 184), (188, 186), (188, 228)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step172 :
    FixedPointLRAT.Problem.pruneFrom problem state172 block172 = state173 := by
  decide +kernel

private def block173 : List (ℕ × ℕ) :=
  [(188, 230), (188, 245), (189, 184), (189, 186), (189, 228), (189, 230), (189, 244), (190,
    1), (190, 39), (190, 40), (190, 43), (190, 46), (190, 78), (190, 100), (190, 176), (190,
    177), (190, 183), (190, 185), (190, 187), (190, 229)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step173 :
    FixedPointLRAT.Problem.pruneFrom problem state173 block173 = state174 := by
  decide +kernel

private def block174 : List (ℕ × ℕ) :=
  [(190, 231), (190, 232), (190, 233), (190, 247), (190, 276), (190, 279), (191, 1), (191,
    39), (191, 40), (191, 43), (191, 46), (191, 78), (191, 100), (191, 176), (191, 177),
    (191, 183), (191, 185), (191, 187), (191, 229), (191, 231)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step174 :
    FixedPointLRAT.Problem.pruneFrom problem state174 block174 = state175 := by
  decide +kernel

private def block175 : List (ℕ × ℕ) :=
  [(191, 232), (191, 233), (191, 246), (99, 4), (99, 100), (99, 103), (99, 106), (99, 107),
    (99, 108), (99, 109), (99, 176), (99, 183), (99, 187), (99, 233), (100, 4), (100, 99),
    (100, 103), (100, 106), (100, 107), (100, 108)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step175 :
    FixedPointLRAT.Problem.pruneFrom problem state175 block175 = state176 := by
  decide +kernel

private def block176 : List (ℕ × ℕ) :=
  [(100, 109), (100, 176), (100, 183), (100, 187), (100, 233), (101, 0), (101, 1), (101, 6),
    (101, 99), (101, 100), (101, 102), (101, 103), (101, 104), (101, 105), (101, 110), (101,
    111), (101, 112), (101, 113), (101, 138), (101, 139)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step176 :
    FixedPointLRAT.Problem.pruneFrom problem state176 block176 = state177 := by
  decide +kernel

private def block177 : List (ℕ × ℕ) :=
  [(101, 176), (101, 183), (101, 187), (101, 233), (102, 0), (102, 1), (102, 6), (102, 99),
    (102, 100), (102, 101), (102, 103), (102, 104), (102, 105), (102, 110), (102, 111),
    (102, 112), (102, 113), (102, 138), (102, 139), (102, 176)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step177 :
    FixedPointLRAT.Problem.pruneFrom problem state177 block177 = state178 := by
  decide +kernel

private def block178 : List (ℕ × ℕ) :=
  [(102, 187), (103, 2), (103, 3), (103, 4), (103, 5), (103, 41), (103, 42), (103, 44),
    (103, 45), (103, 59), (103, 99), (103, 100), (103, 101), (103, 102), (103, 104), (103,
    105), (103, 106), (103, 107), (103, 108), (103, 109)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step178 :
    FixedPointLRAT.Problem.pruneFrom problem state178 block178 = state179 := by
  decide +kernel

private def block179 : List (ℕ × ℕ) :=
  [(103, 176), (103, 187), (104, 4), (104, 5), (104, 6), (104, 7), (104, 101), (104, 102),
    (104, 105), (104, 106), (104, 107), (104, 108), (104, 109), (104, 110), (104, 111),
    (104, 112), (104, 113), (104, 138), (104, 139), (104, 187)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step179 :
    FixedPointLRAT.Problem.pruneFrom problem state179 block179 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block168 ++ block169 ++ block170 ++ block171 ++ block172 ++ block173 ++ block174 ++
    block175 ++ block176 ++ block177 ++ block178 ++ block179

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step168]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step169]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step170]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step171]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step172]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step173]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step174]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step175]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step176]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step177]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step178]
  exact step179

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part14
