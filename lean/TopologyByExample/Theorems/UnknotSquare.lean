/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Controlled motions of a square

On a square with coordinates `(r,t)`, holding `min r t` constant leaves a bent
interval parametrized by `t-r`. Reparametrize each such interval by an increasing
map to push the edge `r=0` up or down. This realizes a prescribed displacement on
that edge to arbitrarily small error while bounding movement on the whole square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set unitInterval Function

namespace TopologyByExample.Unknot

noncomputable section

private def base (p : I × I) : ℝ := min (p.1 : ℝ) (p.2 : ℝ)

private def offset (p : I × I) : ℝ := (p.2 : ℝ) - p.1

private theorem base_mem (p : I × I) : base p ∈ I :=
  ⟨le_min p.1.property.1 p.2.property.1, (min_le_left _ _).trans p.1.property.2⟩

private theorem offset_le (p : I × I) : |offset p| ≤ 1 - base p := by
  unfold base offset
  rw [abs_le]
  constructor
  · linarith [min_le_right (p.1 : ℝ) (p.2 : ℝ), p.1.property.2]
  · linarith [min_le_left (p.1 : ℝ) (p.2 : ℝ), p.2.property.2]

private def point (b d : ℝ) (hb : b ∈ I) (hd : |d| ≤ 1 - b) : I × I :=
  (⟨b + max (-d) 0, add_nonneg hb.1 (le_max_right _ _),
    by linarith [max_le ((neg_le_abs d).trans hd) (sub_nonneg.mpr hb.2)]⟩,
   ⟨b + max d 0, add_nonneg hb.1 (le_max_right _ _),
    by linarith [max_le (abs_le.mp hd).2 (sub_nonneg.mpr hb.2)]⟩)

private theorem base_point {b d : ℝ} {hb hd} : base (point b d hb hd) = b := by
  unfold base point
  dsimp
  rcases le_total d 0 with h | h
  · simp [h]
  · simp [h]

private theorem offset_point {b d : ℝ} {hb hd} : offset (point b d hb hd) = d := by
  unfold offset point
  dsimp
  rcases le_total d 0 with h | h
  · simp [max_eq_right h, max_eq_left (neg_nonneg.mpr h)]
  · simp [max_eq_right (neg_nonpos.mpr h), max_eq_left h]

private theorem point_offset (p : I × I) :
    point (base p) (offset p) (base_mem p) (offset_le p) = p := by
  apply Prod.ext <;> apply Subtype.ext <;> simp only [point, base, offset] <;> grind

private def move (α u b d : ℝ) : ℝ := d + (1 - α) * min (1 - b - |d|) (max u 0)

