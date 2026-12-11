/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part03

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part03

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint36

private def state37 : ℕ :=
  applyDelta first
    [(434, 13889173248)]

private def state38 : ℕ :=
  applyDelta state37
    [(437, 2233785415175766016), (438, 1004021241930580352)]

private def state39 : ℕ :=
  applyDelta state38
    [(438, 16140901064495857664), (439, 829), (442, 13835111720898527232)]

private def state40 : ℕ :=
  applyDelta state39
    [(443, 3589905447911424)]

private def state41 : ℕ :=
  applyDelta state40
    [(447, 618748006144), (448, 1023)]

private def state42 : ℕ :=
  applyDelta state41
    [(448, 178494464), (451, 9407738146600255488), (452, 24608)]

private def state43 : ℕ :=
  applyDelta state42
    [(452, 6156419591103840256), (453, 5)]

private def state44 : ℕ :=
  applyDelta state43
    [(456, 13721918251204608), (457, 67043328)]

private def state45 : ℕ :=
  applyDelta state44
    [(457, 3535630499840), (1316, 547196838550175744)]

private def state46 : ℕ :=
  applyDelta state45
    [(369, 33554432), (378, 2199023255552), (873, 8589934592), (952, 512), (956,
    562949953421312), (970, 2199023255552), (1016, 144115188075855872), (1040, 2), (1053,
    144115188075855872), (1058, 8589934592), (1067, 562949953421312), (1316,
    17293822569102704640), (1317, 4331057906188294), (1321, 20608), (1336, 25344)]

