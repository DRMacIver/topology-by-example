/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ConeSquare.Orbits
public import TopologyByExample.Theorems.ConeSquare.Motions

/-!
# Punctures and point stabilizers in the Higman cone

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare.Higman

open FinitePoset.Pi1Cert.Examples

local instance : PathConnectedSpace acyclic84Code.Space := acyclic84_pathConnectedSpace

local instance : PathConnectedSpace (FiniteT0.OrderRealization acyclic84Code.Space) :=
  FiniteT0.orderRealization_pathConnected _

local instance : TopologicalSpace.MetrizableSpace Space := metrizable
local instance : CompactSpace (FiniteT0.OrderRealization acyclic84Code.Space) :=
  @McCord.compactSpace_realization _ (specializationOrder _) (Fintype.ofFinite _)

/-- Neither orbit contains a cut point. -/
theorem no_cut : ¬HasCutPoint Space :=
  (FiniteModel.presentation acyclic84Code.Space).no_cut (@move)

/-- Each point has a nonidentity stabilizer. -/
theorem stabilizers (x : Space) : ∃ e : Space ≃ₜ Space, e x = x ∧ e ≠ Homeomorph.refl Space :=
  (FiniteModel.presentation acyclic84Code.Space).stabilizers (@move) x

/-- Commuting with every homeomorphism forces a motion fixing one point
of each orbit to fix the whole cone. -/
theorem nonabelian : ¬AbelianHomeomorphismGroup Space :=
  (FiniteModel.presentation acyclic84Code.Space).nonabelian (@move)

/-- Squaring the radial coordinate has infinite order. -/
theorem nontorsion : ¬TorsionHomeomorphismGroup Space :=
  (FiniteModel.presentation acyclic84Code.Space).nontorsion

end TopologyByExample.ConeSquare.Higman
