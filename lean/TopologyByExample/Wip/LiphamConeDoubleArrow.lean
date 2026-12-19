/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.LiphamConeSums
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Theorems.Consolidated.Sweep30Part02
import Mathlib.Tactic.TypeStar

/-!
# The cone blow-up with fibre the double arrow square

## Main results

* `LiphamConeDoubleArrow.not_metrizableSpace_of_mem`: for `0 < x < 1`, no open set of the double
  arrow square containing `((x, 1), (x, 1))` is metrizable. Such a set contains a horizontal copy
  of an open interval of the double arrow, which is separable; a separable metrizable linear order
  has only countably many points with an immediate predecessor, but the interval has uncountably
  many.
* `LiphamConeDoubleArrow.DoubleArrowSquareCone`: the cone blow-up of the planar Lipham space with
  fibre the double arrow square, row `111101100011?100000`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace LiphamConeDoubleArrow

open MetricZFC LiphamDoubled LiphamCone LiphamConeSums DoubleArrow

/-- For `0 < x < 1`, no open set of the double arrow square containing `((x, 1), (x, 1))` is
metrizable. -/
theorem not_metrizableSpace_of_mem {x : unitInterval} (hx0 : 0 < x) (hx1 : x < 1)
    (V : Set (DoubleArrow × DoubleArrow)) (hV : IsOpen V)
    (hmem : (upper x hx1, upper x hx1) ∈ V) : ¬MetrizableSpace V := by
  intro _
  obtain ⟨U₁, hU₁, U₂, hU₂, hUV⟩ := mem_nhds_prod_iff.1 (hV.mem_nhds hmem)
  obtain ⟨y, hxy, hy1⟩ := exists_between hx1
  obtain ⟨v, huv, hv⟩ := exists_Ico_subset_of_mem_nhds hU₁
    ⟨upper y hy1, upper_lt_upper.2 hxy⟩
  have hpv : x < proj v := by
    induction v using DoubleArrow.induction with
    | lower z hz => exact upper_lt_lower.1 huv
    | upper z hz => exact upper_lt_upper.1 huv
  let W := Ioo (lower x hx0) v
  have hWV : ∀ t ∈ W, (t, upper x hx1) ∈ V := fun t ht ↦
    hUV ⟨hv ⟨not_lt.1 (lower_covBy_upper.2 ht.1), ht.2⟩, mem_of_mem_nhds hU₂⟩
  let φ : W → V := fun t ↦ ⟨(t.val, upper x hx1), hWV t.val t.property⟩
  have hφ : IsEmbedding φ :=
    (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp
      ((isEmbedding_prodMkLeft (upper x hx1)).comp IsEmbedding.subtypeVal)
  have : MetrizableSpace W := hφ.metrizableSpace
  have : SeparableSpace W := isOpen_Ioo.isOpenEmbedding_subtypeVal.separableSpace
  let := metrizableSpaceMetric W
  have hc := countable_setOfPred_covBy_left (α := W)
  have hIoo : (Ioo (x : ℝ) (proj v)).Countable := by
    refine (hc.image fun w : W ↦ (proj w.val : ℝ)).mono fun r hr ↦ ?_
    have hr0 : (0 : ℝ) ≤ r := x.property.1.trans hr.1.le
    have hr1 : r ≤ 1 := hr.2.le.trans (proj v).property.2
    let z : unitInterval := ⟨r, hr0, hr1⟩
    have hxz : x < z := hr.1
    have hzv : z < proj v := hr.2
    have hz0 : 0 < z := hx0.trans hxz
    have hz1 : z < 1 := hzv.trans_le unitInterval.le_one'
    have hl : lower z hz0 ∈ W := ⟨lower_lt_lower.2 hxz, lt_of_proj_lt hzv⟩
    have hu : upper z hz1 ∈ W := ⟨lower_lt_upper.2 hxz.le, lt_of_proj_lt hzv⟩
    have hcov : lower z hz0 ⋖ upper z hz1 := lower_covBy_upper
    exact ⟨⟨upper z hz1, hu⟩, ⟨⟨lower z hz0, hl⟩, hcov.1, fun c h₁ h₂ ↦ hcov.2 h₁ h₂⟩, rfl⟩
  have := Cardinal.mk_le_aleph0_iff.2 hIoo.to_subtype
  rw [Cardinal.mk_Ioo_real hpv] at this
  exact Cardinal.aleph0_lt_continuum.not_ge this

/-- The midpoint of the unit interval. -/
def half : unitInterval := ⟨1 / 2, by norm_num, by norm_num⟩

theorem half_pos : 0 < half := show (0 : ℝ) < 1 / 2 by norm_num

theorem half_lt_one : half < 1 := show (1 / 2 : ℝ) < 1 by norm_num

theorem square_not_secondCountableTopology :
    ¬SecondCountableTopology (DoubleArrow × DoubleArrow) := fun _ ↦
  DoubleArrow.not_secondCountableTopology
    (isEmbedding_prodMkLeft (upper half half_lt_one)).secondCountableTopology

theorem square_not_perfectlyNormalSpace :
    ¬PerfectlyNormalSpace (DoubleArrow × DoubleArrow) := fun _ ↦
  OpenProblems.Solutions.Sweep30E2Constructions.doubleArrow_prod_not_completelyNormalSpace
    inferInstance

attribute [local instance] planar_infinite

/-- The cone blow-up of the planar space with fibre the double arrow square. -/
abbrev DoubleArrowSquareCone := ConeBlowUp Planar planarPoint (DoubleArrow × DoubleArrow)

namespace DoubleArrowSquareCone

theorem nontrivial : Nontrivial DoubleArrowSquareCone := inferInstance

theorem t1Space : T1Space DoubleArrowSquareCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace DoubleArrowSquareCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint DoubleArrowSquareCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space DoubleArrowSquareCone := inferInstance

theorem regularSpace : RegularSpace DoubleArrowSquareCone := inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace DoubleArrowSquareCone := inferInstance

theorem normalSpace : NormalSpace DoubleArrowSquareCone := inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace DoubleArrowSquareCone :=
  ConeBlowUp.not_perfectlyNormalSpace_of_not square_not_perfectlyNormalSpace

theorem firstCountableTopology : FirstCountableTopology DoubleArrowSquareCone :=
  ConeBlowUp.firstCountableTopology

theorem separableSpace : SeparableSpace DoubleArrowSquareCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology DoubleArrowSquareCone :=
  ConeBlowUp.not_secondCountableTopology_of_not square_not_secondCountableTopology

theorem not_metrizableSpace : ¬MetrizableSpace DoubleArrowSquareCone := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace DoubleArrowSquareCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem lindelofSpace : LindelofSpace DoubleArrowSquareCone := ConeBlowUp.lindelofSpace

theorem paracompactSpace : ParacompactSpace DoubleArrowSquareCone :=
  have := lindelofSpace
  inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet DoubleArrowSquareCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace DoubleArrowSquareCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace DoubleArrowSquareCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DoubleArrowSquareCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace DoubleArrowSquareCone :=
  ConeBlowUp.not_homogeneousSpace (d := (upper half half_lt_one, upper half half_lt_one))
    (not_metrizableSpace_of_mem half_pos half_lt_one)

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace DoubleArrowSquareCone :=
  ConeBlowUp.not_countableDenseHomogeneousSpace
    (d := (upper half half_lt_one, upper half half_lt_one))
    (not_metrizableSpace_of_mem half_pos half_lt_one)

end DoubleArrowSquareCone

end LiphamConeDoubleArrow

end TopologyByExample
