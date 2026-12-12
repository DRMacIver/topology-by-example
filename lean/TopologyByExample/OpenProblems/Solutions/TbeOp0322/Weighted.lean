/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.LengthBasic
import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Bump

/-!
# A weighted finite trapping estimate

We combine finite trapping and the argument for the escape length from Tao,
*Hilbert's Fifth Problem and Related Topics*, section 1.5. In place of differentiating
convolutions we compare matrix coefficients of translates of a test vector in Haar `L²`.
For each letter of a word use about the reciprocal of its cost as the number of powers
in the comparison.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open MeasureTheory
open scoped Pointwise ComplexInnerProductSpace

private theorem average_step {f : ℕ → ℂ} {n : ℕ}
    {A B : ℝ} (he : ‖f n - f 0‖ ≤ A)
    (hs : ∀ i < n, ‖(f 1 - f 0) - (f (i + 1) - f i)‖ ≤ B) :
    n * ‖f 1 - f 0‖ ≤ A + n * B := by
  have h := norm_sum_le_of_le (Finset.range n) (n := fun _ => B)
    (fun i hi => hs i (Finset.mem_range.mp hi))
  rw [Finset.sum_sub_distrib, Finset.sum_range_sub, Finset.sum_const, Finset.sum_const,
    Finset.card_range, nsmul_eq_mul, nsmul_eq_mul] at h
  have h' := norm_le_norm_sub_add ((n : ℂ) * (f 1 - f 0)) (f n - f 0)
  rw [norm_mul, Complex.norm_natCast] at h'
  linarith

section Estimate

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [MeasurableSpace G] [BorelSpace G] {μ : Measure G} [μ.IsHaarMeasure]

private theorem small_powers {C c δ : ℝ} (hc : 0 < c) (hδ : 0 < δ)
    (g : G) (v w : Lp ℂ 2 μ) (hv : ‖v‖ ≤ C) (hg : ‖translation μ g v - v‖ ≤ C * c)
    (hw : ∀ j ≤ ⌈c⁻¹⌉₊, ‖translation μ (g ^ j)⁻¹ w - w‖ ≤ δ) :
    ‖⟪translation μ g v - v, w⟫‖ ≤ 2 * C * δ * c := by
  let n := ⌈c⁻¹⌉₊
  have hn : 1 ≤ (n : ℝ) * c := (inv_le_iff_one_le_mul₀ hc).mp (Nat.le_ceil _)
  have hp : 0 < n := Nat.ceil_pos.mpr (inv_pos.mpr hc)
  let f := fun i : ℕ => ⟪translation μ (g ^ i) v, w⟫
  have h0 : f 0 = ⟪v, w⟫ := by simp [f]
  have h1 : f 1 - f 0 = ⟪translation μ g v - v, w⟫ := by
    rw [inner_sub_left, h0]
    simp [f]
  have he : ‖f n - f 0‖ ≤ C * δ := by
    rw [h0, show f n = _ from translation_inner μ (g ^ n) v w, ← inner_sub_right]
    exact (norm_inner_le_norm _ _).trans
      (mul_le_mul hv (hw n le_rfl) (norm_nonneg _) ((norm_nonneg _).trans hv))
  have hs (i : ℕ) (hi : i < n) : ‖(f 1 - f 0) - (f (i + 1) - f i)‖ ≤ C * c * δ := by
    have ht : f (i + 1) - f i =
        ⟪translation μ g v - v, translation μ (g ^ i)⁻¹ w⟫ := by
      rw [← translation_inner, map_sub, inner_sub_left, ← mul_apply_eq_comp, ← map_mul,
        ← pow_succ]
    rw [h1, ht, ← inner_sub_right]
    refine (norm_inner_le_norm _ _).trans (mul_le_mul hg ?_ (norm_nonneg _)
      ((norm_nonneg _).trans hg))
    rw [norm_sub_rev]
    exact hw i hi.le
  have h := average_step he hs
  rw [h1] at h
  apply le_of_mul_le_mul_left _ (by exact_mod_cast hp : (0 : ℝ) < n)
  have hC : 0 ≤ C := (norm_nonneg _).trans hv
  nlinarith only [h, mul_le_mul_of_nonneg_left hn (mul_nonneg hC hδ.le)]

