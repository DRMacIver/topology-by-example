/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeCarry
import Mathlib.Tactic

/-!
# Squeezing two opposite faces of the Hilbert cube

We construct a homeomorphism of the Hilbert cube which takes all points with a given coordinate `1`
or `-1` to points without coordinates `1` and `-1`. It is an infinite composition of
homeomorphisms of a square. The square is mapped onto the octagon of all `(z, t)` in the square with
`|t - z| ≤ 1 / 2` and `|t + z| ≤ 7 / 4` by an affine change of the second coordinate on every
vertical line, and back by an affine change of the first coordinate on every horizontal line. Then
two opposite edges of the square are mapped into the interior of the two other edges.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CubeMatch

section Square

private noncomputable def up (z : ℝ) : ℝ := min 1 (min (z + 1 / 2) (7 / 4 - z))
private noncomputable def lo (z : ℝ) : ℝ := max (-1) (max (z - 1 / 2) (-(7 / 4) - z))

private theorem gap {z : ℝ} (h : -1 ≤ z) (h' : z ≤ 1) :
    1 / 4 ≤ up z - lo z ∧ up z - lo z ≤ 1 := by
  constructor
  · rw [le_sub_comm]
    refine max_le ?_ (max_le ?_ ?_) <;> rw [le_sub_iff_add_le] <;>
      refine le_min ?_ (le_min ?_ ?_) <;> linarith
  · unfold up lo
    have h1 : min 1 (min (z + 1 / 2) (7 / 4 - z)) ≤ z + 1 / 2 :=
      (min_le_right _ _).trans (min_le_left _ _)
    have h2 : z - 1 / 2 ≤ max (-1) (max (z - 1 / 2) (-(7 / 4) - z)) :=
      (le_max_left _ _).trans (le_max_right _ _)
    linarith

/-- The octagon is symmetric. -/
private theorem oct_symm {z t : ℝ} (h : -1 ≤ z) (h' : z ≤ 1) (h1 : lo z ≤ t) (h2 : t ≤ up z) :
    -1 ≤ t ∧ t ≤ 1 ∧ lo t ≤ z ∧ z ≤ up t := by
  simp only [lo, up, max_le_iff, le_min_iff] at *
  refine ⟨h1.1, h2.1, ⟨h, ?_, ?_⟩, h', ?_, ?_⟩ <;> linarith [h1.2.1, h1.2.2, h2.2.1, h2.2.2]

private noncomputable def inn (z s : ℝ) : ℝ := lo z + (1 + s) / 2 * (up z - lo z)
private noncomputable def out (z t : ℝ) : ℝ := -1 + 2 * (t - lo z) / (up z - lo z)

private theorem inn_mem {z s : ℝ} (hz : z ∈ Icc (-1 : ℝ) 1) (hs : s ∈ Icc (-1 : ℝ) 1) :
    lo z ≤ inn z s ∧ inn z s ≤ up z := by
  have h := gap hz.1 hz.2
  unfold inn
  constructor <;> nlinarith [hs.1, hs.2]

private theorem out_mem {z t : ℝ} (hz : z ∈ Icc (-1 : ℝ) 1) (h1 : lo z ≤ t) (h2 : t ≤ up z) :
    out z t ∈ Icc (-1 : ℝ) 1 := by
  have h := gap hz.1 hz.2
  have h3 : 0 < up z - lo z := by linarith
  have h4 : 0 ≤ 2 * (t - lo z) / (up z - lo z) := div_nonneg (by linarith) h3.le
  have h5 : 2 * (t - lo z) / (up z - lo z) ≤ 2 := by
    rw [div_le_iff₀ h3]
    linarith
  unfold out
  exact ⟨by linarith, by linarith⟩

private theorem out_inn {z : ℝ} (hz : z ∈ Icc (-1 : ℝ) 1) (s : ℝ) : out z (inn z s) = s := by
  have h : up z - lo z ≠ 0 := by linarith [gap hz.1 hz.2]
  unfold out inn
  field_simp
  ring

private theorem inn_out {z : ℝ} (hz : z ∈ Icc (-1 : ℝ) 1) (t : ℝ) : inn z (out z t) = t := by
  have h : up z - lo z ≠ 0 := by linarith [gap hz.1 hz.2]
  unfold out inn
  field_simp
  ring

private theorem continuous_up : Continuous up := by unfold up; fun_prop
private theorem continuous_lo : Continuous lo := by unfold lo; fun_prop

private theorem oct (p : Seg × Seg) : inn p.1 p.2 ∈ Icc (-1 : ℝ) 1 ∧
    lo (inn p.1 p.2) ≤ p.1 ∧ (p.1 : ℝ) ≤ up (inn p.1 p.2) := by
  have h := inn_mem p.1.property p.2.property
  have h1 := oct_symm p.1.property.1 p.1.property.2 h.1 h.2
  exact ⟨⟨h1.1, h1.2.1⟩, h1.2.2⟩

private noncomputable def turn (p : Seg × Seg) : Seg × Seg :=
  (⟨inn p.1 p.2, (oct p).1⟩, ⟨out (inn p.1 p.2) p.1, out_mem (oct p).1 (oct p).2.1 (oct p).2.2⟩)

private theorem turn_turn (p : Seg × Seg) : turn (turn p) = p := by
  have h1 : inn (inn p.1 p.2) (out (inn p.1 p.2) p.1) = p.1 := inn_out (oct p).1 _
  refine Prod.ext (Subtype.ext h1) (Subtype.ext ?_)
  change out (inn (inn p.1 p.2) (out (inn p.1 p.2) p.1)) (inn p.1 p.2) = p.2
  rw [h1]
  exact out_inn p.1.property _

private theorem continuous_turn : Continuous turn := by
  have h1 : Continuous fun p : Seg × Seg ↦ inn p.1 p.2 := by
    have := continuous_up
    have := continuous_lo
    unfold inn
    fun_prop
  refine (h1.subtype_mk _).prodMk (Continuous.subtype_mk ?_ _)
  refine continuous_const.add (Continuous.div ?_ ?_ fun p ↦ ?_)
  · exact continuous_const.mul ((continuous_subtypeVal.comp continuous_fst).sub
      (continuous_lo.comp h1))
  · exact (continuous_up.comp h1).sub (continuous_lo.comp h1)
  · linarith [gap (oct p).1.1 (oct p).1.2]

private noncomputable def turnHomeo : Seg × Seg ≃ₜ Seg × Seg where
  toFun := turn
  invFun := turn
  left_inv := turn_turn
  right_inv := turn_turn
  continuous_toFun := continuous_turn
  continuous_invFun := continuous_turn

private theorem turn_contract (y c c' : Seg) :
    |((turnHomeo (y, c)).1 : ℝ) - (turnHomeo (y, c')).1| ≤ 1 / 2 * |(c : ℝ) - c'| := by
  change |inn y c - inn y c'| ≤ _
  have h := gap y.property.1 y.property.2
  rw [show inn y c - inn y c' = 1 / 2 * (c - c') * (up y - lo y) by unfold inn; ring, abs_mul,
    abs_mul, abs_of_pos (show (0 : ℝ) < 1 / 2 by norm_num),
    abs_of_pos (show 0 < up y - lo y by linarith)]
  exact mul_le_of_le_one_right (by positivity) h.2

private theorem up_eq {z : ℝ} (h : 1 / 2 ≤ z) (h' : z ≤ 3 / 4) : up z = 1 := by
  unfold up
  exact min_eq_left (le_min (by linarith) (by linarith))

private theorem lo_eq {z : ℝ} (h : -(3 / 4) ≤ z) (h' : z ≤ -(1 / 2)) : lo z = -1 := by
  unfold lo
  exact max_eq_left (max_le (by linarith) (by linarith))

private theorem turn_one {p : Seg × Seg} (h : (p.1 : ℝ) = 1) :
    Inner (turn p).1 ∧ ((turn p).2 : ℝ) = 1 := by
  have h1 := inn_mem p.1.property p.2.property
  have h2 : up 1 = 3 / 4 := by norm_num [up]
  have h3 : lo 1 = 1 / 2 := by norm_num [lo]
  have h4 := gap (oct p).1.1 (oct p).1.2
  rw [h] at h1
  rw [h2, h3] at h1
  constructor
  · change |inn p.1 p.2| < 1
    rw [h, abs_lt]
    constructor <;> linarith [h1.1, h1.2]
  · change out (inn p.1 p.2) p.1 = 1
    rw [h] at h4 ⊢
    have h5 := up_eq h1.1 h1.2
    rw [h5] at h4
    rw [out, h5, mul_div_assoc, div_self (by linarith)]
    norm_num

private theorem turn_neg_one {p : Seg × Seg} (h : (p.1 : ℝ) = -1) :
    Inner (turn p).1 ∧ ((turn p).2 : ℝ) = -1 := by
  have h1 := inn_mem p.1.property p.2.property
  have h2 : up (-1) = -(1 / 2) := by norm_num [up]
  have h3 : lo (-1) = -(3 / 4) := by norm_num [lo]
  rw [h] at h1
  rw [h2, h3] at h1
  constructor
  · change |inn p.1 p.2| < 1
    rw [h, abs_lt]
    constructor <;> linarith [h1.1, h1.2]
  · change out (inn p.1 p.2) p.1 = -1
    rw [h, out, lo_eq h1.1 h1.2]
    norm_num

end Square

/-- A homeomorphism of the product of an interval and the Hilbert cube onto the Hilbert cube which
takes both faces to the interior. -/
theorem exists_squeeze : ∃ V : Seg × Cube ≃ₜ Cube, ∀ p, ¬ Inner p.1 → ∀ k, Inner (V p k) := by
  obtain ⟨V, hV⟩ := exists_recursion (F := turnHomeo) turn_contract
  have h1 (p : Seg × Cube) (k : ℕ) :
      turn (carry turnHomeo p k, p.2 k) = (V p k, carry turnHomeo p (k + 1)) := hV p k
  refine ⟨V, fun p hp ↦ ?_⟩
  have h2 : (p.1 : ℝ) = 1 ∨ (p.1 : ℝ) = -1 := by
    have h3 : 1 ≤ |(p.1 : ℝ)| := not_lt.1 hp
    rcases le_abs.1 h3 with h | h
    · exact .inl (le_antisymm p.1.property.2 h)
    · exact .inr (le_antisymm (by linarith) p.1.property.1)
  rcases h2 with h2 | h2
  · have h3 (k : ℕ) : (carry turnHomeo p k : ℝ) = 1 := by
      induction k with
      | zero => exact h2
      | succ k ih =>
        have h4 := (turn_one (p := (carry turnHomeo p k, p.2 k)) ih).2
        rwa [h1] at h4
    intro k
    have h4 := (turn_one (p := (carry turnHomeo p k, p.2 k)) (h3 k)).1
    rwa [h1] at h4
  · have h3 (k : ℕ) : (carry turnHomeo p k : ℝ) = -1 := by
      induction k with
      | zero => exact h2
      | succ k ih =>
        have h4 := (turn_neg_one (p := (carry turnHomeo p k, p.2 k)) ih).2
        rwa [h1] at h4
    intro k
    have h4 := (turn_neg_one (p := (carry turnHomeo p k, p.2 k)) (h3 k)).1
    rwa [h1] at h4

private def splitHomeo : Cube ≃ₜ Seg × Cube where
  toFun x := (x 0, fun k ↦ x (k + 1))
  invFun p k := Nat.casesOn k p.1 p.2
  left_inv x := funext fun k ↦ by cases k <;> rfl
  right_inv p := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := continuous_pi fun k ↦ by
    cases k
    · exact continuous_fst
    · exact (continuous_apply _).comp continuous_snd

/-- A homeomorphism of the Hilbert cube which takes two opposite faces to the interior. -/
theorem exists_face (a : ℕ) :
    ∃ ν : Cube ≃ₜ Cube, ∀ x, ¬ Inner (x a) → ∀ k, Inner (ν x k) := by
  obtain ⟨V, hV⟩ := exists_squeeze
  let σ : Cube ≃ₜ Cube := Homeomorph.piCongrLeft (Y := fun _ ↦ Seg) (Equiv.swap 0 a)
  have hσ (x : Cube) : σ x 0 = x a := by
    have h1 := Homeomorph.piCongrLeft_apply_apply (Y := fun _ ↦ Seg) (Equiv.swap 0 a) x a
    rwa [Equiv.swap_apply_right] at h1
  refine ⟨σ.trans (splitHomeo.trans V), fun x hx ↦ hV _ ?_⟩
  change ¬ Inner (σ x 0)
  rwa [hσ]

end TopologyByExample.OpenProblems.Resolved.CubeMatch

end
