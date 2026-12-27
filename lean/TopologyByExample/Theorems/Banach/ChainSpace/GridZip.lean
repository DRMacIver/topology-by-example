/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Antichain
public import Mathlib.Data.Finset.Card

/-!
# Chains and antichains from pairs of index lists

Two increasing lists give a chain in the product order. Reversing
one list gives an antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Banach.ChainSpace

variable {l m : List ℕ}

private theorem pairwise_zip {r : ℕ → ℕ → Prop} (hl : l.Pairwise r) (hm : m.Pairwise (· < ·)) :
    (l.zip m).Pairwise fun p q ↦ r p.1 q.1 ∧ p.2 < q.2 := by
  induction l generalizing m with
  | nil => simp
  | cons i l ih =>
    cases m with
    | nil => simp
    | cons j m =>
      rw [List.zip_cons_cons, List.pairwise_cons]
      refine ⟨?_, ih hl.of_cons hm.of_cons⟩
      rintro ⟨k, n⟩ h
      exact ⟨List.rel_of_pairwise_cons hl (List.of_mem_zip h).1,
        List.rel_of_pairwise_cons hm (List.of_mem_zip h).2⟩

/-- Increasing column indices make the selected positions distinct. -/
theorem nodup_zip (l : List ℕ) (hm : m.Pairwise (· < ·)) : (l.zip m).Nodup := by
  have hl : l.Pairwise (fun _ _ ↦ True) := List.pairwise_of_forall fun _ _ ↦ trivial
  exact (pairwise_zip hl hm).imp fun h he ↦ h.2.ne (congrArg Prod.snd he)

/-- Selecting increasing indices in increasing rows gives a chain. -/
theorem isChain_zip (hl : l.Pairwise (· < ·)) (hm : m.Pairwise (· < ·)) :
    IsChain (· ≤ ·) ((l.zip m).toFinset : Set (ℕ × ℕ)) := by
  have hp : (l.zip m).Pairwise (· ≤ ·) :=
    (pairwise_zip hl hm).imp fun h ↦ ⟨h.1.le, h.2.le⟩
  have h := List.Pairwise.forall_of_forall_of_flip
    (R := fun p q ↦ p ≤ q ∨ q ≤ p) (fun _ _ ↦ .inl le_rfl)
    (hp.imp fun he ↦ .inl he) (hp.imp fun he ↦ .inr he)
  intro p hp q hq _
  exact h (List.mem_toFinset.mp hp) (List.mem_toFinset.mp hq)

/-- Selecting increasing indices in decreasing rows gives an antichain. -/
theorem isAntichain_zip (hl : l.Pairwise (· > ·)) (hm : m.Pairwise (· < ·)) :
    IsAntichain (· ≤ ·) ((l.zip m).toFinset : Set (ℕ × ℕ)) := by
  have hp := pairwise_zip hl hm
  have h := List.Pairwise.forall_of_forall_of_flip
    (R := fun p q ↦ p ≠ q → ¬ p ≤ q) (fun _ _ he ↦ (he rfl).elim)
    (hp.imp fun he _ hle ↦ he.1.not_ge hle.1)
    (hp.imp fun he _ hle ↦ he.2.not_ge hle.2)
  intro p hp q hq
  exact h (List.mem_toFinset.mp hp) (List.mem_toFinset.mp hq)

end TopologyByExample.Banach.ChainSpace
