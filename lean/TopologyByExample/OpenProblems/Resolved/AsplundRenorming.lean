/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Resolved.AsplundDifferentiability
public import TopologyByExample.Theorems.Banach.Asplund.Scattered

/-!
# Scatteredness in TBE-OP-3192

The equivalent differentiable norm hypothesis implies that C(K) admits
a differentiable bump and is Asplund, so the compact Hausdorff space K
is scattered. Thus the question reduces to scattered compact spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.Banach
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open TopologyByExample.OpenProblems.RecentProgress3Part1

namespace TopologyByExample.OpenProblems.Resolved.DifferentiableBumps

variable {K : Type} [TopologicalSpace K] [CompactSpace K] {p : C(K, ℝ) → ℝ}

/-- The estimates in TBE-OP-3192 are equivalent-norm bounds in the supremum norm. -/
theorem bounds_of_isEquivNormCK (h : IsEquivNormCK p) :
    ∃ a b : ℝ, 0 < a ∧ 0 < b ∧ (∀ x, a * ‖x‖ ≤ p x) ∧ ∀ x, p x ≤ b * ‖x‖ := by
  obtain ⟨h0, hsub, hmul, a, b, ha, hb, hl, hu⟩ := h
  refine ⟨a, b, ha, hb, fun f ↦ ?_, fun f ↦
    hu f _ (norm_nonneg _) (fun x ↦ f.norm_coe_le_norm x)⟩
  have hneg : 0 ≤ p f := by
    have ht := hsub f ((-1 : ℝ) • f)
    rw [hmul, neg_one_smul, add_neg_cancel, h0, abs_neg, abs_one] at ht
    linarith
  rw [mul_comm, ← le_div_iff₀ ha, ContinuousMap.norm_le _ (div_nonneg hneg ha.le)]
  intro x
  rw [le_div_iff₀ ha, mul_comm, Real.norm_eq_abs]
  exact hl _ _

/-- The differential criterion for the equivalent norm implies a differentiable bump. -/
theorem hasFrechetBump_of_isFrechetDiffNormCK (hp : IsFrechetDiffNormCK p) :
    HasFrechetBump C(K, ℝ) := by
  obtain ⟨a, b, ha, hb, hl, hu⟩ := bounds_of_isEquivNormCK hp.1
  apply hasFrechetBump_iff.mpr
  apply hasDifferentiableBump_of_differentiableAt_ne_zero ha hb hl hu
  intro f hf
  obtain ⟨L, hL⟩ := hp.2 f hf
  suffices HasFDerivAt p L f from this.differentiableAt
  refine hasFDerivAt_iff_error_bound.mpr fun ε hε ↦ ?_
  obtain ⟨δ, hδ, hd⟩ := hL (ε / b) (div_pos hε hb)
  refine ⟨δ, hδ, fun v hv ↦ ?_⟩
  rw [Real.norm_eq_abs]
  refine (hd v fun x ↦ (v.norm_coe_le_norm x).trans_lt hv).trans ?_
  rw [div_mul_eq_mul_div, div_le_iff₀ hb, mul_assoc, mul_comm ‖v‖]
  exact mul_le_mul_of_nonneg_left (hu _) hε.le

/-- The hypothesis of TBE-OP-3192 implies the Asplund property. -/
theorem op3192_implies_asplund (hp : ∃ p : C(K, ℝ) → ℝ, IsFrechetDiffNormCK p) :
    IsAsplund C(K, ℝ) := by
  obtain ⟨p, h⟩ := hp
  exact op0796_backward (hasFrechetBump_of_isFrechetDiffNormCK h)

/-- It suffices to decide TBE-OP-3192 on scattered compacta. -/
theorem op3192_iff_scattered : CompactCKFrechetDiffNormImpliesLurNorm ↔
    ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → ScatteredSpace X →
      (∃ p : C(X, ℝ) → ℝ, IsFrechetDiffNormCK p) → ∃ q : C(X, ℝ) → ℝ, IsLurNormCK q :=
  ⟨fun h X _ hc ht _ ↦ h X hc ht, fun h X _ hc ht hp ↦
    h X hc ht (op3192_implies_asplund hp).scatteredSpace hp⟩

end TopologyByExample.OpenProblems.Resolved.DifferentiableBumps
