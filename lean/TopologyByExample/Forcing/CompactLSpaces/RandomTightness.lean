/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.BranchingTower.RandomReal
public import TopologyByExample.Forcing.CompactLSpaces.LinkedTightness
public import TopologyByExample.Forcing.CompactLSpaces.Transfer
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Preserving compact L-space nodes when adding one random real

The random-tree order is σ-linked and gives bounding extensions. Tightness
preserves the incidence patterns of the nodes, and bounding preserves the
finite approximation property used to obtain hereditary Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel Approximation BranchingTower PPointLimit TopologyByExample.TrivialGluing

/-- The iterands that add random reals preserve tight approximation systems. -/
theorem supplies_random_keepsTight (M : CTM.{u}) :
    ProperIteration.Supplies (randomSpec M) KeepsTight :=
  (supplies_random M).mono fun N _ h ↦ h ▸
    keepsTight_of_sigmaLinked (separable_randomTrees N).sigmaLinkedIn

/-- If the ground model has nodes as in `IsGroundNodes`, then the compact L-space principle
holds after adding one random real. -/
theorem IsGroundNodes.compactLSpaceIn_randomTrees {M : CTM.{u}} {S : ZFSet.{u}}
    (h : IsGroundNodes M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomTrees M.carrier) G) :
    CompactLSpaceIn (M.extend _ hG).carrier := by
  have hlinked := (separable_randomTrees M).sigmaLinkedIn
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  exact h.compactLSpaceIn (subset_genericExtension _ hG.one_mem)
    (proper_preserves_aleph1 M _ hlinked.isProperIn hG)
    (givesBounding_randomTrees M G hG)
    (keepsTight_of_sigmaLinked hlinked _ _ _ _ _
      (isApprox h.mem (empty_mem _) h.nodes.coherent) (h.tight _ h0) G hG)

assert_standard_axioms IsGroundNodes.compactLSpaceIn_randomTrees

end TopologyByExample.Forcing.CompactLSpaces
