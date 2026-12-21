/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NumberedCopies
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Homotopy type of numbered copies

Projection is a homotopy equivalence. Replacing a point by the first copy
in its fibre leaves it topologically indistinguishable from the original.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NumberedCopies

variable {X : Type} [TopologicalSpace X] [Countable X]

/-- Projection and the choice of the first copy are homotopy inverses. -/
def projectionEquiv : ContinuousMap.HomotopyEquiv (Space X) X where
  toFun := ⟨project, inducing.continuous⟩
  invFun := ⟨sectionMap, section_continuous⟩
  left_inv := SpecializationContractions.homotopic_of_specializes fun x ↦
    inducing.specializes_iff.mp (show project (sectionMap (project x)) ⤳ project x from
      specializes_rfl)
  right_inv := ContinuousMap.Homotopic.refl _

/-- Paths in the original space give paths between any chosen copies of their endpoints. -/
theorem pathConnected [PathConnectedSpace X] : PathConnectedSpace (Space X) :=
  pathConnectedSpace_of_homotopyEquiv projectionEquiv

/-- Projection preserves the vanishing of higher homotopy groups. -/
theorem aspherical [AsphericalSpace X] : AsphericalSpace (Space X) :=
  CWComplexes.asphericalSpace_of_homotopyEquiv projectionEquiv

/-- Projection gives an isomorphism at each basepoint. -/
theorem fundamentalGroup (x : Space X) :
    Nonempty (FundamentalGroup (Space X) x ≃* FundamentalGroup X (project x)) :=
  ⟨CWComplexes.homotopyEquivFundamentalGroupMulEquiv projectionEquiv x⟩

end TopologyByExample.NumberedCopies
