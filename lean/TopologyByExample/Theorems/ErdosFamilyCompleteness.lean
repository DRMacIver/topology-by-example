/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.ErdosFamily
public import TopologyByExample.Theorems.MetricRealcompactness

/-!
# Completeness, cardinality and realcompactness of Erdős stars

An Erdős star identifies the points at infinity of copies of the complete Erdős
dispersion space, one copy for each element of `I × Bool`. The metric collapse
preserves completeness for an arbitrary complete label space, with no separability
assumption on the labels. With at least continuum many labels the star has exactly
as many points as its label space, and when the labels have cardinality below every
measurable cardinal the star is realcompact.

## Main results

* `ErdosFamily.completeSpace`: the star over a complete label space is complete.
* `ErdosFamily.isCompletelyMetrizableSpace_of_completeSpace`: hence completely metrizable.
* `ErdosFamily.mk_eq`: `#(ErdosFamily.Space I) = #I` when `𝔠 ≤ #I`.
* `ErdosFamily.realcompactSpace`: the star is realcompact when `I` is below measurable.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal TopologicalSpace

namespace TopologyByExample.ErdosFamily

attribute [local instance high] boolMetric

/-- The uniformity from the complete metric used in the Erdős star. -/
local instance (priority := high) boolUniformSpace : UniformSpace Bool :=
  boolMetric.toUniformSpace

local instance : CompleteSpace Bool := complete_completelyMetrizableMetric _

variable (I : Type) [MetricSpace I] [CompleteSpace I] [Nonempty I]

/-- Identifying the entire fibre over infinity preserves metric completeness. -/
theorem completeSpace : CompleteSpace (Space I) :=
  ClosedSetMetricCollapse.completeSpace (locus I)
    ⟨(CompleteErdosInfinity.point, Classical.arbitrary I, false), rfl⟩

/-- The star over a complete label space is completely metrizable. -/
theorem isCompletelyMetrizableSpace_of_completeSpace : IsCompletelyMetrizableSpace (Space I) := by
  let : CompleteSpace (Space I) := completeSpace I
  infer_instance

omit [CompleteSpace I] [Nonempty I] in
/-- The star has at most as many points as `I × Bool × 𝔠`. -/
theorem mk_le : #(Space I) ≤ #I * 2 * 𝔠 := by
  let f : (I × Bool) × CompleteErdosInfinity → Space I := fun p ↦ branch p.1 p.2
  have hf : Function.Surjective f := by
    intro y
    obtain ⟨z, x, h⟩ := exists_branch y
    exact ⟨(z, x), h⟩
  have he : #CompleteErdosInfinity = 𝔠 := CompleteErdosInfinity.cardinalityContinuum
  refine (mk_le_of_surjective hf).trans_eq ?_
  simp [mk_prod, he]

/-- With at least continuum many labels, a star has the cardinality of its label space. -/
theorem mk_eq (hI : 𝔠 ≤ #I) : #(Space I) = #I := by
  refine le_antisymm ?_ (mk_le_of_injective (closed_label (X := I)).injective)
  have hi := aleph0_le_continuum.trans hI
  refine (mk_le I).trans ?_
  have hi' : #I * 2 ≤ #I :=
    (mul_le_mul' le_rfl (ofNat_le_aleph0.trans hi)).trans_eq (mul_eq_self hi)
  exact (mul_le_mul' hi' hI).trans_eq (mul_eq_self hi)

/-- An Erdős star over a complete label space of cardinality below every measurable
cardinal is realcompact. -/
theorem realcompactSpace (hI : BelowMeasurable I) : RealcompactSpace (Space I) := by
  have := isCompletelyMetrizableSpace_of_completeSpace I
  have := metrizableSpace_of_isCompletelyMetrizableSpace (X := Space I)
  refine realcompactSpace_of_metrizable_of_belowMeasurable ?_
  by_cases hc : 𝔠 ≤ #I
  · exact BelowMeasurable.of_le (mk_eq I hc).le hI
  · refine BelowMeasurable.two_continuum ?_
    push Not at hc
    have hle : #I * 2 * 𝔠 ≤ 𝔠 := by
      have h2 : #I * 2 ≤ 𝔠 :=
        (mul_le_mul' hc.le ofNat_le_aleph0).trans
          ((mul_le_mul' le_rfl aleph0_le_continuum).trans_eq (mul_eq_self aleph0_le_continuum))
      exact (mul_le_mul' h2 le_rfl).trans_eq (mul_eq_self aleph0_le_continuum)
    exact ((mk_le I).trans hle).trans (cantor 𝔠).le

end TopologyByExample.ErdosFamily
