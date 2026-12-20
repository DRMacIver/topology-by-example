/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeDualBase

/-!
# Saturated boundaries

In the augmented integral chains a boundary subgroup is saturated in the cycles
when every cycle with a nonzero multiple bounding is itself a boundary. This
formulation treats all degrees together, including the augmentation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWTube.Dual

variable {V : Type} [LinearOrder V]

/-- Every cycle a nonzero multiple of which bounds already bounds. -/
def Saturated (P : Finset V → Prop) : Prop :=
  ∀ x : C V, x ∈ supported P → d x = 0 → ∀ n : ℕ, n ≠ 0 →
    ∀ y : C V, y ∈ supported P → d y = n • x → ∃ z, z ∈ supported P ∧ d z = x

end TopologyByExample.CWTube.Dual
