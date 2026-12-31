/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.SplitIfs
public import Mathlib.Topology.Constructions.SumProd
import Mathlib.Tactic.Linarith

/-!
# Cones of flag complexes and subdivision of an edge

A symmetric relation specifies compatible coordinates. A vertex is active if it
is related to itself. Nonnegative vectors with pairwise compatible positive
coordinates form the cone of the flag complex of the active vertices.

Subdividing an edge inserts a vertex adjacent to its endpoints and precisely
their common neighbours. The inverse subdivision on the cone adds the
coordinate of this vertex to both endpoints. This gives a homeomorphism
without any local finiteness assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.FlagCone

variable {α : Type*}

/-- Nonnegative weights with pairwise compatible positive coordinates. -/
abbrev Cone (R : α → α → Prop) :=
  {w : α → ℝ // (∀ a, 0 ≤ w a) ∧ ∀ ⦃a b⦄, 0 < w a → 0 < w b → R a b}

/-- A coordinate on a cone is continuous. -/
@[fun_prop]
theorem continuous_weight {R : α → α → Prop} (a : α) :
    Continuous (fun w : Cone R ↦ w.val a) :=
  (continuous_apply a).comp continuous_subtypeVal

/-- Ignore an inactive coordinate. -/
theorem weight_zero {R : α → α → Prop} (w : Cone R) {i : α} (hi : ¬ R i i) :
    w.val i = 0 :=
  le_antisymm (le_of_not_gt (fun h ↦ hi (w.property.2 h h))) (w.property.1 i)

/-- Remove the vertex i and reinsert the edge xy. -/
@[expose] def join (R : α → α → Prop) (i x y a b : α) : Prop :=
  a ≠ i ∧ b ≠ i ∧ (R a b ∨ (a = x ∧ b = y) ∨ (a = y ∧ b = x))

/-- The vertex i subdivides the edge xy. -/
structure Subdivides (R : α → α → Prop) (i x y : α) : Prop where
  /-- The inserted vertex differs from the first endpoint. -/
  xi : x ≠ i
  /-- The inserted vertex differs from the other endpoint. -/
  yi : y ≠ i
  /-- The three vertices are active. -/
  active : R i i ∧ R x x ∧ R y y
  /-- The two endpoints are no longer adjacent. -/
  sep : ¬ R x y
  /-- The new vertex is joined to the endpoints and their common neighbours. -/
  link : ∀ a, a ≠ i → (R i a ↔ a = x ∨ a = y ∨ (R x a ∧ R y a))

section

variable {R : α → α → Prop} {i x y : α}

/-- The smaller weight on nonadjacent vertices is zero. -/
theorem min_eq_zero (h : ¬ R x y) (w : Cone R) : min (w.val x) (w.val y) = 0 :=
  le_antisymm (le_of_not_gt fun hp ↦ h (w.property.2 (lt_min_iff.mp hp).1
    (lt_min_iff.mp hp).2)) (le_min (w.property.1 x) (w.property.1 y))

/-- Restoring an edge preserves symmetry. -/
theorem join_symm (s : ∀ ⦃a b⦄, R a b → R b a) :
    ∀ ⦃a b⦄, join R i x y a b → join R i x y b a := by
  rintro a b ⟨ha, hb, h | ⟨h, h'⟩ | ⟨h, h'⟩⟩
  · exact ⟨hb, ha, Or.inl (s h)⟩
  · exact ⟨hb, ha, Or.inr (Or.inr ⟨h', h⟩)⟩
  · exact ⟨hb, ha, Or.inr (Or.inl ⟨h', h⟩)⟩

namespace Subdivides

variable [DecidableEq α] (h : Subdivides R i x y) (s : ∀ ⦃a b⦄, R a b → R b a)

private def addWeight (i x y : α) (w : α → ℝ) (a : α) :=
  if a = i then 0 else if a = x ∨ a = y then w a + w i else w a

private def splitWeight (i x y : α) (w : α → ℝ) (a : α) :=
  if a = i then min (w x) (w y) else
    if a = x ∨ a = y then w a - min (w x) (w y) else w a

omit [DecidableEq α] in
include h in
private theorem near_imp (a b : α) (hb : b ≠ i) (ha : a = x ∨ a = y) (hr : R i b) :
    join R i x y a b := by
  rcases (h.link b hb).mp hr with rfl | rfl | ⟨h₁, h₂⟩ <;> rcases ha with rfl | rfl
  · exact ⟨h.xi, hb, Or.inl h.active.2.1⟩
  · exact ⟨h.yi, hb, Or.inr (Or.inr ⟨rfl, rfl⟩)⟩
  · exact ⟨h.xi, hb, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩
  · exact ⟨h.yi, hb, Or.inl h.active.2.2⟩
  · exact ⟨h.xi, hb, Or.inl h₁⟩
  · exact ⟨h.yi, hb, Or.inl h₂⟩

private theorem add_pos (w : α → ℝ) (a : α) (hp : 0 < addWeight i x y w a) :
    a ≠ i ∧ (0 < w a ∨ ((a = x ∨ a = y) ∧ 0 < w i)) := by
  unfold addWeight at hp
  split at hp
  · exact (lt_irrefl _ hp).elim
  rename_i ha
  refine ⟨ha, ?_⟩
  split at hp
  · rename_i he
    by_cases hw : 0 < w a
    · exact Or.inl hw
    · exact Or.inr ⟨he, by linarith⟩
  · exact Or.inl hp

include h s in
private theorem add_mem (w : Cone R) :
    (∀ a, 0 ≤ addWeight i x y w.val a) ∧
    ∀ ⦃a b⦄, 0 < addWeight i x y w.val a → 0 < addWeight i x y w.val b →
      join R i x y a b := by
  refine ⟨fun a ↦ ?_, fun a b ha hb ↦ ?_⟩
  · unfold addWeight
    split_ifs
    · exact le_rfl
    · exact add_nonneg (w.property.1 a) (w.property.1 i)
    · exact w.property.1 a
  obtain ⟨ha', ha | ⟨ha, hi⟩⟩ := add_pos _ _ ha <;>
    obtain ⟨hb', hb | ⟨hb, hj⟩⟩ := add_pos _ _ hb
  · exact ⟨ha', hb', Or.inl (w.property.2 ha hb)⟩
  · exact join_symm s (h.near_imp _ _ ha' hb (w.property.2 hj ha))
  · exact h.near_imp _ _ hb' ha (w.property.2 hi hb)
  · exact h.near_imp _ _ hb' ha ((h.link b hb').mpr (hb.imp_right Or.inl))

private theorem split_nonneg (w : Cone (join R i x y)) (a : α) :
    0 ≤ splitWeight i x y w.val a := by
  unfold splitWeight
  split
  · exact le_min (w.property.1 x) (w.property.1 y)
  split
  · rename_i ha
    apply sub_nonneg.mpr
    rcases ha with rfl | rfl
    · exact min_le_left _ _
    · exact min_le_right _ _
  · exact w.property.1 a

private theorem split_pos (w : Cone (join R i x y)) {a : α} (ha : a ≠ i)
    (hp : 0 < splitWeight i x y w.val a) : 0 < w.val a := by
  simp only [splitWeight, ite_eq_right ha] at hp
  split at hp
  · exact lt_of_le_of_lt (le_min (w.property.1 x) (w.property.1 y)) (sub_pos.mp hp)
  · exact hp

include h in
private theorem split_at (w : Cone (join R i x y)) {a : α}
    (hi : 0 < splitWeight i x y w.val i) (ha : 0 < splitWeight i x y w.val a) : R i a := by
  by_cases hai : a = i
  · exact hai.symm ▸ h.active.1
  rw [h.link a hai]
  by_cases hp : a = x ∨ a = y
  · exact hp.imp_right Or.inl
  simp only [splitWeight, ite_true, lt_min_iff] at hi
  have hw := split_pos w hai ha
  exact Or.inr (Or.inr ⟨((w.property.2 hi.1 hw).2.2).resolve_right (by tauto),
    ((w.property.2 hi.2 hw).2.2).resolve_right (by tauto)⟩)

include h s in
private theorem split_mem (w : Cone (join R i x y)) :
    (∀ a, 0 ≤ splitWeight i x y w.val a) ∧
    ∀ ⦃a b⦄, 0 < splitWeight i x y w.val a → 0 < splitWeight i x y w.val b → R a b := by
  refine ⟨split_nonneg w, fun a b ha hb ↦ ?_⟩
  by_cases hai : a = i
  · subst a
    exact h.split_at w ha hb
  by_cases hbi : b = i
  · subst b
    exact s (h.split_at w hb ha)
  have hxy : ¬ (0 < splitWeight i x y w.val x ∧ 0 < splitWeight i x y w.val y) := by
    simp only [splitWeight, ite_eq_right h.xi, ite_eq_right h.yi, true_or, or_true, ite_true,
      sub_pos]
    rcases le_total (w.val x) (w.val y) with h' | h'
    · simp [min_eq_left h']
    · simp [min_eq_right h']
  rcases (w.property.2 (split_pos w hai ha) (split_pos w hbi hb)).2.2 with
    h' | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact h'
  · exact (hxy ⟨ha, hb⟩).elim
  · exact (hxy ⟨hb, ha⟩).elim

include h in
private theorem split_add (w : Cone R) :
    splitWeight i x y (addWeight i x y w.val) = w.val := by
  have hm : min (addWeight i x y w.val x) (addWeight i x y w.val y) = w.val i := by
    simp only [addWeight, ite_eq_right h.xi, ite_eq_right h.yi, true_or, or_true, ite_true,
      min_add_add_right, min_eq_zero h.sep w, zero_add]
  ext a
  unfold splitWeight
  rw [hm]
  unfold addWeight
  split_ifs with ha
  · exact congrArg w.val ha.symm
  · exact add_sub_cancel_right _ _
  · rfl

private theorem add_split (w : Cone (join R i x y)) :
    addWeight i x y (splitWeight i x y w.val) = w.val := by
  ext a
  unfold addWeight splitWeight
  rw [ite_eq_left rfl]
  split_ifs with ha
  · exact (weight_zero w (fun hr ↦ hr.1 ha)).symm
  · exact sub_add_cancel _ _
  · rfl

/-- Transfer the subdividing coordinate to both endpoints. -/
def homeomorph (h : Subdivides R i x y) (s : ∀ ⦃a b⦄, R a b → R b a) :
    Cone R ≃ₜ Cone (join R i x y) where
  toFun w := ⟨addWeight i x y w.val, h.add_mem s w⟩
  invFun w := ⟨splitWeight i x y w.val, h.split_mem s w⟩
  left_inv w := Subtype.ext (h.split_add w)
  right_inv w := Subtype.ext (add_split w)
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun a ↦ ?_) _
    simp only [addWeight]
    split_ifs
    · exact continuous_const
    · exact (continuous_weight a).add (continuous_weight i)
    · exact continuous_weight a
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_pi fun a ↦ ?_) _
    simp only [splitWeight]
    have hm := (continuous_weight (R := join R i x y) x).min (continuous_weight y)
    split_ifs
    · exact hm
    · exact (continuous_weight a).sub hm
    · exact continuous_weight a

end Subdivides

end

end TopologyByExample.FlagCone
