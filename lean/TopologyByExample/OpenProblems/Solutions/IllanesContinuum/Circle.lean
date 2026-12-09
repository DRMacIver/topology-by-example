/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.IllanesContinuum.Defs

/-!
# Combinatorics of arcs of the circle `ℝ/ℤ` used for Illanes's continuum

Elementary facts about the circle `ℝ/ℤ` (angles in turns) used in the proof that the continuum
`X` of A. Illanes, *A continuum whose hyperspace of subcontinua is not its continuous image*,
Proc. Amer. Math. Soc. 135 (2007), no. 12, 4019–4022, is not mapped continuously onto its
hyperspace of subcontinua. The published version was not read; the argument follows the author's
preprint of the same title (2005).

* Lifts and charts: `norm_coe_le_abs`, `exists_short_lift`, `exists_chart`.
* Arcs: `exists_arc` (the complementary arc of a closed set through a given point, with
  endpoints in the set), `exists_mem_arc_of_norm_lt`, `side_of_ne`, `add_coe_ne_of_mem`,
  `exists_near_arc`.
* `eq_univ_of_oneSide`: a set satisfying the one-side condition at two distinct points and
  coming within a third of their distance of every point is the whole circle. This replaces the
  classification of subcontinua of the circle used in the preprint's final step; the
  formulation and its case analysis are our own.

These facts are elementary and not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.IllanesContinuum

/-- Integers vanish on the circle. -/
theorem coe_intCast_eq_zero (n : ℤ) : ((n : ℝ) : Circ) = 0 := by
  rw [AddCircle.coe_eq_zero_iff]; exact ⟨n, by simp⟩

/-- Two reals with the same image on the circle differ by an integer. -/
theorem exists_int_of_coe_eq {a b : ℝ} (h : (a : Circ) = b) : ∃ n : ℤ, b - a = n := by
  have : ((b - a : ℝ) : Circ) = 0 := by rw [AddCircle.coe_sub, h, sub_self]
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff 1).1 this
  exact ⟨n, by simpa using hn.symm⟩

/-- No integer lies strictly between `0` and `1`. -/
theorem not_int_of_mem_Ioo {x : ℝ} (h0 : 0 < x) (h1 : x < 1) (n : ℤ) : x ≠ n := by
  rintro rfl
  have a : (0 : ℤ) < n := by exact_mod_cast h0
  have b : n < 1 := by exact_mod_cast h1
  omega

/-- The norm of a real number on the circle is at most its absolute value. -/
theorem norm_coe_le_abs (d : ℝ) : ‖(d : Circ)‖ ≤ |d| := by
  rw [UnitAddCircle.norm_eq]
  simpa using round_le d 0

/-- Any two points of the circle are joined by a lift of length the distance between them. -/
theorem exists_short_lift (x y : Circ) : ∃ d : ℝ, |d| = ‖y - x‖ ∧ x + (d : Circ) = y := by
  obtain ⟨r, hr⟩ := QuotientAddGroup.mk_surjective (y - x)
  change ((r : ℝ) : Circ) = y - x at hr
  refine ⟨r - round r, ?_, ?_⟩
  · rw [← hr, UnitAddCircle.norm_eq]
  · rw [AddCircle.coe_sub, coe_intCast_eq_zero, sub_zero, hr, add_sub_cancel]

/-- Every point of the circle is `c + y` for some `y ∈ [0, 1)`. -/
theorem exists_chart (c x : Circ) : ∃ y : ℝ, 0 ≤ y ∧ y < 1 ∧ c + (y : Circ) = x := by
  obtain ⟨r, hr⟩ := QuotientAddGroup.mk_surjective (x - c)
  change ((r : ℝ) : Circ) = x - c at hr
  refine ⟨Int.fract r, Int.fract_nonneg r, Int.fract_lt_one r, ?_⟩
  rw [Int.fract, AddCircle.coe_sub, coe_intCast_eq_zero, sub_zero, hr, add_sub_cancel]

