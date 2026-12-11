/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part09

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part09

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint108

private def state109 : ℕ :=
  applyDelta first
    [(975, 34359738368), (977, 1310720), (978, 2305843009213693952), (979,
    9223372040345092104), (980, 3932), (981, 576460752303423488), (1199, 1310720), (1201,
    655360), (1245, 120259084288), (1247, 42949672960), (1250, 2048)]

private def state110 : ℕ :=
  applyDelta state109
    [(981, 9223372036854775808), (983, 5764609309740630016), (984, 2310092106258972789),
    (1245, 549755813888), (1247, 1168231104512), (1250, 32768), (1252, 69632)]

private def state111 : ℕ :=
  applyDelta state110
    [(986, 618475290624), (988, 205196366073856), (989, 120131584), (1240,
    10376293541461622784), (1242, 2305983746702049280), (1243, 2), (1254,
    40532396646334464), (1256, 153122937086410752)]

private def state112 : ℕ :=
  applyDelta state111
    [(989, 68853694464), (991, 73728), (992, 306244774661193728), (993,
    3535888657454219264), (994, 269), (1236, 18874368), (1238, 71303168), (1254,
    81064793292668928), (1256, 306244774661193728)]

private def state113 : ℕ :=
  applyDelta state112
    [(994, 20480), (995, 162129586585337856), (997, 15600539514462797824), (998,
    12303135145984), (1236, 37748736), (1238, 142606336), (1250, 147456), (1252, 557056)]

private def state114 : ℕ :=
  applyDelta state113
    [(998, 45598946227126272), (1002, 962140045312), (1003, 965136), (1006,
    576460752303423488), (1007, 4104)]

private def state115 : ℕ :=
  applyDelta state114
    [(1007, 1043718009736183808), (1011, 63051511474683904), (1012, 1360003072)]

private def state116 : ℕ :=
  applyDelta state115
    [(1012, 3757707689459712), (1016, 9799832792647993344)]

private def state117 : ℕ :=
  applyDelta state116
    [(1017, 245787616), (1020, 11894006615885479936)]

private def state118 : ℕ :=
  applyDelta state117
    [(424, 8388608), (442, 36028797018963968), (1021, 2309353234445107315), (1025,
    1486595555328)]

