/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.Branches
public import TopologyByExample.Theorems.CantorTree.Complete
public import TopologyByExample.Theorems.CantorTree.Curve
public import TopologyByExample.Theorems.CantorTree.Profiles
public import TopologyByExample.Theorems.CantorTree.Recursion
public import TopologyByExample.Theorems.CantorTree.Tree

/-!
# Two metric biconnected spaces without a dispersion point

The planar carrier is separable and fails complete metrizability. The complete metric
amalgam uses the carrier to control intersections and is nonseparable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MetricZFC
open TopologicalSpace Conj5Carrier

/-- The two colouring requirements are realised on one transversal in the plane. -/
theorem exists_plan : ∃ p : Plan, ComposantIndependent p.points := by
  obtain ⟨D, ⟨T⟩⟩ := exists_tree
  obtain ⟨S⟩ := scheme_of_branches T T.hasBranches
  exact S.exists_plan

/-- A fixed choice of the planar carrier and its countable core. -/
def plan : Plan := exists_plan.choose

/-- The subspace of the bucket-handle continuum selected by the Cantor tree. -/
abbrev Planar := ↥plan.points

instance : Nontrivial Planar := plan.nontrivial

instance : BiconnectedSpace Planar := plan.biconnectedSpace

instance : WidelyConnectedSpace Planar := plan.widelyConnectedSpace exists_plan.choose_spec

/-- The planar space has no dispersion point. -/
theorem planar_no_dispersion : ¬HasDispersionPoint Planar :=
  plan.not_hasDispersionPoint exists_plan.choose_spec

/-- There is no compatible complete metric on the planar space. -/
theorem planar_not_complete : ¬IsCompletelyMetrizableSpace Planar :=
  plan.not_isCompletelyMetrizableSpace exists_plan.choose_spec

/-- The complete metric amalgam of the thin pieces parametrised over the carrier. -/
abbrev Amalgam := Complete.Space plan

instance : BiconnectedSpace Amalgam := (Complete.biconnected_no_dispersion plan).1

/-- The complete metric amalgam has no dispersion point. -/
theorem amalgam_no_dispersion : ¬HasDispersionPoint Amalgam :=
  (Complete.biconnected_no_dispersion plan).2

/-- There are uncountably many disjoint nonempty open parts of pieces. -/
theorem amalgam_not_separable : ¬SeparableSpace Amalgam :=
  Complete.not_separableSpace plan

end TopologyByExample.MetricZFC
