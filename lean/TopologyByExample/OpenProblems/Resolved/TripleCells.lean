/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ExplicitCells
import all TopologyByExample.OpenProblems.Resolved.ExplicitCells
import Mathlib.Tactic

/-!
# Cells formed by triples of points of an arc

Let `J j` be disjoint open arcs through the `m` points `x j`. The sets with at most three points
in the arc `J j` and one point in each other arc form a cell in `F_{m+2}(X)`
(`isCell_triCell`). The set of the numbers `a`, `a + p`, `a + W` with `0 ≤ p ≤ W` is described by
the point `(x, y)` of the plane with `|x| + |y| = W` for which `4 p = W - x` in the upper half
plane and `4 (W - p) = W - x` in the lower half plane.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X] {m : ℕ}

/-- The sets with the points `J j (u j)`, `J j (u j + p)`, `J j (u j + W)` and `J i (u i)` for the
other `i`. -/
@[expose] public def triple [T1Space X] (J : Fin m → ℝ → X) (j : Fin m) (W p : ℝ) (u : Fin m → ℝ) :
    SymmetricProductSpace X (m + 2) :=
  tuple (Fin.cons (J j (u j + W)) (Fin.cons (J j (u j + p)) fun i ↦ J i (u i)))

/-- The coordinates of the points of `triple J j W p u`. -/
@[expose] public def tripleSet (j : Fin m) (W p : ℝ) (u : Fin m → ℝ) (i : Fin m) : Set ℝ :=
  if i = j then {u i, u i + p, u i + W} else {u i}

theorem tripleSet_self (j : Fin m) (W p : ℝ) (u : Fin m → ℝ) :
    tripleSet j W p u j = {u j, u j + p, u j + W} := ite_eq_left rfl

theorem tripleSet_of_ne {i j : Fin m} (h : i ≠ j) (W p : ℝ) (u : Fin m → ℝ) :
    tripleSet j W p u i = {u i} := ite_eq_right h

public theorem pts_triple [T1Space X] (J : Fin m → ℝ → X) (j : Fin m) (W p : ℝ) (u : Fin m → ℝ) :
    pts (triple J j W p u) = spread J (tripleSet j W p u) := by
  rw [triple, pts_tuple, Fin.range_cons, Fin.range_cons, spread]
  ext y
  simp only [mem_insert_iff, mem_range, mem_iUnion, mem_image]
  constructor
  · rintro (rfl | rfl | ⟨i, rfl⟩)
    · exact ⟨j, _, by rw [tripleSet_self]; exact Or.inr (Or.inr rfl), rfl⟩
    · exact ⟨j, _, by rw [tripleSet_self]; exact Or.inr (Or.inl rfl), rfl⟩
    · refine ⟨i, u i, ?_, rfl⟩
      by_cases hi : i = j
      · subst hi
        rw [tripleSet_self]
        exact Or.inl rfl
      · rw [tripleSet_of_ne hi]
        rfl
  · rintro ⟨i, t, ht, rfl⟩
    by_cases hi : i = j
    · subst hi
      rw [tripleSet_self] at ht
      rcases ht with rfl | rfl | rfl
      · exact Or.inr (Or.inr ⟨i, rfl⟩)
      · exact Or.inr (Or.inl rfl)
      · exact Or.inl rfl
    · rw [tripleSet_of_ne hi] at ht
      exact Or.inr (Or.inr ⟨i, by rw [ht]⟩)

theorem continuous_triple [T1Space X] {J : Fin m → ℝ → X} (hJ : ∀ j, Continuous (J j))
    (j : Fin m) : Continuous fun q : (ℝ × ℝ) × (Fin m → ℝ) ↦ triple J j q.1.1 q.1.2 q.2 := by
  refine continuous_tuple.comp (continuous_pi fun k ↦ ?_)
  induction k using Fin.cases with
  | zero =>
    exact (hJ j).comp (((continuous_apply j).comp continuous_snd).add
      (continuous_fst.comp continuous_fst))
  | succ k =>
    induction k using Fin.cases with
    | zero =>
      exact (hJ j).comp (((continuous_apply j).comp continuous_snd).add
        (continuous_snd.comp continuous_fst))
    | succ i => exact (hJ i).comp ((continuous_apply i).comp continuous_snd)

