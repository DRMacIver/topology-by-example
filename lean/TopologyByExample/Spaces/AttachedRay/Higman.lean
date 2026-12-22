/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AttachedRays
public import TopologyByExample.Spaces.HigmanAsphericalRealization
public import TopologyByExample.Spaces.AttachedRay.Aspherical

/-!
# The ray of four-block Higman complexes

Attaching a copy of the complex at each natural number preserves acyclicity
and asphericity. Every finite list of loops misses a later copy. Retraction
to that copy detects a nontrivial loop outside the subgroup they generate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.AttachedRay

/-- The four-block complex with Higman's group as fundamental group. -/
def higman : Attachment :=
  ⟨HigmanAsphericalRealization.Space, HigmanAsphericalRealization.compact,
    HigmanAsphericalRealization.cw, HigmanAsphericalRealization.pathConnected⟩

/-- Each finite list of loops has a bound on its height. -/
theorem higman_not_finitelyGenerated :
    ¬FinitelyGeneratedFundamentalGroupSpace (ray higman) :=
  infinite_generators higman HigmanAsphericalRealization.nonabelian

/-- Acyclicity passes from the four-block complex to the ray. -/
theorem higman_acyclic : AcyclicSpace (ray higman) := by
  have : AcyclicSpace higman.carrier := HigmanAsphericalRealization.acyclic
  exact acyclic (vertex higman)

/-- The ray of four-block complexes is aspherical. -/
theorem higman_aspherical : AsphericalSpace (ray higman) := by
  have : AsphericalSpace higman.carrier := HigmanAsphericalRealization.asph
  exact aspherical (vertex higman)

end TopologyByExample.AttachedRay
