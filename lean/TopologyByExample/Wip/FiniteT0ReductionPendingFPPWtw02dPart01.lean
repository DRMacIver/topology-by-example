/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part01

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part01

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint12

private def state13 : ℕ :=
  applyDelta first
    [(1093, 167772160), (1094, 805306368), (1097, 3746994889980641280), (1098, 5), (1099,
    48), (1101, 9223372036854775808), (1102, 738871813865472), (1103, 52776558133260)]

private def state14 : ℕ :=
  applyDelta state13
    [(1106, 549755813888), (1107, 3298556903424), (1108, 3145728), (1111, 32768), (1112,
    3458764513820582064), (1115, 36028797018963968), (1116, 83562883710976)]

private def state15 : ℕ :=
  applyDelta state14
    [(1116, 22517998136852480), (1117, 206158430208), (1120, 9223372041149743104), (1121,
    13194273751042), (1122, 49154), (1125, 1374389534976), (1126, 2199023452164)]

private def state16 : ℕ :=
  applyDelta state15
    [(861, 2147483648), (862, 12), (1074, 3848290762752), (1075, 13835902480212295680),
    (1078, 72057594037927936), (1079, 30720), (1080, 824633720832), (1126,
    54043195528445952)]

private def state17 : ℕ :=
  applyDelta state16
    [(862, 16777200)]

private def state18 : ℕ :=
  applyDelta state17
    [(220, 6144), (224, 6755399441055744), (229, 402653184), (234, 24), (238,
    26388279066624), (243, 1572864), (247, 1729382256910270464), (252, 103079215104),
    (257, 6144), (261, 6755399441055744), (266, 402653184), (280, 1572864), (284,
    1729382256910270464), (289, 103079215104), (294, 6144), (298, 6755399441055744), (303,
    402653184), (308, 24), (312, 26388279066624), (354, 1572864), (377, 402653184), (862,
    3463250589712908288), (863, 24)]

private def state19 : ℕ :=
  applyDelta state18
    [(220, 73728), (224, 81064793292668928), (229, 4831838208), (234, 288), (238,
    316659348799488), (243, 18874368), (247, 2305843009213693952), (248, 1), (252,
    1236950581248), (257, 73728), (261, 81064793292668928), (266, 4831838208), (280,
    18874368), (284, 2305843009213693952), (285, 1), (289, 1236950581248), (294, 73728),
    (298, 81064793292668928), (303, 4831838208), (308, 288), (312, 316659348799488), (354,
    18874368), (377, 4831838208), (863, 12576), (866, 4397912293632)]

private def state20 : ℕ :=
  applyDelta state19
    [(867, 68452085775)]

private def state21 : ℕ :=
  applyDelta state20
    [(183, 181248), (187, 199284283511144448), (192, 11878268928), (197, 708), (201,
    778454232465408), (206, 46399488), (210, 14123288431433875456), (211, 2), (215,
    3040836845568), (271, 708), (275, 778454232465408), (317, 46399488), (321,
    14123288431433875456), (322, 2), (326, 3040836845568), (331, 181248), (335,
    199284283511144448), (340, 11878268928), (345, 708), (349, 778454232465408), (358,
    14123288431433875456), (359, 2), (363, 2491081031680), (382, 708), (386,
    17293822569102704640), (387, 4026531852), (867, 54825772929515520)]

private def state22 : ℕ :=
  applyDelta state21
    [(387, 9223372036854775808), (388, 16568311)]

