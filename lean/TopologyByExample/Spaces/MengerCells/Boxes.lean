/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerCells.Incident

/-!
# The dual grid boxes on the Menger curve

A point is assigned to all its closest grid vertices in the maximum norm. Ties can occur
in at most one coordinate, so the closed boxes have order two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MengerCells

open MengerCurve

/-- Vertices of retained primal cubes. -/
abbrev Vertex (n : ℕ) := {v : Grid // ∃ u, Incident n u v}

instance (n : ℕ) : Finite (Vertex n) := by
  have hb (v : Vertex n) (i : Fin 3) : v.val i < 3 ^ n + 1 := by
    obtain ⟨u, hu, hv⟩ := v.property
    have := hv i
    have := hu.bounds i
    omega
  let f (v : Vertex n) (i : Fin 3) : Fin (3 ^ n + 1) := ⟨_, hb v i⟩
  exact Finite.of_injective f fun v w h ↦
    Subtype.ext (funext fun i ↦ congrArg Fin.val (congrFun h i))

/-- A point of the curve belongs to the box at `v` if and only if after scaling it is
within one half of `v` in each coordinate. -/
def box (n : ℕ) (v : Grid) : Set MengerCurve :=
  {x | ∀ i, |x.val i * (3 : ℝ) ^ n - v i| ≤ 1 / 2}

/-- The mesh bound at level `n`. -/
def mesh (n : ℕ) : ℝ := (1 / 3 : ℝ) ^ n

/-- The mesh tends to zero. -/
theorem mesh_small {ε : ℝ} (hε : 0 < ε) :
    ∃ m : ℕ, ∀ n, m ≤ n → mesh n < ε := by
  have h := tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 3)
    (by norm_num : (1 : ℝ) / 3 < 1)
  exact Filter.eventually_atTop.mp (h.eventually (gt_mem_nhds hε))

variable {n : ℕ} {u v w z : Grid} {x y : MengerCurve}

/-- All dual boxes are closed. -/
theorem closed_box (n : ℕ) (v : Grid) : IsClosed (box n v) := by
  unfold box
  rw [ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_le
    ((((continuous_apply i).comp continuous_subtypeVal).mul continuous_const).sub
      continuous_const).abs continuous_const

/-- The distance of points in the same box is bounded by the mesh. -/
theorem box_dist (hx : x ∈ box n v) (hy : y ∈ box n v) : dist x y ≤ mesh n := by
  change dist x.val y.val ≤ (1 / 3 : ℝ) ^ n
  refine (dist_pi_le_iff (by positivity)).mpr fun i ↦ ?_
  have hx' := abs_le.mp (hx i)
  have hy' := abs_le.mp (hy i)
  rw [Real.dist_eq, div_pow, one_pow, le_div_iff₀ (by positivity : 0 < (3 : ℝ) ^ n),
    ← abs_of_pos (by positivity : 0 < (3 : ℝ) ^ n), ← abs_mul, abs_le]
  constructor <;> linarith

/-- The scaled coordinate of a point in the cube at `u`. -/
theorem scale_place (n : ℕ) (u : Grid) (x : Ambient) (i : Fin 3) :
    place n u x i * 3 ^ n = u i + x i := by
  unfold place
  exact div_mul_cancel₀ _ (by positivity)

/-- Every Menger point lies in a dual box. -/
theorem boxes_cover (n : ℕ) (x : MengerCurve) : ∃ v : Vertex n, x ∈ box n v.val := by
  obtain ⟨u, y, hu, hy, he⟩ := cover n x.property
  let v : Grid := fun i ↦ if y i ≤ 1 / 2 then u i else u i + 1
  have hv : Corner u v := by
    intro i
    unfold v
    split <;> simp
  refine ⟨⟨v, u, hu, hv⟩, ?_⟩
  intro i
  change |x.val i * 3 ^ n - v i| ≤ (1 : ℝ) / 2
  rw [← he, scale_place, abs_le]
  have hy' : 0 ≤ y i := (subset_cube hy).1 i
  have hy'' : y i ≤ 1 := (subset_cube hy).2 i
  unfold v
  split <;> push_cast <;> constructor <;> linarith

/-- If the box at `v` contains a point of a given primal cube, `v` is one of its corners. -/
theorem corner_of_mem {y : Ambient} (hy : y ∈ carrier) (he : place n u y = x.val)
    (hx : x ∈ box n v) : Corner u v := by
  intro i
  have h := abs_le.mp (hx i)
  rw [← he, scale_place] at h
  have hy' : 0 ≤ y i := (subset_cube hy).1 i
  have hy'' : y i ≤ 1 := (subset_cube hy).2 i
  have h₁ : u i < v i + 1 := by
    exact_mod_cast (show (u i : ℝ) < v i + 1 by linarith)
  have h₂ : v i < u i + 2 := by
    exact_mod_cast (show (v i : ℝ) < u i + 2 by linarith)
  omega

/-- A strict half-box bound excludes every other box. -/
theorem strict_unique (hx : x ∈ box n v)
    (hw : ∀ i, |x.val i * (3 : ℝ) ^ n - w i| < 1 / 2) : v = w := by
  funext i
  have h := abs_le.mp (hx i)
  have h' := abs_lt.mp (hw i)
  have h₁ : v i < w i + 1 := by
    exact_mod_cast (show (v i : ℝ) < w i + 1 by linarith)
  have h₂ : w i < v i + 1 := by
    exact_mod_cast (show (w i : ℝ) < v i + 1 by linarith)
  omega

private theorem tied {i : Fin 3} (hv : x ∈ box n v) (hw : x ∈ box n w)
    (hi : v i ≠ w i) : middle n (x.val i) := by
  rw [middle_iff, pow_succ, ← mul_assoc]
  have h := abs_le.mp (hv i)
  have h' := abs_le.mp (hw i)
  rcases lt_or_gt_of_ne hi with he | he
  · have : (v i : ℝ) + 1 ≤ w i := by exact_mod_cast he
    exact ⟨v i, by constructor <;> linarith⟩
  · have : (w i : ℝ) + 1 ≤ v i := by exact_mod_cast he
    exact ⟨w i, by constructor <;> linarith⟩

/-- At a contact across one coordinate, every box containing the point agrees in
the other two coordinates. -/
theorem adjacent_along {i : Fin 3} (hv : x ∈ box n v) (hw : x ∈ box n w)
    (hi : v i ≠ w i) (hz : x ∈ box n z) : Along i v z := by
  intro j hj
  exact by_contra fun h ↦ no_pair x.property n i j hj.symm ⟨tied hv hw hi, tied hv hz h⟩

/-- No point lies in three distinct boxes of the same level. -/
theorem order_two (hv : x ∈ box n v) (hw : x ∈ box n w) (hz : x ∈ box n z)
    (hne : v ≠ w) : z = v ∨ z = w := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  obtain ⟨u, y, _, hy, he⟩ := cover n x.property
  have hi' : z i = v i ∨ z i = w i := by
    have := corner_of_mem hy he hv i
    have := corner_of_mem hy he hw i
    have := corner_of_mem hy he hz i
    omega
  have h₁ := adjacent_along hv hw hi hz
  have h₂ := adjacent_along hw hv hi.symm hz
  exact hi'.imp (fun h ↦ funext fun j ↦ by
    by_cases hj : j = i
    · exact hj.symm ▸ h
    · exact (h₁ j hj).symm) (fun h ↦ funext fun j ↦ by
    by_cases hj : j = i
    · exact hj.symm ▸ h
    · exact (h₂ j hj).symm)

end TopologyByExample.MengerCells
