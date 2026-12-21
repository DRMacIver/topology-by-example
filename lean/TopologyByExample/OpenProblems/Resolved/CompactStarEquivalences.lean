/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactProfiles
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
import TopologyByExample.Theorems.CompactHausdorffTransfers

/-!
# Raising the weight of completely normal compacta

Adjoining a large connected Eberlein compactum preserves a nonparacompact subspace
and forces large weight and positive dimension. A second summand can force the
failure of Eberlein compactness within the class of Corson compacta.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.CompactStarEquivalences

open CompactHausdorff CompactProfiles FrontierMined

local notation "S" => CompactSupercontinuumStar.Space
attribute [local instance] CompactSupercontinuumStar.t2Space

private theorem star_normal : CompletelyNormalSpace S :=
  have := CompactSupercontinuumStar.hereditarilyParacompactSpace
  hereditarilyParacompact_t2_completelyNormal

private theorem star_positive : ¬ ZeroDimensionalSpace S := by
  have := CompactSupercontinuumStar.preconnectedSpace
  have := CompactSupercontinuumStar.nontrivial
  intro h
  exact not_subsingleton S subsingleton_of_preconnected_totallyDisconnected

/-- TBE-OP-4813 is equivalent to the large disconnected Corson profile TBE-OP-5798. -/
public theorem op4813_iff_op5798 :
    ChFrontier24NotHparAndT5AndCorson ↔ CompactProfile0000000011111100010000000010 := by
  constructor
  · rintro ⟨X, t, hc, ht, hn, hcn, hcor⟩
    have := CompactSupercontinuumStar.nonempty
    have := CompactSupercontinuumStar.eberleinCompactSpace
    have := TodorcevicCorsonCompact.nonempty
    refine ⟨(X ⊕ TodorcevicCorsonCompact.Space) ⊕ S, inferInstance, inferInstance, inferInstance,
      fun h ↦ CompactSupercontinuumStar.not_weightAtMostContinuum
        (weightAtMostContinuum_sum_iff.mp h).2,
      fun h ↦ hn (hereditarilyParacompactSpace_sum_iff.mp
        (hereditarilyParacompactSpace_sum_iff.mp h).1).1,
      completelyNormalSpace_sum_iff.mpr ⟨completelyNormalSpace_sum_iff.mpr
        ⟨hcn, todorcevicCorsonCompact_completelyNormal⟩, star_normal⟩,
      fun h ↦ star_positive (zeroDimensionalSpace_sum_iff.mp h).2,
      fun h ↦ TodorcevicCorsonCompact.not_eberleinCompactSpace
        (eberleinCompactSpace_sum_iff.mp (eberleinCompactSpace_sum_iff.mp h).1).2,
      corsonCompactSpace_sum_iff.mpr ⟨corsonCompactSpace_sum_iff.mpr
        ⟨hcor, TodorcevicCorsonCompact.corsonCompactSpace⟩, eberleinCompact_corsonCompact⟩,
      not_preconnectedSpace_sum⟩
  · rintro ⟨X, t, hc, ht, -, hn, hcn, -, -, hcor, -⟩
    exact ⟨X, t, hc, ht, hn, hcn, hcor⟩

/-- TBE-OP-4840 is equivalent to the large disconnected Eberlein profile TBE-OP-5800. -/
public theorem op4840_iff_op5800 :
    ChFrontier39NotHparAndT5AndEberlein ↔ CompactProfile0000000011111100010000000110 := by
  constructor
  · rintro ⟨X, t, hc, ht, hn, hcn, he⟩
    have := CompactSupercontinuumStar.nonempty
    have hs := CompactSupercontinuumStar.eberleinCompactSpace
    refine ⟨(X ⊕ S) ⊕ S, inferInstance, inferInstance, inferInstance,
      fun h ↦ CompactSupercontinuumStar.not_weightAtMostContinuum
        (weightAtMostContinuum_sum_iff.mp h).2,
      fun h ↦ hn (hereditarilyParacompactSpace_sum_iff.mp
        (hereditarilyParacompactSpace_sum_iff.mp h).1).1,
      completelyNormalSpace_sum_iff.mpr
        ⟨completelyNormalSpace_sum_iff.mpr ⟨hcn, star_normal⟩, star_normal⟩,
      fun h ↦ star_positive (zeroDimensionalSpace_sum_iff.mp h).2,
      eberleinCompactSpace_sum_iff.mpr ⟨eberleinCompactSpace_sum_iff.mpr ⟨he, hs⟩, hs⟩,
      not_preconnectedSpace_sum⟩
  · rintro ⟨X, t, hc, ht, -, hn, hcn, -, he, -⟩
    exact ⟨X, t, hc, ht, hn, hcn, he⟩

end TopologyByExample.OpenProblems.Resolved.CompactStarEquivalences
