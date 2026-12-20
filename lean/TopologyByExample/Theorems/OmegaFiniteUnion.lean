/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaGroupable
public import TopologyByExample.Theorems.OmegaLindelofPowers
import all TopologyByExample.Theorems.CoverGames

/-!
# The finite-union test on ω-covers

A countable ω-subcover suffices for the requirement of covering each finite set
by the union of a single block.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

open CoverGames

/-- The finite-union test on open ω-covers. Each finite subset need only be
covered by the union of one block, and blocks may be empty. -/
def OmegaFiniteUnionTest (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U ∈ omegaCovers X, ∃ V ⊆ U, IsOpenCover V ∧ ∃ B : ℕ → Set (Set X),
    (∀ n, (B n).Finite ∧ B n ⊆ V) ∧ Pairwise (fun i j ↦ Disjoint (B i) (B j)) ∧
    ∀ s : Finset X, ∃ n, (s : Set X) ⊆ ⋃₀ B n

variable {X : Type*} [TopologicalSpace X]

/-- Enumerating a countable ω-subcover gives blocks with at most one member. -/
theorem omegaFiniteUnionTest_of_omegaLindelof (h : CountableSubcover .omega X) :
    OmegaFiniteUnionTest X := by
  classical
  intro U hu
  have hc : Covers .omega U := by
    intro s hs
    have hs' : s.Finite := hs
    obtain ⟨u, hm, hsub⟩ := hu.2.finite_subset hs'.toFinset
    exact ⟨u, hm, by simpa only [hs'.coe_toFinset] using hsub⟩
  obtain ⟨V, hv, hv', hcov⟩ := h.out U
    ⟨hu.1.nonempty, hu.1.isOpen, fun _ ↦ hu.2.not_univ, hc⟩
  obtain ⟨f, hf⟩ := countable_iff_exists_injOn.mp hv'
  let B (n : ℕ) := {u ∈ V | f u = n}
  refine ⟨U, subset_rfl, hu.1, B, fun n ↦ ⟨?_, fun _ h ↦ hv h.1⟩, ?_, fun s ↦ ?_⟩
  · exact Set.Subsingleton.finite fun _ ha _ hb ↦ hf ha.1 hb.1 (ha.2.trans hb.2.symm)
  · exact fun _ _ h ↦ Set.disjoint_left.mpr fun _ hi hj ↦ h (hi.2.symm.trans hj.2)
  obtain ⟨u, hm, hsub⟩ := hcov s s.finite_toSet
  exact ⟨f u, hsub.trans (subset_sUnion_of_mem (show u ∈ B (f u) from ⟨hm, rfl⟩))⟩

/-- A second countable space passes the finite-union test. -/
theorem omegaFiniteUnionTest_of_secondCountable [SecondCountableTopology X] :
    OmegaFiniteUnionTest X :=
  omegaFiniteUnionTest_of_omegaLindelof
    (countableSubcover_omega_iff_lindelof_fin.mpr fun _ ↦ inferInstance)

end TopologyByExample.SelectionPrinciples
