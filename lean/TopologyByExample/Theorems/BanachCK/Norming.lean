/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Rows
import Mathlib.Topology.Order.Compact

/-!
# Norm attainment for functions vanishing at infinity

A nonzero function has a nonempty compact set of points where its
norm is attained. These facts require no hypotheses on the domain.
We also bundle the pointwise norm as a scalar-valued function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E]

/-- The scalar function given by the pointwise norm. -/
def normFunction (f : C₀(X, E)) : C₀(X, ℝ) where
  toFun x := ‖f x‖
  continuous_toFun := (map_continuous f).norm
  zero_at_infty' := by simpa only [norm_zero] using (zero_at_infty f).norm

/-- Pointwise evaluation of the norm function. -/
@[simp] theorem normFunction_apply (f : C₀(X, E)) (x : X) : normFunction f x = ‖f x‖ := rfl

/-- The pointwise norm operation preserves the supremum norm. -/
@[simp] theorem norm_normFunction (f : C₀(X, E)) : ‖normFunction f‖ = ‖f‖ := by
  refine le_antisymm ((norm_le (norm_nonneg _)).mpr fun x ↦ ?_)
    ((norm_le (norm_nonneg _)).mpr fun x ↦ ?_)
  · rw [normFunction_apply, norm_norm]
    exact norm_apply_le f x
  simpa only [normFunction_apply, norm_norm] using norm_apply_le (normFunction f) x

/-- Norm level sets away from zero are compact. -/
theorem isCompact_norm_level (f : C₀(X, E)) {r : ℝ} (hr : 0 < r) :
    IsCompact {x | ‖f x‖ = r} := by
  obtain ⟨s, hs, h⟩ := exists_compact_norm_lt f hr
  exact hs.of_isClosed_subset (isClosed_eq (map_continuous f).norm continuous_const)
    fun x hx ↦ by_contra fun hn ↦ (h x hn).ne hx

/-- A nonzero function attains its norm. -/
theorem exists_norm_eq_of_ne_zero {f : C₀(X, E)} (hf : f ≠ 0) : ∃ x, ‖f x‖ = ‖f‖ := by
  have hc := (zero_at_infty f).isCompact_insert_range_of_cocompact (map_continuous f)
  obtain ⟨z, hz, hm⟩ := hc.exists_isMaxOn (insert_nonempty _ _) continuous_norm.continuousOn
  have hle : ‖f‖ ≤ ‖z‖ := (norm_le (norm_nonneg _)).mpr fun x ↦ hm (Or.inr (mem_range_self x))
  rcases hz with rfl | ⟨x, rfl⟩
  · rw [norm_zero] at hle
    exact (hf (norm_le_zero_iff.mp hle)).elim
  exact ⟨x, le_antisymm (norm_apply_le f x) hle⟩

/-- A norm-one function has a nonempty norm-one level set. -/
theorem nonempty_norm_level_one {f : C₀(X, E)} (hf : ‖f‖ = 1) :
    {x | ‖f x‖ = 1}.Nonempty := by
  obtain ⟨x, hx⟩ := exists_norm_eq_of_ne_zero
    (show f ≠ 0 from norm_pos_iff.mp (hf.symm ▸ zero_lt_one))
  exact ⟨x, hx.trans hf⟩

end TopologyByExample.BanachCK.C0
