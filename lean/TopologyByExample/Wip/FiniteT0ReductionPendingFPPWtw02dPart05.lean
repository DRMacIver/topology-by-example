/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part05

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part05

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint60

private def state61 : ℕ :=
  applyDelta first
    [(896, 4611686018427387904), (933, 4611686018427387904), (961, 70368744177664), (1284,
    9973457289216), (1285, 344688197632), (1289, 36028797019557956)]

private def state62 : ℕ :=
  applyDelta state61
    [(7, 33554432), (361, 1233125376), (362, 524288), (814, 80814104641536), (816,
    562949953421312), (819, 622592), (846, 9223372036854775808), (847, 73), (849, 512),
    (938, 137438953472), (943, 4096), (947, 9007199254740992), (952, 268435456), (966,
    2097152), (970, 1152921504606846976), (1289, 288230376151711744), (1290, 5152), (1293,
    441502297063686144), (1294, 47305401158336512), (1336, 67108864), (1341, 8), (1345,
    4398046511104), (1350, 524288)]

private def state63 : ℕ :=
  applyDelta state62
    [(181, 10376293816339529801), (182, 56), (183, 768), (185, 79714593013760), (362,
    1016070144), (458, 313532612608), (459, 64), (460, 2199023255552), (463, 18560), (490,
    5260204364768739328), (491, 1073741824), (493, 2), (495, 311385128960)]

private def state64 : ℕ :=
  applyDelta state63
    [(186, 57758720212992), (187, 844424930131968), (190, 18014432877445120), (191,
    22528), (463, 70368744177664), (465, 131072), (467, 35325109577187328), (468,
    4194312), (496, 64), (497, 2199023255552), (509, 4611694816625950720), (1152,
    18014398514298880)]

private def state65 : ℕ :=
  applyDelta state64
    [(191, 3377699783409664), (192, 50331648), (193, 4294967296), (194,
    1981583836043018240), (469, 144115188075855872), (472, 461373440), (511, 8589934592),
    (513, 9223372036854775808), (514, 27), (1154, 33554432)]

private def state66 : ℕ :=
  applyDelta state65
    [(194, 6917529027641081856), (195, 9203105839605352448), (196, 201326595), (197, 1),
    (472, 4611694816131022848), (514, 274878431328)]

private def state67 : ℕ :=
  applyDelta state66
    [(2, 562949953421312), (197, 2), (198, 256), (199, 281320357888), (200, 189381214272),
    (201, 3298534883328), (204, 28544), (474, 8589934592), (476, 9223372036854775808),
    (477, 274877907009), (479, 512), (481, 122595546497024), (500, 70368744194432), (502,
    131072), (516, 512), (518, 122595546497024)]

private def state68 : ℕ :=
  applyDelta state67
    [(204, 70368878395392), (205, 13194139729656), (206, 196608), (207, 16777216), (481,
    576460752303423488), (482, 16384), (483, 562949953421312), (518, 576460752303423488),
    (519, 16384), (520, 562949953421312)]

private def state69 : ℕ :=
  applyDelta state68
    [(208, 26880860275867648), (209, 35457050976714760), (486, 18014432875479040), (523,
    18014432875479040)]

private def state70 : ℕ :=
  applyDelta state69
    [(209, 108086391056891904), (210, 216172782114570240), (212, 1), (213,
    4611686018586771456), (214, 479723520), (215, 4294967296), (218, 12288), (488,
    33554432), (504, 2674012278751232), (505, 4194304), (506, 144115188075855872), (525,
    33554432), (528, 48), (532, 52776558133248)]

