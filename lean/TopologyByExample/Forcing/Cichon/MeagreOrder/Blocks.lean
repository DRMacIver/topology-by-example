/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Growth
public import TopologyByExample.Forcing.Cichon.Category.Words

/-!
# Dense open sets from long zero blocks

For each function f, demand a block of zeroes starting arbitrarily late
at i and stretching up to the increasing cutoff above f(i). A finite stem
is safe if every such block beginning in it already contains a one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.BooleanCategory.Order

open Point Preparation

/-- At stage n demand a block of zeroes starting at some i ≥ n. -/
def blocks (f : ℕ → ℕ) : Code :=
  fun n s => ∃ i ≥ n, ∀ j, i ≤ j → j < capacity f i → ∃ h : j < s.length, s[j] = 0

theorem dense_blocks (f : ℕ → ℕ) : (blocks f).Dense := by
  intro n s
  let i := max n s.length
  let t := s ++ List.replicate (capacity f i) 0
  refine ⟨t, List.prefix_append _ _, i, le_max_left _ _, fun j hj hj' => ?_⟩
  have h : j < t.length := by
    simp only [t, List.length_append, List.length_replicate]
    omega
  have hs : s.length ≤ j := (le_max_right _ _).trans hj
  exact ⟨h, by simp only [t, List.getElem_append_right hs, List.getElem_replicate]⟩

theorem index_lt_capacity (f : ℕ → ℕ) (i : ℕ) : i < capacity f i := by
  induction i with
  | zero => rw [capacity]; omega
  | succ i ih => rw [capacity]; omega

/-- Every proposed zero block starting in this word already fails at a one. -/
def Safe (f : ℕ → ℕ) (s : Word) : Prop :=
  ∀ i < s.length, ∃ j ≥ i, j < capacity f i ∧ ∃ h : j < s.length, s[j] = 1

variable {f : ℕ → ℕ} {s t : Word}

theorem Safe.protect (h : Safe f s) (hp : s <+: t) (i : ℕ) (hi : i < s.length) :
    ∃ j ≥ i, j < capacity f i ∧ ∃ h : j < t.length, t[j] = 1 := by
  obtain ⟨j, hj, hj', hj'', he⟩ := h i hi
  exact ⟨j, hj, hj', hj''.trans_le hp.length_le, (hp.getElem hj'').symm.trans he⟩

theorem Safe.pad (h : Safe f s) (n : ℕ) : Safe f (s ++ List.replicate n 1) := by
  intro i hi
  rcases lt_or_ge i s.length with his | his
  · exact h.protect (List.prefix_append _ _) i his
  refine ⟨i, le_rfl, index_lt_capacity _ _, hi, ?_⟩
  simp only [List.getElem_append_right his, List.getElem_replicate]

theorem Safe.finish (h : Safe f s) (hp : s <+: t) (hn : t.length < capacity f s.length) :
    Safe f (t ++ [1]) := by
  intro i hi
  rcases lt_or_ge i s.length with his | his
  · exact h.protect (hp.trans (List.prefix_append _ _)) i his
  simp only [List.length_append, List.length_cons, List.length_nil, zero_add] at hi
  refine ⟨t.length, Nat.le_of_lt_succ hi, hn.trans_le ((capacity_mono f).monotone his), ?_, ?_⟩
  · simp
  · simp

theorem misses_blocks {x : ℕ → ℕ}
    (h : ∀ i, ∃ s, i < s.length ∧ Safe f s ∧ Begins x s) : (blocks f).Misses x := by
  refine ⟨0, fun _ _ => ?_⟩
  rintro ⟨t, ⟨i, _, hz⟩, ht⟩
  obtain ⟨s, hs, hsafe, hx⟩ := h i
  obtain ⟨j, hj, hj', hjs, h₁⟩ := hsafe i hs
  obtain ⟨hjt, h₀⟩ := hz j hj hj'
  exact Nat.zero_ne_one (((ht j hjt).trans h₀).symm.trans ((hx j hjs).trans h₁))

end TopologyByExample.Forcing.BooleanCategory.Order
