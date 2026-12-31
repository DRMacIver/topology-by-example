/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Ordinal.Basic

/-!
# Injections from binary trees with prescribed extensions

The choice of children depends only on the earlier states. The relation need
not be transitive, provided the extensions respect the whole history.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.CompactSplitting

variable {I A X : Type*} [LinearOrder I] [WellFoundedLT I] [Nonempty A]

/-- Each admissible history of length less than the height has disjoint children.
If every branch of full height has a point common to its sets, there are at least
as many points as binary branches. -/
theorem branches (R : A → A → Prop) (F : A → Set X)
    (extend : ∀ i : I, ∀ t : Iio i → A, (∀ j k, j < k → R (t k) (t j)) →
      ∃ e : Bool → A, (∀ b j, R (e b) (t j)) ∧ Disjoint (F (e false)) (F (e true)))
    (cap : ∀ t : I → A, (∀ i j, i < j → R (t j) (t i)) → (⋂ i, F (t i)).Nonempty) :
    ∃ y : (I → Bool) → X, Injective y := by
  classical
  have choose_pair (i : I) (t : Iio i → A) : ∃ e : Bool → A, (∀ j k, j < k → R (t k) (t j)) →
      (∀ b j, R (e b) (t j)) ∧ Disjoint (F (e false)) (F (e true)) := by
    by_cases h : ∀ j k, j < k → R (t k) (t j)
    · obtain ⟨e, he⟩ := extend i t h
      exact ⟨e, fun _ ↦ he⟩
    · exact ⟨fun _ ↦ Classical.arbitrary A, fun ht ↦ (h ht).elim⟩
  choose b hb using choose_pair
  let branch (u : I → Bool) : I → A := wellFounded_lt.fix fun i rec ↦
    b i (fun j : Iio i ↦ rec j j.property) (u i)
  have step (u : I → Bool) (i : I) :
      branch u i = b i (fun j : Iio i ↦ branch u j) (u i) := by
    unfold branch
    rw [WellFounded.fix_eq]
  have chain (u : I → Bool) (j : I) : ∀ i, i < j → R (branch u j) (branch u i) := by
    induction j using WellFoundedLT.induction with
    | ind j ih =>
      intro i hi
      rw [step u j]
      exact (hb j (fun k ↦ branch u k) (fun k l hkl ↦ ih l l.property k hkl)).1 _ ⟨i, hi⟩
  choose y hy using fun u ↦ cap (branch u) (fun i j ↦ chain u j i)
  refine ⟨y, fun u v huv ↦ ?_⟩
  have same (i : I) : u i = v i ∧ branch u i = branch v i := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have eq : (fun j : Iio i ↦ branch u j) = (fun j : Iio i ↦ branch v j) :=
        funext fun j ↦ (ih j j.property).2
      have hu := mem_iInter.mp (hy u) i
      have hv := mem_iInter.mp (hy v) i
      rw [huv, step u i, eq] at hu
      rw [step v i] at hv
      have hd := (hb i (fun j ↦ branch v j) (fun j k hjk ↦ chain v k j hjk)).2
      have h : u i = v i := by
        cases h₁ : u i <;> cases h₂ : v i
        · rfl
        · rw [h₁] at hu
          rw [h₂] at hv
          exact (disjoint_left.mp hd hu hv).elim
        · rw [h₁] at hu
          rw [h₂] at hv
          exact (disjoint_left.mp hd hv hu).elim
        · rfl
      exact ⟨h, by rw [step u i, step v i, eq, h]⟩
  exact funext fun i ↦ (same i).1

end TopologyByExample.CompactSplitting
