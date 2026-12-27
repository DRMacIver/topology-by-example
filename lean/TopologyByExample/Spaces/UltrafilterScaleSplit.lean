/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleAlternation
public import Mathlib.Data.Nat.Nth

/-!
# Large values of complementary increasing enumerations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.MichaelScale

/-- Skipping a block starting at n forces the n-th entry above the block. -/
theorem skips {f : ℕ → ℕ} (hm : StrictMono f) {s : Set ℕ} (hs : range f = s)
    {m n : ℕ} (h : Icc n (max n m) ⊆ sᶜ) : m < f n := by
  by_contra! hn
  exact h ⟨hm.id_le n, hn.trans (le_max_right _ _)⟩ (hs ▸ mem_range_self n)

/-- Complementary ranges can be made to exceed a prescribed function on
infinite subsets of two given infinite sets. -/
theorem split {P Q : Set ℕ} (hp : P.Infinite) (hq : Q.Infinite) (g : ℕ → ℕ) :
    ∃ p q : Set ℕ, p.Infinite ∧ q.Infinite ∧ p ⊆ P ∧ q ⊆ Q ∧
      ∃ f e : ℕ → ℕ, StrictMono f ∧ StrictMono e ∧ range e = (range f)ᶜ ∧
        (∀ n ∈ p, g n < f n) ∧ (∀ n ∈ q, g n < e n) := by
  obtain ⟨s, p, q, hi, hj, hP, hQ, hp', hq'⟩ := blocks hp hq g
  have hs : s.Infinite := hi.mono fun n hn ↦ hp' n hn ⟨le_rfl, le_max_left _ _⟩
  have ht : sᶜ.Infinite := hj.mono fun n hn ↦ hq' n hn ⟨le_rfl, le_max_left _ _⟩
  have hs' : range (Nat.nth (· ∈ s)) = s := Nat.range_nth_of_infinite hs
  have ht' : range (Nat.nth (· ∈ sᶜ)) = sᶜ := Nat.range_nth_of_infinite ht
  have hm : StrictMono (Nat.nth (· ∈ sᶜ)) := Nat.nth_strictMono ht
  have hm' : StrictMono (Nat.nth (· ∈ s)) := Nat.nth_strictMono hs
  refine ⟨p, q, hi, hj, hP, hQ, _, _, hm, hm', ?_, ?_, fun n hn ↦ skips hm' hs' (hq' n hn)⟩
  · rw [hs', ht', compl_compl]
  · intro n hn
    apply skips hm ht'
    rw [compl_compl]
    exact hp' n hn

end TopologyByExample.MichaelScale
