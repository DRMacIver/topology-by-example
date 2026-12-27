/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Subdividing an edge in a finite clique complex

Taking twice the smaller endpoint weight as midpoint weight gives an explicit
change of barycentric coordinates, including on the boundary of the edge star.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CliqueComplex

variable {V : Type*}

/-- Barycentric coordinates with support a clique for a reflexive adjacency relation. -/
abbrev Realization [Fintype V] (R : V → V → Prop) :=
  {w : V → ℝ // (∀ i, 0 ≤ w i) ∧ (∑ i, w i) = 1 ∧
    ∀ ⦃i j⦄, 0 < w i → 0 < w j → R i j}

/-- Insert a vertex into an edge and cone off its link. The inserted vertex is `none`. -/
@[expose] def subdivide (R : V → V → Prop) (a b : V) : Option V → Option V → Prop
  | none, none => True
  | none, some j => R a j ∧ R b j
  | some i, none => R i a ∧ R i b
  | some i, some j => R i j ∧ ¬(i = a ∧ j = b) ∧ ¬(i = b ∧ j = a)

instance {R : V → V → Prop} [DecidableRel R] [DecidableEq V] (a b : V) :
    DecidableRel (subdivide R a b) := by
  intro i j
  cases i <;> cases j <;> simp only [subdivide] <;> infer_instance

variable [DecidableEq V] [Fintype V] {R : V → V → Prop} {a b : V}

private def move (a b : V) (w : V → ℝ) (t : ℝ) (i : V) : ℝ :=
  w i + (if i = a then t else 0) + (if i = b then t else 0)

private theorem sum_move (a b : V) (w : V → ℝ) (t : ℝ) :
    ∑ i, move a b w t i = (∑ i, w i) + t + t := by
  simp [move, Finset.sum_add_distrib]

omit [Fintype V] in
private theorem move_eq (hab : a ≠ b) (w : V → ℝ) (t : ℝ) (i : V) :
    move a b w t i = w i + if i = a ∨ i = b then t else 0 := by
  by_cases ha : i = a
  · simp [move, ha, hab]
  · simp [move, ha]

private def split (a b : V) (w : V → ℝ) : Option V → ℝ
  | none => 2 * min (w a) (w b)
  | some i => move a b w (-min (w a) (w b)) i

private def join (a b : V) (w : Option V → ℝ) :=
  move a b (fun i ↦ w (some i)) (w none / 2)

private theorem split_mem (hab : a ≠ b) (w : Realization R) :
    ∃ u : Realization (subdivide R a b), u.val = split a b w.val := by
  let t := min (w.val a) (w.val b)
  have ha : t ≤ w.val a := min_le_left _ _
  have hb : t ≤ w.val b := min_le_right _ _
  have ht : 0 ≤ t := le_min (w.property.1 a) (w.property.1 b)
  have he (i : V) : split a b w.val (some i) =
      w.val i + if i = a ∨ i = b then -t else 0 := move_eq hab _ _ i
  have hl (i : V) (hi : 0 < split a b w.val (some i)) : 0 < w.val i := by
    rw [he] at hi
    split_ifs at hi <;> linarith
  have hm (hn : 0 < split a b w.val none) : 0 < w.val a ∧ 0 < w.val b := by
    change 0 < 2 * t at hn
    constructor <;> linarith
  have hne : ¬(0 < split a b w.val (some a) ∧ 0 < split a b w.val (some b)) := by
    simp only [he, true_or, or_true, ↓reduceIte, t]
    rcases le_total (w.val a) (w.val b) with h | h
    · rw [min_eq_left h]; rintro ⟨h', _⟩; linarith
    · rw [min_eq_right h]; rintro ⟨_, h'⟩; linarith
  refine ⟨⟨split a b w.val, ?_, ?_, ?_⟩, rfl⟩
  · rintro (_ | i)
    · exact mul_nonneg (by norm_num) ht
    · rw [he]
      split_ifs with h
      · rcases h with rfl | rfl <;> linarith
      · simpa using w.property.1 i
  · rw [Fintype.sum_option]
    simp only [split, sum_move, w.property.2.1]
    ring
  · rintro (_ | i) (_ | j) hi hj
    · exact trivial
    · exact ⟨w.property.2.2 (hm hi).1 (hl _ hj), w.property.2.2 (hm hi).2 (hl _ hj)⟩
    · exact ⟨w.property.2.2 (hl _ hi) (hm hj).1, w.property.2.2 (hl _ hi) (hm hj).2⟩
    · refine ⟨w.property.2.2 (hl _ hi) (hl _ hj), ?_, ?_⟩
      · rintro ⟨rfl, rfl⟩; exact hne ⟨hi, hj⟩
      · rintro ⟨rfl, rfl⟩; exact hne ⟨hj, hi⟩

