/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Wip.FiniteT0Acyclic84

/-!
# A space with the fixed-point property and non-abelian fundamental group (TBE-OP-10901)

The 84-point finite `T₀` space `acyclic84Code.Space` is acyclic, so by the Lefschetz
fixed-point theorem for finite partial orders it has the fixed-point property, and its
fundamental group is Higman's group, which is not abelian.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10901

open TopologyByExample.FinitePoset TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-10901 has a positive answer: an acyclic finite space whose fundamental group is
Higman's group has the fixed-point property and a non-abelian fundamental group. -/
theorem curated100Frontier10901 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10901 :=
  ⟨acyclic84Code.Space, inferInstance, fixedPointProperty_iff.mpr acyclic84_fixed,
    fun h ↦ Bool.false_ne_true (acyclic84_pi1Values.abelianFundamentalGroup.mp h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10901
