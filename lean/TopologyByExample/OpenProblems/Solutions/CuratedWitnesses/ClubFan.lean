/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.ClubFan
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# A witness from the club fan

The club fan over `ℕ` has exactly `ℵ₁` points, hence at most `2 ^ 𝔠`; it is a P-space and is not
radial. This settles TBE-OP-10203 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.ClubFan

open FrontierMined

/-- TBE-OP-10203: a P-space of cardinality at most `2 ^ 𝔠` that is not radial. -/
theorem op10203 : Curated100Frontier10203 :=
  ⟨TopologyByExample.ClubFan ℕ, inferInstance,
    CompactHausdorff.cardinalityAtMostContinuum_le_two_to_c
      (CardinalityAlephOne.atMostContinuum TopologyByExample.ClubFan.mk_eq_aleph_one),
    inferInstance, TopologyByExample.ClubFan.not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.ClubFan
