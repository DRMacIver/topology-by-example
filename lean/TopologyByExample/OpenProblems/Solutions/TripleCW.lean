/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.RealDirectSum
import TopologyByExample.Spaces.StarMetrization
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.CountableExtent
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.TailCleanupMainClosures
import TopologyByExample.Theorems.TripleCW

/-!
# Three consequences of countable k-networks in CW-complexes

The countable chain condition gives countable extent by paracompactness.
The countable direct sum of lines shows that hereditary separability need
not give the Fréchet–Urysohn property or the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TripleCW

open FrontierMined CWComplexes PolishSpaces TopologicalSpace

private theorem hereditary {X : Type} [TopologicalSpace X] [CWComplexSpace X]
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : HereditarilySeparableSpace X := by
  have : ParacompactSpace X := cw_paracompact
  have : LindelofSpace X := lindelofSpace_of_paracompactSpace_of_ccc h
  have : CountableKNetwork X :=
    cw_countableExtent_countableKNetwork countableExtent_of_lindelofSpace
  have : CountableNetwork X := CountableKNetwork.network
  exact CountableNetwork.hereditarilySeparable

/-- Every CW-complex satisfying the countable chain condition is hereditarily separable. -/
theorem op8274 : ¬ Curated100Frontier8274 := by
  rintro ⟨X, t, h, cw, hn⟩
  exact hn (hereditary h)

private theorem directSum : HereditarilySeparableSpace RealDirectSum := by
  have : CWComplexSpace RealDirectSum := RealDirectSum.cwComplexSpace
  have : SeparableSpace RealDirectSum := RealDirectSum.separableSpace
  have : SigmaCompactSpace RealDirectSum := cw_separable_sigmaCompact
  have : LindelofSpace RealDirectSum := inferInstance
  have : CountableKNetwork RealDirectSum :=
    cw_countableExtent_countableKNetwork countableExtent_of_lindelofSpace
  have : CountableNetwork RealDirectSum := CountableKNetwork.network
  exact CountableNetwork.hereditarilySeparable

/-- The countable direct sum is a hereditarily separable non-Fréchet–Urysohn CW-complex. -/
theorem op10841 : Curated100Frontier10841 :=
  ⟨RealDirectSum, inferInstance, RealDirectSum.cwComplexSpace, directSum,
    TailCleanupMainClosures.realDirectSum_not_frechetUrysohnSpace⟩

/-- The same CW-complex fails to be Baire. -/
theorem op11133 : Curated100Frontier11133 := by
  refine ⟨RealDirectSum, inferInstance, RealDirectSum.cwComplexSpace, directSum, fun h ↦ ?_⟩
  have : CWComplexSpace RealDirectSum := RealDirectSum.cwComplexSpace
  have : SeparableSpace RealDirectSum := RealDirectSum.separableSpace
  have : SigmaCompactSpace RealDirectSum := cw_separable_sigmaCompact
  have : T2Space RealDirectSum := cw_t2
  have : AdmitsTopologicalGroupStructure RealDirectSum :=
    RealDirectSum.admitsTopologicalGroupStructure
  have : BihomogeneousSpace RealDirectSum := admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace RealDirectSum := bihomogeneous_homogeneous
  have : LocallyCompactSpace RealDirectSum := homogeneous_sigmaCompact_t2_baire_locallyCompact
  exact RealDirectSum.not_compactOpenHomeoGroup cw_locallyCompact_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TripleCW
