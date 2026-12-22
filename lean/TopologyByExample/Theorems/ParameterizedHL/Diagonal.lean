/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.Cofinite
import Mathlib.Data.Nat.Pairing
import Mathlib.Order.Interval.Finset.Nat

/-!
# Positive diagonals for ideals on the natural numbers

A diagonal is a sequence of choices in which each point determines
a set containing all later points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.ParameterizedHL

open Set Filter

/-- A diagonal for a sequence of sets of natural numbers. -/
def Diagonal (R : ℕ → Set ℕ) (A : Set ℕ) : Prop :=
  A ⊆ R 0 ∧ ∀ x ∈ A, ∀ y ∈ A, x < y → y ∈ R (x + 1)

/-- The ideal hypotheses for positive level selection. Only a single reservoir
needs to be positive, so the whole space need not be assumed positive separately. -/
structure DiagonalIdeal (I : Set (Set ℕ)) : Prop where
  /-- Subsets of small sets are small. -/
  lower : ∀ ⦃s t : Set ℕ⦄, s ⊆ t → t ∈ I → s ∈ I
  /-- Unions of two small sets are small. -/
  union : ∀ ⦃s t : Set ℕ⦄, s ∈ I → t ∈ I → s ∪ t ∈ I
  /-- Finite sets are small. -/
  finite : ∀ s : Set ℕ, s.Finite → s ∈ I
  /-- Every decreasing sequence of positive sets admits a positive diagonal. -/
  diagonal : ∀ R : ℕ → Set ℕ, Antitone R → (∀ n, R n ∉ I) → ∃ A ∉ I, Diagonal R A

/-- Choose a diagonal meeting each of countably many sets infinitely often,
provided each meets every term of the sequence infinitely often. -/
theorem diagonal_meeting {R W : ℕ → Set ℕ} (hm : Antitone R)
    (hw : ∀ i n, (W i ∩ R n).Infinite) :
    ∃ A ⊆ ⋃ i, W i, Diagonal R A ∧ ∀ i, (A ∩ W i).Infinite := by
  choose pick hp ht using fun t n ↦ (hw (Nat.unpair t).1 (n + 1)).exists_gt n
  let a : ℕ → ℕ := Nat.rec (pick 0 0) fun n x ↦ pick (n + 1) x
  have hmono : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ ht (n + 1) (a n)
  have ha (n : ℕ) : a n ∈ W (Nat.unpair n).1 ∩ R 0 := by
    cases n with
    | zero => exact ⟨(hp 0 0).1, hm (Nat.zero_le _) (hp 0 0).2⟩
    | succ n => exact ⟨(hp (n + 1) (a n)).1, hm (Nat.zero_le _) (hp (n + 1) (a n)).2⟩
  refine ⟨range a, ?_, ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact mem_iUnion.mpr ⟨_, (ha n).1⟩
  · rintro _ ⟨n, rfl⟩
    exact (ha n).2
  · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hmn
    have hlt := hmono.lt_iff_lt.mp hmn
    cases n with
    | zero => exact (Nat.not_lt_zero _ hlt).elim
    | succ n =>
      exact hm (Nat.succ_le_succ (hmono.monotone (Nat.le_of_lt_succ hlt))) (hp (n + 1) (a n)).2
  intro i
  apply infinite_of_forall_exists_gt
  intro N
  let n := Nat.pair i (N + 1)
  refine ⟨a n, ⟨mem_range_self n, ?_⟩, (Nat.right_le_pair _ _).trans (hmono.id_le n)⟩
  simpa only [n, Nat.unpair_pair] using (ha n).1

/-- For the finite-set ideal, a positive diagonal is simply an infinite one. -/
theorem diagonal_finite : DiagonalIdeal {s : Set ℕ | s.Finite} := by
  refine ⟨fun _ _ h h' ↦ Set.Finite.subset h' h, fun _ _ ↦ Set.Finite.union, fun _ h ↦ h, ?_⟩
  intro R hm hr
  obtain ⟨A, _, hd, hi⟩ := diagonal_meeting (W := fun _ ↦ univ) hm
    (fun _ n ↦ by rw [univ_inter]; exact hr n)
  exact ⟨A, (hi 0).mono inter_subset_left, hd⟩

/-- A free ultrafilter containing a prescribed positive set and avoiding the ideal. -/
theorem DiagonalIdeal.support {I : Set (Set ℕ)} (h : DiagonalIdeal I)
    {S : Set ℕ} (hs : S ∉ I) :
    ∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ cofinite ∧ S ∈ U ∧ ∀ V ∈ U, V ∉ I := by
  let F : Filter ℕ := {
    sets := {A | S \ A ∈ I}
    univ_sets := h.finite _ (by simp)
    sets_of_superset := fun ha hab ↦ h.lower (sdiff_subset_sdiff_right hab) ha
    inter_sets := by
      intro A B ha hb
      apply h.lower _ (h.union ha hb)
      rintro x ⟨hx, hab⟩
      by_cases h' : x ∈ A
      · exact .inr ⟨hx, fun h'' ↦ hab ⟨h', h''⟩⟩
      exact .inl ⟨hx, h'⟩ }
  have : F.NeBot := by
    apply neBot_iff.mpr
    intro he
    have hn : ∅ ∈ F := by rw [he]; trivial
    change S \ ∅ ∈ I at hn
    exact hs (by simpa using hn)
  let U := Ultrafilter.of F
  have hu : (U : Filter ℕ) ≤ F := Ultrafilter.of_le _
  refine ⟨U, fun V hv ↦ hu ?_, hu (h.finite (S \ S) (by simp)), ?_⟩
  · exact h.finite (S \ V) ((mem_cofinite.mp hv).subset fun _ hx ↦ hx.2)
  intro V hV hi
  have hm : Vᶜ ∈ F := h.lower (s := S \ Vᶜ) (fun _ hx ↦ by_contra fun he ↦ hx.2 he) hi
  exact Ultrafilter.compl_notMem_iff.mpr hV (hu hm)

end TopologyByExample.ParameterizedHL
