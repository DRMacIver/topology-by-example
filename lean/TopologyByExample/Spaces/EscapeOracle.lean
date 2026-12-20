/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondLadders

/-!
# Guessing requests for the support construction

A stage may carry a single set of ordinals, a sequence of sets together
with a height, or a sequence of families of countable exceptional sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.Escaping

open OrdinalCombinatorics

/-- The countable ordinals. -/
abbrev I := OmegaOne

/-- A possible height. -/
abbrev Height := Set.Ioo (0 : ℝ) 1

/-- The request at one stage of the construction. -/
inductive Guess
  /-- A set for the escape requirement. -/
  | escape (B : Set I)
  /-- A set for the hitting requirement. -/
  | hit (B : Set I)
  /-- A sequence of sets and a height. -/
  | height (h : Height) (B : ℕ → Set I)
  /-- A sequence of families of exceptional sets. -/
  | covers (U : ℕ → Set (Set I))

/-- All four sorts of requests occur at stages closed under any prescribed map. -/
structure Oracle where
  /-- The request at each stage. -/
  g : I → Guess
  /-- An ordinal identifying an inning and a countable exceptional set. -/
  code : ℕ → Set I → I
  /-- Guess a set for the escape requirement. -/
  escape : ∀ (B : Set I) (f : I → I), ∃ a : I, IsSuccLimit a ∧
    (∀ b < a, f b < a) ∧ g a = Guess.escape (B ∩ Iio a)
  /-- Guess a set for the hitting requirement. -/
  hit : ∀ (B : Set I) (f : I → I), ∃ a : I, IsSuccLimit a ∧
    (∀ b < a, f b < a) ∧ g a = Guess.hit (B ∩ Iio a)
  /-- Guess a height and the initial traces of a sequence of sets simultaneously. -/
  height : ∀ (h : Height) (B : ℕ → Set I) (f : I → I), ∃ a : I, IsSuccLimit a ∧
    (∀ b < a, f b < a) ∧ g a = Guess.height h (fun n ↦ B n ∩ Iio a)
  /-- Guess subfamilies containing all sets whose codes precede the chosen stage. -/
  covers : ∀ (U : ℕ → Set (Set I)), (∀ m, ∀ s ∈ U m, s.Countable) →
    ∀ (f : I → I), ∃ (a : I) (V : ℕ → Set (Set I)), IsSuccLimit a ∧
      (∀ b < a, f b < a) ∧ g a = Guess.covers V ∧ (∀ m, V m ⊆ U m) ∧
      ∀ m, ∀ s ∈ U m, code m s < a → s ∈ V m

end TopologyByExample.Escaping
