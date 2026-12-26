/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeCarry

/-!
# Moving a face of the Hilbert cube off the boundary

We construct a homeomorphism of the product of an interval and a Hilbert cube which changes the
first coordinate as little as we like, such that a point has an image without coordinates `1` or
`-1` whenever its coordinates other than the first belong to a given box in the interior. This is a
form of the theorem of O. H. Keller that the Hilbert cube is homogeneous. The homeomorphism is an
infinite composition of homeomorphisms of a square.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CubeMatch

section Square

variable (d : ℝ)

private noncomputable def chi (y : ℝ) : ℝ := max 0 (y - (1 - d)) / (2 * d)
private noncomputable def top (x : ℝ) : ℝ := min 1 (1 - d + 2 * d * (1 - x))

variable {d}

private theorem chi_nonneg (hd : 0 < d) (y : ℝ) : 0 ≤ chi d y :=
  div_nonneg (le_max_left _ _) (by linarith)

private theorem chi_le (hd : 0 < d) {y : ℝ} (hy : y ≤ 1) : chi d y ≤ 1 / 2 := by
  rw [chi, div_le_iff₀ (by linarith)]
  exact max_le (by linarith) (by linarith)

private theorem top_le (x : ℝ) : top d x ≤ 1 := min_le_left _ _

private theorem le_top (hd : 0 < d) {x : ℝ} (hx : x ≤ 1) : 1 - d ≤ top d x :=
  le_min (by linarith) (by nlinarith)

private theorem le_top_iff (hd : 0 < d) {x y : ℝ} (hx : x ≤ 1) (hy : y ≤ 1) :
    y ≤ top d x ↔ x ≤ 1 - chi d y := by
  have h : x ≤ 1 - chi d y ↔ max 0 (y - (1 - d)) ≤ 2 * d * (1 - x) := by
    rw [le_sub_comm, chi, div_le_iff₀ (by linarith)]
    rw [mul_comm]
  rw [h, max_le_iff, top, le_min_iff]
  constructor
  · exact fun h ↦ ⟨by nlinarith, by linarith [h.2]⟩
  · exact fun h ↦ ⟨hy, by linarith [h.2]⟩

private noncomputable def lower (y c : ℝ) : ℝ := c - chi d y * max 0 c
private noncomputable def raise (y x : ℝ) : ℝ := min 0 x + max 0 x / (1 - chi d y)

private theorem lower_le (hd : 0 < d) {y c : ℝ} (hy : y ≤ 1) (hc : c ≤ 1) :
    lower (d := d) y c ≤ 1 - chi d y := by
  have h1 := chi_le hd hy
  have h0 := chi_nonneg hd y
  rw [lower]
  rcases le_total 0 c with h | h
  · rw [max_eq_right h]
    nlinarith
  · rw [max_eq_left h]
    linarith

private theorem lower_mem (hd : 0 < d) {y c : ℝ} (hy : y ≤ 1) (hc : c ∈ Icc (-1 : ℝ) 1) :
    lower (d := d) y c ∈ Icc (-1 : ℝ) 1 := by
  have h1 := chi_le hd hy
  have h0 := chi_nonneg hd y
  refine ⟨?_, (lower_le hd hy hc.2).trans (by linarith)⟩
  rw [lower]
  rcases le_total 0 c with h | h
  · rw [max_eq_right h]
    nlinarith
  · rw [max_eq_left h]
    linarith [hc.1]

