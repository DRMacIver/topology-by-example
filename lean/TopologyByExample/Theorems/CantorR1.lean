/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCopiesRothberger
import TopologyByExample.Theorems.FunctionallyCountableGames

/-!
# Cantor copies under the Kolmogorov quotient

The Hausdorff obstruction to Rothberger selection applies after passing
to the Kolmogorov quotient of an R₁ space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.ContainsCantorSet

variable {X : Type*} [TopologicalSpace X]

/-- A Cantor copy stays embedded when indistinguishable points are identified. -/
theorem separationQuotient (h : ContainsCantorSet X) :
    ContainsCantorSet (SeparationQuotient X) := by
  obtain ⟨f, hf⟩ := h
  exact ⟨_, (SeparationQuotient.isInducing_mk.comp hf.isInducing).isEmbedding⟩

/-- An R₁ space with a Cantor copy is not Rothberger. -/
theorem not_rothberger_of_r1 [R1Space X] (h : ContainsCantorSet X) :
    ¬ CoverGames.Wins .point .one .sequence X := fun hr ↦
  h.separationQuotient.not_rothberger
    (hr.point_image SeparationQuotient.continuous_mk SeparationQuotient.surjective_mk)

end TopologyByExample.ContainsCantorSet
