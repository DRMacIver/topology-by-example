/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Spaces.PseudoArcComponents

/-!
# Equivalence of Lewis's connected-family questions

A nonconstant member of a nontrivial connected family forces the whole
space of pseudo-arc self-maps to be connected. Thus asking only about
families containing homeomorphisms gives an equivalent question.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved

open PseudoArcConstruction

/-- TBE-OP-1212 and TBE-OP-3372 are equivalent. -/
theorem lewis_iff :
    Opit2Ch18To37.LewisPseudoArcSelfMapsNoNonconstantConnectedSet ↔
    PearlTopologyProceedings2.Lewis66ConnectedSubsetSelfMapsPseudoArcContainingHomeoDegenerate := by
  constructor
  · intro h S hc he
    obtain ⟨e, he⟩ := he
    refine not_nontrivial_iff.mp fun hn => ?_
    obtain ⟨_, hh⟩ := h S hc hn _ he
    obtain ⟨x, y, hxy⟩ := exists_pair_ne Space
    exact hxy (e.injective ((hh x).trans (hh y).symm))
  intro h S hc hs f hf
  by_contra hn
  exact not_connected_maps_of_homeomorphism h (connected_maps_of_family hc hs hf hn Space)

end TopologyByExample.OpenProblems.Resolved
