/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart02
public import TopologyByExample.Wip.FiniteT0SmallSplittingTwelve
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The twelve-point bound on a single component

Every loop and every homotopy of based loops stays in the path component of the
basepoint. Thus the bound on cardinality need only hold on this component.
Its specialization order gives the partial order needed for the splitting theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.SmallSplitting

open Topology

variable {X : Type} [TopologicalSpace X] [T0Space X] [Finite X]

/-- The fundamental group at a point of a finite T₀ space is free if its path component
has at most twelve points. -/
theorem free_of_small_component
    (x : X) (hc : Nat.card (pathComponent x) ≤ 12) :
    IsFreeGroup (FundamentalGroup X x) := by
  have : LocallyPathConnectedSpace X := by
    let : PartialOrder X := specializationOrder X
    have := FiniteT0.isUpperSet_specializationOrder X
    infer_instance
  let : PartialOrder (pathComponent x) := specializationOrder _
  have := FiniteT0.isUpperSet_specializationOrder (pathComponent x)
  have : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  have := free_le_twelve hc ⟨x, mem_pathComponent_self x⟩
  exact IsFreeGroup.ofMulEquiv (FiniteT0.pathComponentFundamentalGroupEquiv x)

/-- Every fundamental group of a finite T₀ space of at most twelve points is free. -/
theorem free_t0_le_twelve (hc : Nat.card X ≤ 12) (x : X) :
    IsFreeGroup (FundamentalGroup X x) :=
  free_of_small_component x (by
    rw [Nat.card_coe_set_eq]
    exact (Set.ncard_le_ncard (Set.subset_univ _)).trans ((Set.ncard_univ X).le.trans hc))

assert_standard_axioms free_t0_le_twelve

end TopologyByExample.FinitePoset.SmallSplitting
