/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Advance
public import TopologyByExample.Spaces.GateSpace.Room

/-!
# Moving to a common label

The second fifth of the homotopy inserts the common label, and the
third removes every other label. In this order the maximum remains
one at all intermediate heights. Each output still admits the common
label, so the entire homotopy stays in the given subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GateSpace.Room

open Gate Motion

variable {B : Type} [TopologicalSpace B] {π : C(B, Parameters)} (k : ℕ) (x : Raw π) (t : I)

/-- Raise the common label to one, then lower every other label to zero. -/
def label (i : ℕ) : ℝ :=
  max ((1 - step 2 t) * x.w i) (if i = k then (step 1 t : ℝ) else 0)

theorem label_mem (i : ℕ) : label k x t i ∈ Icc 0 1 := by
  have h := sub_nonneg.mpr (step 2 t).property.2
  refine ⟨le_max_of_le_left (mul_nonneg h (x.wt i).1),
    max_le ((mul_le_of_le_one_right h (x.wt i).2).trans
      (sub_le_self _ (step 2 t).property.1)) ?_⟩
  split
  · exact (step 1 t).property.2
  exact zero_le_one

theorem old_positive (hq : 0 < level x t) (hd : (step 2 t : ℝ) ≠ 1) : 0 < x.h := by
  apply x.ht.1.lt_of_ne
  intro he
  rw [level, ← he, mul_zero, step_next hd, add_zero, min_eq_right zero_le_one] at hq
  exact hq.false

theorem label_full (hq : 0 < level x t) (hq' : level x t < 1) :
    ∃ i, label k x t i = 1 := by
  rcases (step 2 t).property.1.lt_or_eq with h | h
  · refine ⟨k, le_antisymm (label_mem k x t k).2 (le_max_of_le_right ?_)⟩
    rw [ite_eq_left rfl, step_prev (n := 1) h]
  obtain ⟨i, hi⟩ := x.full (old_positive x t hq (h.symm.trans_ne zero_ne_one))
    ((raised x t).trans_lt hq')
  exact ⟨i, le_antisymm (label_mem k x t i).2
    (le_max_of_le_left (by rw [← h, sub_zero, hi, one_mul]))⟩

theorem label_cases (hq : 0 < level x t) {i : ℕ} (hi : 0 < label k x t i) :
    (0 < x.h ∧ 0 < x.w i) ∨ (i = k ∧ 0 < (step 1 t : ℝ)) := by
  rcases lt_max_iff.mp hi with h | h
  · have hd := pos_of_mul_pos_left h (x.wt i).1
    exact .inl ⟨old_positive x t hq (sub_pos.mp hd).ne, pos_of_mul_pos_right h hd.le⟩
  split at h
  · exact .inr ⟨‹_›, h⟩
  exact h.false.elim

namespace Fits

variable {k x} (h : Fits k x)

include h in
theorem label_prior (hq : 0 < level x t) (hq' : level x t < 1) {i : ℕ}
    (hi : 0 < label k x t i) (hne : i ≠ k) : i < k ∧ (π x.b i : ℝ) < k := by
  have hi' := (label_cases k x t hq hi).resolve_right (fun a ↦ hne a.1)
  exact h.prior hi'.1 ((raised _ _).trans_lt hq') i hi'.2 hne

include h in
theorem large (hq : 0 < level x t) (hq' : level x t < 1) (i : ℕ)
    (hi : 0 < label k x t i) :
    (π x.b 0 : ℝ) < i ∧ advance k x t ≤ 1 / (1 + (i : ℝ) + (π x.b i : ℝ)) := by
  have hh := (raised x t).trans_lt hq'
  rcases label_cases k x t hq hi with ⟨hp, hw⟩ | ⟨rfl, hc⟩
  · obtain ⟨h₀, h₁⟩ := x.large hp hh i hw
    exact ⟨h₀, (advance_le k x t hq').trans h₁⟩
  exact ⟨h.first hh, (advance_limit _ _ _ hq' hc).trans_le (min_le_right _ _)⟩

include h in
theorem pair (hq : 0 < level x t) (hq' : level x t < 1) (i j : ℕ) (hij : i < j)
    (hi : 0 < label k x t i) (hj : 0 < label k x t j) : (π x.b i : ℝ) < j := by
  by_cases he : j = k
  · subst j
    exact (h.label_prior t hq hq' hi hij.ne).2
  have hjk := (h.label_prior t hq hq' hj he).1
  have hi' := (label_cases k x t hq hi).resolve_right (fun a ↦ (hij.trans hjk).ne a.1)
  have hj' := (label_cases k x t hq hj).resolve_right (fun a ↦ he a.1)
  exact x.pair hi'.1 ((raised _ _).trans_lt hq') i j hij hi'.2 hj'.2

/-- Coordinates at time t of the contraction. -/
def route : Raw π where
  r := advance k x t
  h := level x t
  b := x.b
  w := label k x t
  rad := advance_mem _ _ _
  ht := level_mem _ _
  wt := label_mem _ _ _
  bound hq := (advance_le _ _ _ hq).trans (x.bound ((raised _ _).trans_lt hq))
  full := label_full _ _ _
  large := h.large t
  pair := h.pair t

theorem route_fits : Fits k (h.route t) :=
  ⟨fun hq ↦ h.first ((raised _ _).trans_lt hq), fun hq hq' _ ↦ h.label_prior t hq hq'⟩

theorem route_zero [MetrizableSpace B] [SecondCountableTopology B] :
    place (h.route 0) = place x := by
  have ha : amount x 0 = 0 := by
    apply Subtype.ext
    simp [amount, step_zero]
  have hr : advance k x 0 = x.r := by rw [advance, step_zero, mix_zero, reduced, ha, mix_zero]
  have hh : level x 0 = x.h := by simp [level, step_zero, min_eq_right x.ht.2]
  have hw : label k x 0 = x.w := by
    funext i
    simp [label, step_zero, max_eq_left (x.wt i).1]
  apply Subtype.ext
  simp only [place, Raw.encode, route, hr, hh, hw]

theorem route_one [MetrizableSpace B] [SecondCountableTopology B] [Nonempty B] :
    place (h.route 1) = trunk π 1 (right_mem_Icc.mpr zero_le_one) := by
  have hh : (h.route 1).h = 1 := at_trunk _ _ (by rw [step_one 4 le_rfl]; exact zero_lt_one)
  have hr : (h.route 1).r = 1 := by
    change advance k x 1 = 1
    rw [advance, step_one 4 le_rfl, mix_one]
  rw [place_trunk _ hh]
  exact congrArg (fun r : I ↦ trunk π r.val r.property)
    (show (⟨(h.route 1).r, (h.route 1).rad⟩ : I) = 1 from Subtype.ext hr)

end Fits

end TopologyByExample.GateSpace.Room
