/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.CofinitePointDimension
import TopologyByExample.Spaces.CofinitePointSphere
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Covering dimension one with nontrivial higher homotopy

Adjoin one cofinite point to the ordinary two-sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.CofinitePointSphere

/-- TBE-OP-11433. A cofinite point reduces covering dimension while leaving
the higher homotopy of the open sphere embedded. -/
public theorem op11433 : FrontierMined.RankedTriple0726 :=
  ⟨CofinitePoint (EuclSphere 2), inferInstance, CofinitePoint.not_aspherical_euclSphere 2 le_rfl,
    CofinitePoint.dimAtMostOne, CofinitePoint.kThree⟩

assert_standard_axioms op11433

end TopologyByExample.OpenProblems.Resolved.CofinitePointSphere
