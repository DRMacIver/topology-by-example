/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part04

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part04

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint48

private def state49 : ℕ :=
  applyDelta first
    [(369, 536870912), (378, 35184372088832), (878, 8192), (979, 2305843009213693952),
    (984, 137438953472), (998, 536870912), (1007, 35184372088832), (1021, 137438953472),
    (1035, 536870912), (1058, 137438953472), (1067, 9007199254740992), (1326,
    7142709009009606656), (1327, 15), (1330, 8445985814478848), (1345, 1660944384)]

private def state50 : ℕ :=
  applyDelta state49
    [(374, 64), (375, 36028797018963968), (377, 1688849860263936), (378,
    2305843009213698048), (379, 2), (383, 4194304), (872, 536870912), (877, 16), (887,
    1073741824), (975, 4194304), (989, 16384), (993, 18014398509481984), (1003, 64),
    (1026, 16384), (1030, 18014398509481984), (1063, 16384), (1064, 9223372036854775808),
    (1066, 52776558133248), (1072, 1073741824), (1286, 9223372036854775808), (1288,
    52776558133248), (1305, 2147483648), (1307, 12288), (1330, 1116892707587883008),
    (1331, 17131550801920), (1349, 9223372036854775808), (1350, 148)]

private def state51 : ℕ :=
  applyDelta state50
    [(380, 4294967296), (382, 9007199405735936), (383, 1168231104512), (881,
    140737488355328), (886, 4194304), (1069, 1099511627776), (1071, 12582912), (1291,
    1099511627776), (1293, 12582912), (1297, 13835058055282163712), (1298, 1627407905),
    (1299, 24712), (1310, 256), (1311, 54043195528445952)]

private def state52 : ℕ :=
  applyDelta state51
    [(374, 134217728), (901, 8796093022208), (910, 576460752303423488), (920, 2048), (929,
    134217728), (984, 576460752303423488), (1021, 576460752303423488), (1040, 134217728),
    (1063, 34359738368), (1299, 672071680), (1302, 38582069177090048), (1303,
    40831463809089682)]

private def state53 : ℕ :=
  applyDelta state52
    [(369, 1125899906842624), (906, 262144), (915, 17179869184), (924, 1125899906842624),
    (934, 4), (938, 2199023255552), (975, 2199023255552), (989, 17179869184), (994, 512),
    (1003, 33554432), (1012, 2199023255552), (1026, 17179869184), (1031, 512), (1045, 4),
    (1049, 2199023255552), (1058, 288230376151711744), (1068, 512), (1303,
    1080863910568919040), (1304, 20), (1307, 4563402752), (1308, 2265863684096), (1312,
    544), (1313, 352)]

private def state54 : ℕ :=
  applyDelta state53
    [(368, 8589934592), (943, 65536), (980, 65536), (998, 281474976710656), (1008, 1),
    (1017, 65536), (1035, 281474976710656), (1054, 65536), (1057, 4188539699427540992),
    (1072, 281474976710656), (1284, 137439518720), (1313, 69120)]

private def state55 : ℕ :=
  applyDelta state54
    [(368, 4611686035607257088), (369, 70368744177664), (373, 256), (1057,
    9223372036854775808), (1058, 22380559183380555), (1062, 87488), (1279, 343597383680),
    (1284, 2199023255552)]

private def state56 : ℕ :=
  applyDelta state55
    [(1062, 148936863776768), (1063, 6651904), (1279, 1152925902653358080), (1280, 1)]

private def state57 : ℕ :=
  applyDelta state56
    [(373, 549755815936), (374, 8388608), (1063, 2399141888), (1066, 3891110078048108544),
    (1067, 57165), (1289, 17664)]

private def state58 : ℕ :=
  applyDelta state57
    [(1067, 10412322338482487296), (1068, 47), (1071, 156375464280064), (1289, 262144)]