private theorem join_mem (hab : a ≠ b)
    (hc : ∀ i j, (i = a ∨ i = b) → (j = a ∨ j = b) → R i j)
    (u : Realization (subdivide R a b)) :
    ∃ w : Realization R, w.val = join a b u.val := by
  have he (i : V) : join a b u.val i =
      u.val (some i) + if i = a ∨ i = b then u.val none / 2 else 0 :=
    move_eq hab _ _ i
  have hl (i) (hi : 0 < join a b u.val i) :
      0 < u.val (some i) ∨ 0 < u.val none ∧ (i = a ∨ i = b) := by
    rw [he] at hi
    split_ifs at hi with h
    · by_cases h' : 0 < u.val (some i)
      · exact .inl h'
      · exact .inr ⟨by linarith, h⟩
    · exact .inl (by simpa using hi)
  refine ⟨⟨join a b u.val, ?_, ?_, ?_⟩, rfl⟩
  · intro i
    rw [he]
    split_ifs
    · exact add_nonneg (u.property.1 _) (div_nonneg (u.property.1 _) (by norm_num))
    · simpa using u.property.1 (some i)
  · have hs := u.property.2.1
    rw [Fintype.sum_option] at hs
    unfold join
    rw [sum_move]
    linarith
  · intro i j hi hj
    rcases hl i hi with hi | ⟨hi, h⟩ <;> rcases hl j hj with hj | ⟨hj, k⟩
    · exact (u.property.2.2 hi hj).1
    · rcases k with rfl | rfl
      · exact (u.property.2.2 hi hj).1
      · exact (u.property.2.2 hi hj).2
    · rcases h with rfl | rfl
      · exact (u.property.2.2 hi hj).1
      · exact (u.property.2.2 hi hj).2
    · exact hc i j h k

omit [Fintype V] in
private theorem join_split (hab : a ≠ b) (w : V → ℝ) :
    join a b (split a b w) = w := by
  funext i
  simp only [join, split, move_eq hab]
  split_ifs <;> ring

private theorem split_join (hab : a ≠ b) (u : Realization (subdivide R a b)) :
    split a b (join a b u.val) = u.val := by
  have he (i : V) : join a b u.val i =
      u.val (some i) + if i = a ∨ i = b then u.val none / 2 else 0 :=
    move_eq hab _ _ i
  have ht : min (join a b u.val a) (join a b u.val b) = u.val none / 2 := by
    simp only [he, true_or, or_true, ↓reduceIte]
    have ha := u.property.1 (some a)
    have hb := u.property.1 (some b)
    have hn : ¬(0 < u.val (some a) ∧ 0 < u.val (some b)) :=
      fun h ↦ (u.property.2.2 h.1 h.2).2.1 ⟨rfl, rfl⟩
    apply le_antisymm
    · rcases le_total (u.val (some a)) (u.val (some b)) with h | h
      · exact (min_le_left _ _).trans (by by_contra! hl; exact hn ⟨by linarith, by linarith⟩)
      · exact (min_le_right _ _).trans (by by_contra! hl; exact hn ⟨by linarith, by linarith⟩)
    · exact le_min (by linarith) (by linarith)
  funext i
  cases i with
  | none => simp only [split, ht]; ring
  | some i =>
    simp only [split, ht, move_eq hab]
    rw [he i]
    split_ifs <;> ring

/-- Subdivision induces a homeomorphism by moving twice the smaller endpoint
weight onto the midpoint. -/
def subdivision (hab : a ≠ b)
    (hc : ∀ i j, (i = a ∨ i = b) → (j = a ∨ j = b) → R i j) :
    Realization R ≃ₜ Realization (subdivide R a b) where
  toFun w := (split_mem hab w).choose
  invFun u := (join_mem hab hc u).choose
  left_inv w := by
    apply Subtype.ext
    rw [(join_mem hab hc _).choose_spec, (split_mem hab _).choose_spec, join_split hab]
  right_inv u := by
    apply Subtype.ext
    rw [(split_mem hab _).choose_spec, (join_mem hab hc _).choose_spec, split_join hab u]
  continuous_toFun := by
    refine continuous_induced_rng.2 ?_
    change Continuous (fun w : Realization R ↦ (split_mem hab w).choose.val)
    simp_rw [(split_mem hab _).choose_spec]
    have hw (i : V) : Continuous fun w : Realization R ↦ w.val i :=
      (continuous_apply i).comp continuous_subtypeVal
    have ht := (hw a).min (hw b)
    refine continuous_pi fun i ↦ ?_
    cases i with
    | none => exact continuous_const.mul ht
    | some i =>
      simp only [split, move_eq hab]
      by_cases h : i = a ∨ i = b
      · simp only [ite_eq_left h]; exact (hw i).add ht.neg
      · simp only [ite_eq_right h, add_zero]; exact hw i
  continuous_invFun := by
    refine continuous_induced_rng.2 ?_
    change Continuous (fun u : Realization (subdivide R a b) ↦ (join_mem hab hc u).choose.val)
    simp_rw [(join_mem hab hc _).choose_spec]
    have hw (i : Option V) : Continuous fun u : Realization (subdivide R a b) ↦ u.val i :=
      (continuous_apply i).comp continuous_subtypeVal
    refine continuous_pi fun i ↦ ?_
    simp only [join, move_eq hab]
    by_cases h : i = a ∨ i = b
    · simp only [ite_eq_left h]; exact (hw _).add ((hw none).div_const _)
    · simp only [ite_eq_right h, add_zero]; exact hw _

end TopologyByExample.CliqueComplex
