/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Fintype.Pigeonhole
public import Mathlib.Order.OrderIsoNat

/-!
# A terminal point for a sequence of finite colourings

At each vertex pick a representative and split the remaining points
by its colouring. A point omitted by this countable tree determines
a branch. Each representative on the branch assigns the same colour
to the terminal point and to all later representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.BohrUncountable

variable {A C : Type}

theorem terminal [Uncountable A] [Countable C] (c : A → A → C) :
    ∃ (t : A) (s : ℕ → A), Injective s ∧ (∀ n, s n ≠ t) ∧
      ∀ n m, n < m → c (s n) (s m) = c (s n) t := by
  classical
  let pick (S : Set A) := if h : S.Nonempty then h.choose else Classical.arbitrary _
  let next (S : Set A) (k : C) := {x ∈ S | x ≠ pick S ∧ c (pick S) x = k}
  let tree (l : List C) := l.foldl next univ
  have hne : range (pick ∘ tree) ≠ univ := fun e ↦
    not_countable_univ (e ▸ countable_range (pick ∘ tree))
  obtain ⟨t, ht⟩ := Set.nonempty_compl.mpr hne
  let down (S : Set A) := next S (c (pick S) t)
  let W : ℕ → Set A := Nat.rec univ (fun _ S ↦ down S)
  have hW (n : ℕ) : W (n + 1) = down (W n) := rfl
  have htree (n : ℕ) : ∃ l, W n = tree l := by
    induction n with
    | zero => exact ⟨[], rfl⟩
    | succ n ih =>
      obtain ⟨l, hl⟩ := ih
      refine ⟨l ++ [c (pick (W n)) t], ?_⟩
      rw [hW, hl]
      simp [down, tree]
  let s (n) := pick (W n)
  have hne (n) : s n ≠ t := by
    obtain ⟨l, hl⟩ := htree n
    intro h
    exact ht ⟨l, by simpa only [s, hl, comp_apply] using h⟩
  have hm (n) : t ∈ W n := by
    induction n with
    | zero => trivial
    | succ n ih => exact ⟨ih, (hne n).symm, rfl⟩
  have hs (n) : s n ∈ W n := by
    have h : (W n).Nonempty := ⟨t, hm n⟩
    rw [show s n = h.choose from dite_eq_left h]
    exact h.choose_spec
  have ha : Antitone W := antitone_nat_of_succ_le (fun _ _ hx ↦ hx.1)
  have step (n m) (hnm : n < m) :
      s m ≠ s n ∧ c (s n) (s m) = c (s n) t :=
    (ha (show n + 1 ≤ m from hnm) (hs m)).2
  refine ⟨t, s, fun n m he ↦ ?_, hne, fun n m h ↦ (step n m h).2⟩
  exact le_antisymm (le_of_not_gt fun h ↦ (step _ _ h).1 he)
    (le_of_not_gt fun h ↦ (step _ _ h).1 he.symm)

end TopologyByExample.OpenProblems.Resolved.BohrUncountable
