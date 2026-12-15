/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
import TopologyByExample.Theorems.BingMetrization
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.DyadicCardinalCriteria
import TopologyByExample.Theorems.FixedMore
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.PerfectCardinality

/-!
# Dyadic compacta, cardinal bounds and fixed points

Every compatible metric on a compact space is complete. This identifies TBE-OP-6717
with TBE-OP-5000, whose answer is equivalent to the failure of CH. The independence
certificates use cardinal arithmetic or cardinal characteristic sentences. The equivalences
with the topological statements hold in the ambient universe.

The Cantor cube of weight ℵ₁ embeds in every nonmetrizable dyadic compactum and
realizes the resulting cardinality bound. For the fixed-point questions, the Tychonoff
cube of weight 2^𝔠 gives a nonseparable witness of cardinality greater than 2^𝔠.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6717

open Cardinal TopologicalSpace FrontierMined Forcing

/-- On dyadic compacta the two metrizability requirements agree. -/
theorem iff_row5000 :
    Curated100Frontier6717 ↔
      CompactHausdorffRowMUA3x005NotMetrizableAndNotContainsBetaNatAndDyadic := by
  constructor
  · rintro ⟨X, t, hd, hn, hb⟩
    have : CompactSpace X := hd.out.1
    refine ⟨X, t, this, hb, hd, ?_, hd.out.2.1⟩
    intro hm
    exact hn isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  · rintro ⟨X, t, -, hb, hd, hn, -⟩
    exact ⟨X, t, hd, fun _ ↦ hn inferInstance, hb⟩

/-- A dyadic compactum omitting βℕ can fail complete metrizability exactly when CH fails. -/
theorem iff6717 : Curated100Frontier6717 ↔ ¬Cardinal.continuum.{0} = Cardinal.aleph 1 := by
  constructor
  · rintro ⟨X, t, hd, hn, hb⟩ hCH
    have : CompactSpace X := hd.out.1
    refine hb (CompactHausdorff.containsBetaNat_of_dyadic_of_ch hCH fun hm ↦ hn ?_)
    exact isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  · intro h
    have := CantorCubeOmegaOne.dyadicSpace
    exact ⟨CantorCubeOmegaOne.Space, inferInstance, this,
      fun _ ↦ CantorCubeOmegaOne.not_metrizableSpace inferInstance,
      CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch h⟩

/-- Independence of TBE-OP-6717 via the negation of the CH sentence. -/
def op6717 : IndependentOfZFC Curated100Frontier6717 :=
  chIndependentOfZFC.neg.congr iff6717.symm

private theorem continuum_le_two_pow_aleph_one : continuum.{0} ≤ (2 : Cardinal) ^ aleph 1 := by
  rw [← two_power_aleph0]
  exact power_le_power_left (by norm_num) aleph0_lt_aleph_one.le

/-- Every dyadic space of cardinality less than the continuum is first countable. -/
theorem op6836 : ¬Curated100Frontier6836 := by
  rintro ⟨X, t, hlt, hd, hn⟩
  exact hlt.not_ge (continuum_le_two_pow_aleph_one.trans
    (CompactHausdorff.two_pow_aleph_one_le_mk_of_dyadic hn))

/-- The Cantor cube of weight ℵ₁ attains the lower bound for TBE-OP-6843. -/
theorem iff6843 :
    Curated100Frontier6843 ↔ (2 : Cardinal.{0}) ^ aleph 1 = continuum := by
  constructor
  · rintro ⟨X, t, hcard, hd, hn⟩
    exact le_antisymm ((CompactHausdorff.two_pow_aleph_one_le_mk_of_dyadic hn).trans_eq hcard)
      continuum_le_two_pow_aleph_one
  · intro h
    have := CantorCubeOmegaOne.dyadicSpace
    refine ⟨CantorCubeOmegaOne.Space, inferInstance, CantorCubeOmegaOne.mk_space.trans h, this, ?_⟩
    intro hfc
    exact CantorCubeOmegaOne.not_metrizableSpace CompactHausdorff.dyadic_firstCountable_metrizable

/-- Independence of TBE-OP-6843 via the sentence asserting 2^ℵ₁ = 𝔠. -/
def op6843 : IndependentOfZFC Curated100Frontier6843 :=
  powerAleph1EqContinuumIndependentOfZFC.congr iff6843.symm

