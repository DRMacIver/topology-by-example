/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part10

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part10

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint120

private def state121 : ℕ :=
  applyDelta first
    [(438, 4096), (452, 16), (1035, 46740138499244032), (1039, 482916433920)]

private def state122 : ℕ :=
  applyDelta state121
    [(1040, 62921106432), (1043, 2305843009213693952), (1044, 432)]

private def state123 : ℕ :=
  applyDelta state122
    [(1044, 10795691256760545280), (1045, 3417), (1048, 70643622084608)]

private def state124 : ℕ :=
  applyDelta state123
    [(447, 8589934592), (456, 562949953421312), (1048, 63894819713318912), (1049,
    1505882810613760)]

private def state125 : ℕ :=
  applyDelta state124
    [(452, 256), (456, 281474976710656), (1049, 2251799813685248), (1051, 8388608), (1053,
    3615522816), (1054, 26492), (1310, 8388608), (1312, 33554432)]

private def state126 : ℕ :=
  applyDelta state125
    [(1054, 245760000), (1185, 32224837632), (1187, 118528)]

private def state127 : ℕ :=
  applyDelta state126
    [(1187, 970662739968), (1188, 821035014), (1191, 36050787251519488), (1192,
    53876069761024), (1193, 16), (1336, 32), (1354, 137438953472)]

private def state128 : ℕ :=
  applyDelta state127
    [(1196, 1076363264), (1197, 35185450614784), (1199, 46829568), (1200,
    4611686018427387904), (1201, 15), (1340, 70368744177664), (1359, 16384)]

private def state129 : ℕ :=
  applyDelta state128
    [(1201, 11817445425505403056), (1202, 616452), (1345, 67108864)]

private def state130 : ℕ :=
  applyDelta state129
    [(1202, 6291456), (1203, 12781215742477467648), (1204, 1), (1205,
    2323997604045651968)]

