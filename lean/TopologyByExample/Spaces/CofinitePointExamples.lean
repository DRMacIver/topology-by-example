/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Theorems.Category

/-!
# Countable compact core-compact spaces without local compactness

Adjoin a cofinite point to the countable branch space and to its Alexandroff
duplicate. Both spaces are compact, but only the second is Baire.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample.CountableCoreExample

/-- The extension of the duplicate has two distinct points. -/
theorem duplicate_extension_nontrivial :
    Nontrivial (CofinitePoint (AlexandroffDuplicate Point)) := by
  have : Nonempty (AlexandroffDuplicate Point) := AlexandroffDuplicate.nonempty
  infer_instance

private theorem not_baire : ¬ BaireSpace Point := by
  intro h
  have hi : HasIsolatedPoint Point :=
    hasIsolatedPoint_of_countable_of_not_isMeagre_univ not_isMeagre_univ_of_baireSpace
  obtain ⟨x, hx⟩ := hi.exists_isOpen_singleton
  have he := interior_eq_empty (isCompact_singleton (x := x))
  rw [hx.interior_eq] at he
  exact (Set.singleton_nonempty _).ne_empty he

/-- The cofinite point over the branch space gives a non-Baire example. -/
theorem exists_compact_nonbaire : ∃ X : Type, ∃ _ : TopologicalSpace X,
    Countable X ∧ T1Space X ∧ CompactSpace X ∧ CoreCompactSpace X ∧
    ¬ LocallyCompactSpace X ∧ ¬ CoherentSpace X ∧ ¬ FirstCountableTopology X ∧ ¬ BaireSpace X :=
  ⟨CofinitePoint Point, inferInstance, inferInstance, CofinitePoint.t1Space_iff.mpr inferInstance,
    CofinitePoint.compactSpace, CofinitePoint.coreCompactSpace_iff.mpr inferInstance,
    fun h ↦ not_locallyCompactSpace (CofinitePoint.locallyCompactSpace_iff.mp h),
    fun h ↦ not_coherentSpace (CofinitePoint.reflectCoherentSpace h),
    fun h ↦ not_firstCountableTopology (CofinitePoint.reflectFirstCountable h),
    fun h ↦ not_baire (CofinitePoint.baireSpace_iff.mp h)⟩

/-- The cofinite point over the duplicate gives a Baire example. -/
theorem exists_compact_baire : ∃ X : Type, ∃ _ : TopologicalSpace X,
    Countable X ∧ T1Space X ∧ CompactSpace X ∧ CoreCompactSpace X ∧
    ¬ LocallyCompactSpace X ∧ ¬ CoherentSpace X ∧ ¬ FirstCountableTopology X ∧ BaireSpace X := by
  obtain ⟨X, t, hc, ht, hb, hcc, hl, _, hn, hf⟩ := exists_baire_counterexample
  exact ⟨CofinitePoint X, inferInstance, inferInstance, CofinitePoint.t1Space_iff.mpr ht,
    CofinitePoint.compactSpace, CofinitePoint.coreCompactSpace_iff.mpr hcc,
    fun h ↦ hl (CofinitePoint.locallyCompactSpace_iff.mp h),
    fun h ↦ hn (CofinitePoint.reflectCoherentSpace h),
    fun h ↦ hf (CofinitePoint.reflectFirstCountable h), CofinitePoint.baireSpace_iff.mpr hb⟩

end TopologyByExample.CountableCoreExample
