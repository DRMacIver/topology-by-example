/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216
import TopologyByExample.OpenProblems.Resolved.EberleinThin
import TopologyByExample.OpenProblems.Resolved.EberleinLuzin

/-!
# Zero-dimensional subspaces of Eberlein compacta: both answers are consistent

Under `MA(ℵ₁)` every nonmetrizable Eberlein compactum contains a closed zero-dimensional
nonmetrizable subspace. Under the continuum hypothesis there is a Luzin subset of the unit interval,
and the interval with an isolated point attached over every point of the Luzin set is an Eberlein
compactum of weight `ℵ₁` all of whose closed zero-dimensional subspaces are metrizable.

The second example, and the questions, are from W. Marciszewski, *On two problems concerning
Eberlein compacta*, arXiv:2103.03153 (Example 4.7, Corollary 4.8 and Problem 4.17).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.EberleinSubspaces

open SetTheory

/-- `MA(ℵ₁)` implies the statement of TBE-OP-1799. -/
theorem op1799_of_ma (hMA : MartinsAxiomKappa ℵ₁) :
    SpmAndArxivSurveys.MarciszewskiConsistentEberleinWeightAleph1ZeroDimSubspace := by
  intro K _ _ _ hK hw
  have hm : ¬ MetrizableSpace K := fun hm ↦ by
    let := metrizableSpaceMetric K
    have := Solutions.TbeOp3216.topWeight_le_aleph0 K
    rw [hw] at this
    exact absurd this (not_le.2 aleph0_lt_aleph_one)
  obtain ⟨L, hL, hz, hn⟩ := EberleinMartin.exists_zeroDimensional hMA hK hm
  refine ⟨L, hL, hz, le_antisymm ?_ ?_⟩
  · obtain ⟨B, hB, hc⟩ := Solutions.TbeOp3216.exists_isTopologicalBasis_mk_eq_topWeight K
    rw [← hw, ← hc]
    exact (Solutions.TbeOp3216.topWeight_le_of_isTopologicalBasis
      ((IsInducing.subtypeVal (t := L)).isTopologicalBasis hB)).trans mk_image_le
  · rw [aleph_one_le_iff]
    by_contra hlt
    obtain ⟨B, hB, hc⟩ := Solutions.TbeOp3216.exists_isTopologicalBasis_mk_eq_topWeight L
    rw [← hc, not_lt, le_aleph0_iff_set_countable] at hlt
    have := hB.secondCountableTopology hlt
    exact hn (metrizableSpace_of_t3_secondCountable L)

/-- `MA(ℵ₁)` refutes the statement of TBE-OP-1336. -/
theorem op1336_of_ma (hMA : MartinsAxiomKappa ℵ₁) :
    ¬ CompactaAndHomogeneity.MarciszewskiZfcNonmetrizableEberleinNoNonmetrizableZdClosed := by
  rintro ⟨K, _, hK, hm, h⟩
  obtain ⟨L, hL, hz, hn⟩ := EberleinMartin.exists_zeroDimensional hMA hK hm
  exact hn (h L hL hz)

/-- `MA(ℵ₁)` implies the statement of TBE-OP-3446. -/
theorem op3446_of_ma (hMA : MartinsAxiomKappa ℵ₁) :
    CompactaAndHomogeneity.MarciszewskiEberleinWeightGtAleph1ZdClosed := by
  intro K _ hK hw
  have hc : CompactSpace K := hK.out.1
  refine EberleinMartin.exists_zeroDimensional hMA hK fun hm ↦ ?_
  let := metrizableSpaceMetric K
  exact absurd ((Solutions.TbeOp3216.topWeight_le_aleph0 K).trans aleph0_lt_aleph_one.le)
    (not_le.2 hw)

/-- Under CH there is an Eberlein compactum of weight `ℵ₁` in which all closed zero-dimensional
subspaces are metrizable. -/
theorem exists_example (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ (K : Type) (_ : TopologicalSpace K), EberleinCompactSpace K ∧ topWeight K = ℵ₁ ∧
      ∀ L : Set K, IsClosed L → ZeroDimensionalSpace L → MetrizableSpace L := by
  obtain ⟨X, hX, hM⟩ := exists_luzinSet_of_ch (X := unitInterval) (fun x ↦ by
    rw [isClosed_singleton.isNowhereDense_iff]
    exact interior_singleton x) hCH
  refine ⟨EberleinLuzin.Dup X, inferInstance, EberleinLuzin.eberlein, le_antisymm ?_ ?_,
    fun L hL hz ↦ EberleinLuzin.metrizable_of_zeroDimensional (fun M hM' ↦ hM M hM'.isMeagre)
      hL hz⟩
  · refine EberleinLuzin.topWeight_le aleph0_lt_aleph_one.le ?_
    rw [← hCH, ← mk_Icc_real (show (0 : ℝ) < 1 by norm_num)]
    exact mk_set_le X
  · refine le_trans ?_ EberleinLuzin.mk_le_topWeight
    rw [aleph_one_le_iff, ← not_le, le_aleph0_iff_set_countable]
    exact hX

/-- CH refutes the statement of TBE-OP-1799. -/
theorem op1799_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ SpmAndArxivSurveys.MarciszewskiConsistentEberleinWeightAleph1ZeroDimSubspace := by
  intro h
  obtain ⟨K, _, hK, hw, hL⟩ := exists_example hCH
  have : CompactSpace K := hK.out.1
  have : T2Space K := hK.out.2.1
  obtain ⟨F, hF, hz, hwF⟩ := h K hK hw
  have := hL F hF hz
  have hc : CompactSpace F := isCompact_iff_compactSpace.1 hF.isCompact
  let := metrizableSpaceMetric F
  exact absurd (hwF ▸ Solutions.TbeOp3216.topWeight_le_aleph0 F) (not_le.2 aleph0_lt_aleph_one)

/-- CH implies the statement of TBE-OP-1336. -/
theorem op1336_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    CompactaAndHomogeneity.MarciszewskiZfcNonmetrizableEberleinNoNonmetrizableZdClosed := by
  obtain ⟨K, _, hK, hw, hL⟩ := exists_example hCH
  have : CompactSpace K := hK.out.1
  refine ⟨K, _, hK, fun hm ↦ ?_, hL⟩
  let := metrizableSpaceMetric K
  exact absurd (hw ▸ Solutions.TbeOp3216.topWeight_le_aleph0 K) (not_le.2 aleph0_lt_aleph_one)

end TopologyByExample.OpenProblems.Resolved.EberleinSubspaces