/-- The numbers `W` and `p` are almost determined by the triple. -/
theorem triple_eq {a W p b V q : ℝ} (hp : 0 ≤ p) (hpW : p ≤ W) (hq : 0 ≤ q) (hqV : q ≤ V)
    (h : ({a, a + p, a + W} : Set ℝ) = {b, b + q, b + V}) :
    a = b ∧ W = V ∧ (p = q ∨ (p = 0 ∧ q = W) ∨ (p = W ∧ q = 0)) := by
  have h1 : a = b ∨ a = b + q ∨ a = b + V := h.subset (Or.inl rfl)
  have h2 : b = a ∨ b = a + p ∨ b = a + W := h.symm.subset (Or.inl rfl)
  have hab : a = b := by
    rcases h1 with h1 | h1 | h1 <;> rcases h2 with h2 | h2 | h2 <;> linarith
  subst hab
  have h3 : a + W = a ∨ a + W = a + q ∨ a + W = a + V := h.subset (Or.inr (Or.inr rfl))
  have h4 : a + V = a ∨ a + V = a + p ∨ a + V = a + W := h.symm.subset (Or.inr (Or.inr rfl))
  have hWV : W = V := by
    rcases h3 with h3 | h3 | h3 <;> rcases h4 with h4 | h4 | h4 <;> linarith
  subst hWV
  refine ⟨rfl, rfl, ?_⟩
  have h5 : a + p = a ∨ a + p = a + q ∨ a + p = a + W := h.subset (Or.inr (Or.inl rfl))
  have h6 : a + q = a ∨ a + q = a + p ∨ a + q = a + W := h.symm.subset (Or.inr (Or.inl rfl))
  rcases h5 with h5 | h5 | h5
  · rcases h6 with h6 | h6 | h6
    · exact Or.inl (by linarith)
    · exact Or.inl (by linarith)
    · exact Or.inr (Or.inl ⟨by linarith, by linarith⟩)
  · exact Or.inl (by linarith)
  · rcases h6 with h6 | h6 | h6
    · exact Or.inr (Or.inr ⟨by linarith, by linarith⟩)
    · exact Or.inl (by linarith)
    · exact Or.inl (by linarith)

/-- The position of the middle point. -/
@[expose] public noncomputable def mid (x y : ℝ) : ℝ :=
  if 0 ≤ y then (|x| + |y| - x) / 4 else |x| + |y| - (|x| + |y| - x) / 4

theorem mid_cases (x y : ℝ) : (0 ≤ y ∧ 4 * mid x y = |x| + |y| - x) ∨
    (y < 0 ∧ 4 * mid x y = 3 * (|x| + |y|) + x) := by
  rcases le_or_gt 0 y with hy | hy
  · exact Or.inl ⟨hy, by rw [mid, ite_eq_left hy]; ring⟩
  · exact Or.inr ⟨hy, by rw [mid, ite_eq_right hy.not_ge]; ring⟩

theorem mid_nonneg (x y : ℝ) : 0 ≤ mid x y := by
  have := le_abs_self x
  have := neg_abs_le x
  have := abs_nonneg y
  rcases mid_cases x y with ⟨-, h⟩ | ⟨-, h⟩ <;> linarith

theorem mid_le (x y : ℝ) : mid x y ≤ |x| + |y| := by
  have := le_abs_self x
  have := neg_abs_le x
  have := abs_nonneg y
  rcases mid_cases x y with ⟨-, h⟩ | ⟨-, h⟩ <;> linarith

/-- The three points are different outside a half line. -/
public theorem mid_mem_Ioo {x y : ℝ} (h : ¬ (y = 0 ∧ 0 ≤ x)) : mid x y ∈ Ioo 0 (|x| + |y|) := by
  rcases mid_cases x y with ⟨hy, h1⟩ | ⟨hy, h1⟩
  · rw [abs_of_nonneg hy] at h1 ⊢
    rcases le_or_gt 0 x with hx | hx
    · have hy' : 0 < y := lt_of_le_of_ne hy fun h2 ↦ h ⟨h2.symm, hx⟩
      rw [abs_of_nonneg hx] at h1 ⊢
      constructor <;> linarith
    · rw [abs_of_neg hx] at h1 ⊢
      constructor <;> linarith
  · rw [abs_of_neg hy] at h1 ⊢
    rcases le_or_gt 0 x with hx | hx
    · rw [abs_of_nonneg hx] at h1 ⊢
      constructor <;> linarith
    · rw [abs_of_neg hx] at h1 ⊢
      constructor <;> linarith