private def state59 : ℕ :=
  applyDelta state58
    [(1071, 3381921845178531840), (1072, 34501472288768), (1279, 1073741824), (1293,
    615304299089494016)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint60

private def block48 : List (ℕ × ℕ) :=
  [(286, 261), (286, 264), (286, 265), (286, 269), (286, 270), (286, 272), (286, 273), (286,
    274), (286, 275), (287, 190), (287, 196), (287, 198), (287, 202), (287, 204), (287,
    207), (287, 208), (287, 217), (287, 218), (287, 219), (287, 220)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step48 :
    FixedPointLRAT.Problem.pruneFrom problem first block48 = state49 := by
  decide +kernel

private def block49 : List (ℕ × ℕ) :=
  [(287, 223), (287, 224), (287, 225), (287, 226), (287, 227), (287, 262), (287, 263), (287,
    266), (287, 268), (287, 271), (287, 272), (287, 273), (287, 274), (287, 275), (81, 79),
    (81, 201), (81, 202), (81, 228), (81, 277), (81, 281)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step49 :
    FixedPointLRAT.Problem.pruneFrom problem state49 block49 = state50 := by
  decide +kernel

private def block50 : List (ℕ × ℕ) :=
  [(82, 80), (82, 200), (82, 203), (82, 229), (82, 276), (82, 280), (280, 190), (280, 191),
    (280, 192), (280, 197), (280, 201), (280, 202), (280, 206), (280, 216), (280, 221),
    (280, 222), (280, 259), (280, 263), (280, 269), (280, 270)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step50 :
    FixedPointLRAT.Problem.pruneFrom problem state50 block50 = state51 := by
  decide +kernel

private def block51 : List (ℕ × ℕ) :=
  [(280, 272), (280, 273), (280, 274), (280, 275), (280, 283), (280, 285), (281, 188), (281,
    189), (281, 193), (281, 196), (281, 200), (281, 203), (281, 207), (281, 217), (281,
    220), (281, 223), (281, 260), (281, 264), (281, 268), (281, 271)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step51 :
    FixedPointLRAT.Problem.pruneFrom problem state51 block51 = state52 := by
  decide +kernel

private def block52 : List (ℕ × ℕ) :=
  [(281, 272), (281, 273), (281, 274), (281, 275), (281, 282), (281, 284), (282, 204), (282,
    208), (282, 268), (282, 271), (282, 272), (282, 273), (282, 274), (282, 275), (282,
    281), (283, 205), (283, 209), (283, 269), (283, 270), (283, 272)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step52 :
    FixedPointLRAT.Problem.pruneFrom problem state52 block52 = state53 := by
  decide +kernel

private def block53 : List (ℕ × ℕ) :=
  [(283, 273), (283, 274), (283, 275), (283, 280), (228, 188), (228, 189), (228, 193), (228,
    195), (228, 197), (228, 199), (228, 201), (228, 202), (228, 203), (228, 205), (228,
    207), (228, 213), (228, 217), (228, 219), (228, 220), (228, 221)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step53 :
    FixedPointLRAT.Problem.pruneFrom problem state53 block53 = state54 := by
  decide +kernel

private def block54 : List (ℕ × ℕ) :=
  [(228, 223), (228, 224), (228, 225), (228, 227), (228, 230), (228, 264), (228, 265), (228,
    271), (228, 272), (228, 273), (228, 274), (228, 275), (228, 278), (229, 190), (229,
    191), (229, 192), (229, 194), (229, 196), (229, 198), (229, 200)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step54 :
    FixedPointLRAT.Problem.pruneFrom problem state54 block54 = state55 := by
  decide +kernel

private def block55 : List (ℕ × ℕ) :=
  [(229, 202), (229, 203), (229, 204), (229, 206), (229, 207), (229, 212), (229, 216), (229,
    218), (229, 220), (229, 221), (229, 222), (229, 224), (229, 225), (229, 226), (229,
    231), (229, 263), (229, 264), (229, 266), (229, 269), (229, 270)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step55 :
    FixedPointLRAT.Problem.pruneFrom problem state55 block55 = state56 := by
  decide +kernel

private def block56 : List (ℕ × ℕ) :=
  [(229, 272), (229, 273), (229, 274), (229, 275), (229, 279), (230, 201), (230, 202), (230,
    204), (230, 205), (230, 208), (230, 210), (230, 211), (230, 214), (230, 216), (230,
    217), (230, 218), (230, 219), (230, 220), (230, 222), (230, 223)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step56 :
    FixedPointLRAT.Problem.pruneFrom problem state56 block56 = state57 := by
  decide +kernel

private def block57 : List (ℕ × ℕ) :=
  [(230, 224), (230, 226), (230, 227), (230, 228), (230, 263), (230, 268), (230, 271), (230,
    272), (230, 273), (230, 274), (230, 275), (230, 277), (231, 200), (231, 203), (231,
    204), (231, 205), (231, 209), (231, 210), (231, 211), (231, 215)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step57 :
    FixedPointLRAT.Problem.pruneFrom problem state57 block57 = state58 := by
  decide +kernel

private def block58 : List (ℕ × ℕ) :=
  [(231, 216), (231, 217), (231, 218), (231, 219), (231, 221), (231, 222), (231, 223), (231,
    225), (231, 226), (231, 227), (231, 229), (231, 264), (231, 269), (231, 270), (231,
    272), (231, 273), (231, 274), (231, 275), (231, 276), (276, 190)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step58 :
    FixedPointLRAT.Problem.pruneFrom problem state58 block58 = state59 := by
  decide +kernel

private def block59 : List (ℕ × ℕ) :=
  [(276, 191), (276, 194), (276, 201), (276, 204), (276, 207), (276, 212), (276, 216), (276,
    221), (276, 225), (276, 226), (276, 263), (276, 264), (276, 265), (276, 272), (276,
    279), (276, 285), (276, 287), (277, 188), (277, 189), (277, 195)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step59 :
    FixedPointLRAT.Problem.pruneFrom problem state59 block59 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block48 ++ block49 ++ block50 ++ block51 ++ block52 ++ block53 ++ block54 ++ block55 ++
    block56 ++ block57 ++ block58 ++ block59

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step48]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step49]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step50]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step51]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step52]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step53]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step54]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step55]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step56]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step57]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step58]
  exact step59

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part04