private theorem uniform [LocallyCompactSpace G] [μ.InnerRegularCompactLTTop]
    {K : Set G} (hK : IsCompact K) (η : Lp ℂ 2 μ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ V ∈ 𝓝 (1 : G), ∀ a ∈ V, ∀ b ∈ K,
      ‖translation μ a⁻¹ (translation μ b⁻¹ η) - translation μ b⁻¹ η‖ ≤ δ := by
  have hc : Continuous fun p : G × G =>
      ‖translation μ (p.1⁻¹ * p.2⁻¹) η - translation μ p.2⁻¹ η‖ :=
    (((continuous_translation μ η).comp (continuous_fst.inv.mul continuous_snd.inv)).sub
      ((continuous_translation μ η).comp continuous_snd.inv)).norm
  obtain ⟨V, W, hV, -, h1, hW, h⟩ := generalized_tube_lemma
    (isCompact_singleton (x := (1 : G))) hK (isOpen_lt hc continuous_const (g := fun _ => δ))
    (by
      rintro ⟨x, y⟩ ⟨hx, -⟩
      change ‖translation μ (x⁻¹ * y⁻¹) η - translation μ y⁻¹ η‖ < δ
      rwa [show x = 1 from hx, inv_one, one_mul, sub_self, norm_zero])
  refine ⟨V, hV.mem_nhds (h1 (mem_singleton 1)), fun a ha b hb => ?_⟩
  rw [← mul_apply_eq_comp, ← map_mul]
  have hv := h (mk_mem_prod ha (hW hb))
  change ‖translation μ (a⁻¹ * b⁻¹) η - translation μ b⁻¹ η‖ < δ at hv
  exact hv.le

omit [TopologicalSpace G] [IsTopologicalGroup G] [MeasurableSpace G] [BorelSpace G] in
private theorem word_estimate {U : Set G} (hU : 1 ∈ U) (f : G → ℂ)
    {B : ℝ} (hB : 0 ≤ B) (m : ℕ) (hm : B * m < ‖f 1‖)
    (hout : ∀ x ∉ U ^ 4, f x = 0) (c : G → ℝ) (hc : ∀ x, 0 < c x)
    (hstep : ∀ b ∈ U ^ 4, ∀ g, c g ≤ m → ‖f (b * g) - f b‖ ≤ B * c g)
    (l : List G) (hl : (l.map c).sum ≤ m) : l.prod ∈ U ^ 5 := by
  have h : ‖f l.prod - f 1‖ ≤ B * (l.map c).sum ∧ l.prod ∈ U ^ 4 := by
    induction l using List.reverseRecOn with
    | nil => simp [one_mem_pow hU]
    | append_singleton l g ih =>
      simp only [List.map_append, List.map_singleton, List.sum_append, List.sum_singleton,
        List.prod_append, List.prod_singleton] at hl ⊢
      have h0 : 0 ≤ (l.map c).sum := List.sum_nonneg (by
        intro r hr
        obtain ⟨u, -, rfl⟩ := List.mem_map.mp hr
        exact (hc u).le)
      obtain ⟨h1, h2⟩ := ih (by linarith [hc g])
      have h3 := hstep _ h2 g (by linarith)
      have h4 : ‖f (l.prod * g) - f 1‖ ≤ B * ((l.map c).sum + c g) := by
        rw [← sub_add_sub_cancel (f (l.prod * g)) (f l.prod) (f 1), mul_add, add_comm]
        exact (norm_add_le _ _).trans (add_le_add h1 h3)
      refine ⟨h4, ?_⟩
      by_contra h5
      rw [hout _ h5, zero_sub, norm_neg] at h4
      exact hm.not_ge (h4.trans (mul_le_mul_of_nonneg_left hl hB))
  exact pow_subset_pow_right hU (by decide : 4 ≤ 5) h.2

private theorem small_step {K V : Set G} {η v : Lp ℂ 2 μ} {δ C : ℝ} (hδ : 0 < δ)
    (hV : ∀ a ∈ V, ∀ b ∈ K, ‖translation μ a⁻¹ (translation μ b⁻¹ η)
      - translation μ b⁻¹ η‖ ≤ δ) (hv : ‖v‖ ≤ C)
    {m : ℕ} {c : G → ℝ} (hc : ∀ x, 0 < c x)
    (hp : ∀ x (j : ℕ), (j : ℝ) * c x ≤ (↑(m + 1 : ℕ) : ℝ) → x ^ j ∈ V)
    (hg : ∀ x, ‖translation μ x v - v‖ ≤ C * c x)
    (b : G) (hb : b ∈ K) (g : G) (h : c g ≤ m) :
    ‖⟪translation μ (b * g) v, η⟫ - ⟪translation μ b v, η⟫‖ ≤ 2 * C * δ * c g := by
  rw [← inner_sub_left, map_mul, mul_apply_eq_comp, ← map_sub, translation_inner]
  refine small_powers (hc g) hδ g v (translation μ b⁻¹ η) hv (hg g) fun j hj =>
    hV _ (hp _ _ ?_) _ hb
  have hj' : (j : ℝ) ≤ (c g)⁻¹ + 1 :=
    (Nat.cast_le.mpr hj).trans (Nat.ceil_lt_add_one (inv_nonneg.mpr (hc g).le)).le
  have hmul := mul_le_mul_of_nonneg_right hj' (hc g).le
  rw [add_mul, inv_mul_cancel₀ (hc g).ne', one_mul] at hmul
  push_cast
  linarith

end Estimate

/-- Uniformly small powers force weighted products to stay in a fixed compact set. -/
theorem weighted {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [LocallyCompactSpace G] [T2Space G] : Weighted G := by
  let : MeasurableSpace G := borel G
  have : BorelSpace G := ⟨rfl⟩
  let μ : Measure G := Measure.haar
  intro U hU hn hs m hm
  obtain ⟨η, C, hη, hC, ht⟩ := exists_test_vectors μ hU hn hs
  have hpos : 0 < ‖⟪η, η⟫‖ := norm_pos_iff.mpr (inner_self_ne_zero.mpr hη)
  let δ := ‖⟪η, η⟫‖ / (4 * C * m)
  have hδ : 0 < δ := div_pos hpos (by positivity)
  have hd : 2 * C * δ * m < ‖⟪η, η⟫‖ := by
    have h : δ * (4 * C * m) = ‖⟪η, η⟫‖ :=
      div_mul_cancel₀ _ (by positivity : 4 * C * (m : ℝ) ≠ 0)
    linarith
  obtain ⟨V, hV, hw⟩ := uniform (compact_set_pow hU 4) η hδ
  refine ⟨m + 1, V, Nat.succ_pos _, hV, fun c hc hi hl hp => ?_⟩
  have h : ∀ x, 0 ≤ c x := fun x => (hc x).le
  have hcut : CutLength U (wordNorm c) := by
    refine ⟨wordNorm_nonneg h, wordNorm_one h, wordNorm_inv h hi, wordNorm_mul h, ?_⟩
    intro x hx
    obtain ⟨l, rfl, hh⟩ := exists_list_of_wordNorm_lt hx
    exact hl l hh
  obtain ⟨v, hv, he, hg, hout⟩ := ht _ hcut
  let f := fun x => ⟪translation μ x v, η⟫
  have he' : f 1 = ⟪η, η⟫ := by simpa [f] using he
  have hg' (x : G) : ‖translation μ x v - v‖ ≤ C * c x :=
    (hg x).trans (mul_le_mul_of_nonneg_left (wordNorm_le h x) hC.le)
  exact word_estimate (mem_of_mem_nhds hn) f (by positivity : 0 ≤ 2 * C * δ)
    m (by rw [he']; exact hd) (fun x hx => (hout x hx).1) c hc
    (small_step hδ hw hv hc hp hg')

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
