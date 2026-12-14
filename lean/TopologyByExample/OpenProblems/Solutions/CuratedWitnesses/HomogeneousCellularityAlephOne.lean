/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.HomogeneousCellularity.Properties
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Witnesses from a compact homogeneous space of cellularity `ℵ₁`

The homogeneous compact Hausdorff space `HomogeneousCellularityAlephOne` has an uncountable family
of pairwise disjoint nonempty open sets, so it fails the countable chain condition. Being compact
it is countably compact, pseudocompact, `σ`-compact and weakly locally compact.

These facts settle TBE-OP-8821, 8822, 8908, 8985 and 9082 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.HomogeneousCellularityAlephOne

open FrontierMined TopologyByExample.HomogeneousCellularity

/-- The compact homogeneous space of cellularity `ℵ₁`, as a carrier for the witnesses below. -/
abbrev X : Type := TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne

/-- TBE-OP-8821: a countably compact homogeneous space without the countable chain condition. -/
theorem op8821 : Curated100Frontier8821 :=
  ⟨X, inferInstance, inferInstance, inferInstance, HomogeneousCellularityAlephOne.not_ccc⟩

/-- TBE-OP-8822: a homogeneous `σ`-compact space without the countable chain condition. -/
theorem op8822 : Curated100Frontier8822 :=
  ⟨X, inferInstance, inferInstance, inferInstance, HomogeneousCellularityAlephOne.not_ccc⟩

/-- TBE-OP-8908: a compact homogeneous space without the countable chain condition. -/
theorem op8908 : Curated100Frontier8908 :=
  ⟨X, inferInstance, inferInstance, inferInstance, HomogeneousCellularityAlephOne.not_ccc⟩

/-- TBE-OP-8985: a homogeneous pseudocompact space without the countable chain condition. -/
theorem op8985 : Curated100Frontier8985 :=
  ⟨X, inferInstance, inferInstance, inferInstance, HomogeneousCellularityAlephOne.not_ccc⟩

/-- TBE-OP-9082: a homogeneous `σ`-locally compact space without the countable chain
condition. -/
theorem op9082 : Curated100Frontier9082 :=
  ⟨X, inferInstance, inferInstance,
    sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace,
    HomogeneousCellularityAlephOne.not_ccc⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.HomogeneousCellularityAlephOne
