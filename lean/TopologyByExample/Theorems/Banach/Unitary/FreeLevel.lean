/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.Data.Set.Finite.Basic

/-!
# Finite stages of the free group on a sequence of generators

We filter reduced words by the indices of the generators occurring in
them. A reduced word at a successor stage splits at the first occurrence
of the newest generator, with either sign.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set FreeGroup

namespace TopologyByExample.Banach.FreeStage

/-- The countably generated free group. -/
abbrev Γ := FreeGroup ℕ

/-- A generator and its sign. -/
abbrev Letter := ℕ × Bool

/-- A word uses only letters of index below n. -/
def Below (n : ℕ) (l : List Letter) : Prop := ∀ a ∈ l, a.1 < n

variable {n m : ℕ} {l u v : List Letter} {x y : Γ}

/-- Restriction to a subword preserves the index bound. -/
theorem Below.mono (h : Below n l) (hu : u ⊆ l) : Below n u :=
  fun a ha ↦ h a (hu ha)

/-- The subgroup on the first n generators. -/
def level (n : ℕ) : Subgroup Γ where
  carrier := {x | Below n x.toWord}
  one_mem' := by simp [Below]
  mul_mem' {x y} hx hy := by
    change Below n x.toWord at hx
    change Below n y.toWord at hy
    intro a ha
    rcases List.mem_append.mp ((toWord_mul_sublist x y).subset ha) with h | h
    · exact hx _ h
    · exact hy _ h
  inv_mem' {x} hx := by
    change Below n x.toWord at hx
    intro a ha
    rw [toWord_inv, invRev] at ha
    simp only [List.mem_reverse, List.mem_map] at ha
    obtain ⟨b, hb, rfl⟩ := ha
    exact hx b hb

/-- The finite stages are increasing. -/
theorem level_mono (h : n ≤ m) : level n ≤ level m :=
  fun _ hx a ha ↦ (show Below n _ from hx) a ha |>.trans_le h

/-- A reduced representative obeys the index bound exactly on its stage. -/
theorem mk_mem_iff (hl : IsReduced l) : mk l ∈ level n ↔ Below n l := by
  change Below n (mk l).toWord ↔ _
  rw [toWord_mk, hl.reduce_eq]

/-- The zero stage has only the identity. -/
theorem level_zero (h : x ∈ level 0) : x = 1 := by
  apply toWord_eq_nil_iff.mp
  apply List.eq_nil_iff_forall_not_mem.mpr
  exact fun a ha ↦ Nat.not_lt_zero _ ((show Below 0 _ from h) a ha)

/-- Every element eventually belongs to the finite stages. -/
theorem exists_level (x : Γ) : ∃ n, x ∈ level n := by
  induction x using FreeGroup.induction_on with
  | one => exact ⟨0, (level 0).one_mem⟩
  | of a =>
    refine ⟨a + 1, ?_⟩
    change Below (a + 1) (of a).toWord
    simp [Below]
  | inv_of x ih =>
    obtain ⟨n, hn⟩ := ih
    exact ⟨n, (level n).inv_mem hn⟩
  | mul x y hx hy =>
    obtain ⟨n, hn⟩ := hx
    obtain ⟨m, hm⟩ := hy
    exact ⟨max n m, (level _).mul_mem (level_mono (le_max_left ..) hn)
      (level_mono (le_max_right ..) hm)⟩

/-- The number of occurrences of the chosen generator in a signed word. -/
def count (n : ℕ) (l : List Letter) : ℕ := (l.filter fun a ↦ a.1 == n).length

/-- A successor-stage word is either old or splits at the first new letter. -/
theorem split_new (h : Below (n + 1) l) :
    Below n l ∨ ∃ (u : List Letter) (b : Bool) (v : List Letter),
      l = u ++ (n, b) :: v ∧ Below n u ∧ count n l = count n v + 1 := by
  induction l with
  | nil => exact Or.inl (by simp [Below])
  | cons a l ih =>
    have ha := h a List.mem_cons_self
    by_cases he : a.1 = n
    · right
      exact ⟨[], a.2, l, by simp [← he], by simp [Below], by simp [count, he]⟩
    rcases ih (h.mono (List.subset_cons_of_subset _ (by exact fun _ h ↦ h))) with
      h' | ⟨u, b, v, rfl, hu, hv⟩
    · left
      intro i hi
      rcases List.mem_cons.mp hi with rfl | hi
      · omega
      · exact h' _ hi
    right
    refine ⟨a :: u, b, v, rfl, ?_, ?_⟩
    · intro i hi
      rcases List.mem_cons.mp hi with rfl | hi
      · omega
      · exact hu _ hi
    · simpa only [count, List.filter_cons, beq_iff_eq, he, ite_false] using hv

/-- Splitting a reduced word produces two reduced words. -/
theorem reduced_parts {a : Letter} (hl : IsReduced (u ++ a :: v)) :
    IsReduced u ∧ IsReduced v := by
  refine ⟨hl.infix ⟨[], a :: v, rfl⟩, hl.infix ⟨u ++ [a], [], ?_⟩⟩
  simp

/-- Evaluation on a one-letter word. -/
theorem eval_one {B : Type*} [Group B] (f : ℕ → B) (a : Letter) :
    lift f (mk [a]) = cond a.2 (f a.1) (f a.1)⁻¹ := by simp [lift_mk]

/-- Evaluation on the first n generators depends only on their values. -/
theorem lift_eq {B : Type*} [Group B] {f g : ℕ → B} (h : ∀ i < n, f i = g i)
    (hx : x ∈ level n) : lift f x = lift g x := by
  have hb : Below n x.toWord := hx
  rw [← mk_toWord (x := x), lift_mk, lift_mk]
  congr 1
  exact List.map_congr_left fun a ha ↦ by rw [h a.1 (hb a ha)]

end TopologyByExample.Banach.FreeStage
