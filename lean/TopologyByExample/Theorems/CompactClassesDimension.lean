/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DimensionSmallClasses
public import TopologyByExample.Theorems.DispersionMinimal
public import TopologyByExample.Theorems.FiniteClosedSpecialisations
public import TopologyByExample.Theorems.THalfClosedPoints
public import TopologyByExample.Theorems.VectorQuotient
public import TopologyByExample.Operators.KolmogorovQuotient

/-!
# Compact point closures from closed classes in finite dimension

Work first on the Kolmogorov quotient, where each minimal nonempty closed
set is a point. Pull back compactness of point closures by the quotient map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology SeparationQuotient

namespace TopologyByExample.TailDimension

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

theorem compact_singleton_quotient (h : CoveringDimLe X n)
    (hp : ∀ y : SeparationQuotient X, ∃ p, IsClosed ({p} : Set (SeparationQuotient X)) ∧
      p ∈ closure ({y} : Set (SeparationQuotient X))) (x : X) :
    IsCompact (closure ({x} : Set X)) := by
  rw [isInducing_mk.closure_eq_preimage_closure_image, image_singleton]
  exact isCompact_preimage_mk_iff.mpr
    (compact_singleton_of_closed_specializations (coveringDimLe_iff.mpr h) hp _)

theorem compact_singleton_half (h : CoveringDimLe X n) (hh : THalfSpace X) (x : X) :
    IsCompact (closure ({x} : Set X)) :=
  compact_singleton_of_closed_specializations h (fun y ↦ by
    obtain ⟨p, hy, hc⟩ := hh.closedPoint y
    exact ⟨p, hc, hy⟩) x

variable [CountablyMetacompactSpace X]

theorem compact_singleton_layers [CountableDimensionalSpace X]
    (h : CoveringDimLe X n) (x : X) : IsCompact (closure ({x} : Set X)) := by
  have := KolmogorovQuotient.countablyMetacompactSpace_iff.mpr
    (inferInstance : CountablyMetacompactSpace X)
  have := countableDimensional_iff.mpr (inferInstance : CountableDimensionalSpace X)
  exact compact_singleton_quotient h closedPoint_of_countablyMetacompact_countableDimensional x

theorem compact_singleton_dispersion [HasCountableDispersionSet X]
    (h : CoveringDimLe X n) (x : X) : IsCompact (closure ({x} : Set X)) := by
  have := KolmogorovQuotient.countablyMetacompactSpace_iff.mpr
    (inferInstance : CountablyMetacompactSpace X)
  have : HasCountableDispersionSet (SeparationQuotient X) := hasCountableDispersionSet_of
  exact compact_singleton_quotient h (fun y ↦ by
    obtain ⟨p, hy, hc⟩ := DispersionMinimal.closedPoint y
    exact ⟨p, hc, hy⟩) x

end TopologyByExample.TailDimension
