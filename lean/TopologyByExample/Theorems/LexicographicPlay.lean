/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LexicographicOmegaOne

/-!
# Splitting the lexicographic binary cube in the length ω₁ Rothberger game

The response at each stage determines one bit of a sequence omitted by the
responses. The lower ray records one, the upper ray records zero.

The space, and the fact that ONE has a winning strategy on it, are due to Dias and Tall,
*Indestructibility of compact spaces*, arXiv:1211.1719v2, Theorem 1.9 and Corollary 3.11.
They argue through destructibility by countably closed forcing; the strategy here is explicit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.LexicographicOmegaOne

open SelectionPrinciples

private def digit (U : Set Space) : Bool := by
  classical
  exact decide (⊥ ∈ U)

/-- Extend the recorded prefix with a new bit and a constant tail of the opposite bit. -/
private def border (a : Index) (h : Iio a → Set Space) (b : Bool) : Space :=
  toLex fun i ↦ if hi : i < a then digit (h ⟨i, hi⟩) else if i = a then b else !b

private theorem border_lt (a : Index) (h : Iio a → Set Space) :
    border a h false < border a h true := by
  refine ⟨a, fun i hi ↦ ?_, ?_⟩
  · simp [border, hi]
  · simp [border]

private def splitCover (a : Index) (h : Iio a → Set Space) : Set (Set Space) :=
  {Iio (border a h true), Ioi (border a h false)}

private theorem splitCover_open (a : Index) (h : Iio a → Set Space) :
    splitCover a h ∈ openCovers Space := by
  refine ⟨⟨⟨_, Or.inl rfl⟩, fun x ↦ ?_, ?_⟩, ?_⟩
  · rcases lt_or_ge x (border a h true) with hx | hx
    · exact ⟨_, Or.inl rfl, hx⟩
    · exact ⟨_, Or.inr rfl, (border_lt a h).trans_le hx⟩
  · rintro (h₁ | h₂)
    · exact lt_irrefl (border a h true) (show border a h true ∈ Iio (border a h true) from
        h₁ ▸ trivial)
    · exact lt_irrefl (border a h false) (show border a h false ∈ Ioi (border a h false) from
        (show univ = Ioi (border a h false) from h₂) ▸ trivial)
  · rintro U (rfl | hU)
    · exact isOpen_Iio
    · rw [show U = Ioi (border a h false) from hU]
      exact isOpen_Ioi

/-- ONE can win by offering two rays at every stage of the length ω₁
Rothberger game. -/
theorem first_wins :
    ∃ σ : (a : Index) → (Iio a → Set Space) → Set (Set Space),
      (∀ a h, σ a h ∈ openCovers Space) ∧
      ∀ U : Index → Set Space,
        (∀ a, U a ∈ σ a (fun i ↦ U i.val)) → ⋃ a, U a ≠ univ := by
  classical
  refine ⟨splitCover, splitCover_open, fun U hU hcov ↦ ?_⟩
  let x : Space := toLex fun i ↦ digit (U i)
  obtain ⟨a, hx⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x)
  let h : Iio a → Set Space := fun i ↦ U i.val
  rcases (hU a : U a ∈ splitCover a h) with hl | hr
  · have htop : x a = true := by
      have hb : (⊥ : Space) ∈ U a := by
        rw [hl]
        exact bot_le.trans_lt (border_lt a h)
      simp [x, digit, hb]
    obtain ⟨i, _, hi⟩ : x < border a h true := by rw [hl] at hx; exact hx
    rcases lt_trichotomy i a with hia | rfl | hai
    · simp [border, hia, x, h] at hi
    · simp [border, htop] at hi
    · exact not_lt_bot (show x i < false by simpa [border, hai.not_gt, hai.ne'] using hi)
  · have he : U a = Ioi (border a h false) := hr
    have hbot : x a = false := by
      have hb : (⊥ : Space) ∉ U a := by
        rw [he]
        change ¬ border a h false < (⊥ : Space)
        exact not_lt_bot
      simp [x, digit, hb]
    obtain ⟨i, _, hi⟩ : border a h false < x := by rw [he] at hx; exact hx
    rcases lt_trichotomy i a with hia | rfl | hai
    · simp [border, hia, x, h] at hi
    · simp [border, hbot] at hi
    · exact not_top_lt (show true < x i by simpa [border, hai.not_gt, hai.ne'] using hi)

end TopologyByExample.LexicographicOmegaOne
