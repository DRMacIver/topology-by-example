/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Cellularity

/-!
# Saturated cylinders inside open sets of a product with a Boolean cube

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

variable {X Y K J : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace K] {e : X → K × (J → Bool)} {κ θ : Cardinal.{0}}

/-- Each point of an open set lies in an open subset independent of
all but finitely many Boolean coordinates. -/
theorem cylinder {U : Set (K × (J → Bool))} (ho : IsOpen U) {z} (hz : z ∈ U) :
    ∃ (V : Set (K × (J → Bool))) (F : Set J), IsOpen V ∧ z ∈ V ∧
      V ⊆ U ∧ F.Finite ∧ saturate F V ⊆ V := by
  obtain ⟨A, B, ha, hb, haz, hbz, hs⟩ := isOpen_prod_iff.mp ho z.1 z.2 hz
  obtain ⟨F, hf, hw⟩ := window (ha.prod hb) (show z ∈ A ×ˢ B from ⟨haz, hbz⟩)
  have : Finite F := hf
  let C : Set (J → Bool) := ⋂ j : F, {b | b j = z.2 j}
  have hc : IsOpen C := isOpen_iInter_of_finite fun j ↦
    (isOpen_discrete ({z.2 j} : Set Bool)).preimage
      (show Continuous (fun f : J → Bool ↦ f j) from continuous_apply j.val)
  refine ⟨A ×ˢ C, F, ha.prod hc, ⟨haz, mem_iInter.mpr fun _ ↦ rfl⟩,
    fun y hy ↦ hs ⟨hy.1, ?_⟩, hf, ?_⟩
  · exact (hw (z.1, y.2) rfl fun j hj ↦ mem_iInter.mp hy.2 ⟨j, hj⟩).2
  rintro x ⟨y, hy, he, hb⟩
  refine ⟨he ▸ hy.1, mem_iInter.mpr fun j ↦ ?_⟩
  exact (hb j j.property).symm.trans (mem_iInter.mp hy.2 j)

/-- The ambient cube product has cellularity bounded by the size
of the first factor, or ℵ₀ if the first factor is smaller. -/
theorem ambient_bound (ht : ℵ₀ ≤ θ) (hc : #K ≤ θ)
    (D : Set (Set (K × (J → Bool)))) (ho : ∀ V ∈ D, IsOpen V ∧ V.Nonempty)
    (hd : D.PairwiseDisjoint id) : #D ≤ θ := by
  have h : Full (id : K × (J → Bool) → _) θ :=
    fun k _ _ b ↦ ⟨(k, b), rfl, fun _ _ ↦ rfl⟩
  exact h.cellularity ht .id ht hc D ho hd

end

end TopologyByExample.StarUltrafilters
