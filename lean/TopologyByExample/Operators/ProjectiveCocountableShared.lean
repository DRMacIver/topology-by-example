/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ProjectiveCocountable
public import TopologyByExample.Theorems.ProjectiveImplications

/-!
# Projective properties of the co-countable extension with free copies

Free copies force each metrizable image to be constant on the base.
Over a nonempty Lindelöf base, countably many maps from the other
constituent suffice to cover that image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CocountableExtension

open LadderTree (I)
open Projectively

variable {X N : Type*} [TopologicalSpace X] [TopologicalSpace N]
  {P : ∀ Z : Type, [TopologicalSpace Z] → Prop}

/-- Each property passes to a copy, even for an empty base. -/
theorem projective_copy (hst : Stable P) (h : Projectively P (CocountableExtension X N)) :
    Projectively P N := by
  rcases isEmpty_or_nonempty N with he | hn
  · exact hst.of_countable
  obtain ⟨n₀⟩ := hn
  let j : Index X := (none, Classical.arbitrary I)
  exact h.image (continuous_toCopy j n₀) (toCopy_copy j n₀).surjective

/-- Functional countability passes to the second constituent. -/
theorem functionallyCountable_copy (h : FunctionallyCountable (CocountableExtension X N)) :
    FunctionallyCountable N :=
  .of_projectivelySigmaCompact_rothberger (projective_copy sigmaCompact_stable
    h.projectivelySigmaCompact) (projective_copy rothberger_stable h.projectivelyGamma.rothberger)

variable [Nonempty X] [Nonempty N] [LindelofSpace X]

/-- With nonempty constituents and a Lindelöf base, it suffices to test a copy. -/
theorem projective_iff (hst : Stable P) :
    Projectively P (CocountableExtension X N) ↔ Projectively P N := by
  refine ⟨projective_copy hst, fun h Z _ _ _ f hf hs ↦ ?_⟩
  let := metrizableSpaceMetric Z
  let x₀ := Classical.arbitrary X
  let n₀ := Classical.arbitrary N
  let p (j : Index X) := f ∘ copy j
  have hp (j) : Continuous (p j) := hf.comp (continuous_copy j)
  refine hst.of_copies h (countable_disagreement hf x₀)
    (g := fun _ ↦ f (base x₀)) continuous_const hp ?_ Z id continuous_id surjective_id
  intro z
  obtain ⟨x | ⟨j, n⟩, rfl⟩ := hs z
  · exact Or.inl ⟨n₀, constant_on_base hf x₀ x⟩
  by_cases he : f (copy j n) = f (base x₀)
  · exact Or.inl ⟨n₀, he.symm⟩
  exact Or.inr ⟨j, ⟨n, he⟩, n, rfl⟩

/-- Functional countability also reduces to the second constituent. -/
theorem functionallyCountable_iff :
    FunctionallyCountable (CocountableExtension X N) ↔ FunctionallyCountable N :=
  ⟨functionallyCountable_copy, fun h ↦ .of_projectivelySigmaCompact_rothberger
    ((projective_iff sigmaCompact_stable).mpr h.projectivelySigmaCompact)
    ((projective_iff rothberger_stable).mpr h.projectivelyGamma.rothberger)⟩

end TopologyByExample.CocountableExtension
