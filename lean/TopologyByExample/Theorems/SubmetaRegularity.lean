/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetacompactRegularity
public import TopologyByExample.Theorems.SemiregularBelowMeasurable
public import TopologyByExample.Theorems.QuotientCoverProperties
public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Operators.IndiscreteBlowUps

/-!
# Regularity from submetacompactness in R₁ spaces

Pass to the Kolmogorov quotient before using the discrete-family criterion.
The cardinal bound can be imposed on the quotient or deduced from its density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.MetacompactRegularity

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X] [CountablyParacompactSpace X]
  [SubmetacompactSpace X]

/-- With no closed discrete subspace of size continuum the discrete test is automatic. -/
theorem of_extent [T2Space X]
    (h : ¬∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) : RegularSpace X :=
  of_submetacompact (.inl fun D hc hd ↦ BelowMeasurable.two_continuum
    ((lt_of_not_ge fun he ↦ h ⟨D, hc, hd, he⟩).trans (Cardinal.cantor _)).le)

variable [R1Space X]

private theorem of_quotient (h : BelowMeasurable (SeparationQuotient X) ∨
    CountablyTightSpace (SeparationQuotient X)) : RegularSpace X := by
  have := t2Space_iff_r1Space.mpr (inferInstance : R1Space X)
  have := KolmogorovQuotient.countablyParacompactSpace_iff.mpr
    (inferInstance : CountablyParacompactSpace X)
  have := KolmogorovQuotient.submetacompactSpace_iff.mpr (inferInstance : SubmetacompactSpace X)
  exact KolmogorovQuotient.regularSpace_iff.mp (of_submetacompact (h.imp_left fun hb _ _ _ ↦
    BelowMeasurable.of_injective Subtype.val_injective hb))

/-- Countable tightness suffices for regularity. -/
theorem of_tight [h : CountablyTightSpace X] : RegularSpace X :=
  of_quotient (.inr (countablyTightSpace_iff.mpr h))

/-- Size below all measurable cardinals suffices for regularity. -/
theorem of_small [h : BelowMeasurable X] : RegularSpace X :=
  of_quotient (.inl (BelowMeasurable.of_injective
    (Function.injective_surjInv SeparationQuotient.surjective_mk) h))

/-- Density at most continuum suffices for regularity. -/
theorem of_density (h : Cardinals.density X ≤ 𝔠) : RegularSpace X := by
  have := t2Space_iff_r1Space.mpr (inferInstance : R1Space X)
  have := SemiHausdorffSpace.of_t2 (X := SeparationQuotient X)
  exact of_quotient (.inl (BelowMeasurable.of_semiHausdorff_density
    (densityAtMostContinuum_iff.mpr h)))

end TopologyByExample.MetacompactRegularity
