/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedCriterion
public import TopologyByExample.Theorems.LeafBundle006
public import TopologyByExample.Theorems.OmegaLindelofPowers
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Bounds from the dominating number

Use the critical-cardinality bounds for Ω-to-Ω finite selections in the
finite-response presentation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

open Cardinal CardinalCharacteristics SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- A finite ω-selection in the game formulation is precisely the selection
principle for finite subfamilies of open ω-covers. -/
theorem omega_menger_iff :
    Wins .omega .fin .sequence X ↔ SFinite (omegaCovers X) (omegaCovers X) := by
  constructor
  · intro h U hu
    obtain ⟨V, -, hv⟩ := h.out
    obtain ⟨hf, hc⟩ := hv U (fun i ↦ legal_iff.mpr (hu i))
    have fin (n) : (V U n).Finite := (hf n).2
    have hl : Legal .omega (⋃ n, V U n) := by
      apply legal_of _ _ hc
      · exact forall_mem_iUnion.mpr fun n u h' ↦ (hu n).1.isOpen u ((hf n).1 h')
      · intro he
        obtain ⟨n, hn⟩ := mem_iUnion.mp he
        exact (hu n).1.not_univ ((hf n).1 hn)
    refine ⟨fun n ↦ (fin n).toFinset, fun n ↦ ?_, ?_⟩
    · simpa only [(fin n).coe_toFinset] using (hf n).1
    · simpa only [Set.Finite.coe_toFinset] using legal_iff.mp hl
  · intro h
    apply omega_menger_of
    intro U hu
    obtain ⟨V, hv, hc⟩ := h U (fun i ↦ legal_iff.mp (hu i))
    exact ⟨fun n ↦ ↑(V n), fun n ↦ ⟨hv n, (V n).finite_toSet⟩, (legal_iff.mpr hc).2.2.2⟩

/-- Every second-countable space below the dominating number is ω-Menger. -/
theorem small_omega_menger {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]
    (h : #Y < dominatingNumber) : Wins .omega .fin .sequence Y :=
  omega_menger_iff.mpr (sFinite_omega_omega_of_cardinal_lt_dominatingNumber h)

/-- There is a real counterexample to the partition relation of size 𝔡. -/
theorem dominating_counterexample :
    ∃ S : Set ℝ, #S = dominatingNumber ∧ ¬ Polarized S := by
  obtain ⟨S, he, hs⟩ := exists_real_not_menger_cardinal_eq
  have hc : CountableSubcover .omega S :=
    countableSubcover_omega_iff_lindelof_fin.mpr fun _ ↦ inferInstance
  exact ⟨S, he, fun h ↦ hs (menger_of_sFinite_omega_omega
    (omega_menger_iff.mp (h.omega_menger hc)))⟩

end TopologyByExample.PolarizedCovers
