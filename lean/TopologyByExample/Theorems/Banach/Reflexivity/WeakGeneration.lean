/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.WeakPowers
import Mathlib.Analysis.Normed.Module.RCLike.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Weakly compactly generated spaces

Reflexive and separable spaces are weakly compactly generated. A weakly
compact generating set has weakly σ-compact linear span. In a Banach space
this gives the Lindelöf property of every countable power of the weak space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Metric TopologicalSpace

namespace TopologyByExample.Banach

/-- A normed space is weakly compactly generated if a weakly compact subset
has norm-dense linear span. -/
def IsWeaklyCompactlyGenerated (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  ∃ s : Set E, IsCompact (toWeakSpace ℝ E '' s) ∧ Dense (Submodule.span ℝ s : Set E)

/-- The linear span of a σ-compact subset of a real topological vector space
is σ-compact. -/
theorem isSigmaCompact_span {M : Type*} [AddCommGroup M] [Module ℝ M] [TopologicalSpace M]
    [ContinuousAdd M] [ContinuousSMul ℝ M] {s : Set M} (hs : IsSigmaCompact s) :
    IsSigmaCompact (Submodule.span ℝ s : Set M) := by
  have : SigmaCompactSpace s := isSigmaCompact_iff_sigmaCompactSpace.mp hs
  rw [Submodule.span_eq_iUnion_nat]
  refine isSigmaCompact_iUnion _ fun n ↦ ?_
  let f (x : Fin n → ℝ × s) := ∑ i, (x i).1 • (x i).2.val
  have he : (fun x : Fin n → ℝ × M ↦ ∑ i, (x i).1 • (x i).2) ''
      {x | ∀ i, (x i).2 ∈ s} = range f := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨fun i ↦ ((x i).1, ⟨_, hx i⟩), rfl⟩
    · rintro ⟨x, rfl⟩
      exact ⟨fun i ↦ ((x i).1, (x i).2.val), fun i ↦ (x i).2.property, rfl⟩
  rw [he]
  exact isSigmaCompact_range (continuous_finsetSum _ fun i _ ↦
    (continuous_fst.comp (continuous_apply i)).smul
      (continuous_subtypeVal.comp (continuous_snd.comp (continuous_apply i))))

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The closed unit ball weakly compactly generates a reflexive space. -/
theorem IsReflexive.weaklyCompactlyGenerated (h : IsReflexive E) :
    IsWeaklyCompactlyGenerated E := by
  refine ⟨closedBall 0 1, h.isCompact_weak_closedBall _ _, fun x ↦ subset_closure ?_⟩
  by_cases hx : x = 0
  · rw [hx]; exact Submodule.zero_mem _
  have hm := mem_closedBall_zero_iff.mpr (norm_smul_inv_norm (𝕜 := ℝ) hx).le
  exact (smul_inv_smul₀ (norm_ne_zero_iff.mpr hx) x) ▸
    (Submodule.span ℝ _).smul_mem ‖x‖ (Submodule.subset_span hm)

/-- In a separable space, scaling a dense sequence gives a norm-compact generating set. -/
theorem weaklyCompactlyGenerated_of_separable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [SeparableSpace E] : IsWeaklyCompactlyGenerated E := by
  obtain ⟨x, hx⟩ := exists_dense_seq E
  let r (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  let y (n : ℕ) := (r n * ‖x n‖⁻¹) • x n
  have hy : Tendsto y atTop (𝓝 0) := by
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    refine squeeze_zero (fun _ ↦ norm_nonneg _) (fun n ↦ ?_)
      tendsto_one_div_add_atTop_nhds_zero_nat
    by_cases hn : x n = 0
    · simpa only [y, hn, smul_zero, norm_zero] using (hr n).le
    exact (norm_smul_inv_norm' (𝕜 := ℝ) (hr n).le hn).le
  refine ⟨insert 0 (range y), hy.isCompact_insert_range.image
    (toWeakSpaceCLM ℝ E).continuous, Dense.mono ?_ hx⟩
  rintro _ ⟨n, rfl⟩
  by_cases hn : x n = 0
  · rw [hn]; exact Submodule.zero_mem _
  have hne : r n * ‖x n‖⁻¹ ≠ 0 :=
    mul_ne_zero (hr n).ne' (inv_ne_zero (norm_ne_zero_iff.mpr hn))
  have hm := Submodule.subset_span (R := ℝ) (s := insert 0 (range y))
    (mem_insert_of_mem 0 (show y n ∈ range y from ⟨n, rfl⟩))
  simpa only [y, inv_smul_smul₀ hne] using!
    (Submodule.span ℝ _).smul_mem (r n * ‖x n‖⁻¹)⁻¹ hm

/-- Every countable power of the weak topology of a weakly compactly generated
Banach space is Lindelöf. -/
theorem IsWeaklyCompactlyGenerated.lindelofSpace_pi [CompleteSpace E]
    (h : IsWeaklyCompactlyGenerated E) (ι : Type*) [Countable ι] :
    LindelofSpace (ι → WeakSpace ℝ E) := by
  obtain ⟨s, hs, hd⟩ := h
  refine lindelofSpace_pi_weak_of_dense_sigmaCompact hd ?_ ι
  change IsSigmaCompact (Submodule.map (toWeakSpace ℝ E).toLinearMap (Submodule.span ℝ s) :
    Set (WeakSpace ℝ E))
  rw [Submodule.map_span]
  exact isSigmaCompact_span hs.isSigmaCompact

/-- In particular the weak square is Lindelöf. -/
theorem IsWeaklyCompactlyGenerated.lindelofSpace_square [CompleteSpace E]
    (h : IsWeaklyCompactlyGenerated E) : LindelofSpace (WeakSpace ℝ E × WeakSpace ℝ E) := by
  have := h.lindelofSpace_pi (Fin 2)
  let e := Homeomorph.piFinTwo fun _ ↦ WeakSpace ℝ E
  exact LindelofSpace.of_continuous_surjective e.continuous e.surjective

/-- A weakly compactly generated Banach space is Lindelöf in the weak topology. -/
theorem IsWeaklyCompactlyGenerated.lindelofSpace [CompleteSpace E]
    (h : IsWeaklyCompactlyGenerated E) : LindelofSpace (WeakSpace ℝ E) := by
  have := h.lindelofSpace_square
  exact LindelofSpace.of_continuous_surjective continuous_fst
    (fun x ↦ ⟨(x, x), rfl⟩)

end TopologyByExample.Banach
