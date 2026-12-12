/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Spaces.CountableCoreProfile

/-!
# The Alexandroff duplicate of the countable branch space

The duplicate gives a countable T₁ Baire space that is core-compact but fails
even weak local compactness. It is neither coherent nor first countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample.CountableCoreExample

open AlexandroffDuplicate

/-- A countable T₁ Baire witness to the failure of core compactness to imply
local compactness, even in its weak form. -/
theorem exists_baire_counterexample : ∃ X : Type, ∃ _ : TopologicalSpace X,
    Countable X ∧ T1Space X ∧ BaireSpace X ∧ CoreCompactSpace X ∧
    ¬ LocallyCompactSpace X ∧ ¬ WeaklyLocallyCompactSpace X ∧ ¬ CoherentSpace X ∧
    ¬ FirstCountableTopology X :=
  ⟨AlexandroffDuplicate Point, inferInstance, AlexandroffDuplicate.countable_iff.mpr inferInstance,
    AlexandroffDuplicate.t1Space_iff.mpr inferInstance, AlexandroffDuplicate.baireSpace,
    AlexandroffDuplicate.coreCompactSpace_iff.mpr inferInstance,
    fun h ↦ not_locallyCompactSpace (AlexandroffDuplicate.locallyCompactSpace_iff.mp h),
    fun h ↦ not_weaklyLocallyCompactSpace (AlexandroffDuplicate.weaklyLocallyCompactSpace_iff.mp h),
    fun h ↦ not_coherentSpace (reflectCoherentSpace h),
    fun h ↦ not_firstCountableTopology (reflectFirstCountableTopology h)⟩

end TopologyByExample.CountableCoreExample