variable {α : ℝ} (hα : 0 < α) (hα' : α < 1)

include hα hα' in
private theorem strictMono_move (u b : ℝ) : StrictMono (move α u b) := by
  intro s t h
  have h₁ := abs_min_sub_min_le_max (1 - b - |s|) (max u 0) (1 - b - |t|) (max u 0)
  rw [sub_self, abs_zero, max_eq_left (abs_nonneg (1 - b - |s| - (1 - b - |t|))),
    sub_sub_sub_cancel_left,
    abs_sub_comm |t|] at h₁
  have h₂ := h₁.trans (abs_abs_sub_abs_le_abs_sub s t)
  rw [abs_of_neg (sub_neg.mpr h)] at h₂
  unfold move
  linarith [mul_le_mul_of_nonneg_left (abs_le.mp h₂).2 (sub_nonneg.mpr hα'.le),
    mul_pos hα (sub_pos.mpr h)]

private theorem endpoints (u : ℝ) {b : ℝ} (hb : b ∈ I) :
    move α u b (-(1-b)) = -(1-b) ∧ move α u b (1-b) = 1-b := by
  simp only [move, abs_neg, abs_of_nonneg (sub_nonneg.mpr hb.2), sub_self,
    min_eq_left (le_max_right u 0), mul_zero, add_zero, and_self]

include hα hα' in
private theorem move_le (u : ℝ) (p : I × I) : |move α u (base p) (offset p)| ≤ 1 - base p := by
  have hm := (strictMono_move hα hα' u (base p)).monotone
  obtain ⟨h₁, h₂⟩ := abs_le.mp (offset_le p)
  rw [abs_le]
  exact ⟨(endpoints u (base_mem p)).1.symm.trans_le (hm h₁),
    (hm h₂).trans_eq (endpoints u (base_mem p)).2⟩

private def up (hα : 0 < α) (hα' : α < 1) (u : ℝ) (p : I × I) : I × I :=
  point (base p) (move α u (base p) (offset p)) (base_mem p) (move_le hα hα' u p)

private theorem continuous_up : Continuous fun z : ℝ × I × I ↦ up hα hα' z.1 z.2 := by
  unfold up point base offset move
  fun_prop

private theorem up_zero (p : I × I) : up hα hα' 0 p = p := by
  have h : move α 0 (base p) (offset p) = offset p := by
    simp [move, min_eq_right (sub_nonneg.mpr (offset_le p))]
  unfold up
  simp only [h, point_offset]

private theorem bijective_up (u : ℝ) : Bijective (up hα hα' u) := by
  constructor
  · intro p q hpq
    have hb := congrArg base hpq
    have hd := congrArg offset hpq
    simp only [up, base_point, offset_point] at hb hd
    rw [hb] at hd
    have hd' := (strictMono_move hα hα' u _).injective hd
    conv_lhs => rw [← point_offset p]
    simp only [hb, hd', point_offset]
  · intro p
    obtain ⟨hl, hr⟩ := endpoints (α := α) u (base_mem p)
    have he : offset p ∈ Icc (move α u (base p) (-(1-base p)))
        (move α u (base p) (1-base p)) := by
      rw [hl, hr]
      exact abs_le.mp (offset_le p)
    have hn := sub_nonneg.mpr (base_mem p).2
    have hc : Continuous (move α u (base p)) := by unfold move; fun_prop
    obtain ⟨d, hd, hm⟩ := intermediate_value_Icc (neg_le_self hn) hc.continuousOn he
    refine ⟨point (base p) d (base_mem p) (abs_le.mpr hd), ?_⟩
    simp only [up, base_point, offset_point, hm, point_offset]

private theorem up_dist (u : ℝ) (hu : 0 ≤ u) (p : I × I) :
    |((up hα hα' u p).2 : ℝ) - p.2| ≤ u := by
  let b := base p
  let d := offset p
  have he : (p.2 : ℝ) = b + max d 0 :=
    congrArg (fun q : I × I ↦ (q.2 : ℝ)) (point_offset p).symm
  change |(b + max (move α u b d) 0) - p.2| ≤ u
  rw [he, add_sub_add_left_eq_sub]
  apply (abs_max_sub_max_le_abs _ _ _).trans
  rw [move, add_sub_cancel_left, max_eq_left hu]
  have hn := le_min (sub_nonneg.mpr (offset_le p)) hu
  rw [abs_of_nonneg (mul_nonneg (sub_nonneg.mpr hα'.le) hn)]
  exact (mul_le_of_le_one_left hn (sub_le_self _ hα.le)).trans (min_le_right _ _)

private theorem up_face (t y z : I) (hzy : (z : ℝ) ≤ y) :
    (up hα hα' (y - (z : ℝ)) (0,t)).1 = 0 ∧
      |((up hα hα' (y - (z : ℝ)) (0,t)).2 : ℝ) - y| ≤ |(t : ℝ) - z| + α := by
  let u := min (1 - (t : ℝ)) (y - (z : ℝ))
  have hu : 0 ≤ u := le_min (sub_nonneg.mpr t.property.2) (sub_nonneg.mpr hzy)
  have he : move α (y - (z : ℝ)) (base (0,t)) (offset (0,t)) = t + (1 - α) * u := by
    simp only [move, offset, base, Set.Icc.coe_zero, min_eq_left t.property.1,
      sub_zero, abs_of_nonneg t.property.1, max_eq_left (sub_nonneg.mpr hzy), u]
  have hn := add_nonneg t.property.1 (mul_nonneg (sub_nonneg.mpr hα'.le) hu)
  constructor
  · apply Subtype.ext
    simp only [up, point, he]
    simp only [max_eq_right (neg_nonpos.mpr hn), base, Set.Icc.coe_zero,
      min_eq_left t.property.1, add_zero]
  · simp only [up, point, he]
    simp only [max_eq_left hn, base, Set.Icc.coe_zero, min_eq_left t.property.1,
      zero_add]
    have hu₁ : t + u - (y : ℝ) ≤ |(t : ℝ) - z| := by
      linarith [min_le_right (1 - (t : ℝ)) (y - (z : ℝ)), le_abs_self ((t : ℝ) - z)]
    have hu₂ : (y : ℝ) - |(t : ℝ) - z| - t ≤ u := by
      apply le_min
      · linarith [abs_nonneg ((t : ℝ) - z), y.property.2]
      · linarith [neg_le_abs ((t : ℝ) - z)]
    have hu₃ : u ≤ 1 := (min_le_left _ _).trans (sub_le_self _ t.property.1)
    rw [abs_le]
    constructor <;> linarith [mul_nonneg hα.le hu, mul_le_of_le_one_right hα.le hu₃]

private theorem up_full (t : I) : 1 - ((up hα hα' 1 (0,t)).2 : ℝ) ≤ α := by
  have he : move α 1 (base (0,t)) (offset (0,t)) = t + (1 - α) * (1 - (t : ℝ)) := by
    simp only [move, offset, base, Set.Icc.coe_zero, min_eq_left t.property.1, sub_zero,
      abs_of_nonneg t.property.1, max_eq_left zero_le_one, min_eq_left (sub_le_self _ t.property.1)]
  simp only [up, point, he]
  simp only [base, Set.Icc.coe_zero, min_eq_left t.property.1, zero_add]
  linarith [le_max_left ((t : ℝ) + (1 - α) * (1 - (t : ℝ))) 0, mul_nonneg hα.le t.property.1]

private def flip (p : I × I) : I × I := (p.1, σ p.2)

private theorem flip_flip (p : I × I) : flip (flip p) = p := by simp [flip]

private def slide (hα : 0 < α) (hα' : α < 1) (y z : I) (p : I × I) : I × I :=
  if (z : ℝ) ≤ y then up hα hα' (y - (z : ℝ)) p
  else flip (up hα hα' (z - (y : ℝ)) (flip p))

/-- A continuous family of square bijections indexed by the desired and estimated
initial values. On the edge `r=0`, the error in the result is bounded by the error
in the estimate plus `α`. Everywhere, movement of the second coordinate is at most
the distance between the parameters. -/
theorem exists_slide (hα : 0 < α) (hα' : α < 1) :
    ∃ f : I → I → I × I → I × I,
      (Continuous fun z : I × I × I × I ↦ f z.1 z.2.1 z.2.2) ∧
      (∀ y z, Bijective (f y z)) ∧
      (∀ y z p, |((f y z p).2 : ℝ) - p.2| ≤ |(y : ℝ) - z|) ∧
      (∀ y z t, (f y z (0,t)).1 = 0 ∧ |((f y z (0,t)).2 : ℝ) - y| ≤ |(t : ℝ) - z| + α) ∧
      ∀ t, ((f 0 1 (0,t)).2 : ℝ) ≤ α := by
  have hb : Bijective flip := Involutive.bijective flip_flip
  have hc : Continuous flip := continuous_fst.prodMk (continuous_symm.comp continuous_snd)
  refine ⟨slide hα hα', ?_, ?_, ?_, ?_, ?_⟩
  · unfold slide
    refine Continuous.if_le ?_ ?_ (by fun_prop) (by fun_prop) ?_
    · exact (continuous_up hα hα').comp (f := fun z : I × I × I × I ↦
        ((z.1 : ℝ) - z.2.1, z.2.2)) (by fun_prop)
    · exact hc.comp ((continuous_up hα hα').comp (f := fun z : I × I × I × I ↦
        ((z.2.1 : ℝ) - z.1, flip z.2.2)) (by fun_prop))
    intro x hx
    rw [hx, sub_self, up_zero, up_zero, flip_flip]
  · intro y z
    unfold slide
    by_cases h : (z : ℝ) ≤ y
    · simp only [ite_eq_left h]
      exact bijective_up _ _ _
    · simp only [ite_eq_right h]
      exact hb.comp ((bijective_up _ _ _).comp hb)
  · intro y z p
    unfold slide
    split
    · next h => rw [abs_of_nonneg (sub_nonneg.mpr h)]; exact up_dist _ _ _ (sub_nonneg.mpr h) _
    · next h =>
      have h₁ := sub_nonneg.mpr (le_of_not_ge h)
      rw [abs_sub_comm (y : ℝ), abs_of_nonneg h₁]
      have h₂ := up_dist hα hα' _ h₁ (flip p)
      change |1 - ((up hα hα' _ (flip p)).2 : ℝ) - p.2| ≤ _
      simp only [flip, coe_symm_eq] at h₂ ⊢
      rw [abs_le] at h₂ ⊢
      constructor <;> linarith
  · intro y z t
    unfold slide
    split
    · next h => exact up_face _ _ _ _ _ h
    · next h =>
      have h₁ : ((σ z : I) : ℝ) ≤ σ y := by
        simp only [coe_symm_eq]; linarith
      have h₂ := up_face hα hα' (σ t) (σ y) (σ z) h₁
      simp only [coe_symm_eq, sub_sub_sub_cancel_left, abs_sub_comm (z : ℝ)] at h₂
      refine ⟨h₂.1, ?_⟩
      change |1 - ((up hα hα' _ (0,σ t)).2 : ℝ) - y| ≤ _
      rw [abs_le]
      constructor <;> linarith [abs_le.mp h₂.2]
  · intro t
    simp only [slide, Set.Icc.coe_zero, Set.Icc.coe_one, not_le.mpr zero_lt_one,
      ite_false, sub_zero]
    exact up_full _ _ (σ t)

end

end TopologyByExample.Unknot
