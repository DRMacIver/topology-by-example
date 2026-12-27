/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceDense
public import TopologyByExample.Operators.NowhereDenseRefinement

/-!
# Comparison with the full α-topology

The analytic topology is intermediate between the ordinary and full nowhere dense
refinements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

open IdealRefinement


/-- The identity from the α-topology. -/
def upper (r : X ≃ Branch) : NowhereDenseRefinement ℝ ≃ Space r :=
  toBase.trans out.symm

theorem upper_continuous (r : X ≃ Branch) : Continuous (upper r) := by
  refine continuous_def.mpr fun W hw ↦ IdealRefinement.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, h, E, he, -, hs⟩ := open_iff.mp hw _ hx
  exact ⟨U, hu, h, E, he.nowhere, fun y hy ↦ hs (a := out.symm y) hy⟩

theorem descend {Y : Type*} [TopologicalSpace Y] [RegularSpace Y] {f : Space r → Y}
    (hf : Continuous f) : Continuous (f ∘ out.symm) :=
  NowhereDenseRefinement.codense.continuous_of_regularSpace (hf.comp (upper_continuous r))

theorem connected : ConnectedSpace (Space r) := by
  have := NowhereDenseRefinement.codense.connectedSpace_iff.mpr (inferInstance : ConnectedSpace ℝ)
  exact (upper r).surjective.connectedSpace (upper_continuous r)

end TopologyByExample.RankedTrace
