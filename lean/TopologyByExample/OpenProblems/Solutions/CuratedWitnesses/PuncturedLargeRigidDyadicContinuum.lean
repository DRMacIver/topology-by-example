/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.RigidCubeQuotient.Puncture
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Witnesses from the punctured large rigid dyadic continuum

The punctured large rigid dyadic continuum is a locally compact Hausdorff space that is arc
connected and locally arc connected, but not countably metacompact. A weakly locally compact
$KC$ space is locally relatively compact, and a countably paracompact space is countably
metacompact.

These facts settle TBE-OP-9199, 9466 and 9725 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace
  TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.PuncturedLargeRigidDyadicContinuum

open FrontierMined TopologyByExample.RigidCubeQuotient.Puncture

/-- The punctured large rigid dyadic continuum, as a carrier for the witnesses below. -/
abbrev X : Type := TopologyByExample.RigidCubeQuotient.Puncture.X

attribute [local instance] locallyCompactSpace locallyInjectivelyPathConnectedSpace

private theorem locallyRelativelyCompact : LocallyRelativelyCompactSpace X :=
  have := weaklyLocallyCompactSpace_of_locallyCompactSpace (X := X)
  have := kcSpace_of_t2Space (X := X)
  SizeThreeGapResolutions.locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc

private theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace X := fun _ =>
  not_countablyMetacompactSpace inferInstance

/-- TBE-OP-9199: a locally arc connected, locally relatively compact space that is not countably
paracompact. -/
theorem op9199 : Curated100Frontier9199 :=
  ⟨X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnectedSpace) _), locallyRelativelyCompact,
    not_countablyParacompactSpace⟩

/-- TBE-OP-9466: an arc connected, locally relatively compact space that is not countably
paracompact. -/
theorem op9466 : Curated100Frontier9466 :=
  ⟨X, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (injectivelyPathConnectedSpace) _), locallyRelativelyCompact,
      not_countablyParacompactSpace⟩

/-- TBE-OP-9725: a locally connected, locally relatively compact space that is not countably
paracompact. -/
theorem op9725 : Curated100Frontier9725 :=
  ⟨X, inferInstance, inferInstance, locallyRelativelyCompact, not_countablyParacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.PuncturedLargeRigidDyadicContinuum
