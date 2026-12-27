/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Order.Monotone.Basic

/-!
# Two runs with disjoint exceptions

For an inductive construction incurring finite sets of exceptions, the
ability to avoid finitely many prescribed exceptions at every step suffices
to keep the total outside a given ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Canjar

variable {S : Type}

private structure Pair (S : Type) where
  a : S
  b : S
  left : Set ℕ
  right : Set ℕ
  left_fin : left.Finite
  right_fin : right.Finite
  disjoint : Disjoint left right

private lemma disjoint_total {A B : ℕ → Set ℕ} (ha : Monotone A) (hb : Monotone B)
    (h : ∀ n, Disjoint (A n) (B n)) : Disjoint (⋃ n, A n) (⋃ n, B n) := by
  refine disjoint_left.mpr fun _ hx hy ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  obtain ⟨m, hm⟩ := mem_iUnion.mp hy
  exact disjoint_left.mp (h (max n m)) (ha (le_max_left n m) hn) (hb (le_max_right n m) hm)

/-- At step n from state a one may forbid any finite set of indices. Then a run
exists whose total exceptional set misses a member of the ultrafilter. -/
theorem run (p : Ultrafilter ℕ) (R : ℕ → S → S → Set ℕ → Prop) (start : S)
    (h : ∀ n a (F : Set ℕ), F.Finite →
        ∃ (b : S) (T : Set ℕ), T.Finite ∧ Disjoint T F ∧ R n a b T) :
    ∃ (x : ℕ → S) (L : Set ℕ), x 0 = start ∧ L ∈ p ∧
      ∀ n, ∃ T, Disjoint T L ∧ R n (x n) (x (n + 1)) T := by
  let init : Pair S := ⟨start, start, ∅, ∅, finite_empty, finite_empty, disjoint_empty _⟩
  have step (n) (s : Pair S) : ∃ t : Pair S, s.left ⊆ t.left ∧ s.right ⊆ t.right ∧
      (∃ T ⊆ t.left, R n s.a t.a T) ∧ ∃ T ⊆ t.right, R n s.b t.b T := by
    obtain ⟨a, A, hA, ha, hl⟩ := h n s.a s.right s.right_fin
    obtain ⟨b, B, hB, hb, hr⟩ := h n s.b _ (s.left_fin.union hA)
    refine ⟨⟨a, b, s.left ∪ A, s.right ∪ B, s.left_fin.union hA, s.right_fin.union hB,
        ?_⟩, subset_union_left, subset_union_left, ⟨A, subset_union_right, hl⟩,
        B, subset_union_right, hr⟩
    exact disjoint_union_right.mpr ⟨disjoint_union_left.mpr ⟨s.disjoint, ha⟩, hb.symm⟩
  choose f hf using step
  let y : ℕ → Pair S := Nat.rec init f
  have hl : Monotone (fun n ↦ (y n).left) :=
    monotone_nat_of_le_succ fun n ↦ (hf n (y n)).1
  have hr : Monotone (fun n ↦ (y n).right) :=
    monotone_nat_of_le_succ fun n ↦ (hf n (y n)).2.1
  have hd := disjoint_total hl hr fun n ↦ (y n).disjoint
  rcases p.mem_or_compl_mem (⋃ n, (y n).left) with hp | hp
  · refine ⟨fun n ↦ (y n).b, _, rfl, hp, fun n ↦ ?_⟩
    obtain ⟨T, ht, he⟩ := (hf n (y n)).2.2.2
    exact ⟨T, hd.symm.mono_left (ht.trans (subset_iUnion (fun i ↦ (y i).right)
      (n + 1))), he⟩
  · refine ⟨fun n ↦ (y n).a, _, rfl, hp, fun n ↦ ?_⟩
    obtain ⟨T, ht, he⟩ := (hf n (y n)).2.2.1
    exact ⟨T, disjoint_compl_right.mono_left
      (ht.trans (subset_iUnion (fun i ↦ (y i).left) (n + 1))), he⟩

end TopologyByExample.Canjar