private def state131 : ℕ :=
  applyDelta state130
    [(1205, 13835058055282163712), (1206, 10851426884151935202), (1210, 17152), (1350, 2)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint132

private def block120 : List (ℕ × ℕ) :=
  [(223, 259), (223, 263), (223, 267), (223, 269), (223, 270), (223, 271), (223, 272), (223,
    274), (223, 275), (223, 281), (223, 282), (223, 285), (223, 287), (224, 212), (224,
    220), (224, 221), (224, 222), (224, 228), (224, 229), (224, 230)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step120 :
    FixedPointLRAT.Problem.pruneFrom problem first block120 = state121 := by
  decide +kernel

private def block121 : List (ℕ × ℕ) :=
  [(224, 266), (224, 269), (224, 270), (224, 271), (224, 272), (224, 273), (224, 277), (224,
    278), (224, 281), (224, 282), (224, 285), (224, 287), (224, 289), (224, 290), (224,
    291), (225, 213), (225, 220), (225, 221), (225, 223), (225, 224)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step121 :
    FixedPointLRAT.Problem.pruneFrom problem state121 block121 = state122 := by
  decide +kernel

private def block122 : List (ℕ × ℕ) :=
  [(225, 228), (225, 229), (225, 231), (225, 265), (225, 268), (225, 270), (225, 271), (225,
    272), (225, 274), (225, 276), (225, 279), (225, 280), (225, 283), (225, 284), (225,
    286), (225, 288), (225, 290), (225, 291), (226, 214), (226, 222)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step122 :
    FixedPointLRAT.Problem.pruneFrom problem state122 block122 = state123 := by
  decide +kernel

private def block123 : List (ℕ × ℕ) :=
  [(226, 224), (226, 225), (226, 229), (226, 230), (226, 231), (226, 265), (226, 267), (226,
    269), (226, 271), (226, 272), (226, 273), (226, 274), (226, 276), (226, 279), (226,
    280), (226, 283), (226, 284), (226, 286), (226, 288), (226, 290)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step123 :
    FixedPointLRAT.Problem.pruneFrom problem state123 block123 = state124 := by
  decide +kernel

private def block124 : List (ℕ × ℕ) :=
  [(226, 291), (227, 95), (227, 215), (227, 223), (227, 224), (227, 225), (227, 226), (227,
    228), (227, 230), (227, 231), (227, 266), (227, 267), (227, 268), (227, 269), (227,
    270), (227, 272), (227, 273), (227, 274), (227, 277), (227, 278)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step124 :
    FixedPointLRAT.Problem.pruneFrom problem state124 block124 = state125 := by
  decide +kernel

private def block125 : List (ℕ × ℕ) :=
  [(227, 281), (227, 282), (227, 285), (227, 287), (227, 289), (227, 290), (227, 291), (256,
    86), (256, 87), (256, 95), (256, 96), (256, 97), (256, 98), (256, 200), (256, 201),
    (256, 202), (256, 203), (256, 206), (256, 207), (256, 208)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step125 :
    FixedPointLRAT.Problem.pruneFrom problem state125 block125 = state126 := by
  decide +kernel

private def block126 : List (ℕ × ℕ) :=
  [(256, 209), (256, 225), (256, 229), (256, 230), (256, 231), (256, 257), (256, 258), (256,
    276), (256, 277), (256, 278), (256, 279), (256, 284), (256, 285), (257, 194), (257,
    196), (257, 207), (257, 256), (257, 260), (257, 261), (257, 284)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step126 :
    FixedPointLRAT.Problem.pruneFrom problem state126 block126 = state127 := by
  decide +kernel

private def block127 : List (ℕ × ℕ) :=
  [(258, 195), (258, 197), (258, 206), (258, 256), (258, 259), (258, 262), (258, 270), (258,
    285), (259, 84), (259, 87), (259, 89), (259, 91), (259, 94), (259, 95), (259, 97), (259,
    198), (259, 200), (259, 201), (259, 202), (259, 203)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step127 :
    FixedPointLRAT.Problem.pruneFrom problem state127 block127 = state128 := by
  decide +kernel

private def block128 : List (ℕ × ℕ) :=
  [(259, 204), (259, 205), (259, 207), (259, 215), (259, 220), (259, 222), (259, 223), (259,
    224), (259, 225), (259, 230), (259, 231), (259, 258), (259, 261), (259, 263), (259,
    266), (259, 275), (259, 277), (259, 278), (259, 280), (259, 283)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step128 :
    FixedPointLRAT.Problem.pruneFrom problem state128 block128 = state129 := by
  decide +kernel

private def block129 : List (ℕ × ℕ) :=
  [(259, 285), (259, 286), (260, 85), (260, 86), (260, 88), (260, 92), (260, 93), (260, 95),
    (260, 96), (260, 193), (260, 199), (260, 200), (260, 201), (260, 202), (260, 203), (260,
    204), (260, 205), (260, 206), (260, 214), (260, 221)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step129 :
    FixedPointLRAT.Problem.pruneFrom problem state129 block129 = state130 := by
  decide +kernel

private def block130 : List (ℕ × ℕ) :=
  [(260, 222), (260, 223), (260, 225), (260, 229), (260, 230), (260, 231), (260, 257), (260,
    262), (260, 264), (260, 265), (260, 275), (260, 276), (260, 279), (260, 281), (260,
    282), (260, 284), (260, 287), (261, 192), (261, 193), (261, 198)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step130 :
    FixedPointLRAT.Problem.pruneFrom problem state130 block130 = state131 := by
  decide +kernel

private def block131 : List (ℕ × ℕ) :=
  [(261, 204), (261, 207), (261, 210), (261, 213), (261, 214), (261, 257), (261, 259), (261,
    263), (261, 267), (261, 268), (261, 277), (261, 286), (262, 192), (262, 193), (262,
    199), (262, 205), (262, 206), (262, 211), (262, 212), (262, 215)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step131 :
    FixedPointLRAT.Problem.pruneFrom problem state131 block131 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block120 ++ block121 ++ block122 ++ block123 ++ block124 ++ block125 ++ block126 ++
    block127 ++ block128 ++ block129 ++ block130 ++ block131

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step120]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step121]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step122]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step123]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step124]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step125]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step126]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step127]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step128]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step129]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step130]
  exact step131

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part10
