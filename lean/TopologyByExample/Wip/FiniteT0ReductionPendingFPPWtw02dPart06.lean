/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part06

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part06

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint72

private def state73 : ℕ :=
  applyDelta first
    [(233, 241792), (236, 289171558105088), (237, 247821124807688192), (241, 2129920),
    (551, 67328), (555, 9147936743096320), (588, 67328), (601, 9223372036854775808), (602,
    32)]

private def state74 : ℕ :=
  applyDelta state73
    [(241, 12582912), (242, 240753836032), (245, 15024008356907974656), (246,
    864691128455135232), (247, 1037), (555, 54043195528445952), (560, 3498049536), (602,
    192), (606, 229248174391296)]

private def state75 : ℕ :=
  applyDelta state74
    [(247, 12288), (250, 758061727744), (251, 12397045142781952), (255, 28800), (256,
    3072), (564, 9223372036854775808), (565, 176), (569, 123695058124800), (611,
    11567104), (615, 8106479329266892800)]

private def state76 : ℕ :=
  applyDelta state75
    [(256, 470220800), (259, 4222124650659840), (260, 17361376563513262080), (264,
    206158430208), (592, 4222124650659840), (597, 251658240), (620, 52776558133248), (625,
    3145728)]

private def state77 : ℕ :=
  applyDelta state76
    [(264, 824633720832), (265, 67553994410557440), (266, 240), (268,
    5296233161787703296), (269, 2251800903155712), (620, 211106232532992), (625,
    12582912), (629, 80814104641536), (630, 16624), (634, 18278281304965120), (1170,
    20688410788233216), (1171, 4194304)]

private def state78 : ℕ :=
  applyDelta state77
    [(269, 4363988038922010624), (270, 67555025202708480), (271, 3), (272, 256), (273,
    15032385536), (631, 562949953421312), (636, 33554432), (638, 252201579132747776),
    (643, 15032385536), (1172, 144115188075855872)]

private def state79 : ℕ :=
  applyDelta state78
    [(273, 532575944704), (274, 2198889037888), (638, 8935141660703064064), (639,
    1073741824), (643, 532575944704), (644, 64)]

private def state80 : ℕ :=
  applyDelta state79
    [(274, 2199023255552), (275, 3298534883328), (276, 281474976710656), (278,
    3791650816), (279, 12682383665913659392), (283, 210), (641, 2), (645, 2199023255552),
    (648, 3791650816), (653, 210), (731, 248489627877376), (736, 13762560)]

private def state81 : ℕ :=
  applyDelta state80
    [(284, 481050017792), (287, 195713069744128), (288, 12736179746203762688), (289,
    57344), (657, 195713069744128), (722, 2986344448)]

private def state82 : ℕ :=
  applyDelta state81
    [(292, 7471104), (293, 58547279413379072), (297, 4110), (298, 8590852096), (662,
    7471104), (667, 4110), (727, 114), (741, 4110)]

