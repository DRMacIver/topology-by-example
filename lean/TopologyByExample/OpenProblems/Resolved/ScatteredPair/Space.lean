/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ScatteredPair.Model
public import TopologyByExample.OpenProblems.CompactProfiles
import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondSpace
import TopologyByExample.Operators.Sum
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# A scattered separable compactum of countable tightness with two obstructions

The sub-Ostaszewski summand is not sequential. The Mrówka summand has an
uncountable discrete subspace. Both compactifications are completely normal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace

public section

namespace TopologyByExample.OpenProblems.Resolved.ScatteredPair

open CompactHausdorff MrowkaQSetConstruction CompactProfiles

private theorem scattered {X : Type} [TopologicalSpace X] [LinearOrder X]
    (h : IsSubOstaszewski X) : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  let w := h.wellFoundedLT
  let x := w.min S hs
  have hx : x ∈ S := w.min_mem S hs
  obtain ⟨a, ha⟩ := h.exists_subset_Iio (countable_singleton x)
  have hn : (Ioi x).Nonempty := ⟨a, ha (mem_singleton x)⟩
  let y := w.min (Ioi x) hn
  have hy : x < y := w.min_mem (Ioi x) hn
  refine ⟨x, hx, Iio y, (h.isOpen_Iio y).mem_nhds hy, ?_⟩
  rintro z ⟨hz, hzS⟩
  exact le_antisymm (le_of_not_gt fun hlt ↦ w.not_lt_min (Ioi x) hlt hz)
    (le_of_not_gt (w.not_lt_min S hzS))

/-- TBE-OP-5942. Neither obstruction is lost on taking the disjoint sum. -/
theorem example_of_pair (hp : Hypothesis) : CompactProfile0011011000101100010110000000 := by
  obtain ⟨hd, Q, hu, hq⟩ := hp
  obtain ⟨X, _, _, h, _⟩ := hd.existsCountablyCompactSubOstaszewskiSpace
  have := h.t2Space
  have := h.locallyCompactSpace
  have := h.perfectlyNormalSpace
  have := h.hereditarilySeparableSpace_onePoint
  have : SeparableSpace (OnePoint X) := hereditarilySeparable_separable
  have : CountablyTightSpace (OnePoint X) := hereditarilySeparable_countablyTight
  have hnr : ¬ RadialSpace (OnePoint X) := by
    intro hr
    have : FrechetUrysohnSpace (OnePoint X) := radial_countablyTight_frechetUrysohn
    exact not_sequentialSpace_onePoint h.not_compactSpace inferInstance
  have : CompletelyNormalSpace (MrowkaQSet Q) :=
    MrowkaQSet.completelyNormalSpace_of_relative_fSigma hq
  have : FrechetUrysohnSpace (OnePoint (MrowkaQSet Q)) :=
    MrowkaQSet.frechetUrysohnSpace_onePoint
  refine ⟨OnePoint X ⊕ OnePoint (MrowkaQSet Q), inferInstance, inferInstance, inferInstance,
    inferInstance, countablyTightSpace_sum_iff.mpr ⟨inferInstance, sequential_countablyTight⟩,
    fun hr ↦ hnr (radialSpace_sum_iff.mp hr).1, completelyNormalSpace_sum_iff.mpr
      ⟨completelyNormalSpace_onePoint_of_locallyCompact_t2,
        completelyNormalSpace_onePoint_of_locallyCompact_t2⟩,
    fun hs ↦ MrowkaQSet.not_hereditarilySeparableSpace hu
      (onePoint_hereditarilySeparable_iff.mp (hereditarilySeparableSpace_sum_iff.mp hs).2),
    scatteredSpace_sum_iff.mpr ⟨scatteredSpace_onePoint_iff.mpr (scattered h),
      scatteredSpace_onePoint_iff.mpr inferInstance⟩⟩

end TopologyByExample.OpenProblems.Resolved.ScatteredPair