private def state47 : ℕ :=
  applyDelta state46
    [(374, 4), (383, 262144), (882, 1125899906842624), (947, 17179869184), (961,
    67108864), (966, 4), (1012, 262144), (1044, 4398046511104), (1049, 262144), (1063,
    1024), (1072, 67108864), (1321, 10975319425024), (1322, 9735424), (1340,
    41799034041532416)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint48

private def block36 : List (ℕ × ℕ) :=
  [(93, 256), (93, 257), (93, 258), (93, 260), (93, 261), (93, 262), (93, 263), (93, 264),
    (93, 265), (93, 267), (93, 268), (93, 270), (93, 271), (93, 272), (93, 273), (93, 275),
    (93, 276), (93, 277), (93, 280), (93, 281)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step36 :
    FixedPointLRAT.Problem.pruneFrom problem first block36 = state37 := by
  decide +kernel

private def block37 : List (ℕ × ℕ) :=
  [(94, 200), (94, 201), (94, 202), (94, 203), (94, 204), (94, 215), (94, 216), (94, 227),
    (94, 228), (94, 229), (94, 256), (94, 257), (94, 258), (94, 259), (94, 261), (94, 262),
    (94, 263), (94, 264), (94, 266), (94, 267)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step37 :
    FixedPointLRAT.Problem.pruneFrom problem state37 block37 = state38 := by
  decide +kernel

private def block38 : List (ℕ × ℕ) :=
  [(94, 269), (94, 270), (94, 271), (94, 272), (94, 274), (94, 275), (94, 276), (94, 277),
    (94, 280), (94, 281), (95, 200), (95, 201), (95, 202), (95, 203), (95, 206), (95, 207),
    (95, 212), (95, 213), (95, 230), (95, 231)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step38 :
    FixedPointLRAT.Problem.pruneFrom problem state38 block38 = state39 := by
  decide +kernel

private def block39 : List (ℕ × ℕ) :=
  [(95, 256), (95, 257), (95, 258), (95, 259), (95, 260), (95, 261), (95, 262), (95, 263),
    (95, 264), (95, 265), (95, 266), (95, 267), (95, 268), (95, 269), (95, 270), (95, 271),
    (95, 278), (95, 279), (95, 282), (95, 283)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step39 :
    FixedPointLRAT.Problem.pruneFrom problem state39 block39 = state40 := by
  decide +kernel

private def block40 : List (ℕ × ℕ) :=
  [(96, 200), (96, 201), (96, 202), (96, 203), (96, 206), (96, 208), (96, 214), (96, 220),
    (96, 228), (96, 231), (96, 256), (96, 257), (96, 258), (96, 259), (96, 260), (96, 261),
    (96, 262), (96, 263), (96, 264), (96, 265)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step40 :
    FixedPointLRAT.Problem.pruneFrom problem state40 block40 = state41 := by
  decide +kernel

private def block41 : List (ℕ × ℕ) :=
  [(96, 266), (96, 267), (96, 268), (96, 271), (96, 272), (96, 273), (96, 277), (96, 279),
    (96, 281), (96, 283), (97, 200), (97, 201), (97, 202), (97, 203), (97, 207), (97, 209),
    (97, 215), (97, 221), (97, 229), (97, 230)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step41 :
    FixedPointLRAT.Problem.pruneFrom problem state41 block41 = state42 := by
  decide +kernel

private def block42 : List (ℕ × ℕ) :=
  [(97, 256), (97, 257), (97, 258), (97, 259), (97, 260), (97, 261), (97, 262), (97, 263),
    (97, 264), (97, 265), (97, 266), (97, 267), (97, 269), (97, 270), (97, 272), (97, 274),
    (97, 276), (97, 278), (97, 280), (97, 282)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step42 :
    FixedPointLRAT.Problem.pruneFrom problem state42 block42 = state43 := by
  decide +kernel

private def block43 : List (ℕ × ℕ) :=
  [(98, 200), (98, 201), (98, 202), (98, 203), (98, 208), (98, 209), (98, 222), (98, 223),
    (98, 228), (98, 229), (98, 256), (98, 257), (98, 258), (98, 259), (98, 260), (98, 261),
    (98, 262), (98, 263), (98, 264), (98, 265)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step43 :
    FixedPointLRAT.Problem.pruneFrom problem state43 block43 = state44 := by
  decide +kernel

private def block44 : List (ℕ × ℕ) :=
  [(98, 266), (98, 268), (98, 269), (98, 272), (98, 273), (98, 274), (98, 276), (98, 277),
    (98, 280), (98, 281), (284, 189), (284, 197), (284, 199), (284, 203), (284, 211), (284,
    212), (284, 215), (284, 216), (284, 217), (284, 218)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step44 :
    FixedPointLRAT.Problem.pruneFrom problem state44 block44 = state45 := by
  decide +kernel

private def block45 : List (ℕ × ℕ) :=
  [(284, 220), (284, 221), (284, 222), (284, 223), (284, 225), (284, 226), (284, 256), (284,
    257), (284, 260), (284, 264), (284, 265), (284, 269), (284, 270), (284, 272), (284,
    273), (284, 274), (284, 275), (285, 191), (285, 196), (285, 198)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step45 :
    FixedPointLRAT.Problem.pruneFrom problem state45 block45 = state46 := by
  decide +kernel

private def block46 : List (ℕ × ℕ) :=
  [(285, 202), (285, 210), (285, 213), (285, 214), (285, 216), (285, 217), (285, 219), (285,
    220), (285, 221), (285, 222), (285, 223), (285, 224), (285, 227), (285, 256), (285,
    258), (285, 259), (285, 263), (285, 266), (285, 268), (285, 271)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step46 :
    FixedPointLRAT.Problem.pruneFrom problem state46 block46 = state47 := by
  decide +kernel

private def block47 : List (ℕ × ℕ) :=
  [(285, 272), (285, 273), (285, 274), (285, 275), (286, 188), (286, 197), (286, 199), (286,
    203), (286, 205), (286, 206), (286, 209), (286, 216), (286, 218), (286, 219), (286,
    221), (286, 222), (286, 224), (286, 225), (286, 226), (286, 227)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step47 :
    FixedPointLRAT.Problem.pruneFrom problem state47 block47 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block36 ++ block37 ++ block38 ++ block39 ++ block40 ++ block41 ++ block42 ++ block43 ++
    block44 ++ block45 ++ block46 ++ block47

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step36]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step37]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step38]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step39]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step40]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step41]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step42]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step43]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step44]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step45]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step46]
  exact step47

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part03
