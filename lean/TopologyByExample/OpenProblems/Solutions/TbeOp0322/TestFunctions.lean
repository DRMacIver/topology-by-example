/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Escape
import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Bump

/-!
# Tests for the first-order behavior of products

Escape of powers and telescoping detect each element by a matrix coefficient of the regular
representation. Both vectors in the coefficient are Lipschitz for the length, so its defect
from additivity is bounded by a constant times the product of the lengths. Comparing two
orders of multiplication gives the commutator estimate of Gleason. See also Tao,
*Hilbert's Fifth Problem and Related Topics*, section 1.5.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open MeasureTheory
open scoped Pointwise ComplexInnerProductSpace

variable {G : Type} [Group G] [TopologicalSpace G]

/-- The first-order test functions imply local quadratic control of commutators. -/
theorem commBound_of_tests (L : EscapeLength G) (ht : HasTests L) : CommBound L := by
  obtain ⟨C, c, hC, hc, hs⟩ := ht
  refine ⟨4 * C / c, c / (4 * C), by positivity, by positivity, fun x y hx hy => ?_⟩
  let g := x * y * x⁻¹ * y⁻¹
  obtain ⟨f, he, -, hf⟩ := hs g
  have hxy : ‖f (x * y) - f (y * x)‖ ≤ 2 * C * L x * L y := by
    have h := norm_sub_le (f (x * y) - f x - f y) (f (y * x) - f y - f x)
    rw [show f (x * y) - f x - f y - (f (y * x) - f y - f x) =
      f (x * y) - f (y * x) by abel] at h
    linarith only [h, hf x y, hf y x]
  have hsm : C * L (y * x) ≤ c / 2 := by
    rw [lt_div_iff₀ (by positivity)] at hx hy
    linarith only [hx, hy, mul_le_mul_of_nonneg_left (L.mul y x) hC.le]
  have hdef : ‖(f (x * y) - f (y * x)) - f g‖ ≤ C * L g * L (y * x) := by
    have hh := hf g (y * x)
    rw [show g * (y * x) = x * y by simp [g, mul_assoc], sub_right_comm] at hh
    exact hh
  have hh := norm_le_norm_sub_add (f g) (f (x * y) - f (y * x))
  rw [norm_sub_rev] at hh
  change L g ≤ _
  rw [div_mul_eq_mul_div, div_mul_eq_mul_div, le_div_iff₀ hc]
  linarith only [hh, he, hxy, hdef, mul_le_mul_of_nonneg_left hsm (L.nonneg g)]

