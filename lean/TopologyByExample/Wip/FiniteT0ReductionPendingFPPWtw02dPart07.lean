/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part07

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part07

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint84

private def state85 : ℕ :=
  applyDelta first
    [(315, 71330883979648), (316, 27024896299121816), (685, 71330883979648), (768,
    4674740812490211328)]

private def state86 : ℕ :=
  applyDelta state85
    [(316, 36028797018963968), (317, 196784), (318, 16777216), (319, 20688410788233216),
    (320, 1293025678512132), (687, 131072), (689, 20688410788233216), (690, 4247556),
    (770, 8589934592), (772, 9223372036854775808), (773, 278367830089)]

private def state87 : ℕ :=
  applyDelta state86
    [(320, 15762598695796736), (321, 216295930905952256), (323, 1), (324,
    4507998907006976), (691, 144115188075855872), (694, 4507998907006976), (759,
    68786604416), (775, 512)]

private def state88 : ℕ :=
  applyDelta state87
    [(324, 4656722014701092864), (325, 216172783130378240), (326, 12899582128), (694,
    4656722014701092864), (696, 8589934592), (759, 71055938945024), (761, 131072)]

private def state89 : ℕ :=
  applyDelta state88
    [(327, 1099511627776), (328, 9223372036854775808), (329, 10952754570522263625), (330,
    17605070946364), (698, 9223372036854775808), (699, 276757217353), (763,
    20688410788233216), (764, 4222980)]

private def state90 : ℕ :=
  applyDelta state89
    [(330, 14988085113005277184), (331, 768), (332, 65536), (333, 80814104641536), (334,
    652835057152), (701, 512), (703, 80814104641536), (704, 28160), (765,
    144115188075855872), (777, 80814104641536), (778, 28160), (1179, 9223372036854775808),
    (1180, 274877907017)]

private def state91 : ℕ :=
  applyDelta state90
    [(334, 65970697666560), (335, 1070924560334848), (336, 72057594037927936), (338,
    281474981527552), (705, 562949953421312), (708, 281474981527552), (779,
    562949953421312), (782, 281474981527552), (1182, 512)]

private def state92 : ℕ :=
  applyDelta state91
    [(338, 30399297484750848), (339, 3971072), (340, 30212109), (708, 30399297484750848),
    (782, 30399297484750848)]

private def state93 : ℕ :=
  applyDelta state92
    [(340, 33554432), (341, 4294967296), (342, 5296233161787703296), (343,
    4366239840530857984), (344, 3298534883328), (710, 33554432), (712,
    5296233161787703296), (713, 1795162112), (784, 33554432), (786, 5296233161787703296),
    (787, 1795162112)]

private def state94 : ℕ :=
  applyDelta state93
    [(344, 14627700385792393216), (345, 3), (346, 256), (347, 315680096256), (348,
    402653287), (715, 2), (717, 315680096256), (718, 103), (789, 2), (791, 315680096256),
    (792, 103)]

