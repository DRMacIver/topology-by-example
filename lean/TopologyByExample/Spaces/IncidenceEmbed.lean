/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.IncidenceAxes

/-!
# The ambient product of countably many incidence spaces

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

variable (M : ℕ → Model)

/-- The ambient product, with the product topology. -/
abbrev E := ∀ i, (M i).X

/-- Read the coordinates of a finitely supported tuple as points of the incidence spaces. -/
def embed (x : Axes.GroupOf M) : E M := fun i ↦ ⟨x.val i⟩

/-- The ambient coordinates determine the group element. -/
theorem embed_injective : Function.Injective (embed M) := by
  intro x y he
  exact Subtype.ext (funext fun i ↦ congrArg Point.val (congrFun he i))

end TopologyByExample.Spaces.Incidence.BoundedAxes
