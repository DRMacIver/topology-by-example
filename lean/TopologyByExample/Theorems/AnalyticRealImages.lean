/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactlyAnalyticImages
public import TopologyByExample.Theorems.FunctionallyCountableScattered
public import TopologyByExample.Theorems.SigmaCompactCozero

/-!
# Real images of scattered and σ-discrete K-analytic spaces

Functional countability can be tested on compact subspaces in any K-analytic space.
Both scatteredness and σ-discreteness pass to the pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CompactlyAnalytic

variable {X : Type*} [TopologicalSpace X]

/-- Compact subspaces suffice to detect an uncountable real image. -/
theorem of_functionallyCountable_compacts (h : CompactlyAnalytic X)
    (hc : ∀ K : Set X, IsCompact K → FunctionallyCountable K) : FunctionallyCountable X := by
  intro f hf
  by_contra hu
  obtain ⟨K, hk, hK⟩ := h.uncountable_compact_image hf hu
  apply hK
  simpa only [range_comp, Subtype.range_coe] using
    hc K hk (f ∘ Subtype.val) (hf.comp continuous_subtypeVal)

/-- Real images of scattered K-analytic spaces are countable. -/
theorem functionallyCountable_of_scattered (h : CompactlyAnalytic X) [ScatteredSpace X] :
    FunctionallyCountable X := by
  refine h.of_functionallyCountable_compacts fun K hk ↦ ?_
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : ScatteredSpace K := ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact FunctionallyCountable.of_sigmaCompact_scattered

/-- Real images of σ-discrete K-analytic spaces are countable. -/
theorem functionallyCountable_of_sigmaDiscrete (h : CompactlyAnalytic X) [SigmaDiscreteSpace X] :
    FunctionallyCountable X := by
  refine h.of_functionallyCountable_compacts fun K hk ↦ ?_
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : SigmaDiscreteSpace K := SigmaDiscreteSpace.of_injective continuous_subtypeVal
    Subtype.val_injective
  exact FunctionallyCountable.of_sigmaCompact_sigmaDiscrete

end TopologyByExample.CompactlyAnalytic
