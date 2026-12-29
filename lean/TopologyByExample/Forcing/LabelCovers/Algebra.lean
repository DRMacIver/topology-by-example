/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Basic

/-!
# An algebra of labels with a left-separated family

For each distinguished set, finitely many later ones always miss a point in it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

/-- An algebra of subsets of `X` with distinguished elements indexed by the countable ordinals.
Each distinguished set survives after removing finitely many later ones. -/
structure Algebra (V : Set ZFSet.{u}) [TransitiveModel V] (X B H : ZFSet.{u}) : Prop where
  /-- The whole set belongs to the algebra. -/
  top : X ∈ B
  /-- Labels are subsets of the whole set. -/
  sub : ∀ b ∈ B, b ⊆ X
  /-- The empty label belongs to the algebra. -/
  bot : ∅ ∈ B
  /-- The algebra is closed under binary unions. -/
  union : ∀ b ∈ B, ∀ c ∈ B, b ∪ c ∈ B
  /-- The algebra is closed under differences. -/
  diff : ∀ b ∈ B, ∀ c ∈ B, b \ c ∈ B
  /-- The distinguished sets are labels. -/
  func : ZFSet.IsFunc (aleph1In V) B H
  /-- Each distinguished set has a point outside any finitely many later ones. -/
  free : ∀ i ∈ aleph1In V, ∀ F ∈ finSubsetsIn V (aleph1In V), (∀ j ∈ F, i ∈ j) →
    ¬ Covers H F (apply H i)

end TopologyByExample.Forcing.LabelCovers