private def state119 : ℕ :=
  applyDelta state118
    [(428, 4611686018427387904), (442, 18014398509481984), (1025, 195713069744128), (1026,
    68899377152), (1030, 15009856)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint120

private def block108 : List (ℕ × ℕ) :=
  [(210, 275), (211, 90), (211, 92), (211, 197), (211, 203), (211, 217), (211, 219), (211,
    228), (211, 230), (211, 231), (211, 263), (211, 266), (211, 267), (211, 268), (211,
    270), (211, 272), (211, 273), (211, 274), (211, 275), (212, 91)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step108 :
    FixedPointLRAT.Problem.pruneFrom problem first block108 = state109 := by
  decide +kernel

private def block109 : List (ℕ × ℕ) :=
  [(212, 95), (212, 197), (212, 199), (212, 200), (212, 220), (212, 222), (212, 224), (212,
    226), (212, 228), (212, 229), (212, 230), (212, 259), (212, 263), (212, 267), (212,
    268), (212, 272), (212, 273), (212, 274), (212, 275), (212, 285)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step109 :
    FixedPointLRAT.Problem.pruneFrom problem state109 block109 = state110 := by
  decide +kernel

private def block110 : List (ℕ × ℕ) :=
  [(213, 92), (213, 95), (213, 196), (213, 198), (213, 201), (213, 207), (213, 221), (213,
    223), (213, 225), (213, 227), (213, 228), (213, 229), (213, 231), (213, 260), (213,
    264), (213, 267), (213, 269), (213, 272), (213, 273), (213, 274)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step110 :
    FixedPointLRAT.Problem.pruneFrom problem state110 block110 = state111 := by
  decide +kernel

private def block111 : List (ℕ × ℕ) :=
  [(213, 275), (213, 284), (214, 93), (214, 96), (214, 198), (214, 202), (214, 222), (214,
    226), (214, 229), (214, 230), (214, 231), (214, 257), (214, 260), (214, 264), (214,
    268), (214, 269), (214, 272), (214, 274), (214, 275), (214, 280)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step111 :
    FixedPointLRAT.Problem.pruneFrom problem state111 block111 = state112 := by
  decide +kernel

private def block112 : List (ℕ × ℕ) :=
  [(214, 284), (214, 286), (215, 94), (215, 97), (215, 199), (215, 203), (215, 214), (215,
    223), (215, 227), (215, 228), (215, 230), (215, 231), (215, 258), (215, 259), (215,
    263), (215, 268), (215, 269), (215, 272), (215, 273), (215, 275)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step112 :
    FixedPointLRAT.Problem.pruneFrom problem state112 block112 = state113 := by
  decide +kernel

private def block113 : List (ℕ × ℕ) :=
  [(215, 281), (215, 285), (215, 287), (216, 210), (216, 218), (216, 229), (216, 230), (216,
    231), (216, 260), (216, 265), (216, 267), (216, 268), (216, 269), (216, 271), (216,
    273), (216, 274), (216, 275), (217, 211), (217, 219), (217, 228)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step113 :
    FixedPointLRAT.Problem.pruneFrom problem state113 block113 = state114 := by
  decide +kernel

private def block114 : List (ℕ × ℕ) :=
  [(217, 230), (217, 231), (217, 259), (217, 266), (217, 267), (217, 268), (217, 269), (217,
    270), (217, 273), (217, 274), (217, 275), (218, 210), (218, 216), (218, 229), (218,
    230), (218, 231), (218, 260), (218, 264), (218, 268), (218, 270)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step114 :
    FixedPointLRAT.Problem.pruneFrom problem state114 block114 = state115 := by
  decide +kernel

private def block115 : List (ℕ × ℕ) :=
  [(218, 271), (218, 272), (218, 274), (218, 275), (218, 276), (218, 279), (218, 280), (218,
    283), (218, 284), (218, 286), (218, 288), (218, 290), (218, 291), (219, 211), (219,
    217), (219, 228), (219, 230), (219, 231), (219, 259), (219, 263)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step115 :
    FixedPointLRAT.Problem.pruneFrom problem state115 block115 = state116 := by
  decide +kernel

private def block116 : List (ℕ × ℕ) :=
  [(219, 269), (219, 270), (219, 271), (219, 272), (219, 273), (219, 275), (219, 277), (219,
    278), (219, 281), (219, 282), (219, 285), (219, 287), (219, 289), (219, 290), (219,
    291), (220, 212), (220, 216), (220, 218), (220, 221), (220, 223)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step116 :
    FixedPointLRAT.Problem.pruneFrom problem state116 block116 = state117 := by
  decide +kernel

private def block117 : List (ℕ × ℕ) :=
  [(220, 224), (220, 225), (220, 228), (220, 229), (220, 230), (220, 259), (220, 263), (220,
    267), (220, 268), (220, 269), (220, 270), (220, 274), (220, 275), (220, 285), (221,
    213), (221, 217), (221, 219), (221, 220), (221, 222), (221, 224)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step117 :
    FixedPointLRAT.Problem.pruneFrom problem state117 block117 = state118 := by
  decide +kernel

private def block118 : List (ℕ × ℕ) :=
  [(221, 225), (221, 228), (221, 229), (221, 231), (221, 260), (221, 264), (221, 267), (221,
    268), (221, 269), (221, 271), (221, 273), (221, 275), (221, 284), (222, 214), (222,
    219), (222, 224), (222, 226), (222, 229), (222, 230), (222, 231)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step118 :
    FixedPointLRAT.Problem.pruneFrom problem state118 block118 = state119 := by
  decide +kernel

private def block119 : List (ℕ × ℕ) :=
  [(222, 260), (222, 264), (222, 267), (222, 268), (222, 270), (222, 271), (222, 272), (222,
    273), (222, 275), (222, 283), (222, 284), (222, 286), (223, 215), (223, 218), (223,
    220), (223, 225), (223, 227), (223, 228), (223, 230), (223, 231)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step119 :
    FixedPointLRAT.Problem.pruneFrom problem state119 block119 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block108 ++ block109 ++ block110 ++ block111 ++ block112 ++ block113 ++ block114 ++
    block115 ++ block116 ++ block117 ++ block118 ++ block119

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step108]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step109]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step110]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step111]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step112]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step113]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step114]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step115]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step116]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step117]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step118]
  exact step119

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part09
