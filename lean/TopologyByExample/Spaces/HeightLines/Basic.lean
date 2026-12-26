/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitBranch
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Rat.Encodable
import Mathlib.Data.Set.Countable
import Mathlib.Tactic.Linarith

/-!
# Disjoint upper sides at each height

Take continuum many labels and countably many copies of the positive rationals
per label. At every nonnegative real cut there is one sequence per label with
heights approaching the cut from above. Only the heights are being taken to a
limit here. The topology on the points will be defined using split branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.HeightLines

open SplitBranch

/-- The vertical labels. -/
abbrev Label := ℕ → ℕ

/-- The cuts at which branches will be placed. -/
abbrev Cut := {t : ℝ // 0 ≤ t}

/-- The points above the origin carry a label, a sequence index and a rational height. -/
inductive Point
  /-- The only point of height zero. -/
  | base
  /-- A point at a positive rational height. -/
  | node (i : Label) (n : ℕ) (q : {r : ℚ // 0 < r})

instance : Levels Point where
  origin := .base
  height
    | .base => 0
    | .node _ _ q => (q.val : ℝ)
  height_origin := rfl
  height_pos := by
    rintro (_ | ⟨i, n, q⟩) h
    · exact (h rfl).elim
    change 0 < (q.val : ℝ)
    exact_mod_cast q.property
  between := by
    intro a b ha hab
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hab
    have h : 0 < q := by exact_mod_cast ha.trans_lt hq
    exact ⟨.node (fun _ ↦ 0) 0 ⟨q, h⟩, hq, hq'⟩

/-- There are only countably many heights. -/
theorem heights_countable : (range (height : Point → ℝ)).Countable := by
  refine (countable_range (fun q : ℚ ↦ (q : ℝ))).mono ?_
  rintro _ ⟨(_ | ⟨i, n, q⟩), rfl⟩
  · exact ⟨0, Rat.cast_zero⟩
  exact ⟨q.val, rfl⟩

/-- The heights of the points of a set eventually lie in each interval about the cut. -/
def Approaches (t : Cut) (A : Set Point) : Prop :=
  ∀ a < t.val, ∀ b > t.val, {x ∈ A | height x ∉ Ioo a b}.Finite

/-- It suffices to give a sequence whose heights eventually lie in each interval. -/
theorem approaches_range (t : Cut) (f : ℕ → Point)
    (hf : ∀ a < t.val, ∀ b > t.val, ∀ᶠ n in atTop, height (f n) ∈ Ioo a b) :
    Approaches t (range f) := by
  intro a ha b hb
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hf a ha b hb)
  refine ((finite_lt_nat N).image f).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact mem_image_of_mem _ (lt_of_not_ge fun h ↦ hn (hN n h))

theorem Approaches.union {t : Cut} {A B : Set Point} (ha : Approaches t A)
    (hb : Approaches t B) : Approaches t (A ∪ B) := by
  intro a h b k
  refine ((ha a h b k).union (hb a h b k)).subset ?_
  exact fun _ hx ↦ hx.1.imp (fun hm ↦ ⟨hm, hx.2⟩) fun hm ↦ ⟨hm, hx.2⟩

private theorem inter_of_lt {r t : Cut} {A B : Set Point} (ha : Approaches r A)
    (hb : Approaches t B) (h : r.val < t.val) : (A ∩ B).Finite := by
  obtain ⟨c, hc, hc'⟩ := exists_between h
  refine ((ha _ (sub_one_lt r.val) _ hc).union
    (hb _ hc' _ (lt_add_of_pos_right t.val zero_lt_one))).subset ?_
  intro x hx
  by_cases hu : height x < c
  · exact Or.inr ⟨hx.2, fun hm ↦ hu.asymm hm.1⟩
  exact Or.inl ⟨hx.1, fun hm ↦ hu hm.2⟩

/-- Sets approaching different cuts are almost disjoint. -/
theorem Approaches.inter_finite {r t : Cut} {A B : Set Point} (ha : Approaches r A)
    (hb : Approaches t B) (h : r ≠ t) : (A ∩ B).Finite := by
  rcases lt_or_gt_of_ne (mt Subtype.ext h : r.val ≠ t.val) with hlt | hgt
  · exact inter_of_lt ha hb hlt
  rw [inter_comm]
  exact inter_of_lt hb ha hgt

theorem rat_above (t : Cut) (n : ℕ) :
    ∃ q : {r : ℚ // 0 < r}, t.val < (q.val : ℝ) ∧
      (q.val : ℝ) < t.val + 1 / ((n : ℝ) + 1) := by
  obtain ⟨q, hq, hn⟩ := exists_rat_btwn (show t.val < t.val + 1 / ((n : ℝ) + 1) by
    exact lt_add_of_pos_right _ (by positivity))
  have h : 0 < q := by exact_mod_cast t.property.trans_lt hq
  exact ⟨⟨q, h⟩, hq, hn⟩

/-- The point in slot `n` at label `i` just above the cut `t`. -/
def above (t : Cut) (i : Label) (n : ℕ) : Point := .node i n (rat_above t n).choose

theorem above_eq {t : Cut} {i j : Label} {m n : ℕ} (h : above t i m = above t j n) :
    i = j ∧ m = n := by
  cases h
  exact ⟨rfl, rfl⟩

theorem lt_above (t : Cut) (i : Label) (n : ℕ) : t.val < height (above t i n) :=
  (rat_above t n).choose_spec.1

theorem eventually_above (t : Cut) {a b : ℝ} (ha : a < t.val) (hb : t.val < b) :
    ∀ᶠ n in atTop, ∀ i, height (above t i n) ∈ Ioo a b := by
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (sub_pos.mpr hb)
  filter_upwards [eventually_ge_atTop N] with n hn
  intro i
  have he : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
  refine ⟨ha.trans (lt_above _ _ _), lt_trans (rat_above t n).choose_spec.2 ?_⟩
  linarith

/-- The upper side belonging to a particular cut and label. -/
def upper (t : Cut) (i : Label) := range (above t i)

theorem upper_infinite (t : Cut) (i : Label) : (upper t i).Infinite :=
  infinite_range_of_injective fun _ _ h ↦ (above_eq h).2

theorem upper_approaches (t : Cut) (i : Label) : Approaches t (upper t i) :=
  approaches_range _ _ fun _ ha _ hb ↦ (eventually_above t ha hb).mono fun _ h ↦ h i

theorem upper_disjoint (t : Cut) {i j : Label} (h : i ≠ j) :
    Disjoint (upper t i) (upper t j) := by
  rw [Set.disjoint_left]
  rintro _ ⟨m, rfl⟩ ⟨n, hn⟩
  exact h (above_eq hn.symm).1

end TopologyByExample.HeightLines
