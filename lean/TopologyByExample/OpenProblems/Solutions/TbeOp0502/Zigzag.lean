/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CrookedWalkRealization
public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Scalar

/-!
# Symmetric crooked traversals

The three-piece crooked walks used to construct the pseudo-arc have no stationary
steps and are point-symmetric. Their Lipschitz realizations therefore have unit
speed on each elementary interval and inherit the symmetry. We also express
crookedness as approximate inclusion between images of intersecting intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Metric TopologyByExample.PseudoArcChains

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502.Bend

/-- Unit steps and symmetry about the midpoint of the traversal. -/
structure Regular {n : ℕ} (w : CrookedWalk n) : Prop where
  /-- Each step traverses a full edge. -/
  edge : ∀ i < w.length, |w.value (i + 1) - w.value i| = 1
  /-- Opposite vertices have complementary heights. -/
  rev : ∀ i ≤ w.length, w.value (w.length - i) + w.value i = n

private theorem regNext (n : ℕ) (u : CrookedWalk (n + 2)) (v : CrookedWalk (n + 1))
    (hu : Regular u) (hv : Regular v) : Regular (CrookedWalk.next n u v) := by
  let w := CrookedWalk.next n u v
  let a := u.length
  let b := v.length
  have hw : w.length = a + b + a := rfl
  have left (i : ℕ) (h : i ≤ a) : w.value i = u.value i := by
    simp only [w, CrookedWalk.next, LatticeWalk.append, LatticeWalk.reflect,
      ite_eq_left (show i ≤ u.length from h),
      ite_eq_left (show i ≤ u.length + v.length by change i ≤ a + b; omega)]
  have middle (i : ℕ) (h : a ≤ i) (k : i ≤ a + b) :
      w.value i = (n + 2 : ℤ) - v.value (i - a) := by
    by_cases e : i = a
    · subst i
      rw [left _ le_rfl, Nat.sub_self, v.start, show u.value a = _ from u.finish]
      push_cast
      ring
    simp only [w, CrookedWalk.next, LatticeWalk.append,
      ite_eq_left (show i ≤ u.length + v.length from k),
      ite_eq_right (show ¬i ≤ u.length by change ¬i ≤ a; omega), LatticeWalk.reflect, a]
  have right (i : ℕ) (h : a + b ≤ i) : w.value i = 1 + u.value (i - (a + b)) := by
    by_cases e : i = a + b
    · subst i
      rw [middle _ (by omega) le_rfl, Nat.sub_self, u.start, Nat.add_sub_cancel_left,
        show v.value b = _ from v.finish]
      push_cast
      ring
    unfold w CrookedWalk.next
    rw [LatticeWalk.append_at_right _ _ _ _ h]
    rfl
  change Regular w
  constructor
  · intro i hi
    by_cases h : i < a
    · rw [left _ h, left _ h.le]
      exact hu.edge i h
    by_cases k : i < a + b
    · rw [middle _ (by omega) k, middle _ (by omega) k.le,
        show i + 1 - a = i - a + 1 by omega]
      have := hv.edge (i - a) (show i - a < b by omega)
      rw [sub_sub_sub_cancel_left, abs_sub_comm, this]
    rw [right _ (by omega), right _ (by omega), show i + 1 - (a + b) = i - (a + b) + 1 by omega]
    have := hu.edge (i - (a + b)) (show i - (a + b) < a by omega)
    rw [add_sub_add_left_eq_sub, this]
  · intro i hi
    by_cases h : i ≤ a
    · rw [left i h, right _ (by omega), show w.length - i - (a + b) = u.length - i by
        change _ = a - i; omega]
      have := hu.rev i h
      omega
    by_cases k : i ≤ a + b
    · rw [middle i (by omega) k, middle _ (by omega) (by omega),
        show w.length - i - a = v.length - (i - a) by change _ = b - (i - a); omega]
      have := hv.rev (i - a) (show i - a ≤ b by omega)
      omega
    rw [right i (by omega), left _ (by omega),
      show w.length - i = u.length - (i - (a + b)) by change _ = a - _; omega]
    have := hu.rev (i - (a + b)) (show i - (a + b) ≤ a by omega)
    omega

/-- Every standard crooked walk has unit steps and reflection symmetry. -/
theorem reg : ∀ n, Regular (crookedWalk n)
  | 0 => by constructor <;> simp [crookedWalk, CrookedWalk.small]
  | 1 => by constructor <;> simp [crookedWalk, CrookedWalk.small]; omega
  | 2 => by constructor <;> simp [crookedWalk, CrookedWalk.small]; omega
  | n + 3 => regNext n _ _ (reg (n + 2)) (reg (n + 1))

variable {n : ℕ} {w : CrookedWalk n}