/-- The point of the plane is determined by the triple. -/
theorem plane_eq {x y x' y' : ℝ} (hW : |x| + |y| = |x'| + |y'|)
    (hp : mid x y = mid x' y' ∨ (mid x y = 0 ∧ mid x' y' = |x| + |y|) ∨
      (mid x y = |x| + |y| ∧ mid x' y' = 0)) : x = x' ∧ y = y' := by
  have key : ∀ a b : ℝ, (0 ≤ b ∧ |b| = b ∧ 4 * mid a b = |a| + |b| - a) ∨
      (b < 0 ∧ |b| = -b ∧ 4 * mid a b = 3 * (|a| + |b|) + a) := fun a b ↦
    (mid_cases a b).imp (fun h ↦ ⟨h.1, abs_of_nonneg h.1, h.2⟩)
      fun h ↦ ⟨h.1, abs_of_neg h.1, h.2⟩
  have hx0 := abs_nonneg x
  have hx1 := le_abs_self x
  have hx2 := neg_abs_le x
  have hx0' := abs_nonneg x'
  have hx1' := le_abs_self x'
  have hx2' := neg_abs_le x'
  have hx : x = x' := by
    rcases key x y with ⟨hy, h0, h1⟩ | ⟨hy, h0, h1⟩ <;>
      rcases key x' y' with ⟨hy', h0', h1'⟩ | ⟨hy', h0', h1'⟩ <;>
      rcases hp with h7 | ⟨h7, h8⟩ | ⟨h7, h8⟩ <;> linarith
  subst hx
  refine ⟨rfl, ?_⟩
  rcases key x y with ⟨hy, h0, h1⟩ | ⟨hy, h0, h1⟩ <;>
    rcases key x y' with ⟨hy', h0', h1'⟩ | ⟨hy', h0', h1'⟩ <;>
    rcases hp with h7 | ⟨h7, h8⟩ | ⟨h7, h8⟩ <;> linarith

/-- Every triple of different numbers is described by a point of the plane. -/
theorem exists_plane {W p : ℝ} (h0 : 0 < p) (h1 : p < W) :
    ∃ x y, |x| + |y| = W ∧ mid x y = p := by
  rcases le_or_gt (2 * p) W with h | h
  · have h2 : |W - 4 * p| ≤ W := abs_le.2 ⟨by linarith, by linarith⟩
    have h3 : 0 ≤ W - |W - 4 * p| := by linarith
    refine ⟨W - 4 * p, W - |W - 4 * p|, by rw [abs_of_nonneg h3]; ring, ?_⟩
    rw [mid, ite_eq_left h3, abs_of_nonneg h3]
    ring
  · have h2 : |4 * p - 3 * W| < W := abs_lt.2 ⟨by linarith, by linarith⟩
    have h3 : |4 * p - 3 * W| - W < 0 := by linarith
    refine ⟨4 * p - 3 * W, |4 * p - 3 * W| - W, by rw [abs_of_neg h3]; ring, ?_⟩
    rw [mid, ite_eq_right h3.not_ge, abs_of_neg h3]
    ring

/-- The cell formed by the sets with at most three points in the arc `J j`. -/
@[expose] public noncomputable def triCell [T1Space X] (J : Fin m → ℝ → X) (j : Fin m)
    (z : Fin (m + 2) → ℝ) : SymmetricProductSpace X (m + 2) :=
  triple J j (|z 0| + |z 1|) (mid (z 0) (z 1)) fun i ↦ z i.succ.succ

