/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.Theorems.Condensed.LightMinimum
import TopologyByExample.OpenProblems.Resolved.SequenceWeights
import TopologyByExample.OpenProblems.Resolved.UltrafilterOperators

/-!
# The convergence number and light condensation

The catalogue invariant uses raw basis size. Every qualifying compactum
has uncountable weight, so the infinite floor in the probe invariant does
not affect the witness class. The identification is in the base universe,
where the catalogue states its invariants. Comparing witnesses places the
light minimum between the splitting number and the Grothendieck minimum.
No catalogue problem is settled here.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.CompactaAndHomogeneity

open Cardinals CondensedTopology CondensedTopology.Weight

/-- Agreement of the two classes of witness weights before taking minima. -/
theorem lightDiscreteWeights_eq :
    lightDiscreteWeights.{0} = {κ : Cardinal.{0} | ∃ (K : Type) (_ : TopologicalSpace K),
      CompactSpace K ∧ T2Space K ∧ Infinite K ∧
      ¬ HasNontrivialConvergentSequence K ∧ topWeight K = κ} := by
  ext κ
  refine exists_congr fun K ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  rw [Light.isDiscrete_iff_no_sequence]
  refine and_congr_right fun hn ↦ ?_
  have h : ℵ₀ < max ℵ₀ (topWeight K) :=
    (aleph0_lt_leastWeight ⟨_, hasProbeAtMost_weight K⟩ hn).trans_le (leastWeight_le_weight _)
  have hw : weight K = topWeight K :=
    max_eq_right ((lt_max_iff.mp h).resolve_left (lt_irrefl _)).le
  rw [hw]

/-- The catalogue's `ncs` is the minimum weight for discrete light condensation. -/
theorem minNoConvSeqWeight_eq_lightMinimum : minNoConvSeqWeight = lightMinimum := by
  rw [lightMinimum, lightDiscreteWeights_eq]

/-- The splitting number bounds the light minimum from below. -/
theorem splittingNumber_le_lightMinimum :
    CardinalCharacteristics.splittingNumber ≤ lightMinimum := by
  have h := isLeast_lightMinimum.{0}.1
  rw [lightDiscreteWeights_eq] at h
  obtain ⟨K, _, _, _, _, hn, hw⟩ := h
  exact (Resolved.SequenceWeights.splittingNumber_le_topWeight hn).trans_eq hw

/-- Comparing the two classes of compacta gives the Grothendieck upper bound. -/
theorem lightMinimum_le_minGrothendieckWeight : lightMinimum ≤ minGrothendieckWeight := by
  rw [← minNoConvSeqWeight_eq_lightMinimum]
  refine le_csInf ⟨_, Ultrafilter ℕ, inferInstance, inferInstance, inferInstance,
    Infinite.of_injective _ Ultrafilter.pure_injective,
    Resolved.BetaNatOperators.isGrothendieckCK, rfl⟩ ?_
  rintro _ ⟨K, t, hc, ht, hi, hg, rfl⟩
  exact csInf_le' ⟨K, t, hc, ht, hi, fun hs ↦ Resolved.SequenceWeights.not_grothendieck hs hg, rfl⟩

/-- βℕ supplies the continuum upper bound on the Grothendieck minimum. -/
theorem minGrothendieckWeight_le_continuum : minGrothendieckWeight ≤ 𝔠 := by
  have h : minGrothendieckWeight ≤ topWeight (Ultrafilter ℕ) :=
    csInf_le' ⟨Ultrafilter ℕ, inferInstance, inferInstance, inferInstance,
      Infinite.of_injective _ Ultrafilter.pure_injective,
      Resolved.BetaNatOperators.isGrothendieckCK, rfl⟩
  exact (h.trans (le_max_right ℵ₀ _)).trans_eq weight_betaNat

end TopologyByExample.OpenProblems.CompactaAndHomogeneity
