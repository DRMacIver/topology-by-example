/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Eberlein compacta from coloured families of functions

A compact Hausdorff space is Eberlein compact if it has a point-separating family of continuous
functions into `[-1, 1]` such that for each `ε > 0` the functions can be coloured with countably
many colours, and at each point only finitely many functions of each colour have absolute value at
least `ε`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Retractions

/-- The function which moves each real number towards `0` by at most `η`. -/
private noncomputable def shrink (η s : ℝ) : ℝ := s - max (-η) (min s η)

private theorem continuous_shrink (η : ℝ) : Continuous (shrink η) := by
  unfold shrink
  fun_prop

private theorem abs_shrink_le {η : ℝ} (hη : 0 < η) (s : ℝ) : |shrink η s| ≤ |s| := by
  unfold shrink
  rcases le_total s η with h | h <;> rcases le_total (-η) s with h' | h' <;>
    simp only [min_eq_left, min_eq_right, max_eq_left, max_eq_right, h, h', neg_le_self hη.le] <;>
    rw [abs_le] <;> constructor <;> rcases abs_cases s with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> linarith

private theorem abs_shrink_sub_le {η : ℝ} (hη : 0 < η) (s : ℝ) : |shrink η s - s| ≤ η := by
  unfold shrink
  rw [show s - max (-η) (min s η) - s = -max (-η) (min s η) by ring, abs_neg, abs_le]
  exact ⟨le_max_left _ _, max_le (neg_le_self hη.le) (min_le_right _ _)⟩

private theorem le_abs_of_shrink_ne {η s : ℝ} (h : shrink η s ≠ 0) : η ≤ |s| := by
  by_contra hs
  obtain ⟨h1, h2⟩ := abs_lt.1 (not_le.1 hs)
  exact h (by rw [shrink, min_eq_left h2.le, max_eq_right h1.le, sub_self])

/-- A point-separating coloured family of functions gives an embedding into `c₀`. -/
theorem eberleinCompactSpace_of_family {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {Γ : Type} {f : Γ → X → ℝ} (hf : ∀ γ, Continuous (f γ)) (h1 : ∀ γ x, |f γ x| ≤ 1)
    (hsep : ∀ u v, (∀ γ, f γ u = f γ v) → u = v)
    (hfin : ∀ ε > 0, ∃ c : Γ → ℕ, ∀ x k, {γ | c γ = k ∧ ε ≤ |f γ x|}.Finite) :
    EberleinCompactSpace X := by
  let η : ℕ → ℝ := fun m ↦ 1 / ((m : ℝ) + 1)
  have hη (m : ℕ) : 0 < η m := by positivity
  choose c hc using fun m ↦ hfin (η m) (hη m)
  let e : X → (Γ × ℕ → ℝ) := fun x p ↦
    (1 / 2 : ℝ) ^ p.2 * (1 / 2 : ℝ) ^ c p.2 p.1 * shrink (η p.2) (f p.1 x)
  have he : Continuous e := continuous_pi fun p ↦
    continuous_const.mul ((continuous_shrink _).comp (hf p.1))
  have hinj : Function.Injective e := by
    intro u v huv
    refine hsep u v fun γ ↦ ?_
    have h2 (m : ℕ) : shrink (η m) (f γ u) = shrink (η m) (f γ v) :=
      mul_left_cancel₀ (by positivity) (congrFun huv (γ, m))
    have h3 (m : ℕ) : |f γ u - f γ v| ≤ 2 * η m := by
      have h4 := abs_le.1 (abs_shrink_sub_le (hη m) (f γ u))
      have h5 := abs_le.1 (abs_shrink_sub_le (hη m) (f γ v))
      have h6 := h2 m
      rw [abs_le]
      constructor <;> linarith
    have h0 : Tendsto (fun m ↦ 2 * η m) atTop (𝓝 0) := by
      have h7 := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul 2
      rwa [mul_zero] at h7
    exact sub_eq_zero.1 (abs_nonpos_iff.1 (ge_of_tendsto' h0 h3))
  refine ⟨inferInstance, inferInstance, Γ × ℕ, e, (he.isClosedEmbedding hinj).isEmbedding,
    fun x ε hε ↦ ?_⟩
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
  have hbig : (⋃ m ∈ Iio N, ⋃ k ∈ Iio N,
      (fun γ ↦ (γ, m)) '' {γ | c m γ = k ∧ η m ≤ |f γ x|}).Finite :=
    (finite_Iio N).biUnion fun m _ ↦ (finite_Iio N).biUnion fun k _ ↦ (hc m x k).image _
  refine hbig.subset ?_
  rintro ⟨γ, m⟩ h
  replace h : ε ≤ |(1 / 2 : ℝ) ^ m * (1 / 2 : ℝ) ^ c m γ * shrink (η m) (f γ x)| := h
  have hs : |shrink (η m) (f γ x)| ≤ 1 := (abs_shrink_le (hη m) _).trans (h1 γ x)
  rw [abs_mul, abs_of_pos (by positivity)] at h
  have hp (i : ℕ) : (1 / 2 : ℝ) ^ i ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have hprod : ε ≤ (1 / 2 : ℝ) ^ m * (1 / 2 : ℝ) ^ c m γ :=
    h.trans (mul_le_of_le_one_right (by positivity) hs)
  have hlt (i : ℕ) (hi : ε ≤ (1 / 2 : ℝ) ^ i) : i < N := by
    by_contra hiN
    exact absurd (hi.trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) (not_lt.1 hiN)))
      (not_le.2 hN)
  refine mem_iUnion₂.2 ⟨m, hlt m (hprod.trans (mul_le_of_le_one_right (by positivity) (hp _))),
    mem_iUnion₂.2 ⟨c m γ, hlt _ (hprod.trans (mul_le_of_le_one_left (by positivity) (hp _))),
      γ, ⟨rfl, le_abs_of_shrink_ne fun h0 ↦ ?_⟩, rfl⟩⟩
  rw [h0, abs_zero, mul_zero] at h
  exact absurd h (not_le.2 hε)

end TopologyByExample.OpenProblems.Resolved.Retractions

end
