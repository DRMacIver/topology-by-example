/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.UncountableDuplicate
public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Theorems.CompletelyBairePieces
public import TopologyByExample.Theorems.Disconnectedness
import Mathlib.Tactic.TypeStar

/-!
# Scatteredness and cellularity of the duplicate with uncountable fibres

The isolated points are invisible to Cantor copies and witness the
failure of the countable chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.UncountableDuplicate

variable {X : Type*} [TopologicalSpace X]

private theorem outside (p : Space X) (hp : p ∉ range root) : IsOpen ({p} : Set (Space X)) := by
  rcases cases_point p with ⟨x, rfl⟩ | ⟨d, rfl⟩
  · exact (hp (mem_range_self x)).elim
  exact (clopen_leaf d).isOpen

/-- Adjoining isolated points preserves and reflects scatteredness. -/
theorem scattered_iff : ScatteredSpace (Space X) ↔ ScatteredSpace X := by
  refine ⟨fun _ ↦ ScatteredSpace.of_injective embedding.injective embedding.continuous,
    fun _ ↦ scatteredSpace_iff_exists_isolated.mpr fun A ha ↦ ?_⟩
  by_cases h : A ⊆ range root
  · exact ScatteredSpace.exists_isolated_of_isEmbedding embedding.isEmbedding h ha
  obtain ⟨p, hp, hnot⟩ := not_subset.mp h
  exact ⟨_, hp, _, (outside p hnot).mem_nhds rfl, inter_subset_left⟩

/-- Cantor copies must stay inside the original copy. -/
theorem cantor_iff : ContainsCantorSet (Space X) ↔ ContainsCantorSet X :=
  ContainsCantorSet.iff_isolated_complement embedding.isEmbedding outside

omit [TopologicalSpace X] in
private theorem singletons_injective (x : X) :
    Function.Injective (fun r : ℝ ↦ ({leaf (label.symm (x, r))} : Set (Space X))) := by
  intro r s h
  have e := OnePoint.coe_injective (congrArg tag (singleton_injective h))
  exact congrArg Prod.snd (label.symm.injective e)

variable [Nonempty X]

/-- A single row supplies uncountably many pairwise disjoint nonempty open sets. -/
theorem not_ccc : ¬ ∀ S : Set (Set (Space X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  have hc := h (range fun r : ℝ ↦ ({leaf (label.symm (x, r))} : Set (Space X)))
    (forall_mem_range.mpr fun _ ↦ ⟨(clopen_leaf _).isOpen, singleton_nonempty _⟩)
    (by
      rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hrs
      exact disjoint_singleton.mpr fun he ↦ hrs (congrArg singleton he))
  exact not_countable_univ (by simpa using hc.preimage (singletons_injective x))

/-- Every leaf singleton is clopen. -/
theorem not_countablyManyClopenSets : ¬ CountablyManyClopenSets (Space X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  let f : ℝ → {U : Set (Space X) | IsClopen U} :=
    fun r ↦ ⟨_, clopen_leaf (label.symm (x, r))⟩
  have hi : Function.Injective f := fun _ _ he ↦ singletons_injective x (congrArg Subtype.val he)
  exact not_countable hi.countable

end TopologyByExample.UncountableDuplicate
