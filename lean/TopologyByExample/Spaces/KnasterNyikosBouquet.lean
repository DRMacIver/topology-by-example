/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosPublicationResults
public import TopologyByExample.Theorems.KnasterDowkerBouquet
public import TopologyByExample.Theorems.Dowker

/-!
# The Knaster–Kuratowski bouquet over Nyikos's diamond Dowker space

Under the diamond principle, applying `KnasterDowkerBouquet` to Nyikos's diamond Dowker space
yields a Hausdorff, completely normal space with a dispersion point that is neither perfectly
normal, countably metacompact, strongly connected, nor locally connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

open OrdinalCombinatorics

/-- The Knaster–Kuratowski bouquet over Nyikos's diamond Dowker space. -/
abbrev KnasterNyikosBouquet (hdiam : Diamond) : Type :=
  KnasterDowkerBouquet (NyikosDowker.Space hdiam)

namespace KnasterNyikosBouquet

/-- `KnasterNyikosBouquet hdiam` is nonempty. -/
theorem nonempty (hdiam : Diamond) : Nonempty (KnasterNyikosBouquet hdiam) := inferInstance

/-- `KnasterNyikosBouquet hdiam` is nontrivial. -/
theorem nontrivial (hdiam : Diamond) : Nontrivial (KnasterNyikosBouquet hdiam) := inferInstance

/-- `KnasterNyikosBouquet hdiam` is Hausdorff. -/
theorem t2Space (hdiam : Diamond) : T2Space (KnasterNyikosBouquet hdiam) := inferInstance

/-- `KnasterNyikosBouquet hdiam` is completely normal. -/
theorem completelyNormalSpace (hdiam : Diamond) :
    CompletelyNormalSpace (KnasterNyikosBouquet hdiam) := inferInstance

/-- `KnasterNyikosBouquet hdiam` is not countably metacompact. -/
theorem not_countablyMetacompactSpace (hdiam : Diamond) :
    ¬CountablyMetacompactSpace (KnasterNyikosBouquet hdiam) :=
  KnasterDowkerBouquet.not_countablyMetacompactSpace_of_not
    (NyikosDowker.physical_not_countablyMetacompactSpace _ _)

/-- `KnasterNyikosBouquet hdiam` is not perfectly normal. -/
theorem not_perfectlyNormalSpace (hdiam : Diamond) :
    ¬PerfectlyNormalSpace (KnasterNyikosBouquet hdiam) := by
  refine KnasterDowkerBouquet.not_perfectlyNormalSpace_of_not fun h ↦ ?_
  let := h
  exact NyikosDowker.physical_not_countablyParacompactSpace
    (NyikosDowker.diamondEnumeration hdiam) (NyikosDowker.diamondLadders hdiam) inferInstance

/-- `KnasterNyikosBouquet hdiam` has a dispersion point. -/
theorem hasDispersionPoint (hdiam : Diamond) :
    HasDispersionPoint (KnasterNyikosBouquet hdiam) := inferInstance

/-- `KnasterNyikosBouquet hdiam` is not strongly connected. -/
theorem not_stronglyConnectedSpace (hdiam : Diamond) :
    ¬StronglyConnectedSpace (KnasterNyikosBouquet hdiam) :=
  KnasterDowkerBouquet.not_stronglyConnectedSpace

/-- `KnasterNyikosBouquet hdiam` is not locally connected. -/
theorem not_locallyConnectedSpace (hdiam : Diamond) :
    ¬LocallyConnectedSpace (KnasterNyikosBouquet hdiam) :=
  KnasterDowkerBouquet.not_locallyConnectedSpace

end KnasterNyikosBouquet

end TopologyByExample
