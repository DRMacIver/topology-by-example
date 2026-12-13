/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.CompleteErdos.Homeomorph
public import TopologyByExample.OpenProblems.Solutions.CompleteErdos.BooleanCDH

/-!
# Homogeneity properties of complete Erdős space

The finite-level homeomorphism transports the coordinate flips and the
back-and-forth construction for countable dense sets to the reciprocal-coordinate
model of complete Erdős space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity

open FrontierMined

/-- Any two points of complete Erdős space can be interchanged by a homeomorphism. -/
theorem op5571 : PartialMatchCompleteErdosSpaceHasBihomogeneous :=
  (Homeomorph.bihomogeneousSpace_iff ErdosCoding.homeomorph).2 BooleanErdosModel.bihomogeneousSpace

/-- Any two countable dense subsets of complete Erdős space are related by a homeomorphism. -/
theorem op5572 : PartialMatchCompleteErdosSpaceHasCountableDenseHomogeneous :=
  (Homeomorph.countableDenseHomogeneousSpace_iff ErdosCoding.homeomorph).2
    BooleanErdosModel.countableDenseHomogeneousSpace

/-- The homeomorphism group of complete Erdős space acts transitively. -/
theorem op5573 : PartialMatchCompleteErdosSpaceHasHomogeneous := by
  have h : BihomogeneousSpace CompleteErdos := op5571
  exact ⟨fun x y ↦ (h.out x y).imp fun _ he ↦ he.1⟩

end TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity
