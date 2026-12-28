/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LoopComposition

/-!
# Looping the simple generators

The simple generators with positive dyadic index are squares
and disappear after looping. Those with dyadic index zero give
the polynomial generators. In each degree the looped polynomial
generators are linearly independent, including the transition
from degree one to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Space.Frame

variable {p q : ℕ} (A : Frame (p + 1))

theorem sigma_eval (p : ℕ) (u : List ℕ) :
    SqOp.sigma p (Iterated.eval u (fundamental (p + 1))) =
      Iterated.descent u (fundamental p) :=
  traverse_word (normal_generator p) (closed_generator p) u

theorem sigma_increase (i : ℕ × A.Index) :
    SqOp.sigma p (A.simple.val (A.increase i)) = 0 := by
  rw [evaluate_value, A.increase_word]
  exact traverse_word (normal_generator p) (closed_generator p) (0 :: A.simpleWord i)

/-- Independence after looping the polynomial generators. -/
def LoopIndependent : Prop :=
  ∀ ⦃q : ℕ⦄ ⦃s : Finset A.Index⦄, A.poly.At (q + 1) s →
    ∑ i ∈ s, SqOp.sigma p (A.poly.val i) = 0 → s = ∅

theorem first_loop : first.LoopIndependent := by
  intro q s _ h
  by_contra hs
  obtain ⟨i, hi⟩ := ne_empty_iff_nonempty.mp hs
  have e : s = {i} :=
    eq_singleton_iff_unique_mem.mpr ⟨hi, fun j _ ↦ Subsingleton.elim (α := Unit) j i⟩
  rw [e, sum_singleton] at h
  rw [evaluate_value, sigma_eval, show first.word i = [] by rfl] at h
  exact fundamental_ne_zero 0 h

theorem next_sigma {n : ℕ} (B : Frame n) (i : B.next.Index) :
    SqOp.sigma n (B.next.poly.val i) = B.simple.val i := by
  rw [evaluate_value, sigma_eval]
  exact Iterated.descent_shift (B.simpleWord i) (fundamental n)

theorem next_loop {n : ℕ} (B : Frame n) : B.next.LoopIndependent := by
  intro q s hs h
  apply B.simple_independent q (s := s)
  · intro i hi
    exact Nat.succ.inj ((B.simple_valid i).degree_shift.symm.trans (hs i hi))
  · change ∑ i ∈ s, B.simple.val i = 0
    refine Eq.trans ?_ h
    exact sum_congr rfl fun i _ ↦ (B.next_sigma i).symm

theorem loop_independent (n : ℕ) : (frame n).LoopIndependent := by
  cases n with
  | zero => exact first_loop
  | succ n => exact (frame n).next_loop

/-- Embed the polynomial generators among the simple generators. -/
def initial : A.Index ↪ ℕ × A.Index :=
  ⟨fun i ↦ (0, i), fun _ _ e ↦ congrArg Prod.snd e⟩

theorem non_initial (h : A.LoopIndependent) {s : Finset (ℕ × A.Index)}
    (hs : A.simple.At (q + 1) s) (he : SqOp.sigma p (A.simple.total s) = 0) :
    ∃ t : Finset (ℕ × A.Index), t.map A.increase = s := by
  let u := s.filter (fun i ↦ i.1 = 0)
  obtain ⟨t, ht⟩ := finite_preimage A.initial (s := u) (by
    rintro ⟨i, j⟩ hi
    exact ⟨j, Prod.ext (mem_filter.mp hi).2.symm rfl⟩)
  have hem : t = ∅ := by
    apply h (q := q)
    · intro i hi
      have hu : A.initial i ∈ u := ht ▸ mem_map_of_mem _ hi
      exact hs _ (mem_filter.mp hu).1
    · rw [Family.total, map_sum,
        ← sum_filter_of_ne (p := fun i ↦ i.1 = 0)
          (f := fun i ↦ SqOp.sigma p (A.simple.val i)) (by
        rintro ⟨i, j⟩ _ hn
        cases i with
        | zero => rfl
        | succ i =>
          apply (hn _).elim
          rw [show (i.succ, j) = A.increase (i, j) by rfl, A.sigma_increase])] at he
      change ∑ i ∈ u, SqOp.sigma p (A.simple.val i) = 0 at he
      rw [← ht, sum_map] at he
      refine Eq.trans ?_ he
      apply sum_congr rfl
      intro i _
      rw [evaluate_value, evaluate_value, show A.simpleWord (A.initial i) = A.word i by rfl]
  rw [hem, map_empty] at ht
  apply finite_preimage
  rintro ⟨i, j⟩ hi
  cases i with
  | zero =>
    have hu : (0, j) ∈ u := mem_filter.mpr ⟨hi, rfl⟩
    rw [← ht] at hu
    exact (notMem_empty _ hu).elim
  | succ i => exact ⟨(i, j), rfl⟩

end Space.Frame

end TopologyByExample.CellLike
