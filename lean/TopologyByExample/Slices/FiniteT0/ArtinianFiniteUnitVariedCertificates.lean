/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitVariedModels
public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleModels

/-!
# Packed inputs for three fibre sizes

One family of inputs carries all finite coordinates. In the suspension
family both the fixed-point sign and the three action signs of the
quotient may vary between witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.VariedOrder

variable {w : ℕ} {p s a b h d c l : Bool}

/-- A marking with room for an infinite fibre. -/
def Applied (w : ℕ) (p s a b h d c : Bool) :=
  Witness (wordRow32 w) p s (a = true) (b = true) (h = true) (d = true) (c = true)

/-- Add a reserved set to a moving example. -/
theorem applied (g : Moving.Certified w p s a b h d c l) : Applied w p s a b h d c :=
  varied g

/-- The suspension form only needs a choice of isolation, D-space and cut signs. -/
def Suspended (w : ℕ) (p s a d c : Bool) :=
  ∃ f, Witness (Poles.unpack w f) p s (a = true) True False (d = true) (c = true)

/-- Add a reserved set without assuming the fixed-point property of the base. -/
theorem suspended (g : Poles.Output w p s a d c l) : Suspended w p s a d c := by
  obtain ⟨f, h⟩ := g
  exact ⟨f, varied h⟩

end TopologyByExample.FinitePoset.Extended.VariedOrder
