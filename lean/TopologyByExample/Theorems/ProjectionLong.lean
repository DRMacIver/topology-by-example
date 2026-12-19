/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionAssembly
public import TopologyByExample.Theorems.ProjectionGenerators
import Mathlib.Tactic.FinCases
import TopologyByExample.ForbiddenTriples.LocalCharts
import TopologyByExample.Spaces.LongSpaceCardinalities
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CountableKernels
import TopologyByExample.Theorems.CozeroMore
import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.LeafBundle021
import TopologyByExample.Theorems.OrderedBound
import TopologyByExample.Theorems.OrderedShrinking
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle035
import TopologyByExample.Theorems.TinyBundle067
import TopologyByExample.Theorems.WeakSphere
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# A simultaneous change of three covering properties

The long line is countably compact but noncompact. This rules out both
the meta-Lindelöf and D properties. Boundedness of countable sets also
rules out weak Lindelöfness. The order topology, the local Euclidean charts
and weak contractibility give the positive requirements for the construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal

namespace TopologyByExample.IndependentProjection

open CWComplexes

private theorem finite_rational_of_acyclic (X : Type) [TopologicalSpace X] [AcyclicSpace X] :
    FiniteRationalHomology X := by
  have h := acyclic_rationallyAcyclic (X := X)
  refine ⟨⟨1, h.vanish⟩, fun n ↦ ?_⟩
  cases n with
  | zero =>
    have := h.pathConnected
    exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).symm
  | succ n =>
    have := h.vanish (n + 1) (Nat.succ_le_succ (Nat.zero_le n))
    exact module_finite_of_subsingleton

/-- In the 27 initial requirements the long line changes precisely the
meta-Lindelöf, D and weakly Lindelöf answers. -/
theorem inputs_long : Inputs (Generators.changes [6, 7, 26]) := by
  have := generalizedOrdered_of_orderable LongLine.exists_linearOrder_orderTopology
  have := GeneralizedOrderedSpace.dimAtMostOne (X := LongLine)
  have := SatV2.monotonicallyNormal_of_generalizedOrdered (X := LongLine)
  have := LocalHomotopy.simplyConnected_of_weak LongLineMultiplication.weak
  have := LocalHomotopy.acyclic_of_weak LongLineMultiplication.weak
  have hl := ForbiddenTriples.local_of_charts
    (LocalModels.real_fixed LocalModels.long_line).variable
  have hs := LongSpaceCardinalities.longLine.le
  refine ⟨LongLine, inferInstance, finiteClopens_of_preconnected LongLine,
    fun _ ↦ finite_rational_of_acyclic LongLine, fun i hi ↦ ?_⟩
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, Generators.changes,
      not_false_eq_true, not_true_eq_false, iff_true, iff_false] at hi ⊢
  · exact collectionwise_of_monotoneNormal
  · exact PolishSpaces.dimAtMostOne_finiteDimensional
  · exact LocalHomotopy.weak_of_localSimple (LocalHomotopy.simple_of_local hl)
  · exact LongLine.locallyInjectivelyPathConnectedSpace
  · exact closedRetracts_of_t2
  · exact fun h ↦ LongLine.not_compactSpace (@compactSpace_of_meta LongLine _ h inferInstance)
  · exact fun h ↦ LongLine.not_compactSpace
      (VanDouwenDSpace.compact_of_limitPointCompact h limitPointCompact_of_countablyCompactSpace)
  · exact CompactHausdorff.frechetUrysohn_radial
  · exact simplyConnected_abelianFundamentalGroup
  · exact OrderedShrinking.shrinking
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half Alpha.firstCountable))
  · exact LongLineMultiplication.not_hspace
  · exact hs.trans_lt (cantor _)
  · exact fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le (X := LongLine) h
      (countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace)
  · exact firstCountable_cardAtMostContinuum_weightAtMostContinuum hs
  · exact (inferInstance : BaireSpace LongLine)
  · exact LocalHomotopy.semi_of_lc (LocalHomotopy.lc_of_local hl)
  · exact CountablePiCharacter.of_first
  · exact acyclic_trivialFirstHomology
  · exact CozeroMore.longLine
  · exact acyclic_torsionFreeHomology
  · exact WeaklyLindelofSpace.not_of_bounded fun h ↦ (LongLine.bddAbove_bddBelow_of_countable h).1
  · exact (inferInstance : CompletelyNormalSpace LongLine)
  · exact (inferInstance : CompactlyCoherentSpace LongLine)
  · exact acyclic_finitelyGeneratedHomology
  · exact GeneralizedOrderedSpace.countableDimensional
  · have := LongLine.locallyInjectivelyPathConnectedSpace
    exact HomeoGroups.locallyCompact_locallyConnected_t2_compactOpenHomeoGroup

end TopologyByExample.IndependentProjection