theorem continuous_triCell [T1Space X] {J : Fin m → ℝ → X} (hJ : ∀ j, Continuous (J j))
    (j : Fin m) : Continuous (triCell J j) := by
  let P : (Fin (m + 2) → ℝ) → ℝ := fun z ↦ (|z 0| + |z 1| - z 0) / 4
  have hP : Continuous P := by fun_prop
  have hW : Continuous fun z : Fin (m + 2) → ℝ ↦ |z 0| + |z 1| := by fun_prop
  have hu : Continuous fun z : Fin (m + 2) → ℝ ↦ fun i : Fin m ↦ z i.succ.succ := by fun_prop
  have h1 : triCell J j = fun z ↦ if 0 ≤ z 1 then
      triple J j (|z 0| + |z 1|) (P z) (fun i ↦ z i.succ.succ) else
      triple J j (|z 0| + |z 1|) (|z 0| + |z 1| - P z) fun i ↦ z i.succ.succ := by
    funext z
    by_cases hz : 0 ≤ z 1
    · rw [ite_eq_left hz, triCell, mid, ite_eq_left hz]
    · rw [ite_eq_right hz, triCell, mid, ite_eq_right hz]
  rw [h1]
  refine Continuous.if_le ((continuous_triple hJ j).comp ((hW.prodMk hP).prodMk hu))
    ((continuous_triple hJ j).comp ((hW.prodMk (hW.sub hP)).prodMk hu)) continuous_const
    (continuous_apply 1) fun z hz ↦ pts_injective ?_
  rw [pts_triple, pts_triple]
  congr 1
  funext i
  by_cases hi : i = j
  · subst hi
    rw [tripleSet_self, tripleSet_self]
    simp only [P, ← hz, abs_zero, add_zero]
    rcases abs_cases (z 0) with ⟨h2, -⟩ | ⟨h2, -⟩ <;> rw [h2]
    · rw [sub_self, zero_div, add_zero, sub_zero, insert_eq_of_mem (mem_insert _ _),
        pair_eq_singleton]
    · congr 2
      ring
  · rw [tripleSet_of_ne hi, tripleSet_of_ne hi]

public theorem isCell_triCell [T1Space X] {J : Fin m → ℝ → X} {x : Fin m → X}
    (h : IsArcSystem J x) (j : Fin m) {A : SymmetricProductSpace X (m + 2)}
    (hA : pts A = range x) : IsCell (triCell J j) A := by
  refine ⟨continuous_triCell (fun j ↦ (h.arc j).continuous) j, fun z w hzw ↦ ?_,
    pts_injective ?_⟩
  · have h1 := congrArg pts hzw
    rw [triCell, triCell, pts_triple, pts_triple] at h1
    have h2 := congrFun (h.spread_injective h1)
    have h3 := h2 j
    rw [tripleSet_self, tripleSet_self] at h3
    obtain ⟨h4, h5, h6⟩ := triple_eq (mid_nonneg _ _) (mid_le _ _) (mid_nonneg _ _) (mid_le _ _) h3
    obtain ⟨h7, h8⟩ := plane_eq h5 h6
    funext k
    induction k using Fin.cases with
    | zero => exact h7
    | succ k =>
      induction k using Fin.cases with
      | zero => exact h8
      | succ i =>
        by_cases hi : i = j
        · rw [hi]
          exact h4
        · have h9 := h2 i
          rw [tripleSet_of_ne hi, tripleSet_of_ne hi] at h9
          exact singleton_injective h9
  · rw [triCell, pts_triple, hA, spread]
    have h1 : mid ((0 : Fin (m + 2) → ℝ) 0) ((0 : Fin (m + 2) → ℝ) 1) = 0 := by simp [mid]
    rw [h1]
    ext y
    simp only [mem_iUnion, mem_image, mem_range]
    constructor
    · rintro ⟨i, t, ht, rfl⟩
      refine ⟨i, ?_⟩
      have h2 : t = 0 := by
        by_cases hi : i = j
        · subst hi
          rw [tripleSet_self] at ht
          simpa using ht
        · rw [tripleSet_of_ne hi] at ht
          simpa using ht
      rw [h2, (h.arc i).zero]
    · rintro ⟨i, rfl⟩
      refine ⟨i, 0, ?_, (h.arc i).zero⟩
      by_cases hi : i = j
      · subst hi
        rw [tripleSet_self]
        exact Or.inl rfl
      · rw [tripleSet_of_ne hi]
        rfl

