/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TinyBundle007
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.DiscreteCoversSize
public import TopologyByExample.Theorems.LocalCountability
import Mathlib.Tactic.TypeStar

/-!
# Neighbourhoods in spaces with discrete covers

Countable networks and Lindelöf neighbourhoods bound the size of the
corresponding discrete layers. In a Ψ-space, the added points form
one closed discrete layer and the other layers can be singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- On σ-discrete spaces, neighbourhoods with a countable network are countable. -/
theorem SigmaDiscreteSpace.locallyCountable [SigmaDiscreteSpace X]
    [h : LocallyCountableNetwork X] : LocallyCountableSpace X := by
  constructor
  intro x
  obtain ⟨S, hs, hn⟩ := h.out x
  have : HereditarilyLindelofSpace S := CountableNetwork.hereditarilyLindelof
  have : CountableSpread S := countableSpread_of_hereditarilyLindelof
  have : SigmaDiscreteSpace S := of_injective continuous_subtypeVal Subtype.val_injective
  exact ⟨S, hs, countable⟩

/-- On σ-closed-discrete spaces, Lindelöf neighbourhoods are countable. -/
theorem SigmaClosedDiscreteSpace.locallyCountable [SigmaClosedDiscreteSpace X]
    [h : LocallyLindelofSpace X] : LocallyCountableSpace X := by
  constructor
  intro x
  obtain ⟨S, hs, hl⟩ := h.out x
  have := isLindelof_iff_lindelofSpace.mp hl
  have : SigmaClosedDiscreteSpace S := of_injective continuous_subtypeVal Subtype.val_injective
  exact ⟨S, hs, countable countableExtent_of_lindelofSpace⟩

/-- When compact sets are countable, σ-compact neighbourhoods are countable too. -/
theorem CompactSetsCountable.locallyCountable [h : LocallySigmaCompactSpace X]
    (hc : CompactSetsCountable X) : LocallyCountableSpace X := by
  constructor
  intro x
  obtain ⟨S, hs, hk⟩ := h.out x
  have := isSigmaCompact_iff_sigmaCompactSpace.mp hk
  exact ⟨S, hs, countable_of_sigmaCompact
    (hc.of_injective continuous_subtypeVal Subtype.val_injective)⟩

/-- The added points of a Ψ-space and the natural number singletons form a
countable closed discrete cover. -/
theorem PsiSpace.sigmaClosedDiscrete {𝒜 : Set (Set ℕ)} : SigmaClosedDiscreteSpace (PsiSpace 𝒜) := by
  let A : ℕ → Set (PsiSpace 𝒜)
    | 0 => addedPoints
    | n + 1 => {nat n}
  refine ⟨A, eq_univ_of_forall ?_, ?_⟩
  · rintro (n | a)
    · exact mem_iUnion.mpr ⟨n + 1, rfl⟩
    exact mem_iUnion.mpr ⟨0, a, rfl⟩
  rintro (_ | n)
  · exact ⟨isClosed_addedPoints, isDiscrete_iff_discreteTopology.mpr discreteTopology_addedPoints⟩
  exact ⟨isClosed_singleton, subsingleton_singleton.isDiscrete⟩

end TopologyByExample
