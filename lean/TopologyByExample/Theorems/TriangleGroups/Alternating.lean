/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Carmichael
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.Perm.ClosureSwap

/-!
# Two generating systems of the alternating group

Passing from reflection generators to even words unifies two-anchor cycles
and consecutive cycles on a linearly ordered alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Equiv.Perm Set Subgroup

namespace TopologyByExample.TriangleGroups

variable {Ω : Type*} [DecidableEq Ω] [Fintype Ω] {H : Subgroup (Perm Ω)}

private theorem even_words {s : Set (Perm Ω)} {o t : Ω}
    (hs : Submonoid.closure s = ⊤)
    (hsw : ∀ a ∈ s, a.IsSwap) (hp : ∀ a ∈ s, swap o t * a ∈ H) :
    alternatingGroup Ω ≤ H := by
  intro g hg
  have hmem : g ∈ Submonoid.closure s := hs ▸ Submonoid.mem_top _
  suffices (sign g = 1 ∧ g ∈ H) ∨ (sign g = -1 ∧ swap o t * g ∈ H) by
    rcases this with h | h
    · exact h.2
    · have he := (mem_alternatingGroup.mp hg).symm.trans h.1
      exact (by decide : (1 : ℤˣ) ≠ -1) he |>.elim
  clear hg
  induction hmem using Submonoid.closure_induction_left with
  | one => exact .inl ⟨map_one _, H.one_mem⟩
  | mul_left a ha g _ ih =>
    have hpa := hp a ha
    obtain ⟨x, y, hxy, rfl⟩ := hsw a ha
    rcases ih with ⟨h, h'⟩ | ⟨h, h'⟩
    · exact .inr ⟨by rw [map_mul, h, sign_swap hxy, mul_one],
        by rw [← mul_assoc]; exact H.mul_mem hpa h'⟩
    · refine .inl ⟨by simp [map_mul, sign_swap hxy, h], ?_⟩
      simpa [mul_assoc] using H.mul_mem (H.inv_mem hpa) h'

/-- The three-cycles containing two prescribed distinct letters generate
the alternating group. -/
theorem alternating_of_anchored {o t : Ω}
    (h : ∀ i, i ≠ o → i ≠ t → turn o t i ∈ H) : alternatingGroup Ω ≤ H := by
  let s := {a : Perm Ω | ∃ i, i ≠ t ∧ a = swap t i}
  apply even_words (H := H) (s := s) (o := o) (t := t)
  · apply top_unique
    rw [← mclosure_isSwap, Submonoid.closure_le]
    rintro _ ⟨i, j, _, rfl⟩
    have hs (k : Ω) : swap t k ∈ Submonoid.closure s := by
      by_cases hk : k = t
      · rw [hk, swap_self]; exact one_mem _
      exact Submonoid.subset_closure ⟨k, hk, rfl⟩
    exact SubmonoidClass.swap_mem_trans _ (by rw [swap_comm]; exact hs i) (hs j)
  · rintro _ ⟨i, hi, rfl⟩
    exact ⟨t, i, hi.symm, rfl⟩
  · rintro _ ⟨i, hi, rfl⟩
    by_cases e : i = o
    · rw [e, swap_comm t]; simp
    exact h i e hi

/-- Consecutive swaps whose products are in a subgroup determine an even
generating family. -/
theorem alternating_of_consecutive {n : ℕ} (hn : 1 ≤ n)
    {U : Subgroup (Perm (Fin (n + 1)))}
    (h : ∀ i j : Fin n, i.succ = j.castSucc →
      swap i.castSucc i.succ * swap j.castSucc j.succ ∈ U) :
    alternatingGroup (Fin (n + 1)) ≤ U := by
  let z : Fin n := ⟨0, hn⟩
  apply even_words (H := U) (o := z.castSucc) (t := z.succ)
    (mclosure_swap_castSucc_succ n)
  · rintro _ ⟨i, rfl⟩
    exact ⟨i.castSucc, i.succ, by intro e; have := congrArg Fin.val e; simp at this, rfl⟩
  · rintro _ ⟨i, rfl⟩
    obtain ⟨i, hi⟩ := i
    induction i with
    | zero => change swap z.castSucc z.succ * swap z.castSucc z.succ ∈ U; simp
    | succ i ih =>
      have hi' : i < n := by omega
      simpa [mul_assoc] using U.mul_mem (ih hi') (h ⟨i, hi'⟩ ⟨_, hi⟩ rfl)

end TopologyByExample.TriangleGroups
