/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.SmallClasses

/-!
# Cardinality bound for spaces of weight at most `𝔠` with a countable dispersion set

The Kolmogorov quotient has weight at most `𝔠` and is `T₀`, so it has cardinality at most
`2^𝔠`. A countable dispersion set forces every indiscrete fibre of the Kolmogorov quotient
to be countable, so the whole space has cardinality at most `2^𝔠`.

Extracted from `TopologyByExample.OpenProblems.Solutions.WeightFibres` (written by Codex
under the direction of Evgenii Pavlov) by Gemini (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample

/-- A space of weight at most `𝔠` with a countable dispersion set has cardinality at most
`2^𝔠`. -/
theorem cardinalityAtMostTwoToContinuum_of_weightAtMostContinuum_of_hasCountableDispersionSet
    {X : Type*} [TopologicalSpace X] [hw : WeightAtMostContinuum X]
    [h : HasCountableDispersionSet X] : #X ≤ 2 ^ 𝔠 := by
  let q : X → SeparationQuotient X := SeparationQuotient.mk
  obtain ⟨S, hs, hd⟩ := h.exists_set
  have hf : ∀ y, (q ⁻¹' ({y} : Set (SeparationQuotient X))).Countable := by
    intro y
    let F := q ⁻¹' ({y} : Set (SeparationQuotient X))
    have ht : (F \ S).Subsingleton := by
      apply hd _ (sdiff_subset_compl _ _)
      intro U V hu _ _ hU hV
      obtain ⟨a, ha, hua⟩ := hU
      obtain ⟨b, hb, hvb⟩ := hV
      have hq : Inseparable a b := SeparationQuotient.mk_eq_mk.mp
        ((show q a = y from ha.1).trans (show q b = y from hb.1).symm)
      exact ⟨b, hb, (hq.mem_open_iff hu).mp hua, hvb⟩
    exact (ht.countable.union hs).mono fun x hx ↦
      or_iff_not_imp_right.mpr fun h' ↦ ⟨hx, h'⟩
  obtain ⟨B, hb, hBs⟩ := hw.out
  have : WeightAtMostContinuum (SeparationQuotient X) :=
    ⟨Set.image q '' B, SeparationQuotient.isOpenQuotientMap_mk.isTopologicalBasis hb,
      mk_image_le.trans hBs⟩
  have hn := aleph0_le_continuum.trans (cantor 𝔠).le
  have hl := CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum
    (X := SeparationQuotient X)
  exact (mk_le_mk_mul_of_mk_preimage_le q
    (fun y ↦ le_aleph0_iff_set_countable.mpr (hf y))).trans
      ((mul_le_mul' hl hn).trans_eq (mul_eq_self hn))

end TopologyByExample
