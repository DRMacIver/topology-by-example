/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeEmbedding.Recipe

/-!
# Better quasi ordering of recursively described trees

The minimal bad array theorem lowers the construction rank of all
explicit side trees simultaneously. Relative better quasi ordering of
the patterns follows from the theorem for generated words.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.TreeEmbedding

open BetterQuasiOrder

variable {T : Type} [PartialOrder T]

private theorem descent : Descent (Embeds (T := T)) (Built.Smaller Rule (· ⊆ ·)) :=
  Built.descent _ (fun _ _ _ h g ↦ Subset.trans h g)
    (fun _ _ _ h g ↦ h.trans (.of_subset g))

private theorem low_recipe (A : Set T) (h : Generated A) :
    ∃ P, ∃ d : Recipe A, d.pool = P ∧
      ∀ B ∈ d.children, Built.Smaller Rule (· ⊆ ·) B A := by
  obtain ⟨_, ⟨d, rfl⟩, hd⟩ := h.pieces
  exact ⟨d.pool, d, rfl, fun B hb ↦ ⟨(hd B hb).1, (hd B hb).2, d.subset hb⟩⟩

/-- The recursively generated subsets of any countable order are better
quasi ordered by order embedding. -/
theorem generated_good [Countable T] : Good (Embeds (T := T)) (fun _ ↦ {A | Generated A}) := by
  apply good_iff.mpr
  intro a ha
  obtain ⟨b, hb, hsmall⟩ := a.minimal_good descent
  have hlegal (X) (hx : X ≤ b.root) : Generated (b.lab X) := by
    rcases hb.2 X hx with he | hs
    · rw [he]
      exact ha _ (hx.trans hb.1)
    · exact hs.1
  choose! P hp using low_recipe (T := T)
  have hg := ((Letter.good hsmall).generated fun _ _ _ h g ↦ h.trans g).powerset
  obtain ⟨X, hx, hm⟩ := hg b.root _ (b.arr.map P) (by
    intro X hx w hw
    obtain ⟨d, hd, he⟩ := hp _ (hlegal X hx)
    rw [← hd] at hw
    exact ⟨d.generated w hw, fun i B hi ↦ ⟨hx, he _ ⟨w, hw, i, hi⟩⟩⟩)
  obtain ⟨d, hd, -⟩ := hp _ (hlegal X hx)
  obtain ⟨f, hf, -⟩ := hp _ (hlegal _ ((shift_le X).trans hx))
  apply b.bad X hx
  apply d.embeds f
  rw [hd, hf]
  exact hm

/-- Recursive states available in a subset A. -/
def Residual (A : Set T) : Set (Set T) := {X | X ⊆ A ∧ ¬ Generated X}

/-- A pattern is admissible when all its explicit side trees are generated. -/
def Admissible (w : Pattern T) : Prop := Word.Uses (Letter.Uses {A | Generated A}) w

/-- Every admissible pattern has a well-founded construction as a word. -/
theorem Admissible.generated [Countable T] {w : Pattern T} (h : Admissible w) :
    Word.Generated Letter.Below w :=
  Word.generated_of_good (Letter.good generated_good) Letter.Below.refl
    (fun _ _ _ h g ↦ h.trans g) h

/-- The supply of all admissible patterns realized in subsets of A. -/
def score (A : Set T) : Set (Pattern T) :=
  {w | Admissible w ∧ Nonempty (Realization A (Residual A) w)}

/-- Scores inherit the better quasi order property of generated trees via
the countable labelled order theorem and the powerset theorem. -/
theorem score_good [Countable T] :
    Good (Dominates (Matches (T := T))) (fun _ ↦ range score) := by
  apply ((Letter.good generated_good).words Letter.Below.refl
    (fun _ _ _ h g ↦ h.trans g)).powerset.subset
  rintro _ _ ⟨A, rfl⟩ _ hw
  exact hw.1

end TopologyByExample.TreeEmbedding
