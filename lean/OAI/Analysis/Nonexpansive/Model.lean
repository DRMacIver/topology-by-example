/-
Copyright (c) 2026 OpenAI, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib

/-!
# The original-norm fixed-point property

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

namespace ReflexiveFixedPoints

universe u

variable (X : Type u) [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- Surjectivity of the canonical map into the continuous bidual. -/
def CanonicallyReflexive : Prop :=
  Function.Surjective (NormedSpace.inclusionInDoubleDual ℝ X)

variable {X}

/-- Nonexpansiveness is measured in the original ambient norm. -/
def NonexpansiveOn (C : Set X) (F : C → C) : Prop :=
  ∀ a b : C, ‖(F a : X) - (F b : X)‖ ≤ ‖(a : X) - (b : X)‖

/-- Every nonexpansive selfmap of every nonempty closed bounded convex set
has a fixed point, in the norm already carried by `X`. -/
def HasNonexpansiveFixedPointProperty (X : Type u)
    [NormedAddCommGroup X] [NormedSpace ℝ X] : Prop :=
  ∀ (C : Set X), C.Nonempty → IsClosed C → Bornology.IsBounded C →
    Convex ℝ C → ∀ F : C → C, NonexpansiveOn C F → ∃ a : C, F a = a

end ReflexiveFixedPoints

end

end OAI
