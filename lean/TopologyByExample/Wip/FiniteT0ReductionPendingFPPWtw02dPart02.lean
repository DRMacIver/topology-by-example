/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part02

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part02

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint24

private def state25 : ℕ :=
  applyDelta first
    [(397, 710278033920)]

private def state26 : ℕ :=
  applyDelta state25
    [(400, 797418609021288448), (401, 8346577484414992384)]

private def state27 : ℕ :=
  applyDelta state26
    [(402, 23215), (405, 16753390644453441536)]

private def state28 : ℕ :=
  applyDelta state27
    [(406, 46548605019881472)]

private def state29 : ℕ :=
  applyDelta state28
    [(410, 966636080650), (411, 40123)]

private def state30 : ℕ :=
  applyDelta state29
    [(411, 2899247104), (414, 3664672255377408), (415, 53792)]

private def state31 : ℕ :=
  applyDelta state30
    [(415, 14946142042940506112), (416, 92)]

private def state32 : ℕ :=
  applyDelta state31
    [(419, 13524044812910592), (420, 511574016)]

private def state33 : ℕ :=
  applyDelta state32
    [(420, 3568580952064), (424, 2432701471)]

private def state34 : ℕ :=
  applyDelta state33
    [(424, 18374686479671623680), (425, 699644)]

private def state35 : ℕ :=
  applyDelta state34
    [(428, 11310676114931712), (429, 12640088752226)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint36

private def block24 : List (ℕ × ℕ) :=
  [(85, 257), (85, 260), (85, 261), (85, 263), (85, 265), (85, 266), (85, 267), (85, 268),
    (85, 270), (85, 271), (85, 272), (85, 273), (85, 274), (85, 275), (85, 276), (85, 278),
    (85, 280), (85, 282), (85, 285), (85, 287)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step24 :
    FixedPointLRAT.Problem.pruneFrom problem first block24 = state25 := by
  decide +kernel

private def block25 : List (ℕ × ℕ) :=
  [(86, 192), (86, 196), (86, 200), (86, 201), (86, 203), (86, 222), (86, 226), (86, 228),
    (86, 230), (86, 231), (86, 256), (86, 258), (86, 260), (86, 262), (86, 263), (86, 264),
    (86, 265), (86, 268), (86, 269), (86, 270)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step25 :
    FixedPointLRAT.Problem.pruneFrom problem state25 block25 = state26 := by
  decide +kernel

private def block26 : List (ℕ × ℕ) :=
  [(86, 272), (86, 273), (86, 274), (86, 275), (86, 277), (86, 279), (86, 281), (86, 283),
    (86, 284), (86, 286), (87, 193), (87, 197), (87, 200), (87, 201), (87, 202), (87, 223),
    (87, 227), (87, 229), (87, 230), (87, 231)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step26 :
    FixedPointLRAT.Problem.pruneFrom problem state26 block26 = state27 := by
  decide +kernel

private def block27 : List (ℕ × ℕ) :=
  [(87, 256), (87, 257), (87, 259), (87, 261), (87, 263), (87, 264), (87, 266), (87, 268),
    (87, 269), (87, 271), (87, 272), (87, 273), (87, 274), (87, 275), (87, 276), (87, 278),
    (87, 280), (87, 282), (87, 285), (87, 287)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step27 :
    FixedPointLRAT.Problem.pruneFrom problem state27 block27 = state28 := by
  decide +kernel

private def block28 : List (ℕ × ℕ) :=
  [(88, 193), (88, 195), (88, 201), (88, 202), (88, 203), (88, 220), (88, 224), (88, 229),
    (88, 230), (88, 231), (88, 256), (88, 257), (88, 259), (88, 260), (88, 261), (88, 263),
    (88, 266), (88, 267), (88, 268), (88, 271)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step28 :
    FixedPointLRAT.Problem.pruneFrom problem state28 block28 = state29 := by
  decide +kernel

private def block29 : List (ℕ × ℕ) :=
  [(88, 272), (88, 273), (88, 274), (88, 275), (88, 278), (88, 279), (88, 282), (88, 283),
    (88, 285), (88, 287), (89, 192), (89, 194), (89, 200), (89, 202), (89, 203), (89, 221),
    (89, 225), (89, 228), (89, 230), (89, 231)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step29 :
    FixedPointLRAT.Problem.pruneFrom problem state29 block29 = state30 := by
  decide +kernel

private def block30 : List (ℕ × ℕ) :=
  [(89, 256), (89, 258), (89, 259), (89, 260), (89, 262), (89, 264), (89, 265), (89, 267),
    (89, 269), (89, 270), (89, 272), (89, 273), (89, 274), (89, 275), (89, 278), (89, 279),
    (89, 282), (89, 283), (89, 284), (89, 286)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step30 :
    FixedPointLRAT.Problem.pruneFrom problem state30 block30 = state31 := by
  decide +kernel

private def block31 : List (ℕ × ℕ) :=
  [(90, 200), (90, 201), (90, 202), (90, 203), (90, 210), (90, 211), (90, 218), (90, 219),
    (90, 228), (90, 229), (90, 257), (90, 258), (90, 259), (90, 260), (90, 261), (90, 262),
    (90, 265), (90, 266), (90, 267), (90, 268)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step31 :
    FixedPointLRAT.Problem.pruneFrom problem state31 block31 = state32 := by
  decide +kernel

private def block32 : List (ℕ × ℕ) :=
  [(90, 269), (90, 270), (90, 271), (90, 273), (90, 274), (90, 275), (90, 276), (90, 277),
    (90, 280), (90, 281), (91, 200), (91, 201), (91, 202), (91, 203), (91, 204), (91, 210),
    (91, 212), (91, 224), (91, 228), (91, 231)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step32 :
    FixedPointLRAT.Problem.pruneFrom problem state32 block32 = state33 := by
  decide +kernel

private def block33 : List (ℕ × ℕ) :=
  [(91, 256), (91, 257), (91, 258), (91, 259), (91, 260), (91, 261), (91, 262), (91, 263),
    (91, 266), (91, 267), (91, 268), (91, 269), (91, 270), (91, 271), (91, 274), (91, 275),
    (91, 277), (91, 279), (91, 281), (91, 283)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step33 :
    FixedPointLRAT.Problem.pruneFrom problem state33 block33 = state34 := by
  decide +kernel

private def block34 : List (ℕ × ℕ) :=
  [(92, 200), (92, 201), (92, 202), (92, 203), (92, 205), (92, 211), (92, 213), (92, 225),
    (92, 229), (92, 230), (92, 256), (92, 257), (92, 258), (92, 259), (92, 260), (92, 261),
    (92, 262), (92, 264), (92, 265), (92, 267)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step34 :
    FixedPointLRAT.Problem.pruneFrom problem state34 block34 = state35 := by
  decide +kernel

private def block35 : List (ℕ × ℕ) :=
  [(92, 268), (92, 269), (92, 270), (92, 271), (92, 273), (92, 275), (92, 276), (92, 278),
    (92, 280), (92, 282), (93, 200), (93, 201), (93, 202), (93, 203), (93, 205), (93, 214),
    (93, 217), (93, 226), (93, 228), (93, 229)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step35 :
    FixedPointLRAT.Problem.pruneFrom problem state35 block35 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block24 ++ block25 ++ block26 ++ block27 ++ block28 ++ block29 ++ block30 ++ block31 ++
    block32 ++ block33 ++ block34 ++ block35

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step24]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step25]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step26]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step27]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step28]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step29]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step30]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step31]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step32]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step33]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step34]
  exact step35

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part02
