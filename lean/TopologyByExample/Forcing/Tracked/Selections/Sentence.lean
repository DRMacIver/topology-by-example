/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Selections.Principle
import TopologyByExample.Forcing.CompactChains.Formula.Basic

/-!
# Expressing the thinning principle by a sentence of set theory

All labels are indexed by the first uncountable ordinal of the model.
All the tests on the sets of natural numbers use the power set of the
natural numbers of the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Selections

open TransitiveModel FarRelationRows TreePoset FormulaMeta

private theorem refines : Uniform.{u} fun V _ ρ ↦ Refines V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Refines Covers In Far realsIn
  uform_auto

private theorem thinnable : Uniform.{u} fun V _ ρ ↦ Thinnable V (ρ 0) (ρ 1) := by
  unfold Thinnable IsUltraOn In realsIn
  uform_auto [refines]

/-- The same sentence expresses the principle in every transitive model. -/
theorem Principle.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ V : Set ZFSet.{0}, ∀ [TransitiveModel V], Satisfies V φ ↔ Principle V :=
  HasSentence.of_uniform (by
    have hf := Uniform.of_pure (isFarOn_def.{0} 0 1 2).toPureFormula
    unfold Principle Captures IsSplittingFarOn realsIn
    uform_auto [hf, thinnable, CompactPoints.Cells.Formula.noFree])

end TopologyByExample.Forcing.Tracked.Selections
