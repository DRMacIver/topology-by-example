/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part12

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part12

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint144

private def state145 : ℕ :=
  applyDelta first
    [(1251, 5260204364768739328), (1252, 480759260237686082)]

private def state146 : ℕ :=
  applyDelta state145
    [(405, 4521191880523776), (410, 2155872260), (447, 2155872260), (456, 17660905783296),
    (923, 40690726387843072), (924, 9513855555668541440), (983, 9259400851053608960),
    (997, 4521191880523776), (1048, 158948149952512), (1049, 36028797298409472), (1252,
    4035225266123964416), (1253, 8679183), (1256, 26239565824)]

private def state147 : ℕ :=
  applyDelta state146
    [(1256, 17409386738740101120), (1257, 134519717888)]

private def state148 : ℕ :=
  applyDelta state147
    [(400, 2251799813685248), (401, 600096), (414, 4611694814520410112), (415, 2504),
    (451, 4611765183264587776), (452, 1096), (456, 44117908783104), (918,
    2251799813685248), (919, 8741486876726749280), (920, 4719619), (988, 1409823016960),
    (989, 36322542879232), (992, 2251799813685248), (993, 4899916394579699744), (994,
    2164738), (1052, 5188146770730811392), (1053, 5764607523041075200), (1054,
    1073741825), (1257, 7610818800270704640), (1259, 14495514624)]

private def state149 : ℕ :=
  applyDelta state148
    [(1259, 17179869184), (1261, 892483989504), (1262, 2144)]

private def state150 : ℕ :=
  applyDelta state149
    [(419, 158398393876480), (428, 10380797141088993280), (1002, 2416967680), (1003,
    155843575840), (1006, 1152921504606846976), (1007, 70368744177808), (1008, 2176),
    (1021, 9223372311732682752), (1022, 8), (1025, 550024249344), (1026, 39895955415040),
    (1262, 192452423680), (1264, 1280), (1265, 18031990695526400)]

private def state151 : ℕ :=
  applyDelta state150
    [(1265, 17726168133330272256), (1266, 3562417674055009)]

private def state152 : ℕ :=
  applyDelta state151
    [(423, 1152921504606846976), (424, 32768), (437, 4503599627370496), (438, 16), (442,
    140737756790784), (451, 1152939096792891392), (1011, 158948150738944), (1012,
    36028797701062656), (1020, 36028865738440704), (1034, 17592454479872), (1043,
    10376311133647667200), (1044, 11443717021892608), (1045, 32768), (1266,
    1004302716903620608), (1267, 33903), (1268, 1688849860263936), (1270, 6444548096)]

private def state153 : ℕ :=
  applyDelta state152
    [(1270, 62648488923496448), (1271, 458358784)]

private def state154 : ℕ :=
  applyDelta state153
    [(428, 18014535948435456), (429, 9), (433, 10033580482560), (442, 576531121584472064),
    (447, 34898706464), (1015, 2305843009213693952), (1016, 5764607523191545856), (1017,
    1073741849), (1025, 8797166772224), (1026, 1099511628288), (1029, 9007199254740992),
    (1030, 562949953953824), (1031, 2162944), (1039, 34366029856), (1040, 274877913424),
    (1271, 29729745906171904), (1275, 61440)]

