/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableClopenBumps
import TopologyByExample.Theorems.QuotientCoverTests
import TopologyByExample.Theorems.SigmaDiscreteCompact
import Mathlib.Tactic.TypeStar

/-!
# Compactness from clopen neighbourhoods and countably compact point closures

Suppose a σ-discrete pseudonormal space is weakly locally compact or core compact,
and its locally constant maps to the natural numbers have finite range.
Countable compactness of each point closure makes the space compact. Pass to the
Kolmogorov quotient, where each point specialises to a closed point, to turn
limit point compactness into countable compactness. Both countable metacompactness
and local relative compactness supply the condition on point closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PseudonormalSpace

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X] [PseudonormalSpace X] [SigmaDiscreteSpace X]

/-- Countably compact point closures give closed specialisations in the Kolmogorov
quotient. The finite image test gives limit point compactness of that quotient. -/
theorem compact_of_sigmaDiscrete_point_closures
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X)
    (hc : ∀ x : X, IsCountablyCompact (closure ({x} : Set X)))
    (hf : ∀ f : X → ℕ, IsLocallyConstant f → (range f).Finite) : CompactSpace X := by
  have : PseudonormalSpace (SeparationQuotient X) := quotient_of_sigmaDiscrete
  have : SigmaDiscreteSpace (SeparationQuotient X) :=
    SigmaDiscreteSpace.of_injective continuous_mkSection mkSection_injective
  have hs (z : SeparationQuotient X) :
      ∃ y ∈ closure {z}, IsClosed ({y} : Set _) ∨ y ∈ (∅ : Set _) := by
    have h : IsCountablyCompact (closure {z}) := by
      obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
      rw [← image_singleton, ← SeparationQuotient.image_mk_closure]
      exact (hc x).image SeparationQuotient.continuous_mk
    have : CountablyCompactSpace (closure {z}) := isCountablyCompact_iff_countablyCompactSpace.mp h
    have : SigmaDiscreteSpace (closure {z}) :=
      SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
    obtain ⟨y, hy, hm⟩ := closedPoint_of_compact_closure_singleton z
      (isCompact_iff_compactSpace.mpr SigmaDiscreteSpace.compact_of_countablyCompact)
    exact ⟨y, hy, .inl hm⟩
  have hq := hl.imp weaklyLocallyCompactSpace_iff.mpr QuotientCoverTests.coreCompact_iff.mpr
  have ht (f : SeparationQuotient X → ℕ) (h : IsLocallyConstant f) : (range f).Finite := by
    have he := hf _ (h.comp_continuous SeparationQuotient.continuous_mk)
    rwa [range_comp, SeparationQuotient.surjective_mk.range_eq, image_univ] at he
  have : CountablyCompactSpace (SeparationQuotient X) :=
    countablyCompact_of_limitPointCompact_closedPoints finite_empty hs
      (limitPointCompact_of_sigmaDiscrete_finite_range hq ht)
  exact compactSpace_iff.mp SigmaDiscreteSpace.compact_of_countablyCompact

/-- Countable metacompactness makes every singleton closure countably compact. -/
theorem compact_of_sigmaDiscrete_countablyMetacompact [CountablyMetacompactSpace X]
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X)
    (hf : ∀ f : X → ℕ, IsLocallyConstant f → (range f).Finite) : CompactSpace X :=
  compact_of_sigmaDiscrete_point_closures hl
    isCountablyCompact_closure_singleton_of_countablyMetacompact hf

/-- Local relative compactness gives both compact neighbourhoods and compact
point closures without further covering hypotheses. -/
theorem compact_of_sigmaDiscrete_locallyRelativelyCompact [LocallyRelativelyCompactSpace X]
    (hf : ∀ f : X → ℕ, IsLocallyConstant f → (range f).Finite) : CompactSpace X :=
  compact_of_sigmaDiscrete_point_closures (.inl inferInstance)
    (fun x ↦ (isCompact_closure_singleton_of_locallyRelativelyCompact x).isCountablyCompact) hf

end TopologyByExample.PseudonormalSpace
