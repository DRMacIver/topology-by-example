/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Action
public import TopologyByExample.Spaces.TrianglePair.Cover
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Analysis.Convex.Contractible

/-!
# The universal covering of the triple quotient

The coordinate charts of the three sheets identify their product
with six-dimensional Euclidean space. The free properly discontinuous
action therefore gives an aspherical quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Trifold

open Signature

/-- The six-dimensional quotient by the triple group. -/
abbrev Space := Quotient (MulAction.orbitRel Total Cover)

/-- Quotient projection from the product of the three planes. -/
def project : Cover → Space := Quotient.mk _

theorem project_eq {x y : Cover} : project x = project y ↔ ∃ g : Total, g • y = x :=
  Quotient.eq

/-- Global coordinates on the universal cover. -/
def coordinates : Cover ≃ₜ (Fin 6 → ℝ) :=
  (PairedPlanes.coordinates.prodCongr (second.planeHomeo.trans Homeomorph.finTwoArrow.symm)).trans
    (Fin.appendHomeomorph 4 2)

theorem locallyCompact : LocallyCompactSpace Cover := by
  have := PairedPlanes.locallyCompact
  have := second.closed_sheet.locallyCompactSpace
  infer_instance

attribute [local instance] locallyCompact

theorem covering : IsQuotientCoveringMap project Total :=
  isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul

theorem t2 : T2Space Space := inferInstance

theorem contractible : ContractibleSpace Cover := coordinates.contractibleSpace

theorem locallyPathConnected : LocallyPathConnectedSpace Cover :=
  coordinates.symm.locallyPathConnectedSpace

theorem universal : IsQuotientCoveringMap project Total ∧ ContractibleSpace Cover ∧
    Nonempty (Cover ≃ₜ (Fin 6 → ℝ)) := ⟨covering, contractible, ⟨coordinates⟩⟩

theorem pathConnected : PathConnectedSpace Space := by
  have := contractible
  exact covering.surjective.pathConnectedSpace covering.continuous

theorem nonempty : Nonempty Space := pathConnected.nonempty

theorem connected : ConnectedSpace Space := by
  have := pathConnected
  infer_instance

theorem preconnected : PreconnectedSpace Space := connected.toPreconnectedSpace

theorem aspherical : AsphericalSpace Space := LabelCover.aspherical_of_cover covering contractible

/-- The triple group identified with the fundamental group at any point. -/
def fundamentalGroup (x : Space) : Total ≃* FundamentalGroup Space x :=
  (LabelCover.group_of_cover covering contractible x).some

assert_standard_axioms universal
assert_standard_axioms aspherical

end TopologyByExample.TriangleGroups.Trifold