theorem speed (h : Regular w) (i : ℕ) (hi : i < w.length)
    {x y : ℝ} (hx : x ∈ Icc (i : ℝ) (i + 1)) (hy : y ∈ Icc (i : ℝ) (i + 1)) :
    |w.realization x - w.realization y| = |x - y| := by
  have he : dist (w.realization (↑(i + 1 : ℕ))) (w.realization i) = 1 := by
    rw [w.realization_vertex _ hi, w.realization_vertex i hi.le, Real.dist_eq]
    exact_mod_cast h.edge i hi
  push_cast at he
  have lip (a b : ℝ) : dist (w.realization a) (w.realization b) ≤ dist a b := by
    simpa using w.lipschitz_realization.dist_le_mul a b
  suffices ∀ a b : ℝ, (i : ℝ) ≤ a → a ≤ b → b ≤ i + 1 →
      dist (w.realization a) (w.realization b) = dist a b by
    rw [← Real.dist_eq, ← Real.dist_eq]
    rcases le_total x y with hxy | hxy
    · exact this x y hx.1 hxy hy.2
    rw [dist_comm, this y x hy.1 hxy hx.2, dist_comm]
  intro a b ha hab hb
  refine le_antisymm (lip a b) ?_
  have h₁ := lip (i + 1) b
  have h₂ := lip a i
  rw [Real.dist_eq (i + 1), abs_of_nonneg (by linarith)] at h₁
  rw [Real.dist_eq a, abs_of_nonneg (by linarith)] at h₂
  rw [Real.dist_eq a, abs_of_nonpos (by linarith), dist_comm]
  linarith [dist_triangle4 (w.realization (i + 1)) (w.realization b)
    (w.realization a) (w.realization i)]

theorem cell {x : ℝ} {N : ℕ} (hn : 0 < N) (hx : x ∈ Icc (0 : ℝ) N) :
    ∃ i : ℕ, i < N ∧ x ∈ Icc (i : ℝ) (i + 1) := by
  by_cases he : x = N
  · refine ⟨N - 1, by omega, ?_⟩
    rw [he, Nat.cast_sub hn, Nat.cast_one]
    constructor <;> linarith
  have h := lt_of_le_of_ne hx.2 he
  exact ⟨⌊x⌋₊, (Nat.floor_lt hx.1).mpr h, Nat.floor_le hx.1, (Nat.lt_floor_add_one x).le⟩

theorem symmetry (h : Regular w) (hn : 0 < n)
    {x : ℝ} (hx : x ∈ Icc (0 : ℝ) w.length) :
    w.realization (w.length - x) + w.realization x = n := by
  obtain ⟨i, hi, hxi⟩ := cell (w.length_pos hn) hx
  let j := w.length - (i + 1)
  have hj : j < w.length := by dsimp [j]; omega
  have he : (j : ℝ) + 1 + i = w.length := by exact_mod_cast (show j + 1 + i = _ by
    dsimp [j]; omega : j + 1 + i = w.length)
  have hk : (w.length : ℝ) - x ∈ Icc (j : ℝ) (j + 1) := by constructor <;> linarith [hxi.1,hxi.2]
  have reflect (k : ℕ) (hk : k ≤ w.length) :
      w.realization ((w.length : ℝ) - k) + w.realization k = n := by
    rw [← Nat.cast_sub hk, w.realization_vertex _ (by omega), w.realization_vertex _ hk]
    exact_mod_cast h.rev k hk
  have s := reflect (i+1) hi
  have t := reflect i hi.le
  push_cast at s
  rw [show (w.length : ℝ) - (i + 1) = j by linarith] at s
  rw [show (w.length : ℝ) - i = j + 1 by linarith] at t
  have a := speed h i hi hxi (left_mem_Icc.mpr (by linarith))
  have b := speed h i hi hxi (right_mem_Icc.mpr (by linarith))
  have c := speed h j hj hk (left_mem_Icc.mpr (by linarith))
  have d := speed h j hj hk (right_mem_Icc.mpr (by linarith))
  have e := speed h i hi (left_mem_Icc.mpr (by linarith)) (right_mem_Icc.mpr (by linarith))
  rw [abs_of_nonneg (sub_nonneg.mpr hxi.1)] at a
  rw [abs_of_nonpos (sub_nonpos.mpr hxi.2)] at b
  rw [abs_of_nonneg (sub_nonneg.mpr hk.1)] at c
  rw [abs_of_nonpos (sub_nonpos.mpr hk.2)] at d
  rw [abs_of_nonpos (show (i : ℝ) - (i + 1) ≤ 0 by linarith)] at e
  rcases abs_cases (w.realization i - w.realization (i + 1)) with hh | hh <;>
    linarith [(abs_le.mp a.le).1, (abs_le.mp a.le).2, (abs_le.mp b.le).1, (abs_le.mp b.le).2,
      (abs_le.mp c.le).1, (abs_le.mp c.le).2, (abs_le.mp d.le).1, (abs_le.mp d.le).2]

