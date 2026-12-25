/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.Theorems.CorsonCcc.Independence
import TopologyByExample.OpenProblems.Resolved.Decomposition
import Mathlib.Tactic

/-!
# Dimensions of perfectly normal Corson compact spaces

Perfectly normal compact spaces have the countable chain condition. It is consistent that all Corson
compact spaces with the countable chain condition are metrizable, a well-known consequence of
Martin's axiom, and for compact metrizable spaces the covering dimension and the small inductive
dimension are equal. So it is consistent that they are equal for all perfectly normal Corson compact
spaces. This is one direction of a question of Pasynkov; whether the equality can fail is not
decided here.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace TopologyByExample.CorsonCcc TopologyByExample.Forcing

namespace TopologyByExample.OpenProblems.Resolved.CorsonPerfect

/-- It is consistent that all Corson compact spaces with the countable chain condition are
metrizable. -/
noncomputable def metrizableConsistent : ConsistentWithZFC (¬ ∃ (X : Type) (_ : TopologicalSpace X),
    CorsonCompactSpace X ∧ TopologicalCcc X ∧ ¬ MetrizableSpace X) :=
  Forcing.corsonCccNotMetrizableIndependentOfZFC.consistentNot

/-- A perfectly normal compact space has the countable chain condition: the union of a disjoint open
family is a countable union of compact sets, and each of them meets finitely many members. -/
theorem countable_of_disjoint {X : Type} [TopologicalSpace X] [CompactSpace X]
    [PerfectlyNormalSpace X] {S : Set (Set X)} (hS : ∀ U ∈ S, IsOpen U ∧ U.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  have hW : IsOpen (⋃₀ S) := isOpen_sUnion fun U hU ↦ (hS U hU).1
  obtain ⟨T, hTo, hTc, hT⟩ := hW.isClosed_compl.isGδ
  have hsub : S ⊆ ⋃ t ∈ T, {U ∈ S | (U ∩ tᶜ).Nonempty} := fun U hU ↦ by
    obtain ⟨x, hx⟩ := (hS U hU).2
    have hxT : x ∉ ⋂₀ T := fun h ↦ (hT ▸ h : x ∈ (⋃₀ S)ᶜ) ⟨U, hU, hx⟩
    simp only [mem_sInter, not_forall] at hxT
    obtain ⟨t, ht, hxt⟩ := hxT
    exact mem_biUnion ht ⟨hU, x, hx, hxt⟩
  refine Countable.mono hsub (hTc.biUnion fun t ht ↦ Set.Finite.countable ?_)
  have hK : IsCompact tᶜ := (hTo t ht).isClosed_compl.isCompact
  have hKS : tᶜ ⊆ ⋃₀ S := by
    rw [← compl_compl (⋃₀ S), hT]
    exact compl_subset_compl.2 (sInter_subset_of_mem ht)
  obtain ⟨F, hFS, hF, hKF⟩ := hK.elim_finite_subcover_image (c := id)
    (fun U hU ↦ (hS U hU).1) (hKS.trans sUnion_eq_biUnion.subset)
  refine hF.subset ?_
  rintro U ⟨hU, x, hxU, hxt⟩
  obtain ⟨V, hV, hxV⟩ := mem_iUnion₂.1 (hKF hxt)
  by_contra hUF
  exact Set.disjoint_left.1 (hd hU (hFS hV) fun h ↦ hUF (h ▸ hV)) hxU hxV

/-- TBE-OP-2068, one direction: if all Corson compact spaces with the countable chain condition are
metrizable, then the covering dimension and the small inductive dimension of perfectly normal Corson
compact spaces are equal. -/
theorem op2068 (h : ¬ ∃ (X : Type) (_ : TopologicalSpace X),
    CorsonCompactSpace X ∧ TopologicalCcc X ∧ ¬ MetrizableSpace X) :
    Opit2Ch57To70.PasynkovPerfectlyNormalCorsonCompactDimEqInd := by
  intro X _ hc _ hC hp n
  have hccc : TopologicalCcc X := fun S hS hd ↦ countable_of_disjoint hS hd
  have : MetrizableSpace X := by
    by_contra hm
    exact h ⟨X, inferInstance, hC, hccc, hm⟩
  exact Decomposition.coveringDimLe_iff_small

end TopologyByExample.OpenProblems.Resolved.CorsonPerfect