private theorem detect (L : EscapeLength G) {U : Set G} (hU : 1 ∈ U)
    (he : ∀ x (n : ℕ), (∀ j ≤ n, x ^ j ∈ U) → n * L x ≤ 1)
    (f : G → ℂ) (hf : ∀ z ∉ U, f z = 0) (x : G) :
    ∃ w ∈ U, ‖f 1‖ / 2 * L x ≤ ‖f (w * x) - f w‖ := by
  classical
  by_cases hx : x = 1
  · subst x
    exact ⟨1, hU, by simp [L.one]⟩
  have hex : ∃ n : ℕ, x ^ n ∉ U := by
    by_contra! h
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / L x)
    exact ((div_lt_iff₀ (L.pos _ hx)).mp hn).not_ge (he x n fun j _ => h j)
  let n := Nat.find hex
  have hn : x ^ n ∉ U := Nat.find_spec hex
  have hn' : n ≠ 0 := fun h => hn (by simpa [h] using hU)
  have hprev (j : ℕ) (hj : j < n) : x ^ j ∈ U := not_not.mp (Nat.find_min hex hj)
  have hlen : (n : ℝ) * L x ≤ 2 := by
    have hb := he x (n - 1) (fun j hj => hprev j (by omega))
    rw [Nat.cast_sub (by omega), Nat.cast_one] at hb
    linarith [L.le_one x]
  by_contra! h
  have hstep (i : ℕ) (hi : i ∈ Finset.range n) :
      ‖f (x ^ (i + 1)) - f (x ^ i)‖ < ‖f 1‖ / 2 * L x := by
    rw [pow_succ]
    exact h _ (hprev i (Finset.mem_range.mp hi))
  have ht := (norm_sum_le _ _).trans_lt (Finset.sum_lt_sum_of_nonempty
    (show (Finset.range n).Nonempty from ⟨0, Finset.mem_range.mpr (Nat.pos_of_ne_zero hn')⟩) hstep)
  rw [Finset.sum_range_sub (fun i => f (x ^ i)), hf _ hn, pow_zero, zero_sub, norm_neg,
    Finset.sum_const, Finset.card_range, nsmul_eq_mul] at ht
  linarith only [ht, mul_le_mul_of_nonneg_right hlen (norm_nonneg (f 1))]

variable [IsTopologicalGroup G]

private theorem tests_from_vector [MeasurableSpace G] [BorelSpace G]
    {μ : Measure G} [μ.IsHaarMeasure] (L : EscapeLength G) {U : Set G} (hU : 1 ∈ U)
    (hk : IsCompact U) (he : ∀ x (n : ℕ), (∀ j ≤ n, x ^ j ∈ U) → n * L x ≤ 1)
    (v : Lp ℂ 2 μ) (hv : v ≠ 0) (hout : ∀ x ∉ U, ⟪translation μ x v, v⟫ = 0)
    {B : ℝ} (hB : 0 < B) (hb : ∀ g, ‖translation μ g v - v‖ ≤ B * L g) :
    HasTests L := by
  obtain ⟨D, hD, hd⟩ := L.conj U hk
  have hc : 0 < ‖⟪v, v⟫‖ := norm_pos_iff.mpr (inner_self_ne_zero.mpr hv)
  let C := max (B * ‖v‖) (B * B * D)
  refine ⟨C, ‖⟪v, v⟫‖ / 2, by unfold C; positivity, by positivity, fun x => ?_⟩
  let φ := fun g => ⟪translation μ g v, v⟫
  obtain ⟨w, hw, hx⟩ := detect L hU he φ hout x
  let η := translation μ w⁻¹ v
  let f := fun g => ⟪translation μ g v - v, η⟫
  have hg (a : G) : φ (w * a) - φ w = f a := by
    unfold φ f η
    rw [map_mul, mul_apply_eq_comp, ← inner_sub_left, ← map_sub, translation_inner]
  have hη (g : G) : ‖translation μ g⁻¹ η - η‖ ≤ B * (D * L g) := by
    have heq : translation μ g⁻¹ η - η =
        translation μ w⁻¹ (translation μ (w * g⁻¹ * w⁻¹) v - v) := by
      unfold η
      rw [map_sub, ← mul_apply_eq_comp, ← map_mul, ← mul_apply_eq_comp, ← map_mul]
      simp [mul_assoc]
    rw [heq, translation_norm]
    exact (hb _).trans (mul_le_mul_of_nonneg_left (by simpa [L.inv] using hd w hw g⁻¹) hB.le)
  refine ⟨f, ?_, ?_, ?_⟩
  · rw [hg] at hx
    simpa [show φ 1 = ⟪v, v⟫ by simp [φ]] using hx
  · intro y
    have hn : ‖η‖ = ‖v‖ := translation_norm _ _ _
    refine (norm_inner_le_norm _ _).trans ?_
    rw [hn]
    exact (mul_le_mul_of_nonneg_right (hb y) (norm_nonneg _)).trans
      (by rw [mul_right_comm]; exact mul_le_mul_of_nonneg_right (le_max_left _ _) (L.nonneg _))
  · intro y z
    have hf : f (y * z) - f y - f z =
        ⟪translation μ z v - v, translation μ y⁻¹ η - η⟫ := by
      unfold f
      rw [map_mul, mul_apply_eq_comp, ← inner_sub_left, sub_sub_sub_cancel_right,
        ← map_sub, translation_inner, inner_sub_right]
    rw [hf]
    refine (norm_inner_le_norm _ _).trans ((mul_le_mul (hb z) (hη y)
      (norm_nonneg _) (mul_nonneg hB.le (L.nonneg _))).trans ?_)
    calc
      _ = B * B * D * L y * L z := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right (le_max_right _ _) (L.nonneg _)) (L.nonneg _)

/-- A length controlling the escape of powers admits approximately additive functions
detecting any specified element. -/
theorem hasTests [T2Space G] [LocallyCompactSpace G] (L : EscapeLength G) :
    HasTests L := by
  obtain ⟨W, hW, hesc⟩ := L.escape
  obtain ⟨S, hS, h₄⟩ := exists_nhds_one_split4 hW
  obtain ⟨V, hVS, hVo, hV⟩ := mem_nhds_iff.mp hS
  obtain ⟨K, hK, h1, hKV⟩ := exists_compact_subset hVo hV
  let U := K ∩ K⁻¹
  have hc : IsCompact U := hK.inter hK.inv
  have hn : U ∈ 𝓝 (1 : G) :=
    inter_mem (mem_interior_iff_mem_nhds.mp h1)
      (inv_mem_nhds_one _ (mem_interior_iff_mem_nhds.mp h1))
  have hs : U⁻¹ = U := by ext; simp [U, and_comm]
  have hsub : U ^ 4 ⊆ W := by
    have h : U ⊆ S := inter_subset_left.trans (hKV.trans hVS)
    rw [pow_succ, pow_succ, sq]
    rintro _ ⟨_, ⟨_, ⟨a, ha, b, hb, rfl⟩, c, hh, rfl⟩, d, hd, rfl⟩
    exact h₄ (h ha) (h hb) (h hh) (h hd)
  obtain ⟨r, hr, hsmall⟩ := L.small U hn
  let : MeasurableSpace G := borel G
  have : BorelSpace G := ⟨rfl⟩
  let μ : Measure G := Measure.haar
  obtain ⟨η, C, hη, hC, ht⟩ := exists_test_vectors μ hc hn hs
  have hcut : CutLength U (fun x => L x / r) := by
    refine ⟨fun x => div_nonneg (L.nonneg _) hr.le, by simp [L.one], fun x => by simp [L.inv],
      fun x y => ?_, fun x hx => hsmall x ((div_lt_one hr).mp hx)⟩
    rw [← add_div]
    exact div_le_div_of_nonneg_right (L.mul x y) hr.le
  obtain ⟨v, -, he, hb, hout⟩ := ht _ hcut
  have hv : v ≠ 0 := by
    intro h
    rw [h, inner_zero_left] at he
    exact hη (inner_self_eq_zero.mp he.symm)
  refine tests_from_vector L (one_mem_pow (mem_of_mem_nhds hn)) (compact_set_pow hc 4)
    (fun x n h => hesc x n fun j hj => hsub (h _ hj)) v hv (fun x hx => (hout x hx).2)
    (div_pos hC hr) fun g => ?_
  exact (hb g).trans_eq (by ring)

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
