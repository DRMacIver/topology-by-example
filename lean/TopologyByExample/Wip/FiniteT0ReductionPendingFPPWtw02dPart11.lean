/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part11

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part11

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint132

private def state133 : ℕ :=
  applyDelta first
    [(1215, 2959990855089258496), (1216, 32784), (1219, 7762236558031192064), (1349,
    288230376151711744), (1368, 67108864)]

private def state134 : ℕ :=
  applyDelta state133
    [(1219, 9223372036854775808), (1220, 27138163847725056), (1224, 10569783552)]

private def state135 : ℕ :=
  applyDelta state134
    [(1224, 910533066752), (1225, 2426143312), (1228, 290808730918846464), (1229, 1)]

private def state136 : ℕ :=
  applyDelta state135
    [(405, 274877906944), (410, 131072), (424, 512), (437, 4611686018427387904), (923,
    2199023255552), (924, 576601489808556032), (956, 2), (969, 18014398509481984), (1011,
    9663676416), (1012, 65536), (1229, 10953058858485999280), (1230, 2352), (1233,
    131072)]

private def state137 : ℕ :=
  applyDelta state136
    [(1233, 61909136175267840), (1234, 983040)]

private def state138 : ℕ :=
  applyDelta state137
    [(400, 9223934986808197120), (414, 72059793061183488), (428, 281483566645248), (433,
    8389120), (918, 562949953421312), (919, 1407374883553281), (920, 262208), (960,
    1099545182208), (965, 32770), (1015, 144115188075855872), (1016, 360287970189640064),
    (1234, 1742073136939008), (1236, 10432512), (1237, 4827858800541171712)]

private def state139 : ℕ :=
  applyDelta state138
    [(1237, 9223372036854775808), (1238, 2047999)]

private def state140 : ℕ :=
  applyDelta state139
    [(1238, 7349874595679174656), (1239, 67574), (1363, 9512728312913330176), (1368,
    283501395968)]

private def state141 : ℕ :=
  applyDelta state140
    [(901, 2392537306234880), (905, 2305843009213693952), (906, 71303168), (993,
    9007199254740992), (994, 262144), (998, 576460753377165312), (1239, 214827008), (1240,
    18014398509481984), (1241, 4), (1242, 5927605998683422720), (1243, 1)]

private def state142 : ℕ :=
  applyDelta state141
    [(975, 1196268653117440), (989, 4672924426240), (1243, 14918081819004895464), (1244,
    4)]