/-- For dyadic compacta first countability is equivalent to having a σ-locally finite base. -/
theorem iff6997_row5004 :
    Curated100Frontier6997 ↔
      CompactHausdorffRowMUA3x009NotFirstCountableAndSequentiallyCompactAndDyadic := by
  constructor
  · rintro ⟨X, t, hd, hs, hn⟩
    have hc : CompactSpace X := hd.out.1
    have ht : T2Space X := hd.out.2.1
    refine ⟨X, t, hc, hd, ?_, hs, ht⟩
    intro hfc
    exact hn (metrizableSpace_iff_sigmaLocallyFiniteBase.mp
      CompactHausdorff.dyadic_firstCountable_metrizable)
  · rintro ⟨X, t, hc, hd, hn, hs, ht⟩
    refine ⟨X, t, hd, hs, ?_⟩
    intro hb
    have := metrizableSpace_iff_sigmaLocallyFiniteBase.mpr hb
    exact hn inferInstance

/-- The sequential compactness question is determined by the splitting number. -/
theorem iff6997 : Curated100Frontier6997 ↔ ¬CardinalCharacteristics.splittingNumber = aleph 1 := by
  constructor
  · rintro ⟨X, t, hd, hs, hn⟩ he
    refine CompactHausdorff.not_seqCompactSpace_of_dyadic_of_splittingNumber_eq he
      (fun hm ↦ hn (metrizableSpace_iff_sigmaLocallyFiniteBase.mp hm)) hs
  · intro h
    have := CantorCubeOmegaOne.dyadicSpace
    refine ⟨CantorCubeOmegaOne.Space, inferInstance, this,
      CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one h, fun hb ↦ ?_⟩
    have := metrizableSpace_iff_sigmaLocallyFiniteBase.mpr hb
    exact CantorCubeOmegaOne.not_metrizableSpace inferInstance

/-- Independence of TBE-OP-6997 via the negation of the sentence asserting 𝔰 = ℵ₁. -/
def op6997 : IndependentOfZFC Curated100Frontier6997 :=
  splittingNumberEqAleph1IndependentOfZFC.neg.congr iff6997.symm

/-- A dyadic compactum of size below the continuum must be sequentially compact. -/
theorem op7607 : ¬Curated100Frontier7607 := by
  rintro ⟨X, t, hlt, hd, hn⟩
  have : CompactSpace X := hd.out.1
  have : T2Space X := hd.out.2.1
  exact hlt.not_ge (continuum_le_two_pow_aleph_one.trans
    (CompactHausdorff.two_pow_aleph_one_le_mk_of_compact_t2_not_seqCompact hn))

/-- A nonempty dense-in-itself subset forces a compact Hausdorff space to have size at least 𝔠. -/
theorem op8973 : ¬Curated100Frontier8973 := by
  rintro ⟨X, t, hlt, hd, hn⟩
  have : CompactSpace X := hd.out.1
  have : T2Space X := hd.out.2.1
  apply hn
  refine ⟨fun S hS ↦ ?_⟩
  by_contra hne
  exact hlt.not_ge (CardinalFunctions.PerfectCardinality.continuum_le_cardinal
    ⟨closure S, hS.perfect_closure, (Set.ne_empty_iff_nonempty.mp hne).closure⟩)

/-- The Tychonoff cube of weight 2^𝔠 has the fixed-point property and more than 2^𝔠 points. -/
theorem op9023 : Curated100Frontier9023 := by
  refine ⟨TychonoffCubeTwoToC.Space, inferInstance, TychonoffCubeTwoToC.dyadicSpace,
    fixedPoint_cube _, ?_⟩
  change ¬ #(Set ℝ → unitInterval) ≤ 2 ^ continuum
  rw [mk_arrow, lift_id, lift_id, mk_set, mk_real, mk_unitInterval]
  have h : 2 ≤ continuum.{0} := mk_bool.ge.trans (mk_le_aleph0.trans aleph0_lt_continuum.le)
  exact not_le_of_gt ((cantor _).trans_le (power_le_power_right h))

/-- The same cube is nonseparable because its weight exceeds the continuum. -/
theorem op10669 : Curated100Frontier10669 := by
  refine ⟨TychonoffCubeTwoToC.Space, inferInstance, TychonoffCubeTwoToC.dyadicSpace,
    fixedPoint_cube _, ?_⟩
  intro hsep
  exact TychonoffCubeTwoToC.not_weightAtMostContinuum
    CompactHausdorff.separable_regular_weightAtMostContinuum

end TopologyByExample.OpenProblems.Solutions.TbeOp6717
