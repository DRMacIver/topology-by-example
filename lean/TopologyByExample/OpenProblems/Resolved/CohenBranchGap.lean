/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenBranchInterval

/-!
# Unbounded directions on the interval tree

Tests below the node make the gap arbitrarily small. The visible
divergence of a witness yields a rational observation forcing its
reciprocal gap to lie within one of a fixed integer. Plateaus at
arbitrarily large such integers realise the final test.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

open IntervalSplitting
namespace Segment

private theorem approx (f : Node → Ink) {K : Set Node} {Y : Set Branch} {y : Branch}
    {t : Node} (hy : y ∈ Y) (he : ExitAt values K y t) :
    ∃ n ∈ outputs (data.plan.dir f t) (raw values inside) Y K,
      |((dye f).gap y t)⁻¹ - n| < 1 := by
  let D := dye f
  have hp : 0 < D.gap y t := D.gap_pos (t := t) (exit_off he)
  let n := ⌊(D.gap y t)⁻¹⌋₊
  have hn : |(D.gap y t)⁻¹ - n| < 1 := by
    rw [abs_of_nonneg (sub_nonneg.mpr (Nat.floor_le (inv_nonneg.mpr hp.le)))]
    exact sub_lt_iff_lt_add'.mpr (Nat.lt_floor_add_one _)
  obtain ⟨η, hη, hc⟩ := Metric.continuousAt_iff.mp (continuousAt_inv₀ hp.ne')
    (1 - |(D.gap y t)⁻¹ - n|) (sub_pos.mpr hn)
  obtain ⟨F, δ, hδ, hF, hgap⟩ := D.gap_cont y t (lt_min hη hp)
  obtain ⟨j, hj, hv, hk⟩ := he
  obtain ⟨p, hp', hl⟩ := localise D (x := y) (t := t) j hj hv hδ hF
  refine ⟨n, ⟨(ancestor t j, p), ⟨Or.inr (mem_range_self j), ?_⟩, hk, y, hy, hp'⟩, hn⟩
  intro z hz
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp (hgap z (hl z hz))
  have hd := hc (show dist (D.gap z t) (D.gap y t) < η by rwa [Real.dist_eq])
  rw [Real.dist_eq] at hd
  refine ⟨?_, ?_⟩
  · change 0 < D.gap z t
    linarith [(abs_lt.mp h₂).1]
  change |(D.gap z t)⁻¹ - n| < 1
  exact lt_of_le_of_lt (abs_sub_le _ (D.gap y t)⁻¹ _) (lt_sub_iff_add_lt.mp hd)

private theorem small_gap (D : Colouring) (x : Branch) (i : OmegaOne) {η : ℝ}
    (hη : 0 < η) :
    ∃ F : Finset OmegaOne, (∀ j ∈ F, j < i) ∧
      ∀ y, Tests D.read x F (η / 2) y → D.gap y (path x i) < η := by
  classical
  obtain ⟨J, hJ⟩ := tsum_close (D.weight i) (D.summable_weight i)
    (fun j ↦ (D.weight_pos i j).le) (D.tsum_weight_le i) hη
  refine ⟨J.image Subtype.val, ?_, fun y hy ↦ ?_⟩
  · intro j hj
    obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hj
    exact k.property
  have h := hJ (fun j ↦ dist (D.read y (path x j.val)) (x.val j)) (fun _ ↦ 0)
    (fun j ↦ Colouring.dist_mem_Icc _ _) (fun _ ↦ ⟨le_rfl, zero_le_one⟩) (fun j hj ↦ by
      rw [sub_zero, abs_of_nonneg dist_nonneg]
      exact hy j.val (Finset.mem_image_of_mem _ hj))
  simp only [mul_zero, tsum_zero, sub_zero] at h
  exact lt_of_abs_lt h

/-- Approximations below the node produce infinitely many coded directions. -/
theorem directions (f : Node → Ink) {Y : Set Branch} {K : Set Node}
    (hm : Marked (common values) Y K) (x : Branch) (i : OmegaOne) (ht : path x i ∉ K)
    (hacc : ∀ F : Finset OmegaOne, (∀ j ∈ F, j < i) → ∀ δ : ℝ, 0 < δ →
      {y ∈ Y | Tests (dye f).read x F δ y}.Infinite) :
    (outputs (data.plan.dir f (path x i)) (raw values inside) Y K).Infinite := by
  apply infinite_of_forall_exists_gt
  intro m
  let η := ((m : ℝ) + 2)⁻¹
  have hη : 0 < η := by unfold η; positivity
  obtain ⟨F, hF, hgap⟩ := small_gap (dye f) x i hη
  obtain ⟨y, ⟨hy, hy'⟩, hn⟩ :=
    ((hacc F hF _ (half_pos hη)).sdiff (exceptional hm (path x i))).nonempty
  have he : ExitAt values K y (path x i) :=
    by_contra fun h ↦ hn ⟨hy, fun h' ↦ ht (h'.resolve_left h).2⟩
  obtain ⟨n, hN, hclose⟩ := approx f hy he
  have hp := (dye f).gap_pos (x := y) (t := path x i) (exit_off he)
  have hlt := (inv_lt_inv₀ hη hp).mpr (hgap y hy')
  rw [show η⁻¹ = m + (2 : ℝ) from inv_inv _] at hlt
  exact ⟨n, hN, by exact_mod_cast (show (m : ℝ) < n by linarith [(abs_lt.mp hclose).2])⟩

/-- Late plateaus give witnesses with arbitrarily small positive gap. -/
theorem at_plateau (f : Node → Ink) {Y : Set Branch} {K : Set Node}
    (t : Node) (hbr : Bright (f t) (outputs (data.plan.dir f t) (raw values inside) Y K))
    (hi : (outputs (data.plan.dir f t) (raw values inside) Y K).Infinite)
    (e : unitInterval) {δ : ℝ} (hδ : 0 < δ) {μ : ℝ} (hμ : 0 < μ) :
    {y ∈ Y | (dye f).gap y t < μ ∧ dist ((dye f).read y t) e < δ}.Infinite := by
  let D := dye f
  intro hf
  obtain ⟨B, hB⟩ := (hf.image fun y ↦ (D.gap y t)⁻¹).bddAbove
  obtain ⟨n, ⟨⟨u, hu, _, y, hy, hy'⟩, hn, v, hv, h₁, h₂, h₃⟩, hn'⟩ :=
    (hbr.levels hi e δ hδ).exists_gt (⌈max B μ⁻¹⌉₊ + 1)
  obtain ⟨hg, hc⟩ : 0 < D.gap y t ∧ |(D.gap y t)⁻¹ - n| < 1 := hu.2 y hy'
  have hlt : max B μ⁻¹ < (D.gap y t)⁻¹ := by
    have : (⌈max B μ⁻¹⌉₊ : ℝ) + 1 < n := by exact_mod_cast hn'
    linarith [Nat.le_ceil (max B μ⁻¹), (abs_lt.mp hc).1]
  have hoff : path y t.1 ≠ t := by
    intro he
    have h := D.gap_path y t.1
    rw [he] at h
    exact hg.ne' h
  have hlab : D.read y t = v := by
    rw [D.read_off hoff]
    exact shape_eq_of_plateau _ hn h₁ h₂ h₃ hc
  have hsmall := (inv_lt_inv₀ hμ hg).mp (lt_of_le_of_lt (le_max_right _ _) hlt)
  exact (lt_of_le_of_lt (le_max_left _ _) hlt).not_ge
    (hB (mem_image_of_mem _ ⟨hy, hsmall, by change dist (D.read y t) e < δ; rwa [hlab]⟩))

end Segment

end TopologyByExample.OpenProblems.Resolved.CohenProducts