private def state155 : ℕ :=
  applyDelta state154
    [(1275, 11096869485883162624), (1276, 503)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint156

private def block144 : List (ℕ × ℕ) :=
  [(270, 200), (270, 203), (270, 206), (270, 209), (270, 214), (270, 216), (270, 218), (270,
    221), (270, 222), (270, 225), (270, 228), (270, 229), (270, 230), (270, 231), (270,
    258), (270, 259), (270, 261), (270, 263), (270, 265), (270, 266)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step144 :
    FixedPointLRAT.Problem.pruneFrom problem first block144 = state145 := by
  decide +kernel

private def block145 : List (ℕ × ℕ) :=
  [(270, 267), (270, 268), (270, 269), (270, 272), (270, 273), (270, 274), (270, 275), (270,
    280), (270, 281), (270, 282), (270, 283), (270, 285), (270, 286), (270, 290), (270,
    295), (271, 194), (271, 195), (271, 196), (271, 201), (271, 202)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step145 :
    FixedPointLRAT.Problem.pruneFrom problem state145 block145 = state146 := by
  decide +kernel

private def block146 : List (ℕ × ℕ) :=
  [(271, 208), (271, 212), (271, 215), (271, 217), (271, 219), (271, 220), (271, 223), (271,
    224), (271, 228), (271, 229), (271, 230), (271, 231), (271, 257), (271, 260), (271,
    262), (271, 264), (271, 265), (271, 266), (271, 267), (271, 268)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step146 :
    FixedPointLRAT.Problem.pruneFrom problem state146 block146 = state147 := by
  decide +kernel

private def block147 : List (ℕ × ℕ) :=
  [(271, 269), (271, 270), (271, 272), (271, 273), (271, 274), (271, 275), (271, 280), (271,
    281), (271, 282), (271, 283), (271, 284), (271, 287), (271, 288), (271, 291), (271,
    293), (271, 294), (272, 93), (272, 94), (272, 96), (272, 97)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step147 :
    FixedPointLRAT.Problem.pruneFrom problem state147 block147 = state148 := by
  decide +kernel

private def block148 : List (ℕ × ℕ) :=
  [(272, 98), (272, 204), (272, 205), (272, 206), (272, 207), (272, 212), (272, 213), (272,
    218), (272, 219), (272, 222), (272, 223), (272, 224), (272, 225), (272, 226), (272,
    227), (272, 230), (272, 231), (272, 261), (272, 262), (272, 267)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step148 :
    FixedPointLRAT.Problem.pruneFrom problem state148 block148 = state149 := by
  decide +kernel

private def block149 : List (ℕ × ℕ) :=
  [(272, 268), (272, 269), (272, 270), (272, 271), (272, 273), (272, 274), (272, 275), (272,
    280), (272, 281), (272, 282), (272, 283), (272, 286), (272, 287), (272, 290), (272,
    291), (272, 293), (273, 96), (273, 98), (273, 196), (273, 206)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step149 :
    FixedPointLRAT.Problem.pruneFrom problem state149 block149 = state150 := by
  decide +kernel

private def block150 : List (ℕ × ℕ) :=
  [(273, 209), (273, 210), (273, 212), (273, 213), (273, 214), (273, 215), (273, 216), (273,
    221), (273, 222), (273, 224), (273, 226), (273, 227), (273, 229), (273, 230), (273,
    231), (273, 259), (273, 261), (273, 263), (273, 266), (273, 267)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step150 :
    FixedPointLRAT.Problem.pruneFrom problem state150 block150 = state151 := by
  decide +kernel

private def block151 : List (ℕ × ℕ) :=
  [(273, 268), (273, 269), (273, 270), (273, 271), (273, 272), (273, 274), (273, 275), (273,
    280), (273, 281), (273, 282), (273, 283), (273, 285), (273, 286), (273, 290), (273,
    295), (274, 97), (274, 98), (274, 197), (274, 207), (274, 208)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step151 :
    FixedPointLRAT.Problem.pruneFrom problem state151 block151 = state152 := by
  decide +kernel

private def block152 : List (ℕ × ℕ) :=
  [(274, 211), (274, 212), (274, 213), (274, 214), (274, 217), (274, 220), (274, 223), (274,
    225), (274, 226), (274, 227), (274, 228), (274, 230), (274, 231), (274, 257), (274,
    260), (274, 262), (274, 264), (274, 265), (274, 267), (274, 268)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step152 :
    FixedPointLRAT.Problem.pruneFrom problem state152 block152 = state153 := by
  decide +kernel

private def block153 : List (ℕ × ℕ) :=
  [(274, 269), (274, 270), (274, 271), (274, 272), (274, 273), (274, 275), (274, 280), (274,
    281), (274, 282), (274, 283), (274, 284), (274, 287), (274, 288), (274, 291), (274,
    293), (274, 294), (275, 212), (275, 213), (275, 214), (275, 215)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step153 :
    FixedPointLRAT.Problem.pruneFrom problem state153 block153 = state154 := by
  decide +kernel

private def block154 : List (ℕ × ℕ) :=
  [(275, 220), (275, 221), (275, 222), (275, 223), (275, 228), (275, 229), (275, 230), (275,
    231), (275, 257), (275, 259), (275, 260), (275, 263), (275, 264), (275, 265), (275,
    266), (275, 268), (275, 269), (275, 270), (275, 271), (275, 272)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step154 :
    FixedPointLRAT.Problem.pruneFrom problem state154 block154 = state155 := by
  decide +kernel

private def block155 : List (ℕ × ℕ) :=
  [(275, 273), (275, 274), (275, 280), (275, 281), (275, 282), (275, 283), (275, 284), (275,
    285), (275, 288), (275, 289), (275, 290), (275, 291), (184, 156), (184, 157), (184,
    158), (184, 159), (184, 160), (184, 161), (184, 162), (184, 163)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step155 :
    FixedPointLRAT.Problem.pruneFrom problem state155 block155 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block144 ++ block145 ++ block146 ++ block147 ++ block148 ++ block149 ++ block150 ++
    block151 ++ block152 ++ block153 ++ block154 ++ block155

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step144]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step145]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step146]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step147]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step148]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step149]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step150]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step151]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step152]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step153]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step154]
  exact step155

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part12