private def state71 : ℕ :=
  applyDelta state70
    [(218, 49152), (219, 1007616000), (222, 75998243711877120), (223,
    16203951459279044608), (528, 192), (532, 211106232532992), (537, 17694720), (574,
    17694720)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint72

private def block60 : List (ℕ × ℕ) :=
  [(277, 200), (277, 205), (277, 206), (277, 213), (277, 217), (277, 220), (277, 224), (277,
    227), (277, 263), (277, 266), (277, 272), (277, 278), (277, 284), (277, 286), (278,
    210), (278, 214), (278, 220), (278, 224), (278, 227), (278, 263)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step60 :
    FixedPointLRAT.Problem.pruneFrom problem first block60 = state61 := by
  decide +kernel

private def block61 : List (ℕ × ℕ) :=
  [(278, 266), (278, 277), (278, 282), (278, 284), (279, 211), (279, 215), (279, 221), (279,
    225), (279, 226), (279, 264), (279, 265), (279, 276), (279, 283), (279, 285), (279,
    287), (78, 39), (78, 40), (78, 43), (78, 46), (78, 99)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step61 :
    FixedPointLRAT.Problem.pruneFrom problem state61 block61 = state62 := by
  decide +kernel

private def block62 : List (ℕ × ℕ) :=
  [(78, 100), (78, 103), (78, 106), (78, 107), (78, 108), (78, 109), (39, 40), (39, 43),
    (39, 46), (39, 78), (39, 100), (39, 103), (39, 107), (39, 108), (39, 109), (39, 176),
    (39, 177), (40, 39), (40, 43), (40, 46)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step62 :
    FixedPointLRAT.Problem.pruneFrom problem state62 block62 = state63 := by
  decide +kernel

private def block63 : List (ℕ × ℕ) :=
  [(40, 78), (40, 99), (40, 103), (40, 106), (40, 108), (40, 109), (40, 176), (40, 177),
    (41, 39), (41, 40), (41, 42), (41, 43), (41, 44), (41, 45), (41, 46), (41, 59), (41,
    78), (41, 99), (41, 100), (41, 102)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step63 :
    FixedPointLRAT.Problem.pruneFrom problem state63 block63 = state64 := by
  decide +kernel

private def block64 : List (ℕ × ℕ) :=
  [(41, 103), (41, 104), (41, 105), (41, 106), (41, 107), (41, 108), (41, 109), (41, 111),
    (41, 112), (41, 113), (41, 138), (41, 139), (41, 176), (41, 177), (41, 248), (42, 39),
    (42, 40), (42, 41), (42, 43), (42, 44)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step64 :
    FixedPointLRAT.Problem.pruneFrom problem state64 block64 = state65 := by
  decide +kernel

private def block65 : List (ℕ × ℕ) :=
  [(42, 45), (42, 46), (42, 59), (42, 78), (42, 99), (42, 100), (42, 101), (42, 103), (42,
    104), (42, 105), (42, 106), (42, 107), (42, 108), (42, 109), (42, 110), (42, 112), (42,
    113), (42, 138), (42, 139), (42, 176)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step65 :
    FixedPointLRAT.Problem.pruneFrom problem state65 block65 = state66 := by
  decide +kernel

private def block66 : List (ℕ × ℕ) :=
  [(42, 177), (42, 248), (43, 39), (43, 40), (43, 46), (43, 78), (43, 99), (43, 100), (43,
    106), (43, 107), (43, 109), (43, 176), (43, 177), (44, 39), (44, 40), (44, 41), (44,
    42), (44, 43), (44, 45), (44, 46)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step66 :
    FixedPointLRAT.Problem.pruneFrom problem state66 block66 = state67 := by
  decide +kernel

private def block67 : List (ℕ × ℕ) :=
  [(44, 59), (44, 78), (44, 99), (44, 100), (44, 101), (44, 102), (44, 103), (44, 105), (44,
    106), (44, 107), (44, 108), (44, 109), (44, 110), (44, 111), (44, 113), (44, 138), (44,
    139), (44, 176), (44, 177), (44, 248)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step67 :
    FixedPointLRAT.Problem.pruneFrom problem state67 block67 = state68 := by
  decide +kernel

private def block68 : List (ℕ × ℕ) :=
  [(45, 39), (45, 40), (45, 41), (45, 42), (45, 43), (45, 44), (45, 46), (45, 59), (45, 78),
    (45, 99), (45, 100), (45, 101), (45, 102), (45, 103), (45, 104), (45, 106), (45, 107),
    (45, 108), (45, 109), (45, 110)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step68 :
    FixedPointLRAT.Problem.pruneFrom problem state68 block68 = state69 := by
  decide +kernel

private def block69 : List (ℕ × ℕ) :=
  [(45, 111), (45, 112), (45, 138), (45, 139), (45, 176), (45, 177), (45, 248), (46, 39),
    (46, 40), (46, 43), (46, 78), (46, 99), (46, 100), (46, 103), (46, 106), (46, 107), (46,
    108), (46, 176), (47, 52), (47, 53)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step69 :
    FixedPointLRAT.Problem.pruneFrom problem state69 block69 = state70 := by
  decide +kernel

private def block70 : List (ℕ × ℕ) :=
  [(47, 54), (47, 55), (47, 120), (47, 121), (47, 122), (47, 123), (47, 130), (47, 131),
    (47, 132), (47, 133), (48, 49), (48, 50), (48, 51), (48, 56), (48, 117), (48, 118), (48,
    119), (48, 125), (48, 126), (48, 127)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step70 :
    FixedPointLRAT.Problem.pruneFrom problem state70 block70 = state71 := by
  decide +kernel

private def block71 : List (ℕ × ℕ) :=
  [(48, 128), (48, 129), (49, 48), (49, 50), (49, 51), (49, 56), (49, 116), (49, 118), (49,
    119), (49, 124), (49, 126), (49, 127), (49, 128), (49, 129), (50, 48), (50, 49), (50,
    51), (50, 56), (50, 116), (50, 117)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step71 :
    FixedPointLRAT.Problem.pruneFrom problem state71 block71 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block60 ++ block61 ++ block62 ++ block63 ++ block64 ++ block65 ++ block66 ++ block67 ++
    block68 ++ block69 ++ block70 ++ block71

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step60]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step61]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step62]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step63]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step64]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step65]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step66]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step67]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step68]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step69]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step70]
  exact step71

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part05
