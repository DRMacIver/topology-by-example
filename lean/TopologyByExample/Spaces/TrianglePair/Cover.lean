/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TrianglePair.Action
public import TopologyByExample.Theorems.TriangleGroups.Infinite
public import TopologyByExample.Theorems.LabelQuotient
import Mathlib.Analysis.Convex.Contractible

/-!
# The universal cover of the triangle fibre product four-manifold

The two global plane coordinates give a homeomorphism of the cover
with four-dimensional real space. Its contractibility identifies the
fundamental group of the quotient and kills the higher homotopy groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PairedPlanes

open Signature Letters

/-- Global coordinates on the product of sheets. -/
def coordinates : Cover ≃ₜ (Fin 4 → ℝ) :=
  ((first.planeHomeo.trans Homeomorph.finTwoArrow.symm).prodCongr
    (second.planeHomeo.trans Homeomorph.finTwoArrow.symm)).trans (Fin.appendHomeomorph 2 2)

theorem contractible : ContractibleSpace Cover := coordinates.contractibleSpace

theorem locallyPathConnected : LocallyPathConnectedSpace Cover :=
  coordinates.symm.locallyPathConnectedSpace

theorem pathConnected : PathConnectedSpace Space := by
  have := contractible
  exact covering.surjective.pathConnectedSpace covering.continuous

theorem nonempty : Nonempty Space := pathConnected.nonempty

theorem connected : ConnectedSpace Space := by
  have := pathConnected
  infer_instance

theorem preconnected : PreconnectedSpace Space := connected.toPreconnectedSpace

theorem aspherical : AsphericalSpace Space :=
  LabelCover.aspherical_of_cover covering contractible

/-- The deck group, identified with the fundamental group at any point. -/
def fundamentalGroup (x : Space) : Gamma ≃* FundamentalGroup Space x :=
  (LabelCover.group_of_cover covering contractible x).some

theorem infinite : ¬FiniteFundamentalGroupSpace Space := by
  intro h
  obtain ⟨x⟩ := nonempty
  have := h.out x
  have := gamma_infinite
  have : Finite Gamma := Finite.of_injective _ (fundamentalGroup x).injective
  exact not_finite Gamma

end TopologyByExample.TriangleGroups.PairedPlanes