private theorem raise_mem (hd : 0 < d) {y x : ℝ} (hy : y ≤ 1) (hx : -1 ≤ x)
    (h : x ≤ 1 - chi d y) : raise (d := d) y x ∈ Icc (-1 : ℝ) 1 := by
  have h1 := chi_le hd hy
  have h2 : 0 < 1 - chi d y := by linarith
  rw [raise]
  rcases le_total 0 x with h' | h'
  · rw [max_eq_right h', min_eq_left h', zero_add]
    exact ⟨le_trans (by norm_num) (div_nonneg h' h2.le), (div_le_one h2).2 h⟩
  · rw [max_eq_left h', min_eq_right h', zero_div, _root_.add_zero]
    exact ⟨hx, by linarith⟩

private theorem lower_raise (hd : 0 < d) {y : ℝ} (hy : y ≤ 1) (x : ℝ) :
    lower (d := d) y (raise (d := d) y x) = x := by
  have h1 := chi_le hd hy
  have h2 : 0 < 1 - chi d y := by linarith
  rw [raise]
  rcases le_total 0 x with h' | h'
  · rw [max_eq_right h', min_eq_left h', zero_add, lower, max_eq_right (div_nonneg h' h2.le)]
    field_simp
  · rw [max_eq_left h', min_eq_right h', zero_div, _root_.add_zero, lower, max_eq_left h', mul_zero,
      sub_zero]

private theorem raise_lower (hd : 0 < d) {y : ℝ} (hy : y ≤ 1) (c : ℝ) :
    raise (d := d) y (lower (d := d) y c) = c := by
  have h1 := chi_le hd hy
  have h2 : 0 < 1 - chi d y := by linarith
  rcases le_total 0 c with h' | h'
  · have h3 : lower (d := d) y c = (1 - chi d y) * c := by
      rw [lower, max_eq_right h']
      ring
    rw [h3, raise, max_eq_right (mul_nonneg h2.le h'), min_eq_left (mul_nonneg h2.le h'), zero_add,
      mul_div_cancel_left₀ _ h2.ne']
  · rw [lower, max_eq_left h', mul_zero, sub_zero, raise, max_eq_left h', min_eq_right h', zero_div,
      _root_.add_zero]

private theorem abs_lower_sub_le (hd : 0 < d) {y : ℝ} (hy : y ≤ 1) (c c' : ℝ) :
    |lower (d := d) y c - lower (d := d) y c'| ≤ |c - c'| := by
  have h1 := chi_le hd hy
  have h0 := chi_nonneg hd y
  wlog h : c' ≤ c generalizing c c'
  · rw [abs_sub_comm, abs_sub_comm c]
    exact this c' c (le_of_not_ge h)
  have h2 : 0 ≤ max 0 c - max 0 c' := sub_nonneg.2 (max_le_max le_rfl h)
  have h3 : max 0 c - max 0 c' ≤ c - c' := by
    have := max_le_max (le_refl (0 : ℝ)) h
    rcases le_total 0 c with h4 | h4 <;> rcases le_total 0 c' with h5 | h5 <;>
      simp only [h4, h5, max_eq_left, max_eq_right] <;> linarith
  rw [abs_of_nonneg (sub_nonneg.2 h), show lower (d := d) y c - lower (d := d) y c' =
    c - c' - chi d y * (max 0 c - max 0 c') by rw [lower, lower]; ring, abs_le]
  constructor <;> nlinarith

private theorem abs_top_sub_le (hd : 0 < d) (x x' : ℝ) :
    |top d x - top d x'| ≤ 2 * d * |x - x'| := by
  rw [top, top]
  refine (abs_min_sub_min_le_max 1 _ 1 _).trans (max_le ?_ (le_of_eq ?_))
  · rw [sub_self, abs_zero]
    positivity
  · rw [show 1 - d + 2 * d * (1 - x) - (1 - d + 2 * d * (1 - x')) = 2 * d * (x' - x) by ring,
      abs_mul, abs_of_pos (by linarith), abs_sub_comm]

private noncomputable def widen (y x : ℝ) : ℝ := -1 + 2 * (1 + y) / (1 + top d x)
private noncomputable def shrink (z x : ℝ) : ℝ := -1 + (1 + z) * (1 + top d x) / 2

private theorem shrink_le {z x : ℝ} (hz : z ≤ 1) (h : 0 < 1 + top d x) :
    shrink (d := d) z x ≤ top d x := by
  rw [shrink]
  nlinarith

private noncomputable def square (hd : 0 < d) (hd' : d ≤ 1 / 8) : Seg × Seg ≃ₜ Seg × Seg :=
  have htop {x : ℝ} (hx : x ≤ 1) : 0 < 1 + top d x := by linarith [le_top hd hx]
  have hs (p : Seg × Seg) : shrink (d := d) p.1 p.2 ∈ Icc (-1 : ℝ) 1 := by
    have h1 := htop p.2.property.2
    have h2 := p.1.property.1
    exact ⟨by rw [shrink]; nlinarith, (shrink_le p.1.property.2 h1).trans (top_le _)⟩
  have hw (p : Seg × Seg) :
      widen (d := d) p.1 (lower (d := d) p.1 p.2) ∈ Icc (-1 : ℝ) 1 := by
    have h0 := lower_mem hd p.1.property.2 p.2.property
    have h1 := htop h0.2
    have h2 := p.1.property.1
    have h3 := (le_top_iff hd h0.2 p.1.property.2).2 (lower_le hd p.1.property.2 p.2.property.2)
    refine ⟨?_, ?_⟩
    · have : 0 ≤ 2 * (1 + (p.1 : ℝ)) / (1 + top d (lower (d := d) p.1 p.2)) :=
        div_nonneg (by linarith) h1.le
      rw [widen]
      linarith
    · have : 2 * (1 + (p.1 : ℝ)) / (1 + top d (lower (d := d) p.1 p.2)) ≤ 2 := by
        rw [div_le_iff₀ h1]
        linarith
      rw [widen]
      linarith
  (Continuous.homeoOfEquivCompactToT2 (f :=
    { toFun := fun p ↦ (⟨shrink (d := d) p.1 p.2, hs p⟩,
        ⟨raise (d := d) (shrink (d := d) p.1 p.2) p.2, raise_mem hd (hs p).2 p.2.property.1
          ((le_top_iff hd p.2.property.2 (hs p).2).1
            (shrink_le p.1.property.2 (htop p.2.property.2)))⟩)
      invFun := fun p ↦ (⟨widen (d := d) p.1 (lower (d := d) p.1 p.2), hw p⟩,
        ⟨lower (d := d) p.1 p.2, lower_mem hd p.1.property.2 p.2.property⟩)
      left_inv := fun p ↦ by
        have h1 := (htop p.2.property.2).ne'
        have h2 : lower (d := d) (shrink (d := d) p.1 p.2)
          (raise (d := d) (shrink (d := d) p.1 p.2) p.2) = p.2 := lower_raise hd (hs p).2 _
        refine Prod.ext (Subtype.ext ?_) (Subtype.ext h2)
        change widen (d := d) (shrink (d := d) p.1 p.2) (lower (d := d) (shrink (d := d) p.1 p.2)
          (raise (d := d) (shrink (d := d) p.1 p.2) p.2)) = p.1
        rw [h2, widen, shrink]
        field_simp
        ring
      right_inv := fun p ↦ by
        have h0 := lower_mem hd p.1.property.2 p.2.property
        have h1 := (htop h0.2).ne'
        have h2 : shrink (d := d) (widen (d := d) p.1 (lower (d := d) p.1 p.2))
            (lower (d := d) p.1 p.2) = p.1 := by
          rw [widen, shrink]
          field_simp
          ring
        refine Prod.ext (Subtype.ext h2) (Subtype.ext ?_)
        change raise (d := d) (shrink (d := d) (widen (d := d) p.1 (lower (d := d) p.1 p.2))
          (lower (d := d) p.1 p.2)) (lower (d := d) p.1 p.2) = p.2
        rw [h2]
        exact raise_lower hd p.1.property.2 _ })
    (by
      have h1 : Continuous fun p : Seg × Seg ↦ shrink (d := d) p.1 p.2 := by
        unfold shrink top
        fun_prop
      refine (h1.subtype_mk _).prodMk (Continuous.subtype_mk ?_ _)
      have h2 : Continuous fun p : Seg × Seg ↦ (p.2 : ℝ) := by fun_prop
      refine (continuous_const.min h2).add ((continuous_const.max h2).div ?_ fun p ↦ ?_)
      · unfold chi
        exact continuous_const.sub
          ((continuous_const.max (h1.sub continuous_const)).div_const _)
      · linarith [chi_le hd (hs p).2])).symm

private theorem square_contract (hd : 0 < d) (hd' : d ≤ 1 / 8) (y c c' : Seg) :
    |((square hd hd' (y, c)).1 : ℝ) - (square hd hd' (y, c')).1| ≤ 1 / 2 * |(c : ℝ) - c'| := by
  change |widen (d := d) y (lower (d := d) y c) - widen (d := d) y (lower (d := d) y c')| ≤ _
  have h1 := le_top hd (lower_mem hd y.property.2 c.property).2
  have h2 := le_top hd (lower_mem hd y.property.2 c'.property).2
  have h3 := (abs_top_sub_le hd (lower (d := d) y c) (lower (d := d) y c')).trans
    (mul_le_mul_of_nonneg_left (abs_lower_sub_le hd y.property.2 c c') (by linarith))
  set a := top d (lower (d := d) y c)
  set b := top d (lower (d := d) y c')
  have h4 := y.property
  have h5 : widen (d := d) y (lower (d := d) y c) - widen (d := d) y (lower (d := d) y c') =
      2 * (1 + y) * (b - a) / ((1 + a) * (1 + b)) := by
    change -1 + 2 * (1 + (y : ℝ)) / (1 + a) - (-1 + 2 * (1 + (y : ℝ)) / (1 + b)) = _
    have ha : 1 + a ≠ 0 := by linarith
    have hb : 1 + b ≠ 0 := by linarith
    field_simp
    ring
  have h6 : 2 ≤ (1 + a) * (1 + b) := by nlinarith
  rw [h5, abs_div, abs_of_pos (show 0 < (1 + a) * (1 + b) by linarith), div_le_iff₀ (by linarith),
    abs_mul, abs_of_nonneg (show 0 ≤ 2 * (1 + (y : ℝ)) by linarith [h4.1]), abs_sub_comm]
  have h7 : 0 ≤ |(c : ℝ) - c'| := abs_nonneg _
  have h8 : 0 ≤ |a - b| := abs_nonneg _
  calc 2 * (1 + (y : ℝ)) * |a - b| ≤ 4 * |a - b| :=
        mul_le_mul_of_nonneg_right (by linarith [h4.2]) h8
    _ ≤ 4 * (1 / 4 * |(c : ℝ) - c'|) := by
        refine mul_le_mul_of_nonneg_left (h3.trans ?_) (by norm_num)
        exact mul_le_mul_of_nonneg_right (by linarith) h7
    _ = 1 / 2 * |(c : ℝ) - c'| * 2 := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left h6 (by positivity)

private theorem square_symm_fst (hd : 0 < d) (hd' : d ≤ 1 / 8) (p : Seg × Seg) :
    (((square hd hd').symm p).1 : ℝ) = shrink (d := d) p.1 p.2 := rfl

private theorem square_symm_snd (hd : 0 < d) (hd' : d ≤ 1 / 8) (p : Seg × Seg) :
    (((square hd hd').symm p).2 : ℝ) = raise (d := d) (shrink (d := d) p.1 p.2) p.2 := rfl

end Square

/-- A homeomorphism which moves the upper end point of the first coordinate. -/
theorem exists_upper {η : ℝ} (hη : 0 < η) : ∃ V : Seg × Cube ≃ₜ Cube,
    (∀ p, |(V p 0 : ℝ) - p.1| ≤ η) ∧ ∀ p : Seg × Cube, (∀ k, (1 / 2 : ℝ) < p.2 k) →
      (∀ k, (V p k : ℝ) < 1) ∧ (∀ k, (-1 : ℝ) < V p (k + 1)) ∧
        ((-1 : ℝ) < p.1 → (-1 : ℝ) < V p 0) := by
  let d := min η (1 / 8)
  have hd : 0 < d := lt_min hη (by norm_num)
  have hd' : d ≤ 1 / 8 := min_le_right _ _
  obtain ⟨V, hV⟩ := exists_recursion (F := square hd hd') (square_contract hd hd')
  have h1 (p : Seg × Cube) (k : ℕ) :
      (V p k : ℝ) = shrink (d := d) (carry (square hd hd') p k) (p.2 k) := by
    rw [← square_symm_fst hd hd' (_, _), hV]
  have h2 (p : Seg × Cube) (k : ℕ) : (carry (square hd hd') p (k + 1) : ℝ) =
      raise (d := d) (V p k) (p.2 k) := by
    rw [h1, ← square_symm_snd hd hd' (_, _), hV]
  have hlow (p : Seg × Cube) (k : ℕ) (h : (-1 : ℝ) < carry (square hd hd') p k) :
      (-1 : ℝ) < V p k := by
    rw [h1, shrink]
    have h3 := le_top hd (p.2 k).property.2
    have : 0 < (1 + (carry (square hd hd') p k : ℝ)) * (1 + top d (p.2 k)) / 2 :=
      div_pos (mul_pos (by linarith) (by linarith)) two_pos
    linarith
  refine ⟨V, fun p ↦ ?_, fun p hp ↦ ⟨fun k ↦ ?_, fun k ↦ hlow p _ ?_, fun h ↦ hlow p 0 h⟩⟩
  · rw [h1, carry_zero, shrink]
    have h3 := le_top hd (p.2 0).property.2
    have h4 := top_le (d := d) (p.2 0)
    have h5 := p.1.property
    have h6 : d ≤ η := min_le_left _ _
    rw [show -1 + (1 + (p.1 : ℝ)) * (1 + top d (p.2 0)) / 2 - p.1 =
      (1 + p.1) * (top d (p.2 0) - 1) / 2 by ring, abs_le]
    constructor <;> nlinarith [h5.1, h5.2]
  · have h3 := le_top hd (p.2 k).property.2
    rw [h1]
    refine (shrink_le (carry (square hd hd') p k).property.2 (by linarith)).trans_lt ?_
    exact (min_le_right _ _).trans_lt (by nlinarith [hp k])
  · rw [h2, raise, max_eq_right (by linarith [hp k]), min_eq_left (by linarith [hp k]), zero_add]
    have h3 := chi_le hd (V p k).property.2
    exact lt_of_lt_of_le (by norm_num) (div_nonneg (by linarith [hp k]) (by linarith))

end TopologyByExample.OpenProblems.Resolved.CubeMatch

end