private def state95 : ℕ :=
  applyDelta state94
    [(348, 259845521408), (349, 4153233833984), (350, 281474976710656), (352,
    64424509440), (719, 2199023255552), (793, 2199023255552), (796, 64424509440), (801,
    3840)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint96

private def block84 : List (ℕ × ℕ) :=
  [(68, 39), (68, 40), (68, 43), (68, 46), (68, 58), (68, 69), (68, 70), (68, 71), (68, 78),
    (68, 99), (68, 100), (68, 103), (68, 106), (68, 107), (68, 108), (68, 109), (68, 136),
    (68, 137), (68, 149), (68, 150)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step84 :
    FixedPointLRAT.Problem.pruneFrom problem first block84 = state85 := by
  decide +kernel

private def block85 : List (ℕ × ℕ) :=
  [(68, 151), (68, 164), (68, 165), (68, 167), (68, 176), (68, 177), (68, 248), (69, 39),
    (69, 40), (69, 43), (69, 46), (69, 58), (69, 68), (69, 70), (69, 71), (69, 78), (69,
    99), (69, 100), (69, 103), (69, 106)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step85 :
    FixedPointLRAT.Problem.pruneFrom problem state85 block85 = state86 := by
  decide +kernel

private def block86 : List (ℕ × ℕ) :=
  [(69, 107), (69, 108), (69, 109), (69, 136), (69, 137), (69, 148), (69, 150), (69, 151),
    (69, 164), (69, 165), (69, 166), (69, 176), (69, 177), (69, 248), (70, 39), (70, 40),
    (70, 43), (70, 46), (70, 58), (70, 68)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step86 :
    FixedPointLRAT.Problem.pruneFrom problem state86 block86 = state87 := by
  decide +kernel

private def block87 : List (ℕ × ℕ) :=
  [(70, 69), (70, 71), (70, 78), (70, 99), (70, 100), (70, 103), (70, 106), (70, 107), (70,
    108), (70, 109), (70, 136), (70, 137), (70, 148), (70, 149), (70, 151), (70, 165), (70,
    166), (70, 167), (70, 176), (70, 177)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step87 :
    FixedPointLRAT.Problem.pruneFrom problem state87 block87 = state88 := by
  decide +kernel

private def block88 : List (ℕ × ℕ) :=
  [(70, 248), (71, 39), (71, 40), (71, 43), (71, 46), (71, 58), (71, 68), (71, 69), (71,
    70), (71, 78), (71, 99), (71, 100), (71, 103), (71, 106), (71, 107), (71, 108), (71,
    109), (71, 136), (71, 137), (71, 148)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step88 :
    FixedPointLRAT.Problem.pruneFrom problem state88 block88 = state89 := by
  decide +kernel

private def block89 : List (ℕ × ℕ) :=
  [(71, 149), (71, 150), (71, 164), (71, 166), (71, 167), (71, 176), (71, 177), (71, 248),
    (72, 39), (72, 40), (72, 43), (72, 46), (72, 73), (72, 74), (72, 75), (72, 77), (72,
    78), (72, 99), (72, 100), (72, 103)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step89 :
    FixedPointLRAT.Problem.pruneFrom problem state89 block89 = state90 := by
  decide +kernel

private def block90 : List (ℕ × ℕ) :=
  [(72, 106), (72, 107), (72, 108), (72, 109), (72, 153), (72, 154), (72, 155), (72, 169),
    (72, 170), (72, 171), (72, 174), (72, 175), (72, 176), (72, 177), (72, 248), (73, 39),
    (73, 40), (73, 43), (73, 46), (73, 72)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step90 :
    FixedPointLRAT.Problem.pruneFrom problem state90 block90 = state91 := by
  decide +kernel

private def block91 : List (ℕ × ℕ) :=
  [(73, 74), (73, 75), (73, 77), (73, 78), (73, 99), (73, 100), (73, 103), (73, 106), (73,
    107), (73, 108), (73, 109), (73, 152), (73, 154), (73, 155), (73, 168), (73, 170), (73,
    171), (73, 174), (73, 175), (73, 176)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step91 :
    FixedPointLRAT.Problem.pruneFrom problem state91 block91 = state92 := by
  decide +kernel

private def block92 : List (ℕ × ℕ) :=
  [(73, 177), (73, 248), (74, 39), (74, 40), (74, 43), (74, 46), (74, 72), (74, 73), (74,
    75), (74, 77), (74, 78), (74, 99), (74, 100), (74, 103), (74, 106), (74, 107), (74,
    108), (74, 109), (74, 152), (74, 153)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step92 :
    FixedPointLRAT.Problem.pruneFrom problem state92 block92 = state93 := by
  decide +kernel

private def block93 : List (ℕ × ℕ) :=
  [(74, 155), (74, 168), (74, 169), (74, 171), (74, 174), (74, 175), (74, 176), (74, 177),
    (74, 248), (75, 39), (75, 40), (75, 43), (75, 46), (75, 72), (75, 73), (75, 74), (75,
    77), (75, 78), (75, 99), (75, 100)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step93 :
    FixedPointLRAT.Problem.pruneFrom problem state93 block93 = state94 := by
  decide +kernel

private def block94 : List (ℕ × ℕ) :=
  [(75, 103), (75, 106), (75, 107), (75, 108), (75, 109), (75, 152), (75, 153), (75, 154),
    (75, 168), (75, 169), (75, 170), (75, 174), (75, 175), (75, 176), (75, 177), (75, 248),
    (76, 64), (76, 65), (76, 66), (76, 67)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step94 :
    FixedPointLRAT.Problem.pruneFrom problem state94 block94 = state95 := by
  decide +kernel

private def block95 : List (ℕ × ℕ) :=
  [(76, 144), (76, 145), (76, 146), (76, 147), (76, 160), (76, 161), (76, 162), (76, 163),
    (77, 39), (77, 40), (77, 43), (77, 46), (77, 72), (77, 73), (77, 74), (77, 75), (77,
    78), (77, 99), (77, 100), (77, 103)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step95 :
    FixedPointLRAT.Problem.pruneFrom problem state95 block95 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block84 ++ block85 ++ block86 ++ block87 ++ block88 ++ block89 ++ block90 ++ block91 ++
    block92 ++ block93 ++ block94 ++ block95

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step84]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step85]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step86]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step87]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step88]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step89]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step90]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step91]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step92]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step93]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step94]
  exact step95

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part07
