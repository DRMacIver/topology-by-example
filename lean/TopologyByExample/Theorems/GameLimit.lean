/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.GameBranches

/-!
# Limits of finite plays

When each finite play extends the preceding one and the lengths grow without
bound, every coordinate stabilizes. The resulting infinite play respects the
same constraints and contains every word from every finite stage.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.BranchGame

/-- Each word is an allowed move after the preceding words. -/
def Legal (D : List Word → Set Word) (s : List Word) : Prop :=
  ∀ j : Fin s.length, s.get j ∈ D (s.take j.val)

/-- Appending an allowed move preserves legality. -/
theorem legal_append {D : List Word → Set Word} {s : List Word} (hs : Legal D s)
    {x : Word} (hx : x ∈ D s) : Legal D (s ++ [x]) := by
  rintro ⟨i, hi⟩
  change (s ++ [x])[i]'hi ∈ D ((s ++ [x]).take i)
  by_cases h : i < s.length
  · rw [List.getElem_append_left h, List.take_append_of_le_length h.le]
    exact hs ⟨i, h⟩
  · have he : i = s.length := by
      have hi' : i < s.length + 1 := by simpa using hi
      exact Nat.le_antisymm (Nat.le_of_lt_succ hi') (Nat.le_of_not_gt h)
    subst i
    rw [List.take_append_length, List.getElem_append_right (Nat.le_refl s.length),
      List.getElem_singleton]
    exact hx

/-- A growing sequence of legal plays determines a legal infinite play
whose range contains all the finite plays. -/
theorem limit_play {D : List Word → Set Word} (s : ℕ → List Word) (hs : ∀ n, Legal D (s n))
    (hp : ∀ n, s n <+: s (n + 1)) (hl : ∀ n, n ≤ (s n).length) :
    ∃ x : ℕ → Word, (∀ n, x n ∈ D (List.ofFn fun i : Fin n ↦ x i.val)) ∧
      ∀ n, ∀ y ∈ s n, y ∈ Set.range x := by
  have pref (m n : ℕ) (h : m ≤ n) : s m <+: s n := by
    induction n, h using Nat.le_induction with
    | base => exact List.prefix_rfl
    | succ n _ ih => exact ih.trans (hp n)
  have bound (i : ℕ) : i < (s (i + 1)).length := hl (i + 1)
  let x (i : ℕ) := (s (i + 1))[i]'(bound i)
  have agree (m i : ℕ) (hi : i < (s m).length) : x i = (s m)[i] := by
    rcases Nat.le_total (i + 1) m with h | h
    · exact (pref _ _ h).getElem (bound i)
    · exact ((pref _ _ h).getElem hi).symm
  refine ⟨x, ?_, ?_⟩
  · intro n
    have he : (List.ofFn fun i : Fin n ↦ x i.val) = (s (n + 1)).take n := by
      apply List.ext_getElem
      · rw [List.length_ofFn, List.length_take_of_le (bound n).le]
      · intro i _ hi
        rw [List.getElem_ofFn, List.getElem_take]
        exact agree _ i (hi.trans_le (List.length_take_le' _ _))
    rw [he]
    exact hs (n + 1) ⟨n, bound n⟩
  · intro n y hy
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hy
    exact ⟨i, agree n i hi⟩

end TopologyByExample.BranchGame