private def state143 : ℕ :=
  applyDelta state142
    [(910, 274877906944), (911, 8), (1035, 576460753377165312), (1244, 8), (1245,
    2476048646144), (1247, 235989182808064)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint144

private def block132 : List (ℕ × ℕ) :=
  [(262, 258), (262, 260), (262, 264), (262, 267), (262, 269), (262, 276), (262, 287), (263,
    201), (263, 202), (263, 208), (263, 216), (263, 219), (263, 220), (263, 221), (263,
    223), (263, 224), (263, 225), (263, 227), (263, 229), (263, 230)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step132 :
    FixedPointLRAT.Problem.pruneFrom problem first block132 = state133 := by
  decide +kernel

private def block133 : List (ℕ × ℕ) :=
  [(263, 231), (263, 259), (263, 261), (263, 266), (263, 273), (263, 275), (263, 277), (263,
    278), (263, 285), (263, 286), (264, 200), (264, 203), (264, 204), (264, 209), (264,
    217), (264, 218), (264, 220), (264, 221), (264, 222), (264, 225)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step133 :
    FixedPointLRAT.Problem.pruneFrom problem state133 block133 = state134 := by
  decide +kernel

private def block134 : List (ℕ × ℕ) :=
  [(264, 226), (264, 228), (264, 230), (264, 231), (264, 260), (264, 262), (264, 265), (264,
    274), (264, 275), (264, 276), (264, 279), (264, 284), (264, 287), (265, 192), (265,
    195), (265, 197), (265, 200), (265, 203), (265, 210), (265, 216)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step134 :
    FixedPointLRAT.Problem.pruneFrom problem state134 block134 = state135 := by
  decide +kernel

private def block135 : List (ℕ × ℕ) :=
  [(265, 220), (265, 221), (265, 223), (265, 225), (265, 226), (265, 229), (265, 230), (265,
    231), (265, 256), (265, 258), (265, 260), (265, 264), (265, 275), (265, 276), (265,
    279), (265, 284), (265, 285), (265, 288), (265, 291), (266, 193)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step135 :
    FixedPointLRAT.Problem.pruneFrom problem state135 block135 = state136 := by
  decide +kernel

private def block136 : List (ℕ × ℕ) :=
  [(266, 194), (266, 196), (266, 201), (266, 202), (266, 211), (266, 217), (266, 220), (266,
    221), (266, 222), (266, 223), (266, 224), (266, 225), (266, 227), (266, 228), (266,
    230), (266, 231), (266, 256), (266, 257), (266, 258), (266, 259)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step136 :
    FixedPointLRAT.Problem.pruneFrom problem state136 block136 = state137 := by
  decide +kernel

private def block137 : List (ℕ × ℕ) :=
  [(266, 263), (266, 265), (266, 275), (266, 277), (266, 278), (266, 284), (266, 285), (266,
    289), (266, 290), (267, 84), (267, 85), (267, 88), (267, 89), (267, 90), (267, 91),
    (267, 92), (267, 95), (267, 192), (267, 193), (267, 198)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step137 :
    FixedPointLRAT.Problem.pruneFrom problem state137 block137 = state138 := by
  decide +kernel

private def block138 : List (ℕ × ℕ) :=
  [(267, 199), (267, 200), (267, 201), (267, 202), (267, 203), (267, 204), (267, 205), (267,
    206), (267, 207), (267, 208), (267, 209), (267, 210), (267, 211), (267, 212), (267,
    213), (267, 216), (267, 217), (267, 218), (267, 219), (267, 220)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step138 :
    FixedPointLRAT.Problem.pruneFrom problem state138 block138 = state139 := by
  decide +kernel

private def block139 : List (ℕ × ℕ) :=
  [(267, 221), (267, 224), (267, 225), (267, 229), (267, 230), (267, 231), (267, 257), (267,
    258), (267, 261), (267, 262), (267, 265), (267, 266), (267, 268), (267, 269), (267,
    270), (267, 271), (267, 272), (267, 273), (267, 274), (267, 280)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step139 :
    FixedPointLRAT.Problem.pruneFrom problem state139 block139 = state140 := by
  decide +kernel

private def block140 : List (ℕ × ℕ) :=
  [(267, 281), (267, 282), (267, 283), (267, 286), (267, 287), (267, 290), (267, 291), (268,
    86), (268, 98), (268, 198), (268, 201), (268, 202), (268, 204), (268, 208), (268, 209),
    (268, 214), (268, 217), (268, 220), (268, 222), (268, 224)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step140 :
    FixedPointLRAT.Problem.pruneFrom problem state140 block140 = state141 := by
  decide +kernel

private def block141 : List (ℕ × ℕ) :=
  [(268, 227), (268, 229), (268, 230), (268, 231), (268, 261), (268, 262), (268, 266), (268,
    267), (268, 269), (268, 271), (268, 272), (268, 273), (268, 274), (268, 280), (268,
    281), (268, 282), (268, 283), (268, 286), (268, 287), (268, 290)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step141 :
    FixedPointLRAT.Problem.pruneFrom problem state141 block141 = state142 := by
  decide +kernel

private def block142 : List (ℕ × ℕ) :=
  [(268, 291), (269, 87), (269, 94), (269, 97), (269, 199), (269, 200), (269, 203), (269,
    205), (269, 206), (269, 208), (269, 209), (269, 215), (269, 216), (269, 221), (269,
    223), (269, 225), (269, 226), (269, 228), (269, 230), (269, 231)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step142 :
    FixedPointLRAT.Problem.pruneFrom problem state142 block142 = state143 := by
  decide +kernel

private def block143 : List (ℕ × ℕ) :=
  [(269, 261), (269, 262), (269, 265), (269, 267), (269, 268), (269, 270), (269, 272), (269,
    273), (269, 274), (269, 280), (269, 281), (269, 282), (269, 283), (269, 286), (269,
    287), (269, 290), (269, 291), (270, 194), (270, 195), (270, 197)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step143 :
    FixedPointLRAT.Problem.pruneFrom problem state143 block143 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block132 ++ block133 ++ block134 ++ block135 ++ block136 ++ block137 ++ block138 ++
    block139 ++ block140 ++ block141 ++ block142 ++ block143

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step132]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step133]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step134]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step135]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step136]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step137]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step138]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step139]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step140]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step141]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step142]
  exact step143

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part11
