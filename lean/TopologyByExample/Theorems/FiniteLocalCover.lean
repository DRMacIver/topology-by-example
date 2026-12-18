/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Paracompactness

/-!
# Paracompactness from finite covers of neighbourhood closures

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- In a Lindelöf space it suffices that each point have an open neighbourhood whose
closure is covered by finitely many members of the given open cover. -/
theorem paracompactSpace_of_finite_local_cover {X : Type*} [TopologicalSpace X] [LindelofSpace X]
    (h : ∀ (U : Set (Set X)), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
        ∃ F : Set (Set X), F.Finite ∧ F ⊆ U ∧ closure W ⊆ ⋃₀ F) :
    ParacompactSpace X := by
  classical
  refine paracompactSpace_iff_sets.mpr fun U ho hc ↦ ?_
  choose W hw hx F hf hs ht using h U ho hc
  obtain ⟨c, hcc, hcov⟩ :=
    LindelofSpace.elim_nhds_subcover W fun x ↦ (hw x).mem_nhds (hx x)
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x₀⟩⟩
  · refine ⟨∅, by simp, ?_, fun x ↦ isEmptyElim x, by simp⟩
    rw [sUnion_empty, univ_eq_empty_iff.mpr hX]
  have hcne : c.Nonempty := by
    obtain ⟨x, hx, -⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x₀ : x₀ ∈ ⋃ x ∈ c, W x)
    exact ⟨x, hx⟩
  obtain ⟨e, rfl⟩ := hcc.exists_eq_range hcne
  have cover (y : X) : ∃ n, y ∈ W (e n) := by
    have := hcov.symm ▸ mem_univ y
    simpa only [biUnion_range, mem_iUnion] using this
  let V (n : ℕ) (u : Set X) := u \ ⋃ i ∈ Iio n, closure (W (e i))
  let A (n : ℕ) := V n '' F (e n)
  refine ⟨⋃ n, A n, ?_, eq_univ_of_forall fun y ↦ ?_, locallyFinite_subtype_iff.mpr ?_, ?_⟩
  · intro v hv
    obtain ⟨n, u, hu, rfl⟩ := mem_iUnion.mp hv
    exact (ho u (hs _ hu)).sdiff ((finite_Iio n).isClosed_biUnion fun _ _ ↦ isClosed_closure)
  · have hex : ∃ n, y ∈ closure (W (e n)) := (cover y).imp fun _ h ↦ subset_closure h
    obtain ⟨u, hu, hy⟩ := ht _ (Nat.find_spec hex)
    refine mem_sUnion.mpr ⟨_, mem_iUnion.mpr ⟨Nat.find hex, u, hu, rfl⟩, hy, ?_⟩
    intro hh
    obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp hh
    exact Nat.find_min hex hi he
  · intro y
    obtain ⟨m, hm⟩ := cover y
    refine ⟨W (e m), (hw _).mem_nhds hm,
      ((finite_Iic m).biUnion fun n _ ↦ (hf (e n)).image (V n)).subset ?_⟩
    rintro v ⟨hv, z, hz, hz'⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    refine mem_biUnion (mem_Iic.mpr ?_) hn
    obtain ⟨u, _, rfl⟩ := hn
    exact le_of_not_gt fun h ↦ hz.2 (mem_biUnion (mem_Iio.mpr h) (subset_closure hz'))
  · intro v hv
    obtain ⟨n, u, hu, rfl⟩ := mem_iUnion.mp hv
    exact ⟨u, hs _ hu, sdiff_subset⟩

end TopologyByExample