/-- Return close to the second value and then to the first along any subinterval. -/
theorem turn {x y : ℝ} (hx : 0 ≤ x) (hy : y ≤ w.length) (hxy : x ≤ y) :
    ∃ a b, x ≤ a ∧ a ≤ b ∧ b ≤ y ∧
      |w.realization a - w.realization y| ≤ 3 ∧ |w.realization b - w.realization x| ≤ 3 := by
  let i := ⌈x⌉₊
  let j := ⌊y⌋₊
  have hi : x ≤ (i : ℝ) := Nat.le_ceil _
  have hj : (j : ℝ) ≤ y := Nat.floor_le (hx.trans hxy)
  have hi' : (i : ℝ) < x + 1 := Nat.ceil_lt_add_one hx
  have hj' : y < (j : ℝ) + 1 := Nat.lt_floor_add_one _
  have lip (a b : ℝ) : |w.realization a - w.realization b| ≤ |a - b| := by
    simpa only [Real.dist_eq, NNReal.coe_one, one_mul] using
      w.lipschitz_realization.dist_le_mul a b
  by_cases hij : i ≤ j
  swap
  · have h : (j : ℝ) < i := by exact_mod_cast not_le.mp hij
    refine ⟨x, x, le_rfl, le_rfl, hxy, (lip x y).trans ?_, by simp⟩
    rw [abs_of_nonpos (sub_nonpos.mpr hxy)]
    linarith
  have hjl : j ≤ w.length := by exact_mod_cast hj.trans hy
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := w.return_levels hij hjl
  refine ⟨k, l, hi.trans (by exact_mod_cast hik), by exact_mod_cast hkl,
    le_trans (by exact_mod_cast hlj) hj, ?_, ?_⟩
  · have h : |w.realization k - w.realization j| ≤ 2 := by
      rw [w.realization_vertex _ (by omega), w.realization_vertex _ hjl]
      exact_mod_cast hk
    have h' := lip j y
    rw [abs_of_nonpos (sub_nonpos.mpr hj)] at h'
    linarith [abs_sub_le (w.realization k) (w.realization j) (w.realization y)]
  · have h : |w.realization l - w.realization i| ≤ 2 := by
      rw [w.realization_vertex _ (by omega), w.realization_vertex _ (by omega)]
      exact_mod_cast hl
    have h' := lip i x
    rw [abs_of_nonneg (sub_nonneg.mpr hi)] at h'
    linarith [abs_sub_le (w.realization l) (w.realization i) (w.realization x)]

/-- Every point of the left set is within the given tolerance of the right set. -/
def Inside (r : ℝ) (I J : Set ℝ) : Prop :=
  ∀ x ∈ I, ∃ y ∈ J, |x - y| ≤ r

/-- Approximate comparability by inclusion. -/
def Comparable (r : ℝ) (I J : Set ℝ) : Prop := Inside r I J ∨ Inside r J I

private theorem turn_overlap {I J : Set ℝ} (hi : IsConnected I) (hj : IsConnected J)
    (si : I ⊆ Icc (0 : ℝ) w.length) (sj : J ⊆ Icc (0 : ℝ) w.length)
    {z x y : ℝ} (hz : z ∈ I ∩ J) (hx : x ∈ I) (hy : y ∈ J) (hxy : x ≤ y) :
    (∃ t ∈ J, |w.realization t - w.realization x| ≤ 3) ∨
    (∃ t ∈ I, |w.realization t - w.realization y| ≤ 3) := by
  obtain ⟨a,b,ha,hab,hb,ha',hb'⟩ := turn (w := w) (si hx).1 (sj hy).2 hxy
  rcases le_total z b with h | h
  · exact .inl ⟨b, hj.isPreconnected.ordConnected.out hz.2 hy ⟨h,hb⟩, hb'⟩
  · exact .inr ⟨a, hi.isPreconnected.ordConnected.out hx hz.1 ⟨ha,hab.trans h⟩, ha'⟩

theorem nested {I J : Set ℝ} (hi : IsConnected I) (hj : IsConnected J)
    (si : I ⊆ Icc (0 : ℝ) w.length) (sj : J ⊆ Icc (0 : ℝ) w.length)
    (hz : (I ∩ J).Nonempty) :
    Comparable 3 (w.realization '' I) (w.realization '' J) := by
  obtain ⟨z,hz⟩ := hz
  by_contra h
  obtain ⟨h₁,h₂⟩ := not_or.mp h
  unfold Inside at h₁ h₂
  push Not at h₁
  push Not at h₂
  obtain ⟨_,⟨x,hx,rfl⟩,h₁⟩ := h₁
  obtain ⟨_,⟨y,hy,rfl⟩,h₂⟩ := h₂
  have aux : (∃ t ∈ J, |w.realization t - w.realization x| ≤ 3) ∨
      (∃ t ∈ I, |w.realization t - w.realization y| ≤ 3) := by
    rcases le_total x y with h | h
    · exact turn_overlap hi hj si sj hz hx hy h
    · exact (turn_overlap hj hi sj si (show z ∈ J ∩ I from ⟨hz.2,hz.1⟩) hy hx h).symm
  rcases aux with ⟨t,ht,e⟩ | ⟨t,ht,e⟩
  · rw [abs_sub_comm] at e
    exact (h₁ _ (mem_image_of_mem _ ht)).not_ge e
  · rw [abs_sub_comm] at e
    exact (h₂ _ (mem_image_of_mem _ ht)).not_ge e

end TopologyByExample.OpenProblems.Solutions.TbeOp0502.Bend
