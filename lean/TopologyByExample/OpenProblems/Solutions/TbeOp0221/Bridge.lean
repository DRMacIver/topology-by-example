/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# The catalogue's Scott topology is Mathlib's Scott topology

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open TopologyByExample.OpenProblems.QagtPartQ3

variable {P : Type} [PartialOrder P]

/-- The catalogue's `scottTop` is Mathlib's Scott topology `Topology.scott P univ`. -/
theorem scottTop_eq : scottTop P = Topology.scott P univ := by
  let : TopologicalSpace P := Topology.scott P univ
  have : Topology.IsScott P univ := ⟨rfl⟩
  conv_rhs => rw [← TopologicalSpace.generateFrom_setOfPred_isOpen (Topology.scott P univ)]
  unfold scottTop
  congr 1
  ext U
  rw [Set.mem_ofPred_eq, Set.mem_ofPred_eq,
    Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]
  refine and_congr ⟨fun h a b hab ha ↦ h a ha b hab, fun h a ha b hab ↦ h hab ha⟩ ?_
  constructor
  · intro h d hd hdir a ha haU
    exact h d hd (fun x hx y hy ↦ hdir x hx y hy) a ha.1 (fun u hu ↦ ha.2 hu) haU
  · intro h d hd hdir a h1 h2 haU
    exact h hd (fun x hx y hy ↦ hdir x hx y hy) ⟨h1, fun u hu ↦ h2 u hu⟩ haU

end TopologyByExample.OpenProblems.Solutions.TbeOp0221
