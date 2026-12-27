/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.NowhereDenseRefinement
public import TopologyByExample.Theorems.ProjectiveProperties
import Mathlib.Tactic.TypeStar

/-!
# Images of the nowhere dense refinement

A regular target sees the same continuous maps, so the refinement has
the same separable metrizable images and the same real-valued functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NowhereDenseRefinement

variable {X : Type*} [TopologicalSpace X]

/-- Continuous maps to regular spaces are unchanged. -/
theorem continuous_iff {Y : Type*} [TopologicalSpace Y] [RegularSpace Y] {f : X → Y} :
    Continuous (f ∘ forget) ↔ Continuous f :=
  ⟨fun h ↦ codense.continuous_of_regularSpace h, fun h ↦ h.comp continuous_forget⟩

/-- Functional countability is unchanged. -/
theorem functionallyCountable_iff :
    FunctionallyCountable (NowhereDenseRefinement X) ↔ FunctionallyCountable X := by
  refine ⟨fun h ↦ h.image continuous_forget forget.surjective, fun h f hf ↦ ?_⟩
  rw [← forget.symm.surjective.range_comp f]
  exact h _ (codense.continuous_of_regularSpace hf)

/-- Every projective property is unchanged. -/
theorem projectively_iff {P : ∀ Y : Type, [TopologicalSpace Y] → Prop} :
    Projectively P (NowhereDenseRefinement X) ↔ Projectively P X :=
  ⟨fun h ↦ h.image continuous_forget forget.surjective, fun h Y _ _ _ _ hf hs ↦
    h Y _ (codense.continuous_of_regularSpace hf) (hs.comp forget.symm.surjective)⟩

end TopologyByExample.NowhereDenseRefinement
