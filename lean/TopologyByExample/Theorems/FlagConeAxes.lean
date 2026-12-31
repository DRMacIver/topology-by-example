/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FlagCone
import Mathlib.Tactic.Linarith

/-!
# The cone on a cross-polytope boundary

In a flag complex with vertices in opposite pairs, compatible except
for the opposite pairs, read off signed coordinates by subtraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.FlagCone

variable {α ι : Type*} {R : α → α → Prop}

/-- The active vertices come in opposite pairs, one for each axis. -/
structure Axes (R : α → α → Prop) (q : ι × Bool → α) : Prop where
  /-- Distinct signed axes label distinct vertices. -/
  inj : Function.Injective q
  /-- Every active vertex occurs. -/
  cover : ∀ a, R a a → a ∈ range q
  /-- Vertices may occur together unless they are opposite. -/
  edge : ∀ a b, R (q a) (q b) ↔ a.1 ≠ b.1 ∨ a.2 = b.2

namespace Axes

variable {q : ι × Bool → α} (h : Axes R q)

private def value (v : ι → ℝ) (a : ι × Bool) : ℝ :=
  if a.2 then max (v a.1) 0 else max (-v a.1) 0

open Classical in
private def expand (q : ι × Bool → α) (v : ι → ℝ) (a : α) :=
  if ha : a ∈ range q then value v ha.choose else 0

private theorem expand_other {a : α} (ha : a ∉ range q) (v : ι → ℝ) : expand q v a = 0 := by
  simp [expand, ha]

include h in
private theorem expand_at (a : ι × Bool) (v : ι → ℝ) :
    expand q v (q a) = value v a := by
  have hm : q a ∈ range q := mem_range_self a
  exact (dite_eq_left hm).trans (congrArg (value v) (h.inj hm.choose_spec))

include h in
private theorem expand_mem (v : ι → ℝ) :
    (∀ a, 0 ≤ expand q v a) ∧
    ∀ ⦃a b⦄, 0 < expand q v a → 0 < expand q v b → R a b := by
  constructor
  · intro a
    by_cases ha : a ∈ range q
    · obtain ⟨a, rfl⟩ := ha
      rw [h.expand_at]
      unfold value
      split <;> exact le_max_right _ _
    · rw [expand_other ha]
  intro a b ha hb
  have hn {x : α} (h' : 0 < expand q v x) : x ∈ range q := by
    by_contra he
    rw [expand_other he] at h'
    exact (lt_irrefl _ h')
  obtain ⟨⟨i, s⟩, rfl⟩ := hn ha
  obtain ⟨⟨j, t⟩, rfl⟩ := hn hb
  rw [h.expand_at] at ha hb
  rw [h.edge]
  apply or_iff_not_imp_left.mpr
  intro he
  have hij : i = j := not_not.mp he
  subst j
  cases s <;> cases t <;> simp_all only [value, ite_true, Bool.false_eq_true, ite_false,
    lt_sup_iff, lt_self_iff_false, or_false, neg_pos] <;> linarith

private def read (q : ι × Bool → α) (w : α → ℝ) (i : ι) :=
  w (q (i, true)) - w (q (i, false))

include h in
private theorem read_expand (v : ι → ℝ) : read q (expand q v) = v := by
  ext i
  simp only [read, h.expand_at, value, ite_true, Bool.false_eq_true, ite_false]
  rcases le_total 0 (v i) with ha | ha
  · rw [max_eq_left ha, max_eq_right (neg_nonpos.mpr ha), sub_zero]
  · rw [max_eq_right ha, max_eq_left (neg_nonneg.mpr ha), zero_sub, neg_neg]

include h in
private theorem expand_read (w : Cone R) : expand q (read q w.val) = w.val := by
  ext a
  by_cases ha : a ∈ range q
  · obtain ⟨⟨i, s⟩, rfl⟩ := ha
    have hp := w.property.1 (q (i, true))
    have hn := w.property.1 (q (i, false))
    have hz := min_eq_zero (R := R) (x := q (i, true)) (y := q (i, false))
      (by simp [h.edge]) w
    rw [h.expand_at]
    rcases le_total (w.val (q (i, true))) (w.val (q (i, false))) with hle | hle
    · rw [min_eq_left hle] at hz
      cases s <;> simp [value, read, hz, max_eq_left hn, max_eq_right (neg_nonpos.mpr hn)]
    · rw [min_eq_right hle] at hz
      cases s <;> simp [value, read, hz, max_eq_left hp, max_eq_right (neg_nonpos.mpr hp)]
  · rw [expand_other ha, weight_zero w (fun he ↦ ha (h.cover a he))]

/-- The coordinates on opposite vertices are the two parts of a real number. -/
def homeomorph (h : Axes R q) : Cone R ≃ₜ (ι → ℝ) where
  toFun w := read q w.val
  invFun v := ⟨expand q v, h.expand_mem v⟩
  left_inv w := Subtype.ext (h.expand_read w)
  right_inv := h.read_expand
  continuous_toFun := continuous_pi fun i ↦
    (continuous_weight (q (i, true))).sub (continuous_weight (q (i, false)))
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_pi fun a ↦ ?_) _
    by_cases ha : a ∈ range q
    · obtain ⟨⟨i, s⟩, rfl⟩ := ha
      simp only [h.expand_at]
      cases s <;> simp only [value, Bool.false_eq_true, ite_true, ite_false] <;> fun_prop
    · simp only [expand_other ha]
      exact continuous_const

end Axes

end TopologyByExample.FlagCone
