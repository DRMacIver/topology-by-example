/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.OpenSplitting
public import Mathlib.Analysis.Normed.Operator.Banach
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Lifting separable subspaces along Banach quotients

Every closed separable subspace of a real Banach quotient is the
image of a closed separable subspace. We may prescribe any additional
separable set of lifts by adjoining it to the image of a continuous
section before taking closed linear span.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Function

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {q : E →L[ℝ] F}

/-- A separable lift of a closed separable subspace, containing any prescribed
separable subset of its preimage. -/
theorem exists_separable_lift_containing (hq : Surjective q) (Y : Submodule ℝ F)
    (hc : IsClosed (Y : Set F)) [SeparableSpace Y] {D : Set E}
    (hs : IsSeparable D) (hd : ∀ x ∈ D, q x ∈ Y) :
    ∃ A : Submodule ℝ E, IsClosed (A : Set E) ∧ SeparableSpace A ∧ D ⊆ A ∧
      ∃ p : A →L[ℝ] Y, Surjective p ∧ ∀ x, (p x : F) = q x := by
  obtain ⟨σ, hσ, hr, -⟩ := exists_section_of_open q (q.isOpenMap hq) hq
  let s := D ∪ range (σ ∘ Y.subtypeL)
  let A := (Submodule.span ℝ s).topologicalClosure
  have hA : s ⊆ A := fun _ hx ↦ (Submodule.span ℝ s).le_topologicalClosure
    (Submodule.subset_span hx)
  have hm : A ≤ Y.comap q.toLinearMap := by
    refine Submodule.topologicalClosure_minimal _ (Submodule.span_le.mpr ?_)
      (hc.preimage q.continuous)
    rintro x (hx | ⟨y, rfl⟩)
    · exact hd x hx
    change q (σ y) ∈ Y
    rw [hr]
    exact y.property
  let p := (q.comp A.subtypeL).codRestrict Y fun x ↦ hm x.property
  refine ⟨A, Submodule.isClosed_topologicalClosure _,
    ((hs.union (isSeparable_range (hσ.comp Y.subtypeL.continuous))).span
      (R := ℝ)).closure.separableSpace, subset_union_left.trans hA,
    p, fun y ↦ ?_, fun _ ↦ rfl⟩
  exact ⟨⟨σ y, hA (Or.inr ⟨y, rfl⟩)⟩, Subtype.ext (hr y)⟩

/-- Every closed separable subspace of a quotient is itself a quotient of
a closed separable subspace. -/
theorem exists_separable_lift (hq : Surjective q) (Y : Submodule ℝ F)
    (hc : IsClosed (Y : Set F)) [SeparableSpace Y] :
    ∃ A : Submodule ℝ E, IsClosed (A : Set E) ∧ SeparableSpace A ∧
      ∃ p : A →L[ℝ] Y, Surjective p ∧ ∀ x, (p x : F) = q x := by
  obtain ⟨A, ha, hs, -, h⟩ := exists_separable_lift_containing hq Y hc
    (finite_empty.isSeparable) (by simp)
  exact ⟨A, ha, hs, h⟩

end TopologyByExample.Banach
