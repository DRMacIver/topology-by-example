/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part08

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part08

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint96

private def state97 : ℕ :=
  applyDelta first
    [(357, 16888498602639360), (358, 220394971188953088), (360, 1), (807, 8589934592),
    (812, 512), (891, 137438953984), (892, 268436224)]

private def state98 : ℕ :=
  applyDelta state97
    [(892, 2684354560), (895, 281474976710656), (896, 1266637395202048), (897, 112), (900,
    9007199360647168), (901, 6249512960)]

private def state99 : ℕ :=
  applyDelta state98
    [(901, 105561706201088), (904, 11529215046068469760), (905, 268435465), (906,
    9438643), (909, 6614249635840)]

private def state100 : ℕ :=
  applyDelta state99
    [(910, 16141864271041527840), (914, 17592186636288), (915, 10096640)]

private def state101 : ℕ :=
  applyDelta state100
    [(915, 618559176704), (918, 9661347100616556544), (919, 38280596834746368), (920,
    176684)]

private def state102 : ℕ :=
  applyDelta state101
    [(923, 1152921818810548224), (924, 103892858271956992), (928, 18466)]

private def state103 : ℕ :=
  applyDelta state102
    [(928, 687195815936), (929, 2684354568), (932, 2343016397837172736), (933,
    17592186064896), (934, 80), (937, 307232768)]

private def state104 : ℕ :=
  applyDelta state103
    [(937, 22518294489595904), (938, 87960930222080), (941, 11529215046068469760), (942,
    2684389921), (943, 10485760), (944, 5188146770730811392), (1185, 1207959552), (1217,
    20266198323167232)]

private def state105 : ℕ :=
  applyDelta state104
    [(946, 4398046511104), (947, 1152925937013096672), (949, 206158430208), (951,
    228698419101696), (952, 687194902528), (954, 98304), (955, 72057594037927936), (1185,
    805306368), (1222, 7247757312), (1227, 384)]

private def state106 : ℕ :=
  applyDelta state105
    [(956, 4785074610504960), (957, 40960), (958, 180143985094819840), (960,
    10451165894125027328), (961, 150994944), (1217, 180143985094819840), (1231,
    703687441776640)]

