/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointEscape
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Compact bounds drawn from point-finite covers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} [TopologicalSpace X]

theorem compact_envelope (F : Set (Set X)) (x : X) (hf : {U ∈ F | x ∈ U}.Finite)
    (hb : ∀ U ∈ F, ∃ K : Set X, IsCompact K ∧ U ⊆ K) :
    ∃ K : Set X, IsCompact K ∧ ∀ U ∈ F, x ∈ U → U ⊆ K := by
  let T := {U ∈ F | x ∈ U}
  choose K hk he using fun U : T ↦ hb U.val U.property.1
  have : Finite T := hf.to_subtype
  exact ⟨⋃ U, K U, isCompact_iUnion hk, fun U hu hx ↦
    (he ⟨U, hu, hx⟩).trans (subset_iUnion _ _)⟩

omit [TopologicalSpace X] in
theorem at_most_one_late {p : ℕ → X} {U : Set X} (n : ℕ)
    (h : ∀ i ≥ n, p i ∈ U → ∀ j > i, p j ∉ U) : (p ⁻¹' U).Finite := by
  by_cases he : ∃ i ≥ n, p i ∈ U
  · obtain ⟨i, hi, hm⟩ := he
    exact (finite_Iic i).subset fun j hj ↦ le_of_not_gt fun ht ↦ h i hi hm j ht hj
  exact (finite_Iio n).subset fun i hi ↦ lt_of_not_ge fun ht ↦ he ⟨i, ht, hi⟩

/-- An open cover by sets with compact envelopes. -/
def patches (X : Type) [TopologicalSpace X] :=
  {U : Set X | IsOpen U ∧ ∃ K : Set X, IsCompact K ∧ U ⊆ K}

theorem patches_cover [WeaklyLocallyCompactSpace X] : ⋃₀ patches X = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  exact mem_sUnion.mpr ⟨interior K, ⟨isOpen_interior, K, hk, interior_subset⟩,
    mem_interior_iff_mem_nhds.mpr hx⟩

end TopologyByExample.CompactPoint
