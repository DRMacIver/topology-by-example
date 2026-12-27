/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableDensity
public import TopologyByExample.Theorems.DiscreteCoversPerfect
public import TopologyByExample.Theorems.StrongZeroDimensionalRetracts
import Mathlib.Tactic.TypeStar

/-!
# Point and subspace restrictions on co-countable extensions

The original singletons fail to be Gδ in either extension. The
original space is a retract of the private co-countable extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
variable {X N : Type*} [TopologicalSpace X] [TopologicalSpace N]

/-- Every countable intersection of neighbourhoods of an old point
contains a new point. -/
theorem CocountableCopyFamily.no_gdeltaPoints {Y ι : Type*} [TopologicalSpace Y]
    [Nonempty X] [Nonempty N] {b : X → Y} {f : ι → N → Y}
    (h : CocountableCopyFamily b f) : ¬ ∀ y : Y, IsGδ ({y} : Set Y) := by
  intro hδ
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨n⟩ := ‹Nonempty N›
  obtain ⟨i, hi⟩ := h.whole _ (hδ (b x)) x rfl
  exact h.apart x i n (Eq.symm (hi n))

/-- Strong zero dimensionality passes to the original retract. -/
theorem PrivateCocountableExtension.stronglyZeroDimensional_left
    (h : StronglyZeroDimensionalSpace (PrivateCocountableExtension X N)) :
    StronglyZeroDimensionalSpace X :=
  StronglyZeroDimensionalSpace.of_retraction continuous_proj continuous_base proj_base h

variable [Nonempty X] [Nonempty N]

/-- Some singleton in the co-countable extension fails to be Gδ. -/
theorem CocountableExtension.no_gdeltaPoints :
    ¬ ∀ y : CocountableExtension X N, IsGδ ({y} : Set _) :=
  clopenCopies.no_gdeltaPoints

/-- Some singleton in the private co-countable extension fails to be Gδ. -/
theorem PrivateCocountableExtension.no_gdeltaPoints :
    ¬ ∀ y : PrivateCocountableExtension X N, IsGδ ({y} : Set _) :=
  clopenCopies.no_gdeltaPoints

/-- A co-countable extension is never σ-closed-discrete. -/
theorem CocountableExtension.not_sigmaClosedDiscrete :
    ¬ SigmaClosedDiscreteSpace (CocountableExtension X N) :=
  fun _ ↦ no_gdeltaPoints (X := X) (N := N) fun _ ↦ SigmaClosedDiscreteSpace.isGδ _

/-- A private co-countable extension is never σ-closed-discrete. -/
theorem PrivateCocountableExtension.not_sigmaClosedDiscrete :
    ¬ SigmaClosedDiscreteSpace (PrivateCocountableExtension X N) :=
  fun _ ↦ no_gdeltaPoints (X := X) (N := N) fun _ ↦ SigmaClosedDiscreteSpace.isGδ _

end TopologyByExample