private def state107 : ℕ :=
  applyDelta state106
    [(961, 22517998136852480), (963, 21474836480), (965, 966367642624), (966, 268435585),
    (968, 1536), (969, 2251799813685248), (970, 1099511681536), (1199, 83886080), (1204,
    6), (1227, 1536), (1231, 1407374883553280)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint108

private def block96 : List (ℕ × ℕ) :=
  [(77, 106), (77, 107), (77, 108), (77, 109), (77, 152), (77, 153), (77, 154), (77, 155),
    (77, 168), (77, 169), (77, 170), (77, 171), (77, 176), (77, 177), (77, 248), (192, 201),
    (192, 229), (192, 264), (192, 265), (192, 284)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step96 :
    FixedPointLRAT.Problem.pruneFrom problem first block96 = state97 := by
  decide +kernel

private def block97 : List (ℕ × ℕ) :=
  [(192, 285), (192, 287), (193, 200), (193, 228), (193, 263), (193, 266), (193, 284), (193,
    285), (193, 286), (194, 196), (194, 198), (194, 201), (194, 202), (194, 229), (194,
    263), (194, 266), (194, 268), (194, 269), (194, 270), (194, 272)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step97 :
    FixedPointLRAT.Problem.pruneFrom problem state97 block97 = state98 := by
  decide +kernel

private def block98 : List (ℕ × ℕ) :=
  [(194, 273), (194, 285), (194, 286), (195, 197), (195, 199), (195, 200), (195, 203), (195,
    228), (195, 264), (195, 265), (195, 268), (195, 269), (195, 271), (195, 272), (195,
    274), (195, 284), (195, 287), (196, 194), (196, 201), (196, 202)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step98 :
    FixedPointLRAT.Problem.pruneFrom problem state98 block98 = state99 := by
  decide +kernel

private def block99 : List (ℕ × ℕ) :=
  [(196, 229), (196, 259), (196, 266), (196, 267), (196, 269), (196, 270), (196, 272), (196,
    273), (196, 285), (196, 286), (196, 287), (197, 195), (197, 200), (197, 203), (197,
    228), (197, 260), (197, 265), (197, 267), (197, 268), (197, 271)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step99 :
    FixedPointLRAT.Problem.pruneFrom problem state99 block99 = state100 := by
  decide +kernel

private def block100 : List (ℕ × ℕ) :=
  [(197, 272), (197, 274), (197, 284), (197, 287), (198, 194), (198, 196), (198, 201), (198,
    202), (198, 207), (198, 229), (198, 259), (198, 263), (198, 274), (198, 275), (198,
    277), (198, 281), (198, 284), (198, 285), (198, 287), (198, 289)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step100 :
    FixedPointLRAT.Problem.pruneFrom problem state100 block100 = state101 := by
  decide +kernel

private def block101 : List (ℕ × ℕ) :=
  [(199, 195), (199, 197), (199, 200), (199, 203), (199, 206), (199, 228), (199, 260), (199,
    264), (199, 273), (199, 275), (199, 276), (199, 280), (199, 284), (199, 285), (199,
    286), (199, 288), (200, 193), (200, 197), (200, 203), (200, 206)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step101 :
    FixedPointLRAT.Problem.pruneFrom problem state101 block101 = state102 := by
  decide +kernel

private def block102 : List (ℕ × ℕ) :=
  [(200, 212), (200, 229), (200, 231), (200, 259), (200, 285), (200, 287), (201, 192), (201,
    196), (201, 202), (201, 207), (201, 213), (201, 228), (201, 230), (201, 260), (201,
    284), (201, 286), (202, 196), (202, 198), (202, 201), (202, 204)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step102 :
    FixedPointLRAT.Problem.pruneFrom problem state102 block102 = state103 := by
  decide +kernel

private def block103 : List (ℕ × ℕ) :=
  [(202, 208), (202, 210), (202, 214), (202, 228), (202, 230), (202, 284), (202, 286), (203,
    197), (203, 199), (203, 200), (203, 205), (203, 209), (203, 211), (203, 215), (203,
    229), (203, 231), (203, 285), (203, 287), (204, 91), (204, 94)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step103 :
    FixedPointLRAT.Problem.pruneFrom problem state103 block103 = state104 := by
  decide +kernel

private def block104 : List (ℕ × ℕ) :=
  [(204, 202), (204, 229), (204, 230), (204, 231), (204, 259), (204, 266), (204, 284), (205,
    92), (205, 93), (205, 203), (205, 228), (205, 230), (205, 231), (205, 260), (205, 265),
    (205, 285), (205, 287), (206, 95), (206, 96), (206, 200)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step104 :
    FixedPointLRAT.Problem.pruneFrom problem state104 block104 = state105 := by
  decide +kernel

private def block105 : List (ℕ × ℕ) :=
  [(206, 216), (206, 218), (206, 225), (206, 229), (206, 230), (206, 256), (206, 260), (206,
    285), (206, 287), (207, 95), (207, 97), (207, 196), (207, 201), (207, 217), (207, 219),
    (207, 224), (207, 228), (207, 231), (207, 256), (207, 259)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step105 :
    FixedPointLRAT.Problem.pruneFrom problem state105 block105 = state106 := by
  decide +kernel

private def block106 : List (ℕ × ℕ) :=
  [(207, 284), (207, 286), (208, 96), (208, 98), (208, 202), (208, 224), (208, 229), (208,
    230), (208, 231), (208, 256), (208, 263), (208, 284), (209, 97), (209, 98), (209, 203),
    (209, 225), (209, 228), (209, 230), (209, 231), (209, 256)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step106 :
    FixedPointLRAT.Problem.pruneFrom problem state106 block106 = state107 := by
  decide +kernel

private def block107 : List (ℕ × ℕ) :=
  [(209, 264), (209, 285), (209, 287), (210, 90), (210, 91), (210, 196), (210, 202), (210,
    216), (210, 218), (210, 229), (210, 230), (210, 231), (210, 264), (210, 265), (210,
    267), (210, 269), (210, 271), (210, 272), (210, 273), (210, 274)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step107 :
    FixedPointLRAT.Problem.pruneFrom problem state107 block107 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block96 ++ block97 ++ block98 ++ block99 ++ block100 ++ block101 ++ block102 ++ block103
    ++ block104 ++ block105 ++ block106 ++ block107

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step96]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step97]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step98]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step99]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step100]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step101]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step102]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step103]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step104]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step105]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step106]
  exact step107

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part08
