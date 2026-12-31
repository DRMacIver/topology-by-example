/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Images
public import TopologyByExample.Theorems.LineBridges.Separation
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Dense retracts and regular open separation

In a semi-Hausdorff space a continuous map fixing a dense
subset is the identity. When every row of marks is dense,
this forces any retract with two points to be the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

/-- In a semi-Hausdorff space the identity is determined on any dense set. -/
theorem dense_fixed {X : Type*} [TopologicalSpace X] [SemiHausdorffSpace X]
    {f : X → X} (hf : Continuous f) {A : Set X} (ha : Dense A) (he : EqOn f id A) :
    f = id := by
  ext x
  by_contra hn
  obtain ⟨U, hu, hm, hx⟩ := SemiHausdorffSpace.out (show f x ≠ x from hn)
  have ho := hu.isOpen.preimage hf
  apply hx
  rw [← hu, mem_interior_iff_mem_nhds]
  refine mem_of_superset (ho.mem_nhds hm) ?_
  intro y hy
  apply mem_closure_iff_nhds.mpr
  intro V hv
  obtain ⟨z, ⟨hz, hz'⟩, hz''⟩ := mem_closure_iff_nhds.mp (ha y) _
    (inter_mem hv (ho.mem_nhds hy))
  exact ⟨z, hz, (show f z = z from he hz'') ▸ (show f z ∈ U from hz')⟩

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I) [Nonempty I]

/-- No proper retract with more than one point exists when all rows are dense. -/
theorem retract (hd : ∀ i, D.DenseRow i) {A : Set D.Space} {f : D.Space → D.Space}
    (hf : Continuous f) (hm : ∀ x, f x ∈ A) (he : EqOn f id A) :
    A.Subsingleton ∨ A = univ := by
  obtain ⟨i⟩ : Nonempty I := inferInstance
  rcases D.constant_or_dense D (hd i) hd hf with h | h
  · exact .inl fun x hx y hy ↦ (he hx).symm.trans ((h x y).trans (he hy))
  have := D.semi_hausdorff
  have hd' : Dense A := Dense.mono (range_subset_iff.mpr hm) h
  rw [dense_fixed hf hd' he] at hm
  exact .inr (eq_univ_of_forall hm)

theorem closed_retracts (hd : ∀ i, D.DenseRow i) : ClosedRetracts D.Space := by
  have := D.t1
  constructor
  intro A f hf hm he
  rcases D.retract hd hf hm he with h | rfl
  · exact h.finite.isClosed
  exact isClosed_univ

end Rows

end TopologyByExample.LineBridges
