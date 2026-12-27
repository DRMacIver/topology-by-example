/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleRows

/-!
# Partitioning the integers into alternating long blocks

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.MichaelScale

/-- Between consecutive chosen points of one infinite set there is time
to pass a specified bound at a chosen point of the second set. -/
theorem alternate {P Q : Set ℕ} (hp : P.Infinite) (hq : Q.Infinite) (g : ℕ → ℕ) :
    ∃ p q : ℕ → ℕ, (∀ i, p i ∈ P) ∧ (∀ i, q i ∈ Q) ∧
      (∀ i, max (p i) (g (p i)) < q i) ∧ (∀ i, max (q i) (g (q i)) < p (i + 1)) := by
  choose r hr hr' using fun n : ℕ ↦ hp.exists_gt n
  choose s hs hs' using fun n : ℕ ↦ hq.exists_gt n
  let b := fun n ↦ max n (g n)
  let p : ℕ → ℕ := Nat.rec (r 0) (fun _ m ↦ r (b (s (b m))))
  exact ⟨p, fun i ↦ s (b (p i)), by rintro (_ | n) <;> exact hr _,
    fun _ ↦ hs _, fun _ ↦ hs' _, fun _ ↦ hr' _⟩

/-- Each part of a partition contains a long interval starting at
infinitely many prescribed places. -/
theorem blocks {P Q : Set ℕ} (hp : P.Infinite) (hq : Q.Infinite) (g : ℕ → ℕ) :
    ∃ s p q : Set ℕ, p.Infinite ∧ q.Infinite ∧ p ⊆ P ∧ q ⊆ Q ∧
      (∀ n ∈ p, Icc n (max n (g n)) ⊆ s) ∧ (∀ n ∈ q, Icc n (max n (g n)) ⊆ sᶜ) := by
  obtain ⟨p, q, h₁, h₂, h₃, h₄⟩ := alternate hp hq g
  have h₅ (i) : p i < q i := (le_max_left _ _).trans_lt (h₃ i)
  have h₆ (i) : q i < p (i + 1) := (le_max_left _ _).trans_lt (h₄ i)
  have h₇ := strictMono_nat_of_lt_succ fun i ↦ (h₅ i).trans (h₆ i)
  have h₈ := strictMono_nat_of_lt_succ fun i ↦ (h₆ i).trans (h₅ (i + 1))
  refine ⟨⋃ i, Icc (p i) (max (p i) (g (p i))), range p, range q,
    infinite_range_of_injective h₇.injective, infinite_range_of_injective h₈.injective,
    range_subset_iff.mpr h₁, range_subset_iff.mpr h₂, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact subset_iUnion (fun j ↦ Icc (p j) (max (p j) (g (p j)))) i
  rintro _ ⟨i, rfl⟩ z ⟨hz, hz'⟩ h
  obtain ⟨j, ha, hb⟩ := mem_iUnion.mp h
  rcases le_or_gt j i with hj | hj
  · exact ((hb.trans_lt (h₃ j)).trans_le (h₈.monotone hj)).not_ge hz
  exact ((hz'.trans_lt (h₄ i)).trans_le (h₇.monotone hj)).not_ge ha

end TopologyByExample.MichaelScale
