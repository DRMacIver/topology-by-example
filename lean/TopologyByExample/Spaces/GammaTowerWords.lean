/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerPullback
public import TopologyByExample.Spaces.GammaTowerNodes

/-!
# Finite fibres for words with an extra coordinate

A word of length n with an extra coordinate at most n carries label n.
Reading the word alone will recover the prefix partitioner.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Tree

open Set Function PsiPartitions Ellentuck


/-- An integer encoding a word and an extra natural number. -/
def pairCode (p : Node × ℕ) : ℕ :=
  letI := Encodable.ofCountable (Node × ℕ)
  Encodable.encode p

theorem pair_injective : Injective pairCode := by
  let := Encodable.ofCountable (Node × ℕ)
  exact Encodable.encode_injective

/-- Label words with bounded coordinate by length. -/
def wordLabel := extend pairCode
  (fun p ↦ if p.2 ≤ p.1.1 then p.1.1 else pairCode p) id

/-- Forget the extra coordinate. -/
def wordCode := extend pairCode (fun p ↦ Encodable.encode (List.ofFn p.1.2)) id

/-- The word on a branch with the given extra coordinate m. -/
def markedCode (r : Bits) (m n : ℕ) := pairCode (node r n, m)

theorem label_marked (r : Bits) {m n : ℕ} (h : m ≤ n) :
    wordLabel (markedCode r m n) = n := by
  rw [wordLabel, markedCode, pair_injective.extend_apply]
  exact ite_eq_left h

theorem word_marked (r : Bits) (m n : ℕ) :
    wordCode (markedCode r m n) = prefixCode r n :=
  pair_injective.extend_apply _ _ _

theorem index_eq {r s : Bits} {i j m n : ℕ}
    (he : markedCode r i m = markedCode s j n) : i = j :=
  congrArg Prod.snd (pair_injective he)

theorem marked_injective (r : Bits) (i : ℕ) : Injective (markedCode r i) :=
  fun _ _ he ↦ congrArg (fun p : Node × ℕ ↦ p.1.1) (pair_injective he)

theorem word_finite (k : ℕ) : (wordLabel ⁻¹' {k}).Finite := by
  refine ((((finite_levels (k + 1)).prod (finite_Iic k)).image pairCode).insert k).subset ?_
  intro n hn
  change wordLabel n = k at hn
  by_cases h : ∃ p, pairCode p = n
  · obtain ⟨⟨t, m⟩, rfl⟩ := h
    rw [wordLabel, pair_injective.extend_apply] at hn
    by_cases hm : m ≤ t.1
    · rw [ite_eq_left hm] at hn
      exact Or.inr ⟨(t, m), ⟨Nat.lt_succ_of_le hn.le, hm.trans hn.le⟩, rfl⟩
    rw [ite_eq_right hm] at hn
    exact Or.inl hn
  rw [wordLabel, extend_apply' _ _ _ h] at hn
  exact Or.inl hn

/-- The finite-to-one labelling by lengths. -/
def words : Labelling :=
  ⟨wordLabel, fun n ↦ ⟨_, label_marked (fun _ ↦ true) (Nat.zero_le n)⟩, word_finite⟩

end TopologyByExample.GammaTowers.Tree
