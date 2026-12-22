/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.Spaces.LineExtension
import TopologyByExample.Theorems.AdaptiveTargetCovers
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CoherentKThree
import TopologyByExample.Theorems.IsolatedLayers
import TopologyByExample.Theorems.SparseTwin044

/-!
# Closed retracts and strong Choquet games

The rigid line space is Noetherian and uncountable, so it is not a $k_3$-space. The line
extension of the coded cylinder space is hyperconnected, Baire and σ-compact but not compact,
so it is not countably metacompact. Both have closed retracts. In a locally compact well-filtered
space the second player wins the strong Choquet game with saturated compact neighbourhoods.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.LineExtensions

open FrontierMined

/-- TBE-OP-11307. The rigid line space is locally compact and has closed retracts, but is not a
$k_3$-space. -/
theorem triple201 : RankedTriple0201 :=
  ⟨RigidLineSpace.Space, inferInstance, RigidLineSpace.closedRetracts,
    fun _ ↦
      have := coherentSpace_of_noetherianSpace (X := RigidLineSpace.Space)
      have := CompactTests.kc_of_coherent (X := RigidLineSpace.Space)
      have := finite_of_noetherian_of_kcSpace (X := RigidLineSpace.Space)
      RigidLineSpace.not_countable inferInstance,
    inferInstance⟩

/-- TBE-OP-11325. Every locally compact well-filtered space is strongly Choquet. -/
theorem not_triple299 : ¬RankedTriple0299 := fun ⟨_, _, _, h, _⟩ ↦
  h stronglyChoquetSpace_of_locallyCompact_of_wellFiltered

/-- TBE-OP-11371. The line extension of the coded cylinder space has closed retracts and is
strategically Rothberger, but is not countably metacompact. -/
theorem triple533 : RankedTriple0533 := by
  have hs := LineCodedCylinderBase.sigmaCompactSpace
  refine ⟨LineCodedCylinderBase, inferInstance, LineExtension.closedRetracts, fun h ↦ ?_, ?_⟩
  · have := (LineExtension.stronglyChoquetSpace (S := CodedCylinderSpace.Point)).baire
    have := countablyCompactSpace_of_countablyMetacompact_of_nonmeagre
      (not_isMeagre_univ_of_baireSpace (X := LineCodedCylinderBase))
    exact LineCodedCylinderBase.not_compactSpace LindelofSpace.compactSpace
  · have := CoverGames.sigmaRelative_of_sigmaCompact (X := LineCodedCylinderBase)
    exact CoverGames.strategic_rothberger_of_strategic_menger
      CoverGames.markov_of_sigmaRelative.two.history
      (Classical.byContradiction fun hn ↦
        ForbiddenTriples.k13_4 _ LineExtension.omegaRothberger hn)

end TopologyByExample.OpenProblems.Resolved.LineExtensions
