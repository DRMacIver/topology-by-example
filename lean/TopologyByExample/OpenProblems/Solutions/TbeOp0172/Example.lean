/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Circle
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Generic
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Cofinal
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Homogeneous
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Indecomp

/-!
# A homogeneous indecomposable metric continuum that is not circle-like

Take a generic sequence of finite graphs with connected bonding maps, construct
a pointed cofinal tower of finite covers, and identify adjacent threads.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Opit2Ch18To37

/-- A pointed cofinal tower exists over a generic tower with trivial initial stage. -/
theorem exists_towers :
    ∃ T : Tower, T.Generic ∧ Subsingleton (T.obj 0).V ∧ ∃ C : CoverTower T, C.Cofinal := by
  obtain ⟨T,hT,h0⟩ := Tower.exists_generic
  exact ⟨T,hT,h0,CoverTower.exists_cofinal T⟩

/-- Counterexample to circle-likeness in Lewis's Question 10. -/
theorem disproved : ¬ LewisHomogeneousIndecomposableIsCircleLike := by
  intro h
  obtain ⟨T,hT,h0,C,hc⟩ := exists_towers
  let ht : ∀ {x y z : C.seq.Point}, C.seq.Adj x y → C.seq.Adj y z → C.seq.Adj x z :=
    C.adj_trans hT
  let X := C.seq.Space ht
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have hi := CoverTower.indecomp hT hc ht
  exact C.not_circleLike hT h0 (C.seq.q ht) (C.seq.continuous_q ht)
    (fun _ _ => C.seq.q_eq_iff ht) (h X ⟨hi.1,inferInstance⟩ (C.homogeneous hT h0 hc) hi)

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
