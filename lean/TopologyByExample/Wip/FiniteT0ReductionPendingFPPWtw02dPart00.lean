/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part00

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part00

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint0

private def state1 : ℕ :=
  applyDelta first
    [(1353, 10563642721279410176), (1354, 954376092909568)]

private def state2 : ℕ :=
  applyDelta state1
    [(1358, 418329799040), (1359, 93454336)]

private def state3 : ℕ :=
  applyDelta state2
    [(1362, 17961217331069714432), (1363, 252201579133339651), (1364, 12)]

private def state4 : ℕ :=
  applyDelta state3
    [(1367, 433475821433257984), (1368, 11018738597888)]

private def state5 : ℕ :=
  applyDelta state4
    [(1334, 2305843009213693952), (1335, 2013006268)]

private def state6 : ℕ :=
  applyDelta state5
    [(1335, 27917287424), (1336, 1015808), (1339, 4325281381333598208)]

private def state7 : ℕ :=
  applyDelta state6
    [(1339, 13835058055282163712), (1340, 1098878309078403579), (1344, 2691072)]

private def state8 : ℕ :=
  applyDelta state7
    [(1344, 4342411278942208), (1345, 268435456)]

private def state9 : ℕ :=
  applyDelta state8
    [(1345, 64424509440), (1348, 15438339522626060288), (1349, 432534)]

private def state10 : ℕ :=
  applyDelta state9
    [(1130, 13835058055282163712), (1131, 536879114), (1135, 206158430208), (1349,
    261619712), (1350, 3872)]