private def state23 : ℕ :=
  applyDelta state22
    [(391, 360300356875321344), (392, 263109696553168)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint24

private def block12 : List (ℕ × ℕ) :=
  [(236, 121), (236, 123), (236, 188), (236, 189), (237, 79), (237, 114), (237, 116), (237,
    117), (237, 120), (237, 122), (237, 188), (237, 189), (238, 79), (238, 125), (238, 127),
    (238, 129), (238, 146), (238, 147), (238, 188), (238, 189)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step12 :
    FixedPointLRAT.Problem.pruneFrom problem first block12 = state13 := by
  decide +kernel

private def block13 : List (ℕ × ℕ) :=
  [(239, 79), (239, 124), (239, 126), (239, 128), (239, 144), (239, 145), (239, 188), (239,
    189), (240, 79), (240, 132), (240, 133), (240, 135), (240, 141), (240, 143), (240, 188),
    (240, 189), (241, 79), (241, 130), (241, 131), (241, 134)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step13 :
    FixedPointLRAT.Problem.pruneFrom problem state13 block13 = state14 := by
  decide +kernel

private def block14 : List (ℕ × ℕ) :=
  [(241, 140), (241, 142), (241, 188), (241, 189), (242, 80), (242, 111), (242, 113), (242,
    139), (242, 154), (242, 155), (242, 177), (242, 190), (242, 191), (243, 80), (243, 110),
    (243, 112), (243, 138), (243, 152), (243, 153), (243, 177)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step14 :
    FixedPointLRAT.Problem.pruneFrom problem state14 block14 = state15 := by
  decide +kernel

private def block15 : List (ℕ × ℕ) :=
  [(243, 190), (243, 191), (233, 80), (233, 99), (233, 100), (233, 101), (233, 102), (233,
    190), (233, 191), (232, 80), (232, 103), (232, 104), (232, 105), (232, 176), (232, 177),
    (232, 190), (232, 191), (186, 79), (186, 114), (186, 115)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step15 :
    FixedPointLRAT.Problem.pruneFrom problem state15 block15 = state16 := by
  decide +kernel

private def block16 : List (ℕ × ℕ) :=
  [(186, 116), (186, 117), (186, 118), (186, 119), (186, 120), (186, 121), (186, 122), (186,
    123), (186, 124), (186, 125), (186, 126), (186, 127), (186, 128), (186, 129), (186,
    130), (186, 131), (186, 132), (186, 133), (186, 134), (186, 135)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step16 :
    FixedPointLRAT.Problem.pruneFrom problem state16 block16 = state17 := by
  decide +kernel

private def block17 : List (ℕ × ℕ) :=
  [(186, 140), (186, 141), (186, 142), (186, 143), (186, 144), (186, 145), (186, 146), (186,
    147), (186, 156), (186, 157), (186, 158), (186, 159), (186, 160), (186, 161), (186,
    162), (186, 163), (186, 172), (186, 173), (186, 179), (186, 180)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step17 :
    FixedPointLRAT.Problem.pruneFrom problem state17 block17 = state18 := by
  decide +kernel

private def block18 : List (ℕ × ℕ) :=
  [(186, 181), (186, 184), (186, 188), (186, 189), (187, 80), (187, 99), (187, 100), (187,
    101), (187, 102), (187, 103), (187, 104), (187, 105), (187, 106), (187, 107), (187,
    108), (187, 109), (187, 110), (187, 111), (187, 112), (187, 113)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step18 :
    FixedPointLRAT.Problem.pruneFrom problem state18 block18 = state19 := by
  decide +kernel

private def block19 : List (ℕ × ℕ) :=
  [(187, 136), (187, 137), (187, 138), (187, 139), (187, 148), (187, 149), (187, 150), (187,
    151), (187, 152), (187, 153), (187, 154), (187, 155), (187, 164), (187, 165), (187,
    166), (187, 167), (187, 168), (187, 169), (187, 170), (187, 171)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step19 :
    FixedPointLRAT.Problem.pruneFrom problem state19 block19 = state20 := by
  decide +kernel

private def block20 : List (ℕ × ℕ) :=
  [(187, 174), (187, 175), (187, 176), (187, 177), (187, 178), (187, 182), (187, 183), (187,
    185), (187, 190), (187, 191), (83, 196), (83, 197), (83, 198), (83, 199), (83, 202),
    (83, 203), (83, 228), (83, 229), (83, 230), (83, 231)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step20 :
    FixedPointLRAT.Problem.pruneFrom problem state20 block20 = state21 := by
  decide +kernel

private def block21 : List (ℕ × ℕ) :=
  [(83, 263), (83, 264), (83, 265), (83, 266), (83, 268), (83, 269), (83, 270), (83, 271),
    (83, 272), (83, 273), (83, 274), (83, 275), (83, 278), (83, 279), (83, 282), (83, 283),
    (83, 284), (83, 285), (83, 286), (83, 287)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step21 :
    FixedPointLRAT.Problem.pruneFrom problem state21 block21 = state22 := by
  decide +kernel

private def block22 : List (ℕ × ℕ) :=
  [(84, 194), (84, 198), (84, 200), (84, 201), (84, 203), (84, 216), (84, 218), (84, 228),
    (84, 230), (84, 231), (84, 258), (84, 259), (84, 262), (84, 264), (84, 265), (84, 266),
    (84, 267), (84, 269), (84, 270), (84, 271)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step22 :
    FixedPointLRAT.Problem.pruneFrom problem state22 block22 = state23 := by
  decide +kernel

private def block23 : List (ℕ × ℕ) :=
  [(84, 272), (84, 273), (84, 274), (84, 275), (84, 277), (84, 279), (84, 281), (84, 283),
    (84, 284), (84, 286), (85, 195), (85, 199), (85, 200), (85, 201), (85, 202), (85, 217),
    (85, 219), (85, 229), (85, 230), (85, 231)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step23 :
    FixedPointLRAT.Problem.pruneFrom problem state23 block23 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block12 ++ block13 ++ block14 ++ block15 ++ block16 ++ block17 ++ block18 ++ block19 ++
    block20 ++ block21 ++ block22 ++ block23

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step12]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step13]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step14]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step15]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step16]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step17]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step18]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step19]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step20]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step21]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step22]
  exact step23

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part01