/-- The component of the complement of a nonempty closed set containing a point `x₀` is an open
arc `κ + (α, β)`, with `0 ≤ α < u₀ < β ≤ 1`, whose endpoints lie in the closed set. -/
theorem exists_arc {K : Set Circ} (hK : IsClosed K) (hne : K.Nonempty) {x₀ : Circ}
    (hx₀ : x₀ ∉ K) :
    ∃ κ ∈ K, ∃ α u₀ β : ℝ, 0 ≤ α ∧ α < u₀ ∧ u₀ < β ∧ β ≤ 1 ∧ κ + (α : Circ) ∈ K ∧
      κ + (β : Circ) ∈ K ∧ κ + (u₀ : Circ) = x₀ ∧ ∀ t ∈ Ioo α β, κ + (t : Circ) ∉ K := by
  obtain ⟨κ, hκ⟩ := hne
  obtain ⟨u₀, hu₀0, hu₀1, hu₀⟩ := exists_chart κ x₀
  have hcont : Continuous fun t : ℝ => κ + (t : Circ) :=
    continuous_const.add (AddCircle.continuous_mk' 1)
  set T : Set ℝ := {t | κ + (t : Circ) ∈ K} with hT
  have hTc : IsClosed T := hK.preimage hcont
  have hAc : IsCompact (T ∩ Icc 0 u₀) := isCompact_Icc.inter_left hTc
  have hBc : IsCompact (T ∩ Icc u₀ 1) := isCompact_Icc.inter_left hTc
  have h0 : (0 : ℝ) ∈ T ∩ Icc 0 u₀ := ⟨by simpa [hT] using hκ, le_rfl, hu₀0⟩
  have h1 : (1 : ℝ) ∈ T ∩ Icc u₀ 1 := by
    refine ⟨?_, hu₀1.le, le_rfl⟩
    simp only [hT, mem_ofPred_eq]
    rw [show ((1 : ℝ) : Circ) = 0 by exact_mod_cast coe_intCast_eq_zero 1, add_zero]
    exact hκ
  have hα := hAc.sSup_mem ⟨0, h0⟩
  have hβ := hBc.sInf_mem ⟨1, h1⟩
  have hu₀T : u₀ ∉ T := fun h => hx₀ (hu₀ ▸ h)
  have hαu : sSup (T ∩ Icc 0 u₀) < u₀ :=
    lt_of_le_of_ne hα.2.2 fun h => hu₀T (h ▸ hα.1)
  have huβ : u₀ < sInf (T ∩ Icc u₀ 1) :=
    lt_of_le_of_ne hβ.2.1 fun h => hu₀T (h ▸ hβ.1)
  refine ⟨κ, hκ, sSup (T ∩ Icc 0 u₀), u₀, sInf (T ∩ Icc u₀ 1), hα.2.1, hαu, huβ, hβ.2.2,
    hα.1, hβ.1, hu₀, fun t ht htK => ?_⟩
  rcases le_total t u₀ with h | h
  · have : t ≤ sSup (T ∩ Icc 0 u₀) :=
      le_csSup hAc.bddAbove ⟨htK, hα.2.1.trans ht.1.le, h⟩
    exact absurd ht.1 (not_lt.2 this)
  · have : sInf (T ∩ Icc u₀ 1) ≤ t :=
      csInf_le hBc.bddBelow ⟨htK, h, ht.2.le.trans hβ.2.2⟩
    exact absurd ht.2 (not_lt.2 this)

/-- An open arc is a neighbourhood of each of its points. -/
theorem exists_mem_arc_of_norm_lt (κ : Circ) {α u₀ β : ℝ} (x : Circ)
    (hx : ‖x - (κ + (u₀ : Circ))‖ < min (u₀ - α) (β - u₀)) :
    ∃ t ∈ Ioo α β, κ + (t : Circ) = x := by
  obtain ⟨d, hd, hdx⟩ := exists_short_lift (κ + (u₀ : Circ)) x
  rw [← hd, lt_min_iff, abs_lt, abs_lt] at hx
  refine ⟨u₀ + d, ⟨by linarith [hx.1.1], by linarith [hx.2.2]⟩, ?_⟩
  rw [AddCircle.coe_add, ← add_assoc, hdx]

/-- A point `ζ` of the circle other than `κ + t` lies on at most one side of `t` in an arc
`κ + (α, β)` of length at most one. -/
theorem side_of_ne {κ ζ : Circ} {α β t : ℝ} (hαβ : β - α ≤ 1) (ht : t ∈ Ioo α β)
    (hζ : κ + (t : Circ) ≠ ζ) :
    (∀ u ∈ Ioc α t, κ + (u : Circ) ≠ ζ) ∨ (∀ u ∈ Ico t β, κ + (u : Circ) ≠ ζ) := by
  by_contra hc
  push Not at hc
  obtain ⟨⟨u₁, hu₁, h₁⟩, ⟨u₂, hu₂, h₂⟩⟩ := hc
  have hne₁ : u₁ ≠ t := by rintro rfl; exact hζ h₁
  have hne₂ : u₂ ≠ t := by rintro rfl; exact hζ h₂
  have hlt₁ : u₁ < t := lt_of_le_of_ne hu₁.2 hne₁
  have hlt₂ : t < u₂ := lt_of_le_of_ne hu₂.1 (Ne.symm hne₂)
  have h : ((u₁ : ℝ) : Circ) = u₂ := add_left_cancel (h₁.trans h₂.symm)
  obtain ⟨n, hn⟩ := exists_int_of_coe_eq h
  exact not_int_of_mem_Ioo (x := u₂ - u₁) (by linarith) (by linarith [hu₁.1, hu₂.2]) n hn

/-- An arc `c + [y₁, y₂]` with `0 < y₁ ≤ y₂ < 1` misses `c`. -/
theorem add_coe_ne_of_mem {c : Circ} {y₁ y₂ t : ℝ} (h₁ : 0 < y₁) (h₂ : y₂ < 1)
    (ht : t ∈ Icc y₁ y₂) : c + (t : Circ) ≠ c := by
  intro h
  have h0 : ((t : ℝ) : Circ) = ((0 : ℝ) : Circ) := by
    rw [AddCircle.coe_zero]; simpa using h
  obtain ⟨n, hn⟩ := exists_int_of_coe_eq h0
  exact not_int_of_mem_Ioo (x := t) (by linarith [ht.1]) (by linarith [ht.2]) (-n)
    (by push_cast; linarith)

/-- Every point of the circle is within `max y₁ (1 - y₂)` of the arc `c + [y₁, y₂]`, for
`0 ≤ y₁ ≤ y₂ ≤ 1`. -/
theorem exists_near_arc (c x : Circ) {y₁ y₂ : ℝ} (h₀ : 0 ≤ y₁) (h₁₂ : y₁ ≤ y₂) (h₂ : y₂ ≤ 1) :
    ∃ t ∈ Icc y₁ y₂, ‖x - (c + (t : Circ))‖ ≤ max y₁ (1 - y₂) := by
  obtain ⟨y, hy0, hy1, rfl⟩ := exists_chart c x
  have key : ∀ t : ℝ, ‖c + (y : Circ) - (c + (t : Circ))‖ ≤ |y - t| := fun t => by
    rw [add_sub_add_left_eq_sub, ← AddCircle.coe_sub]; exact norm_coe_le_abs _
  rcases lt_or_ge y y₁ with h | h
  · refine ⟨y₁, ⟨le_rfl, h₁₂⟩, (key y₁).trans ?_⟩
    rw [abs_of_neg (by linarith)]
    exact le_max_of_le_left (by linarith)
  rcases le_or_gt y y₂ with h' | h'
  · refine ⟨y, ⟨h, h'⟩, (key y).trans ?_⟩
    rw [sub_self, abs_zero]; exact le_max_of_le_left h₀
  · refine ⟨y₂, ⟨h₁₂, le_rfl⟩, (key y₂).trans ?_⟩
    have := h₂
    rw [abs_of_pos (by linarith)]
    exact le_max_of_le_right (by linarith)

/-- Change of chart: if `y + n = c + z` for an integer `n`, then `u + y = (u + c) + z`. -/
theorem add_coe_eq_add_coe_add {c y z : ℝ} (u : Circ) (n : ℤ) (h : y + n = c + z) :
    u + (y : Circ) = u + (c : Circ) + (z : Circ) := by
  have : ((y : ℝ) : Circ) = ((c + z : ℝ) : Circ) := by
    rw [← h, AddCircle.coe_add, coe_intCast_eq_zero, add_zero]
  rw [this, AddCircle.coe_add, add_assoc]

/-- The final step of the preprint, on the circle: a set satisfying the one-side condition at two
distinct points `u`, `v` and coming within a third of their distance of every point is the whole
circle. -/
theorem eq_univ_of_oneSide {A : Set Circ} {u v : Circ} (huv : u ≠ v) (hu : OneSide A u)
    (hv : OneSide A v) (hA : ∀ x : Circ, ∃ a ∈ A, ‖x - a‖ < ‖u - v‖ / 3) : A = univ := by
  obtain ⟨c, hc0, hc1, rfl⟩ := exists_chart u v
  have hcpos : 0 < c := by
    refine lt_of_le_of_ne hc0 ?_
    rintro rfl
    exact huv (by simp)
  have hδc : ‖u - (u + (c : Circ))‖ ≤ c := by
    rw [sub_add_cancel_left, norm_neg]
    simpa [abs_of_pos hcpos] using norm_coe_le_abs c
  have hδc' : ‖u - (u + (c : Circ))‖ ≤ 1 - c := by
    rw [sub_add_cancel_left, norm_neg]
    have : ((c : ℝ) : Circ) = ((c - 1 : ℝ) : Circ) := by
      rw [AddCircle.coe_sub, show ((1 : ℝ) : Circ) = 0 by exact_mod_cast coe_intCast_eq_zero 1,
        sub_zero]
    rw [this]
    refine (norm_coe_le_abs _).trans ?_
    rw [abs_of_neg (by linarith)]
    linarith
  have near : ∀ m : ℝ, ∃ y, |y - m| < ‖u - (u + (c : Circ))‖ / 3 ∧ u + (y : Circ) ∈ A := by
    intro m
    obtain ⟨a, ha, had⟩ := hA (u + (m : Circ))
    obtain ⟨d, hd, hda⟩ := exists_short_lift (u + (m : Circ)) a
    refine ⟨m + d, ?_, ?_⟩
    · rwa [add_sub_cancel_left, hd, norm_sub_rev]
    · rw [AddCircle.coe_add, ← add_assoc, hda]; exact ha
  obtain ⟨y₁, hy₁, ha₁⟩ := near (c / 2)
  obtain ⟨y₂, hy₂, ha₂⟩ := near ((1 + c) / 2)
  rw [abs_lt] at hy₁ hy₂
  have hy₁0 : 0 < y₁ := by linarith
  have hy₁c : y₁ < c := by linarith
  have hy₂c : c < y₂ := by linarith
  have hy₂1 : y₂ < 1 := by linarith
  have e₁ : u + (y₁ : Circ) = u + (c : Circ) + ((y₁ + 1 - c : ℝ) : Circ) :=
    add_coe_eq_add_coe_add u 1 (by push_cast; ring)
  have e₂ : u + (y₂ : Circ) = u + (c : Circ) + ((y₂ - c : ℝ) : Circ) :=
    add_coe_eq_add_coe_add u 0 (by push_cast; ring)
  refine eq_univ_of_forall fun p => ?_
  obtain ⟨y, hy0, hy1, rfl⟩ := exists_chart u p
  rcases lt_trichotomy y y₁ with h | rfl | h
  · rw [add_coe_eq_add_coe_add (c := c) (y := y) u 1 (z := y + 1 - c) (by push_cast; ring)]
    exact hv (y₂ - c) (y + 1 - c) (y₁ + 1 - c) (by linarith) (by linarith) (by linarith)
      (by linarith) (e₂ ▸ ha₂) (e₁ ▸ ha₁)
  · exact ha₁
  rcases lt_trichotomy y y₂ with h' | rfl | h'
  · exact hu y₁ y y₂ hy₁0 h h' hy₂1 ha₁ ha₂
  · exact ha₂
  · rw [add_coe_eq_add_coe_add (c := c) (y := y) u 0 (z := y - c) (by push_cast; ring)]
    exact hv (y₂ - c) (y - c) (y₁ + 1 - c) (by linarith) (by linarith) (by linarith)
      (by linarith) (e₂ ▸ ha₂) (e₁ ▸ ha₁)

end TopologyByExample.OpenProblems.Solutions.IllanesContinuum