private def state11 : ℕ :=
  applyDelta state10
    [(1083, 576460756598390784), (1135, 4509097185509376), (1136, 16), (1140,
    140748406128640), (1144, 3458764513820540928), (1145, 4194885)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint12

private def block0 : List (ℕ × ℕ) :=
  [(292, 189), (292, 193), (292, 194), (292, 196), (292, 200), (292, 203), (292, 204), (292,
    207), (292, 208), (292, 211), (292, 212), (292, 215), (292, 217), (292, 220), (292,
    223), (292, 266), (292, 269), (292, 270), (292, 272), (292, 273)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step0 :
    FixedPointLRAT.Problem.pruneFrom problem first block0 = state1 := by
  decide +kernel

private def block1 : List (ℕ × ℕ) :=
  [(293, 191), (293, 192), (293, 195), (293, 197), (293, 201), (293, 202), (293, 205), (293,
    206), (293, 209), (293, 210), (293, 213), (293, 214), (293, 216), (293, 221), (293,
    222), (293, 265), (293, 268), (293, 271), (293, 272), (293, 274)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step1 :
    FixedPointLRAT.Problem.pruneFrom problem state1 block1 = state2 := by
  decide +kernel

private def block2 : List (ℕ × ℕ) :=
  [(294, 188), (294, 192), (294, 193), (294, 198), (294, 200), (294, 203), (294, 204), (294,
    205), (294, 206), (294, 207), (294, 208), (294, 209), (294, 219), (294, 224), (294,
    227), (294, 263), (294, 264), (294, 265), (294, 274), (294, 275)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step2 :
    FixedPointLRAT.Problem.pruneFrom problem state2 block2 = state3 := by
  decide +kernel

private def block3 : List (ℕ × ℕ) :=
  [(295, 190), (295, 192), (295, 193), (295, 199), (295, 201), (295, 202), (295, 204), (295,
    205), (295, 206), (295, 207), (295, 208), (295, 209), (295, 218), (295, 225), (295,
    226), (295, 263), (295, 264), (295, 266), (295, 273), (295, 275)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step3 :
    FixedPointLRAT.Problem.pruneFrom problem state3 block3 = state4 := by
  decide +kernel

private def block4 : List (ℕ × ℕ) :=
  [(288, 189), (288, 194), (288, 195), (288, 196), (288, 197), (288, 199), (288, 200), (288,
    203), (288, 210), (288, 211), (288, 212), (288, 213), (288, 214), (288, 215), (288,
    216), (288, 217), (288, 218), (288, 220), (288, 221), (288, 222)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step4 :
    FixedPointLRAT.Problem.pruneFrom problem state4 block4 = state5 := by
  decide +kernel

private def block5 : List (ℕ × ℕ) :=
  [(288, 223), (288, 225), (288, 226), (288, 271), (288, 272), (288, 273), (288, 274), (288,
    275), (289, 191), (289, 194), (289, 195), (289, 196), (289, 197), (289, 198), (289,
    201), (289, 202), (289, 210), (289, 211), (289, 212), (289, 213)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step5 :
    FixedPointLRAT.Problem.pruneFrom problem state5 block5 = state6 := by
  decide +kernel

private def block6 : List (ℕ × ℕ) :=
  [(289, 214), (289, 215), (289, 216), (289, 217), (289, 219), (289, 220), (289, 221), (289,
    222), (289, 223), (289, 224), (289, 227), (289, 270), (289, 272), (289, 273), (289,
    274), (289, 275), (290, 188), (290, 192), (290, 195), (290, 197)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step6 :
    FixedPointLRAT.Problem.pruneFrom problem state6 block6 = state7 := by
  decide +kernel

private def block7 : List (ℕ × ℕ) :=
  [(290, 198), (290, 199), (290, 200), (290, 203), (290, 205), (290, 206), (290, 209), (290,
    210), (290, 213), (290, 214), (290, 216), (290, 218), (290, 219), (290, 221), (290,
    222), (290, 224), (290, 225), (290, 226), (290, 227), (290, 268)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step7 :
    FixedPointLRAT.Problem.pruneFrom problem state7 block7 = state8 := by
  decide +kernel

private def block8 : List (ℕ × ℕ) :=
  [(290, 272), (290, 273), (290, 274), (290, 275), (291, 190), (291, 193), (291, 194), (291,
    196), (291, 198), (291, 199), (291, 201), (291, 202), (291, 204), (291, 207), (291,
    208), (291, 211), (291, 212), (291, 215), (291, 217), (291, 218)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step8 :
    FixedPointLRAT.Problem.pruneFrom problem state8 block8 = state9 := by
  decide +kernel

private def block9 : List (ℕ × ℕ) :=
  [(291, 219), (291, 220), (291, 223), (291, 224), (291, 225), (291, 226), (291, 227), (291,
    269), (291, 272), (291, 273), (291, 274), (291, 275), (244, 158), (244, 159), (244,
    161), (244, 163), (244, 173), (244, 189), (245, 156), (245, 157)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step9 :
    FixedPointLRAT.Problem.pruneFrom problem state9 block9 = state10 := by
  decide +kernel

private def block10 : List (ℕ × ℕ) :=
  [(245, 160), (245, 162), (245, 172), (245, 188), (246, 166), (246, 167), (246, 169), (246,
    171), (246, 175), (246, 177), (246, 191), (247, 164), (247, 165), (247, 168), (247,
    170), (247, 174), (247, 177), (247, 190), (234, 80), (234, 107)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step10 :
    FixedPointLRAT.Problem.pruneFrom problem state10 block10 = state11 := by
  decide +kernel

private def block11 : List (ℕ × ℕ) :=
  [(234, 109), (234, 137), (234, 149), (234, 151), (234, 177), (234, 190), (234, 191), (235,
    80), (235, 106), (235, 108), (235, 136), (235, 148), (235, 150), (235, 177), (235, 190),
    (235, 191), (236, 79), (236, 115), (236, 118), (236, 119)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step11 :
    FixedPointLRAT.Problem.pruneFrom problem state11 block11 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block0 ++ block1 ++ block2 ++ block3 ++ block4 ++ block5 ++ block6 ++ block7 ++ block8
    ++ block9 ++ block10 ++ block11

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step0]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step1]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step2]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step3]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step4]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step5]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step6]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step7]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step8]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step9]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step10]
  exact step11

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part00
