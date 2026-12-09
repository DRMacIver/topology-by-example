/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.FpfPages
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-!
# A fixed-point-free self-map of the Sobolewski continuum: the bridges

Second part of the construction of a continuous self-map without fixed points of the concrete
model `Xset ⊆ ℝ⁴` of the continuum of M. Sobolewski (*A weakly chainable uniquely arcwise
connected continuum without the fixed point property*, Fund. Math. 228 (2015), 81–86). The
bridges of the model replace the identifications of the paper (a departure from the paper; the
model and these formulas are the agents' own).

The self-map sends the point of angle `θ` of the bridge `k` to the point of angle `π - θ` of the
bridge `k + 1`. The even bridges are parametrised by `Be x θ` and the odd ones by `Bo x θ`, with
`x = 1/(m + 1)` for the bridges `2m` and `2m + 1`; at `x = 0` they degenerate to the top ends
of the limit segments. On each family the self-map is given by an explicit formula (`GBe`,
`GBo`) whose composite with the parametrisation is continuous; we show continuity on each
family, agreement with the page map `G1` at the common points, that the images lie in the
continuum, and that there is no fixed point.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Fpf

/-! ### Values of the bridge data -/

private theorem sk_even (m : ℕ) : sk (2 * m) = 2 * (m : ℝ) + 1 := by
  simp [sk, Nat.mul_div_cancel_left m two_pos]

private theorem sk_odd (m : ℕ) : sk (2 * m + 1) = -(2 * (m : ℝ) + 3) := by
  have h : (2 * m + 1) / 2 = m := by omega
  simp [sk, h, Nat.not_even_bit1]

private theorem wPlus_even (m : ℕ) : wPlus (2 * m) = acc (2 * m) := by simp [wPlus]

private theorem wMinus_even (m : ℕ) : wMinus (2 * m) = acc (2 * m + 1) := by simp [wMinus]

private theorem wPlus_odd (m : ℕ) : wPlus (2 * m + 1) = acc (2 * m + 2) := by
  simp [wPlus, Nat.not_even_bit1]

private theorem wMinus_odd (m : ℕ) : wMinus (2 * m + 1) = acc (2 * m + 1) := by
  simp [wMinus, Nat.not_even_bit1]

private theorem fS_of_nonpos {s : ℝ} (hs : s ≤ 0) : fS s = s := by simp [fS, hs]

private theorem fS_of_one_le {s : ℝ} (hs : 1 ≤ s) : fS s = s + 2 := by
  rcases eq_or_lt_of_le hs with rfl | hs
  · norm_num [fS]
  · simp [fS, show ¬ s ≤ 0 by intro h; linarith, show ¬ s ≤ 1 by intro h; linarith]

private theorem fS_sk (k : ℕ) : -fS (sk k) = sk (k + 1) := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · rw [sk_even, sk_odd, fS_of_one_le (by have := m.cast_nonneg (α := ℝ); linarith)]; ring
  · rw [sk_odd, show 2 * m + 1 + 1 = 2 * (m + 1) by ring, sk_even,
      fS_of_nonpos (by have := m.cast_nonneg (α := ℝ); linarith)]
    push_cast; ring

private theorem sh_wPlus (k : ℕ) : sh (wPlus k) = wMinus (k + 1) := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · rw [wPlus_even, sh_acc, wMinus_odd]
  · rw [wPlus_odd, sh_acc, show 2 * m + 1 + 1 = 2 * (m + 1) by ring, wMinus_even]

private theorem sh_wMinus (k : ℕ) : sh (wMinus k) = wPlus (k + 1) := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · rw [wMinus_even, sh_acc, wPlus_odd]
  · rw [wMinus_odd, sh_acc, show 2 * m + 1 + 1 = 2 * (m + 1) by ring, wPlus_even]

/-- The end `θ = 0` of the bridge `k` is on the page `wPlus k`. -/
theorem bridgePt_zero (k : ℕ) : bridgePt k 0 = pt (sk k) (wPlus k) := by
  simp only [bridgePt, pt, Real.cos_zero, Real.sin_zero, Prod.mk.injEq, true_and]
  exact ⟨by ring, by ring⟩

/-- The end `θ = π` of the bridge `k` is on the page `wMinus k`. -/
theorem bridgePt_pi (k : ℕ) : bridgePt k π = pt (sk k) (wMinus k) := by
  simp only [bridgePt, pt, Real.cos_pi, Real.sin_pi, Prod.mk.injEq, true_and]
  exact ⟨by ring, by ring⟩

private theorem G1_bridgePt_zero (k : ℕ) : G1 (bridgePt k 0) = bridgePt (k + 1) π := by
  rw [bridgePt_zero, G1_pt, fS_sk, sh_wPlus, bridgePt_pi]

private theorem G1_bridgePt_pi (k : ℕ) : G1 (bridgePt k π) = bridgePt (k + 1) 0 := by
  rw [bridgePt_pi, G1_pt, fS_sk, sh_wMinus, bridgePt_zero]

private theorem cos_pi_mul_odd (m : ℕ) : Real.cos (π * (2 * (m : ℝ) + 1)) = -1 := by
  rw [show π * (2 * (m : ℝ) + 1) = π + (m : ℕ) * (2 * π) by ring, Real.cos_add_nat_mul_two_pi,
    Real.cos_pi]

/-! ### Parametrisations of the two families of bridges -/

/-- The factor `1 / (1 + |x|)`. -/
noncomputable def inv1 (x : ℝ) : ℝ := 1 / (1 + |x|)

private theorem continuous_inv1 : Continuous inv1 :=
  continuous_const.div (continuous_const.add continuous_abs) fun x ↦ by positivity

private theorem inv1_of_nonneg {x : ℝ} (hx : 0 ≤ x) : inv1 x = 1 / (1 + x) := by
  rw [inv1, abs_of_nonneg hx]

/-- The even bridges: `Be (1/(m+1)) θ = bridgePt (2m) θ`. -/
noncomputable def Be (x θ : ℝ) : E4 :=
  (2 - x / 2, 1, psi (2 - x / 2) * ((1 + x) * Real.cos θ),
    psi (2 - x / 2) * ((1 + x) * Real.sin θ))

/-- First coordinate of the odd bridges. -/
noncomputable def aO (x : ℝ) : ℝ := x * inv1 x / 2

/-- Positive page index of the odd bridges. -/
noncomputable def pO (x : ℝ) : ℝ := 1 + x * inv1 x

/-- Negative page index of the odd bridges. -/
def qO (x : ℝ) : ℝ := -1 - x

/-- The odd bridges: `Bo (1/(m+1)) θ = bridgePt (2m+1) θ`. -/
noncomputable def Bo (x θ : ℝ) : E4 :=
  (aO x, 1, psi (aO x) * ((pO x + qO x) / 2 + (pO x - qO x) / 2 * Real.cos θ),
    psi (aO x) * ((pO x - qO x) / 2 * Real.sin θ))

private theorem continuous_Be : Continuous fun p : ℝ × ℝ ↦ Be p.1 p.2 := by
  unfold Be psi; fun_prop

private theorem continuous_Bo : Continuous fun p : ℝ × ℝ ↦ Bo p.1 p.2 := by
  have := continuous_inv1
  unfold Bo aO pO qO psi; fun_prop

private theorem Be_eq (m : ℕ) (θ : ℝ) : Be (1 / ((m : ℝ) + 1)) θ = bridgePt (2 * m) θ := by
  have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have ha : alpha (sk (2 * m)) = 2 - 1 / ((m : ℝ) + 1) / 2 := by
    rw [sk_even, alpha_of_nonneg (by positivity)]
    field_simp; ring
  have hc : -Real.cos (π * sk (2 * m)) = 1 := by rw [sk_even, cos_pi_mul_odd]; ring
  simp only [bridgePt, Be, ha, hc, wPlus_even, wMinus_even, acc_even, acc_odd, Prod.mk.injEq]
  refine ⟨trivial, trivial, by ring, by ring⟩

private theorem Bo_eq (m : ℕ) (θ : ℝ) : Bo (1 / ((m : ℝ) + 1)) θ = bridgePt (2 * m + 1) θ := by
  have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hx : (0 : ℝ) ≤ 1 / ((m : ℝ) + 1) := by positivity
  have ha : aO (1 / ((m : ℝ) + 1)) = alpha (sk (2 * m + 1)) := by
    have h0 := m.cast_nonneg (α := ℝ)
    rw [sk_odd, alpha_of_nonpos (by linarith), aO, inv1_of_nonneg hx]
    have : ((m : ℝ) + 2) ≠ 0 := by positivity
    have e1 : 1 + 1 / ((m : ℝ) + 1) = ((m : ℝ) + 2) / ((m : ℝ) + 1) := by field_simp; ring
    rw [e1, show 1 - -(2 * (m : ℝ) + 3) = 2 * ((m : ℝ) + 2) by ring]
    field_simp
  have hp : pO (1 / ((m : ℝ) + 1)) = acc (2 * m + 2) := by
    rw [acc_succ_even, pO, inv1_of_nonneg hx]
    field_simp
  have hq : qO (1 / ((m : ℝ) + 1)) = acc (2 * m + 1) := by rw [acc_odd, qO]
  have hc : -Real.cos (π * sk (2 * m + 1)) = 1 := by
    rw [sk_odd, mul_neg, Real.cos_neg,
      show π * (2 * (m : ℝ) + 3) = π * (2 * ((m + 1 : ℕ) : ℝ) + 1) by push_cast; ring,
      cos_pi_mul_odd]
    ring
  simp only [Bo, bridgePt, ha, hp, hq, hc, wPlus_odd, wMinus_odd]

/-! ### The self-map on the bridges -/

/-- The set `{0} ∪ {1/(n+1)}` of parameters of the bridges. -/
noncomputable def Xs : Set ℝ := insert 0 (range fun n : ℕ ↦ 1 / ((n : ℝ) + 1))

/-- The parameter domain of a family of bridges. -/
noncomputable def Dom : Set (ℝ × ℝ) := Xs ×ˢ Icc 0 π

private theorem isCompact_Dom : IsCompact Dom := isCompact_invSucc.prod isCompact_Icc

private theorem mem_Xs_cases {x : ℝ} (hx : x ∈ Xs) : x = 0 ∨ ∃ m : ℕ, x = 1 / ((m : ℝ) + 1) := by
  rcases hx with rfl | ⟨m, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨m, rfl⟩

private theorem mem_Xs_bounds {x : ℝ} (hx : x ∈ Xs) : 0 ≤ x ∧ x ≤ 1 := by
  rcases mem_Xs_cases hx with rfl | ⟨m, rfl⟩
  · norm_num
  · refine ⟨by positivity, ?_⟩
    rw [div_le_one (by positivity)]
    have := m.cast_nonneg (α := ℝ); linarith

/-- The even bridges, as a compact subset of `ℝ⁴`. -/
noncomputable def pieceBe : Set E4 := (fun p : ℝ × ℝ ↦ Be p.1 p.2) '' Dom

/-- The odd bridges, as a compact subset of `ℝ⁴`. -/
noncomputable def pieceBo : Set E4 := (fun p : ℝ × ℝ ↦ Bo p.1 p.2) '' Dom

/-- The even bridges form a closed subset of `ℝ⁴`. -/
theorem isClosed_pieceBe : IsClosed pieceBe := (isCompact_Dom.image continuous_Be).isClosed

/-- The odd bridges form a closed subset of `ℝ⁴`. -/
theorem isClosed_pieceBo : IsClosed pieceBo := (isCompact_Dom.image continuous_Bo).isClosed

/-- The self-map on the even bridges. -/
noncomputable def GBe (y : E4) : E4 :=
  Bo (4 - 2 * y.1) (π - Real.arccos (y.2.2.1 / (psi y.1 * (1 + (4 - 2 * y.1)))))

/-- The parameter of an odd bridge from its first coordinate. -/
noncomputable def xO (a : ℝ) : ℝ := 2 * a / (1 - 2 * a)

/-- The self-map on the odd bridges. -/
noncomputable def GBo (y : E4) : E4 :=
  Be (xO y.1 * inv1 (xO y.1))
    (π - Real.arccos ((y.2.2.1 / psi y.1 - (pO (xO y.1) + qO (xO y.1)) / 2) /
      ((pO (xO y.1) - qO (xO y.1)) / 2)))

private theorem Bo_zero (θ θ' : ℝ) : Bo 0 θ = Bo 0 θ' := by simp [Bo, aO, psi]

private theorem Be_zero (θ : ℝ) : Be 0 θ = ((2 : ℝ), (1 : ℝ), (0 : ℝ), (0 : ℝ)) := by
  simp [Be, psi]

private theorem Bo_zero' (θ : ℝ) : Bo 0 θ = ((0 : ℝ), (1 : ℝ), (0 : ℝ), (0 : ℝ)) := by
  simp [Bo, aO, psi]

private theorem GBe_Be {x θ : ℝ} (hx : x ∈ Xs) (hθ : θ ∈ Icc 0 π) :
    GBe (Be x θ) = Bo x (π - θ) := by
  have hx1 : 4 - 2 * (2 - x / 2) = x := by ring
  simp only [GBe, Be, hx1]
  rcases mem_Xs_cases hx with rfl | ⟨m, rfl⟩
  · exact Bo_zero _ _
  obtain ⟨h0, h1⟩ := mem_Xs_bounds hx
  have hpos : 0 < 1 / ((m : ℝ) + 1) := by positivity
  have hψ : psi (2 - 1 / ((m : ℝ) + 1) / 2) * (1 + 1 / ((m : ℝ) + 1)) ≠ 0 :=
    (mul_pos (psi_pos ⟨by linarith, by linarith⟩) (by linarith)).ne'
  rw [← mul_assoc, mul_div_cancel_left₀ _ hψ, Real.arccos_cos hθ.1 hθ.2]

private theorem xO_aO {x : ℝ} (hx : 0 ≤ x) : xO (aO x) = x := by
  rw [xO, aO, inv1_of_nonneg hx]
  have : 1 + x ≠ 0 := by linarith
  field_simp
  ring

private theorem aO_bounds {x : ℝ} (hx : 0 < x) : 0 < aO x ∧ aO x < 1 / 2 := by
  rw [aO, inv1_of_nonneg hx.le]
  constructor
  · positivity
  · rw [mul_one_div, div_div, div_lt_div_iff₀ (by positivity) (by norm_num)]; linarith

private theorem GBo_Bo {x θ : ℝ} (hx : x ∈ Xs) (hθ : θ ∈ Icc 0 π) :
    GBo (Bo x θ) = Be (x * inv1 x) (π - θ) := by
  obtain ⟨h0, -⟩ := mem_Xs_bounds hx
  simp only [GBo, Bo, xO_aO h0]
  rcases eq_or_lt_of_le h0 with rfl | hpos
  · simp [Be, psi, inv1]
  have hψ : psi (aO x) ≠ 0 := (psi_pos ⟨(aO_bounds hpos).1, by linarith [(aO_bounds hpos).2]⟩).ne'
  have hd : (pO x - qO x) / 2 ≠ 0 := by
    rw [pO, qO, inv1_of_nonneg h0]
    have : 0 ≤ x * (1 / (1 + x)) := by positivity
    intro h; linarith
  rw [mul_div_cancel_left₀ _ hψ, add_sub_cancel_left, mul_div_cancel_left₀ _ hd,
    Real.arccos_cos hθ.1 hθ.2]

/-- The self-map is continuous on the even bridges. -/
theorem continuousOn_GBe : ContinuousOn GBe pieceBe := by
  refine continuousOn_image_of_isCompact isCompact_Dom isCompact_Dom.isClosed continuous_Be
    (H := fun p ↦ Bo p.1 (π - p.2)) ?_ ?_
  · exact (continuous_Bo.comp (continuous_fst.prodMk (continuous_const.sub continuous_snd)))
      |>.continuousOn
  · rintro ⟨x, θ⟩ ⟨hx, hθ⟩
    exact GBe_Be hx hθ

/-- The self-map is continuous on the odd bridges. -/
theorem continuousOn_GBo : ContinuousOn GBo pieceBo := by
  refine continuousOn_image_of_isCompact isCompact_Dom isCompact_Dom.isClosed continuous_Bo
    (H := fun p ↦ Be (p.1 * inv1 p.1) (π - p.2)) ?_ ?_
  · exact (continuous_Be.comp ((continuous_fst.mul (continuous_inv1.comp continuous_fst)).prodMk
      (continuous_const.sub continuous_snd))).continuousOn
  · rintro ⟨x, θ⟩ ⟨hx, hθ⟩
    exact GBo_Bo hx hθ

private theorem pi_sub_mem {θ : ℝ} (hθ : θ ∈ Icc 0 π) : π - θ ∈ Icc 0 π :=
  ⟨by linarith [hθ.2], by linarith [hθ.1]⟩

private theorem segI_top : ((0 : ℝ), (1 : ℝ), (0 : ℝ), (0 : ℝ)) ∈ segI := ⟨1, by norm_num, rfl⟩

private theorem segI'_top : ((2 : ℝ), (1 : ℝ), (0 : ℝ), (0 : ℝ)) ∈ segI' := ⟨1, by norm_num, rfl⟩

private theorem inv_succ_mul_inv1 (m : ℕ) :
    1 / ((m : ℝ) + 1) * inv1 (1 / ((m : ℝ) + 1)) = 1 / (((m + 1 : ℕ) : ℝ) + 1) := by
  rw [inv1_of_nonneg (by positivity)]
  have : (m : ℝ) + 1 ≠ 0 := by positivity
  push_cast
  field_simp

/-- The self-map on the even bridges: images in the continuum, no fixed point. -/
theorem GBe_mem_ne {y : E4} (hy : y ∈ pieceBe) : GBe y ∈ Xset ∧ GBe y ≠ y := by
  obtain ⟨⟨x, θ⟩, ⟨hx, hθ⟩, rfl⟩ := hy
  simp only
  rw [GBe_Be hx hθ]
  refine ⟨?_, fun h ↦ ?_⟩
  · rcases mem_Xs_cases hx with rfl | ⟨m, rfl⟩
    · rw [Bo_zero']; exact mem_Xset_of_segI segI_top
    · rw [Bo_eq]; exact mem_Xset_of_bridge ⟨_, pi_sub_mem hθ, rfl⟩
  · have h1 := congrArg Prod.fst h
    simp only [Bo, Be] at h1
    obtain ⟨h0, hle⟩ := mem_Xs_bounds hx
    rcases eq_or_lt_of_le h0 with rfl | hpos
    · simp [aO] at h1
    · linarith [(aO_bounds hpos).2]

/-- The self-map on the odd bridges: images in the continuum, no fixed point. -/
theorem GBo_mem_ne {y : E4} (hy : y ∈ pieceBo) : GBo y ∈ Xset ∧ GBo y ≠ y := by
  obtain ⟨⟨x, θ⟩, ⟨hx, hθ⟩, rfl⟩ := hy
  simp only
  rw [GBo_Bo hx hθ]
  refine ⟨?_, fun h ↦ ?_⟩
  · rcases mem_Xs_cases hx with rfl | ⟨m, rfl⟩
    · rw [zero_mul, Be_zero]; exact mem_Xset_of_segI' segI'_top
    · rw [inv_succ_mul_inv1, Be_eq]; exact mem_Xset_of_bridge ⟨_, pi_sub_mem hθ, rfl⟩
  · have h1 := congrArg Prod.fst h
    simp only [Bo, Be] at h1
    obtain ⟨h0, hle⟩ := mem_Xs_bounds hx
    have : x * inv1 x ≤ 1 := by
      rw [inv1_of_nonneg h0, mul_one_div, div_le_one (by linarith)]; linarith
    rcases eq_or_lt_of_le h0 with rfl | hpos
    · simp [aO] at h1
    · linarith [(aO_bounds hpos).2]

/-- On the points shared by an even bridge and a page, `GBe` agrees with `G1`. -/
theorem GBe_eq_G1 {y : E4} (hy : y ∈ pieceBe) (hF : y ∈ pieceF) : GBe y = G1 y := by
  obtain ⟨⟨x, θ⟩, ⟨hx, hθ⟩, rfl⟩ := hy
  simp only at hF ⊢
  rw [GBe_Be hx hθ]
  rcases mem_Xs_cases hx with rfl | ⟨m, rfl⟩
  · rw [Bo_zero', Be_zero, G1_right]
  rw [Be_eq] at hF ⊢
  have hd : (bridgePt (2 * m) θ).2.2.2 = 0 := by
    obtain ⟨z, -, hz⟩ := hF
    rw [← hz]; rfl
  rcases (show θ = 0 ∨ θ = π ∨ (0 < θ ∧ θ < π) by
      rcases eq_or_lt_of_le hθ.1 with h | h
      · exact Or.inl h.symm
      rcases eq_or_lt_of_le hθ.2 with h' | h'
      · exact Or.inr (Or.inl h')
      · exact Or.inr (Or.inr ⟨h, h'⟩)) with rfl | rfl | ⟨h1, h2⟩
  · rw [sub_zero, Bo_eq, G1_bridgePt_zero]
  · rw [sub_self, Bo_eq, G1_bridgePt_pi]
  · exfalso
    simp only [bridgePt] at hd
    rw [wPlus_even, wMinus_even, acc_even, acc_odd] at hd
    have hψ := psi_alpha_pos (sk (2 * m))
    have hs := Real.sin_pos_of_pos_of_lt_pi h1 h2
    have : 0 < 1 / ((m : ℝ) + 1) := by positivity
    have : 0 < (1 + 1 / ((m : ℝ) + 1) - (-1 - 1 / ((m : ℝ) + 1))) / 2 * Real.sin θ := by
      apply mul_pos _ hs; linarith
    exact (mul_pos hψ this).ne' hd

/-- On the points shared by an odd bridge and a page, `GBo` agrees with `G1`. -/
theorem GBo_eq_G1 {y : E4} (hy : y ∈ pieceBo) (hF : y ∈ pieceF) : GBo y = G1 y := by
  obtain ⟨⟨x, θ⟩, ⟨hx, hθ⟩, rfl⟩ := hy
  simp only at hF ⊢
  rw [GBo_Bo hx hθ]
  rcases mem_Xs_cases hx with rfl | ⟨m, rfl⟩
  · rw [zero_mul, Bo_zero', Be_zero, G1_left]
  rw [Bo_eq] at hF ⊢
  rw [inv_succ_mul_inv1]
  have hd : (bridgePt (2 * m + 1) θ).2.2.2 = 0 := by
    obtain ⟨z, -, hz⟩ := hF
    rw [← hz]; rfl
  rcases (show θ = 0 ∨ θ = π ∨ (0 < θ ∧ θ < π) by
      rcases eq_or_lt_of_le hθ.1 with h | h
      · exact Or.inl h.symm
      rcases eq_or_lt_of_le hθ.2 with h' | h'
      · exact Or.inr (Or.inl h')
      · exact Or.inr (Or.inr ⟨h, h'⟩)) with rfl | rfl | ⟨h1, h2⟩
  · rw [sub_zero, Be_eq, G1_bridgePt_zero, show 2 * (m + 1) = 2 * m + 1 + 1 by ring]
  · rw [sub_self, Be_eq, G1_bridgePt_pi, show 2 * (m + 1) = 2 * m + 1 + 1 by ring]
  · exfalso
    simp only [bridgePt] at hd
    rw [wPlus_odd, wMinus_odd, acc_succ_even, acc_odd] at hd
    have hψ := psi_alpha_pos (sk (2 * m + 1))
    have hs := Real.sin_pos_of_pos_of_lt_pi h1 h2
    have : 0 < 1 / ((m : ℝ) + 1 + 1) := by positivity
    have : 0 < 1 / ((m : ℝ) + 1) := by positivity
    have : 0 < (1 + 1 / ((m : ℝ) + 1 + 1) - (-1 - 1 / ((m : ℝ) + 1))) / 2 * Real.sin θ := by
      apply mul_pos _ hs; linarith
    exact (mul_pos hψ this).ne' hd

/-- Every bridge is covered by the two families. -/
theorem bridge_subset (k : ℕ) : bridge k ⊆ pieceBe ∪ pieceBo := by
  rintro _ ⟨θ, hθ, rfl⟩
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · exact Or.inl ⟨(1 / ((m : ℝ) + 1), θ), ⟨Or.inr ⟨m, rfl⟩, hθ⟩, Be_eq m θ⟩
  · exact Or.inr ⟨(1 / ((m : ℝ) + 1), θ), ⟨Or.inr ⟨m, rfl⟩, hθ⟩, Bo_eq m θ⟩

/-- The height of a bridge point is `1`. -/
theorem pieceBe_snd {y : E4} (hy : y ∈ pieceBe) : y.2.1 = 1 := by
  obtain ⟨_, -, rfl⟩ := hy; rfl

/-- The height of a bridge point is `1`. -/
theorem pieceBo_snd {y : E4} (hy : y ∈ pieceBo) : y.2.1 = 1 := by
  obtain ⟨_, -, rfl⟩ := hy; rfl

/-- The even and the odd bridges are disjoint. -/
theorem pieceBe_pieceBo {y : E4} (h1 : y ∈ pieceBe) (h2 : y ∈ pieceBo) : False := by
  obtain ⟨⟨x, θ⟩, ⟨hx, -⟩, rfl⟩ := h1
  obtain ⟨⟨x', θ'⟩, ⟨hx', -⟩, h⟩ := h2
  have h1 := congrArg Prod.fst h
  simp only [Bo, Be] at h1
  obtain ⟨-, hle⟩ := mem_Xs_bounds hx
  obtain ⟨h0', -⟩ := mem_Xs_bounds hx'
  rcases eq_or_lt_of_le h0' with rfl | hpos
  · simp [aO] at h1; linarith
  · linarith [(aO_bounds hpos).2]

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Fpf
