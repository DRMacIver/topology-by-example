/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Substitutions
public import TopologyByExample.Spaces.SeifertOrder.Braid
public import TopologyByExample.Spaces.SeifertOrder.Derivation
public import TopologyByExample.Spaces.SeifertOrder.EdgePresentation
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A braid presentation for the eighty-point order

The spanning tree rooted at point 66 leaves two generators after elimination.
Two Tietze equivalences identify the edge-path group with the group on
`a, b` subject to `aba = bab` and `(ab)³ = a⁷`.

The original tables and proofs were prepared by Codex (OpenAI's AI model)
working under the direction of David R. MacIver and reorganized by the same
system under his direction.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

open TopologyByExample.GroupCert Pi1Cert

set_option maxRecDepth 20000

theorem cellsTargetDeriv_check : (Derivation.ofRels raw).check raw = true := by
  decide +kernel

theorem cellsTietze_check :
    cellsTietze.check cellsEdge raw cellsDeriv (Derivation.ofRels raw) = true := by
  decide +kernel

/-- The space of `cellsCode` is path-connected. -/
theorem cells_pathConnectedSpace : PathConnectedSpace cellsCode.Space :=
  pathConnectedSpace cellsTree cellsTree_check

/-- The fundamental group of `cellsCode` is presented by `raw`. -/
noncomputable def cellsPi1 :
    FundamentalGroup cellsCode.Space (cellsTree.rootPoint cellsTree_check) ≃* raw.Group :=
  (Pi1Cert.fundamentalGroupMulEquiv cellsTree cellsTree_check).trans <|
    (Pres.congrMulEquiv cellsEdge_eq).trans <|
      Tietze.mulEquiv cellsDeriv_check cellsTargetDeriv_check cellsTietze_check

/-- The fundamental group of the archived order in braid generators. -/
noncomputable def presentation :
    FundamentalGroup sphere.Space (cellsTree.rootPoint cellsTree_check) ≃* braid.Group :=
  cellsPi1.trans toBraidEquiv

assert_standard_axioms presentation

end TopologyByExample.FinitePoset.SmallOrders.Seifert
