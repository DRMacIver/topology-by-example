/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Cardinals.SpacesAdvanced
import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.Compactness

/-!
# Cardinal criteria for compact Hausdorff existence questions

The Gerlits–Efimov embedding places the Cantor cube of weight ℵ₁ in every
nonmetrizable dyadic compactum. Consequently that cube already decides
whether such a space can omit βℕ or can be sequentially compact. For an extremally
disconnected compactum failing the countable chain condition, the closures of
unions of disjoint open sets impose a lower bound on the weight. The Stone–Čech
compactification of the discrete space of cardinality ℵ₁ attains this bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CardinalRowReuse

open Topology TopologicalSpace FrontierMined Forcing

/-- A nonmetrizable dyadic compactum omitting βℕ exists exactly when CH fails. -/
theorem iff5000 : CompactHausdorffRowMUA3x005NotMetrizableAndNotContainsBetaNatAndDyadic ↔
    ¬Cardinal.continuum.{0} = Cardinal.aleph 1 := by
  constructor
  · rintro ⟨X, t, hc, hn, hd, hm, ht⟩ hCH
    obtain ⟨f, hf⟩ := CompactHausdorff.dyadic_not_metrizable_contains_cantorCube_omegaOne hm
    obtain ⟨⟨g, hg⟩⟩ := CantorCubeOmegaOne.containsBetaNat_of_ch hCH
    exact hn ⟨⟨f ∘ g, hf.comp hg⟩⟩
  · intro h
    exact ⟨CantorCubeOmegaOne.Space, inferInstance, inferInstance,
      CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch h, CantorCubeOmegaOne.dyadicSpace,
      CantorCubeOmegaOne.not_metrizableSpace, inferInstance⟩

/-- Independence of TBE-OP-5000 through the CH certificate. -/
def op5000 : IndependentOfZFC
    CompactHausdorffRowMUA3x005NotMetrizableAndNotContainsBetaNatAndDyadic :=
  chIndependentOfZFC.neg.congr iff5000.symm

/-- A dyadic compactum can be sequentially compact without being first countable
exactly when the splitting number exceeds ℵ₁. -/
theorem iff5004 : CompactHausdorffRowMUA3x009NotFirstCountableAndSequentiallyCompactAndDyadic ↔
    ¬CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn, hs, ht⟩ he
    have hm : ¬MetrizableSpace X := fun _ ↦ hn inferInstance
    obtain ⟨f, hf⟩ := CompactHausdorff.dyadic_not_metrizable_contains_cantorCube_omegaOne hm
    have hcl := hf.continuous.isClosedEmbedding hf.injective
    exact CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one he
      hcl.seqCompactSpace
  · intro h
    refine ⟨CantorCubeOmegaOne.Space, inferInstance, inferInstance, CantorCubeOmegaOne.dyadicSpace,
      ?_, CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one h, inferInstance⟩
    intro hfc
    have := CantorCubeOmegaOne.dyadicSpace
    exact CantorCubeOmegaOne.not_metrizableSpace CompactHausdorff.dyadic_firstCountable_metrizable

/-- Independence of TBE-OP-5004 through the splitting number certificate. -/
def op5004 : IndependentOfZFC
    CompactHausdorffRowMUA3x009NotFirstCountableAndSequentiallyCompactAndDyadic :=
  splittingNumberEqAleph1IndependentOfZFC.neg.congr iff5004.symm

/-- An extremally disconnected compactum of weight at most 𝔠 can fail ccc exactly if
the powers of ℵ₀ and ℵ₁ agree. -/
theorem iff5007 :
    CompactHausdorffRowMUA3x012WeightAtMostCAndNotCountableChainConditionAndEH8B2163 ↔
      (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum := by
  constructor
  · rintro ⟨X, t, hc, hn, hed, ht, hw⟩
    obtain ⟨B, hB, hBc⟩ := hw.out
    apply le_antisymm
    · have hb := CompactHausdorff.two_pow_aleph_one_le_mk_finset_basis_of_compact_ed_not_ccc hB hn
      exact hb.trans ((Cardinals.mk_finset_le_max_aleph0 B).trans
        (max_le Cardinal.aleph0_lt_continuum.le hBc))
    · rw [← Cardinal.two_power_aleph0]
      exact Cardinal.power_le_power_left (by norm_num) Cardinal.aleph0_lt_aleph_one.le
  · intro h
    exact ⟨StoneCechOmegaOne.Space, inferInstance, inferInstance,
      StoneCechOmegaOne.not_countableChainCondition, StoneCechOmegaOne.extremallyDisconnected,
      inferInstance, StoneCechOmegaOne.weightAtMostContinuum_of_two_pow_aleph_one h⟩

/-- Independence of TBE-OP-5007 through the cardinal arithmetic certificate. -/
def op5007 : IndependentOfZFC
    CompactHausdorffRowMUA3x012WeightAtMostCAndNotCountableChainConditionAndEH8B2163 :=
  powerAleph1EqContinuumIndependentOfZFC.congr iff5007.symm

end TopologyByExample.OpenProblems.Solutions.CardinalRowReuse