/-- A set with at most `m + 2` points which meets each arc and has three points in the arc `J j`
is an element of the cell. -/
theorem exists_triCell_of_lt [T1Space X] {J : Fin m → ℝ → X} {x : Fin m → X}
    (h : IsArcSystem J x) (j : Fin m) {B : SymmetricProductSpace X (m + 2)}
    (hBn : ∀ j, ∃ t, J j t ∈ pts B) {ε : ℝ} (hε : ∀ j t, J j t ∈ pts B → |t| < ε) {a b c : ℝ}
    (ha : J j a ∈ pts B) (hb : J j b ∈ pts B) (hc : J j c ∈ pts B) (hab : a < b) (hbc : b < c) :
    ∃ z, triCell J j z = B ∧ ‖z‖ ≤ 2 * ε := by
  choose v hv using hBn
  let u : Fin m → ℝ := Function.update v j a
  have huj : u j = a := Function.update_self ..
  have hu : ∀ i, J i (u i) ∈ pts B := fun i ↦ by
    by_cases hi : i = j
    · subst hi
      rwa [huj]
    · simp only [u, Function.update_of_ne hi]
      exact hv i
  obtain ⟨x', y', hW, hp⟩ := exists_plane (W := c - a) (p := b - a) (by linarith) (by linarith)
  have hε0 : 0 < ε := (abs_nonneg _).trans_lt (hε j a ha)
  have h1 : c - a ≤ 2 * ε := by
    linarith [abs_lt.1 (hε j a ha), abs_lt.1 (hε j c hc)]
  refine ⟨Fin.cons x' (Fin.cons y' u), pts_injective ?_, ?_⟩
  · change pts (tuple (Fin.cons (J j (u j + (|x'| + |y'|)))
      (Fin.cons (J j (u j + mid x' y')) fun i ↦ J i (u i)))) = pts B
    rw [hW, hp, huj, add_sub_cancel, add_sub_cancel, pts_tuple]
    have hinj := (h.arc j).inj
    have h2 : ∀ t, t ≠ a → J j t ∉ range fun i ↦ J i (u i) := by
      rintro t ht ⟨i, hi⟩
      obtain rfl := h.disj _ _ _ _ hi
      exact ht ((hinj hi).symm.trans huj)
    refine range_eq_pts (Fin.cons_injective_iff.2 ⟨?_, Fin.cons_injective_iff.2
      ⟨h2 b hab.ne', fun i k hik ↦ h.disj _ _ _ _ hik⟩⟩) fun i ↦ ?_
    · rw [Fin.range_cons]
      rintro (h3 | h3)
      · exact hbc.ne' (hinj h3)
      · exact h2 c (hab.trans hbc).ne' h3
    · induction i using Fin.cases with
      | zero => exact hc
      | succ i =>
        induction i using Fin.cases with
        | zero => exact hb
        | succ i => exact hu i
  · refine (pi_norm_le_iff_of_nonneg (by linarith)).2 fun i ↦ ?_
    have hx' := abs_nonneg x'
    have hy' := abs_nonneg y'
    induction i using Fin.cases with
    | zero =>
      change |x'| ≤ _
      linarith
    | succ i =>
      induction i using Fin.cases with
      | zero =>
        change |y'| ≤ _
        linarith
      | succ i =>
        change |u i| ≤ _
        linarith [hε i _ (hu i)]

/-- A set with at most `m + 2` points which meets each arc and has three points in the arc `J j`
is an element of the cell. -/
public theorem exists_triCell [T1Space X] {J : Fin m → ℝ → X} {x : Fin m → X}
    (h : IsArcSystem J x) (j : Fin m) {B : SymmetricProductSpace X (m + 2)}
    (hBn : ∀ j, ∃ t, J j t ∈ pts B) {ε : ℝ} (hε : ∀ j t, J j t ∈ pts B → |t| < ε) {a b c : ℝ}
    (ha : J j a ∈ pts B) (hb : J j b ∈ pts B) (hc : J j c ∈ pts B) (hab : a ≠ b) (hbc : b ≠ c)
    (hac : a ≠ c) : ∃ z, triCell J j z = B ∧ ‖z‖ ≤ 2 * ε := by
  rcases lt_or_gt_of_ne hab with h1 | h1 <;> rcases lt_or_gt_of_ne hbc with h2 | h2 <;>
    rcases lt_or_gt_of_ne hac with h3 | h3
  · exact exists_triCell_of_lt h j hBn hε ha hb hc h1 h2
  · exact absurd (h1.trans h2) h3.not_gt
  · exact exists_triCell_of_lt h j hBn hε ha hc hb h3 h2
  · exact exists_triCell_of_lt h j hBn hε hc ha hb h3 h1
  · exact exists_triCell_of_lt h j hBn hε hb ha hc h1 h3
  · exact exists_triCell_of_lt h j hBn hε hb hc ha h2 h3
  · exact absurd (h2.trans h1) h3.not_gt
  · exact exists_triCell_of_lt h j hBn hε hc hb ha h2 h1

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