private def state83 : ℕ :=
  applyDelta state82
    [(298, 52828097740800), (301, 4517893278531584), (302, 936748722493063168), (303,
    3149056), (306, 269156352), (671, 4517893278531584), (676, 269156352), (745,
    4517893278531584), (750, 269156352)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint84

private def block72 : List (ℕ × ℕ) :=
  [(50, 119), (50, 124), (50, 125), (50, 127), (50, 128), (50, 129), (51, 48), (51, 49),
    (51, 50), (51, 56), (51, 116), (51, 117), (51, 118), (51, 124), (51, 125), (51, 126),
    (51, 128), (51, 129), (52, 47), (52, 53)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step72 :
    FixedPointLRAT.Problem.pruneFrom problem first block72 = state73 := by
  decide +kernel

private def block73 : List (ℕ × ℕ) :=
  [(52, 54), (52, 55), (52, 114), (52, 115), (52, 121), (52, 122), (52, 123), (52, 131),
    (52, 132), (52, 133), (53, 47), (53, 52), (53, 54), (53, 55), (53, 114), (53, 115), (53,
    120), (53, 122), (53, 123), (53, 130)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step73 :
    FixedPointLRAT.Problem.pruneFrom problem state73 block73 = state74 := by
  decide +kernel

private def block74 : List (ℕ × ℕ) :=
  [(53, 132), (53, 133), (54, 47), (54, 52), (54, 53), (54, 55), (54, 114), (54, 115), (54,
    120), (54, 121), (54, 123), (54, 130), (54, 131), (54, 133), (55, 47), (55, 52), (55,
    53), (55, 54), (55, 114), (55, 115)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step74 :
    FixedPointLRAT.Problem.pruneFrom problem state74 block74 = state75 := by
  decide +kernel

private def block75 : List (ℕ × ℕ) :=
  [(55, 120), (55, 121), (55, 122), (55, 130), (55, 131), (55, 132), (56, 48), (56, 49),
    (56, 50), (56, 51), (56, 116), (56, 117), (56, 118), (56, 119), (56, 124), (56, 125),
    (56, 126), (56, 127), (57, 60), (57, 61)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step75 :
    FixedPointLRAT.Problem.pruneFrom problem state75 block75 = state76 := by
  decide +kernel

private def block76 : List (ℕ × ℕ) :=
  [(57, 62), (57, 63), (57, 140), (57, 141), (57, 142), (57, 143), (57, 156), (57, 157),
    (57, 158), (57, 159), (58, 39), (58, 40), (58, 43), (58, 46), (58, 68), (58, 69), (58,
    70), (58, 71), (58, 78), (58, 99)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step76 :
    FixedPointLRAT.Problem.pruneFrom problem state76 block76 = state77 := by
  decide +kernel

private def block77 : List (ℕ × ℕ) :=
  [(58, 100), (58, 103), (58, 106), (58, 107), (58, 108), (58, 109), (58, 148), (58, 149),
    (58, 150), (58, 151), (58, 164), (58, 165), (58, 166), (58, 167), (58, 176), (58, 177),
    (58, 248), (59, 39), (59, 40), (59, 41)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step77 :
    FixedPointLRAT.Problem.pruneFrom problem state77 block77 = state78 := by
  decide +kernel

private def block78 : List (ℕ × ℕ) :=
  [(59, 42), (59, 43), (59, 44), (59, 45), (59, 46), (59, 78), (59, 99), (59, 100), (59,
    101), (59, 102), (59, 103), (59, 104), (59, 105), (59, 106), (59, 107), (59, 108), (59,
    109), (59, 110), (59, 111), (59, 112)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step78 :
    FixedPointLRAT.Problem.pruneFrom problem state78 block78 = state79 := by
  decide +kernel

private def block79 : List (ℕ × ℕ) :=
  [(59, 113), (59, 176), (59, 177), (59, 248), (60, 57), (60, 61), (60, 62), (60, 63), (60,
    134), (60, 135), (60, 141), (60, 142), (60, 143), (60, 156), (60, 157), (60, 159), (61,
    57), (61, 60), (61, 62), (61, 63)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step79 :
    FixedPointLRAT.Problem.pruneFrom problem state79 block79 = state80 := by
  decide +kernel

private def block80 : List (ℕ × ℕ) :=
  [(61, 134), (61, 135), (61, 140), (61, 142), (61, 143), (61, 156), (61, 157), (61, 158),
    (62, 57), (62, 60), (62, 61), (62, 63), (62, 134), (62, 135), (62, 140), (62, 141), (62,
    143), (62, 157), (62, 158), (62, 159)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step80 :
    FixedPointLRAT.Problem.pruneFrom problem state80 block80 = state81 := by
  decide +kernel

private def block81 : List (ℕ × ℕ) :=
  [(63, 57), (63, 60), (63, 61), (63, 62), (63, 134), (63, 135), (63, 140), (63, 141), (63,
    142), (63, 156), (63, 158), (63, 159), (64, 65), (64, 66), (64, 67), (64, 76), (64,
    145), (64, 146), (64, 147), (64, 161)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step81 :
    FixedPointLRAT.Problem.pruneFrom problem state81 block81 = state82 := by
  decide +kernel

private def block82 : List (ℕ × ℕ) :=
  [(64, 162), (64, 163), (64, 172), (64, 173), (65, 64), (65, 66), (65, 67), (65, 76), (65,
    144), (65, 146), (65, 147), (65, 160), (65, 162), (65, 163), (65, 172), (65, 173), (66,
    64), (66, 65), (66, 67), (66, 76)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step82 :
    FixedPointLRAT.Problem.pruneFrom problem state82 block82 = state83 := by
  decide +kernel

private def block83 : List (ℕ × ℕ) :=
  [(66, 144), (66, 145), (66, 147), (66, 160), (66, 161), (66, 163), (66, 172), (66, 173),
    (67, 64), (67, 65), (67, 66), (67, 76), (67, 144), (67, 145), (67, 146), (67, 160), (67,
    161), (67, 162), (67, 172), (67, 173)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step83 :
    FixedPointLRAT.Problem.pruneFrom problem state83 block83 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block72 ++ block73 ++ block74 ++ block75 ++ block76 ++ block77 ++ block78 ++ block79 ++
    block80 ++ block81 ++ block82 ++ block83

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step72]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step73]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step74]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step75]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step76]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step77]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step78]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step79]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step80]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step81]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step82]
  exact step83

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part06
