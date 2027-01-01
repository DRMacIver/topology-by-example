/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactTests.DiagonalDoubled
public import TopologyByExample.Theorems.CompactTests.DoubledPointExamples
public import TopologyByExample.Theorems.CompactTests.ProbeWeightExamples
import TopologyByExample.Cardinals.StandardOrdinals
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactTests.ProbeWeightMaps

/-!
# Comparing infinite-image and diagonal probe weights

Doubling a point preserves the infinite-image threshold. At the doubled endpoint
of [0, ω₁] the two thresholds are ℵ₀ and ℵ₁ respectively, while at a doubled free
ultrafilter in βℕ both are the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Cardinal Topology
open scoped OnePoint

namespace TopologyByExample.CondensedTopology.Weight

open Cardinals Cardinals.Standard Charts WithOrigins

universe u

/-- Doubling a point leaves the infinite-image threshold unchanged. The projection
has finite fibres, and either sheet gives an injection. -/
theorem hasProbeAtMost_doubled_iff {X : Type u} [TopologicalSpace X] (p : X)
    {κ : Cardinal.{u}} : HasProbeAtMost (WithOrigins X p Bool) κ ↔ HasProbeAtMost X κ := by
  constructor
  · intro h
    refine h.map_of_finite_fibres continuous_proj fun y ↦ ?_
    refine (finite_range fun i : Bool ↦ (mk y i : WithOrigins X p Bool)).subset ?_
    intro q hq
    obtain ⟨x, i, rfl⟩ := exists_mk q
    change x = y at hq
    exact ⟨i, by rw [hq]⟩
  · exact fun h ↦ h.map_of_injective (continuous_chart false) (chart_injective false)

/-- The two sheets witness the failure of the closed diagonal test. -/
theorem hasDiagonalProbe_doubledEndpoint : HasDiagonalProbe OmegaOnePlusOneDoubledEndpoint :=
  ⟨_, hasDiagonalProbeAtMost_doubled (∞ : OnePoint OmegaOne)⟩

/-- At the doubled endpoint no countable-weight probe detects a nonclosed diagonal,
while [0, ω₁] itself suffices. -/
theorem leastDiagonalWeight_doubledEndpoint :
    leastDiagonalWeight hasDiagonalProbe_doubledEndpoint = ℵ₁ := by
  have := OmegaOnePlusOneDoubledEndpoint.uniqueSequentialLimitsSpace
  exact le_antisymm (((hasDiagonalProbeAtMost_iff hasDiagonalProbe_doubledEndpoint).mp
    (hasDiagonalProbeAtMost_doubled (∞ : OnePoint OmegaOne))).trans weight_omegaOnePlusOne)
    (aleph_one_le_leastDiagonalWeight _)

/-- The compact ordinal interval used as a source has exactly the minimum weight. -/
theorem weight_omegaOnePlusOne_eq : weight (OnePoint OmegaOne) = ℵ₁ := by
  refine le_antisymm weight_omegaOnePlusOne ?_
  rw [← leastDiagonalWeight_doubledEndpoint]
  exact (hasDiagonalProbeAtMost_iff hasDiagonalProbe_doubledEndpoint).mp
    (hasDiagonalProbeAtMost_doubled (∞ : OnePoint OmegaOne))

/-- The embedded countable ordinals already contain an injective convergent sequence. -/
theorem leastWeight_doubledEndpoint :
    leastWeight hasDiagonalProbe_doubledEndpoint.hasProbe = ℵ₀ := by
  rw [leastWeight_eq_aleph0_iff, ← hasProbeAtMost_aleph0_iff]
  have hm : HasProbeAtMost OmegaOne ℵ₀ := hasProbeAtMost_aleph0_iff.mpr
    (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence
      (not_finite_iff_infinite.mpr inferInstance))
  exact hm.map_of_injective OmegaOnePlusOneDoubledEndpoint.isOpenEmbedding_embed.continuous
    OmegaOnePlusOneDoubledEndpoint.isOpenEmbedding_embed.injective

/-- The two sheets of βℕ witness the failure of the diagonal test. -/
theorem hasDiagonalProbe_doubleUltrafilter : HasDiagonalProbe DoubleUltrafilter.Space :=
  ⟨_, Ultrafilter ℕ, inferInstance, inferInstance, inferInstance, le_rfl,
    sheet DoubleUltrafilter.point false, sheet DoubleUltrafilter.point true,
    not_isClosed_doubleUltrafilter⟩

/-- As for βℕ, an infinite image in the doubled ultrafilter requires weight continuum. -/
theorem leastWeight_doubleUltrafilter :
    leastWeight hasDiagonalProbe_doubleUltrafilter.hasProbe = 𝔠 := by
  refine le_antisymm (leastWeight_le_continuum _) ?_
  exact hasProbeAtMost_betaNat_iff.mp ((hasProbeAtMost_doubled_iff DoubleUltrafilter.point).mp
    (isLeast_leastWeight hasDiagonalProbe_doubleUltrafilter.hasProbe).1)

/-- The same threshold is sharp for the nonclosed diagonal of the doubled ultrafilter. -/
theorem leastDiagonalWeight_doubleUltrafilter :
    leastDiagonalWeight hasDiagonalProbe_doubleUltrafilter = 𝔠 := by
  refine le_antisymm ?_ (leastWeight_doubleUltrafilter ▸
    leastWeight_le_leastDiagonalWeight hasDiagonalProbe_doubleUltrafilter)
  rw [← weight_betaNat]
  exact (hasDiagonalProbeAtMost_iff hasDiagonalProbe_doubleUltrafilter).mp
    ⟨_, inferInstance, inferInstance, inferInstance, le_rfl, sheet DoubleUltrafilter.point false,
      sheet DoubleUltrafilter.point true, not_isClosed_doubleUltrafilter⟩

/-- The T₁ assumption in the comparison cannot simply be dropped. The indiscrete
pair has a countable-weight diagonal probe but no probe with infinite image. -/
theorem diagonal_indiscrete_pair :
    (∃ h : HasDiagonalProbe (WithTopology Bool ⊤), leastDiagonalWeight h = ℵ₀) ∧
      ¬ HasProbe (WithTopology Bool ⊤) := by
  have hn : ¬ UniqueSequentialLimitsSpace (WithTopology Bool ⊤) := by
    intro hu
    let e := WithTopology.equiv Bool ⊤
    let f (z : OnePoint ℕ) := OnePoint.elim z (e.symm true) (fun _ ↦ e.symm false)
    have ht := (OnePoint.continuous_iff_from_nat f).mp continuous_of_indiscreteTopology
    exact Bool.false_ne_true (e.symm.injective (hu.eq_of_tendsto tendsto_const_nhds ht))
  exact ⟨⟨⟨_, hasDiagonalProbeAtMost_aleph0_iff.mpr hn⟩,
    (leastDiagonalWeight_eq_aleph0_iff _).mpr hn⟩, indiscrete_pair.1⟩

end TopologyByExample.CondensedTopology.Weight
