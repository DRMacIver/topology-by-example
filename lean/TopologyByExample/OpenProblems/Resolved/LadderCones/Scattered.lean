/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderCones.Answer
import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.ParacompactScattered
import TopologyByExample.Theorems.PointFiniteClopens

/-!
# Two zero-dimensional Eberlein compacta of large weight

The one-point compactification of the ladder space, constructed by Deklan
Webster in `LadderCones.Compact`, is separated by a point-finite family of
clopen sets, so it is scattered. Adding the one-point compactification of a
discrete space of cardinality `2^𝔠` raises the weight above the continuum and
answers TBE-OP-5804. Adding the Cantor space as well destroys scatteredness and
answers TBE-OP-5803. The nonparacompact subspace survives in both sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.LadderCones

open CompactHausdorff OpenProblems.CompactProfiles

/-- The ladder principle gives a scattered, completely normal Eberlein compactum with a
nonparacompact subspace. -/
public theorem exists_scattered_of_ladderPrinciple (h : LadderPrinciple) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      ¬ HereditarilyParacompactSpace X ∧ CompletelyNormalSpace X ∧
      ScatteredSpace X ∧ EberleinCompactSpace X := by
  obtain ⟨A, B, R, hR⟩ := exists_ladders h
  obtain ⟨G, hG⟩ := hR.exists_system
  exact ⟨OnePoint (Sp G), inferInstance, inferInstance, inferInstance,
    not_hereditarilyParacompact G, completelyNormal G,
    scatteredSpace_of_pointFinite_clopens (clopens G) clopens_isClopen
      (clopens_finite hG) clopens_separate, eberlein G hG⟩

/-- The ladder principle gives the profile TBE-OP-5804: add a Fort space of weight greater than
the continuum to the scattered ladder compactification. -/
public theorem op5804_of_ladderPrinciple (h : LadderPrinciple) :
    CompactProfile0000000011111100010110000110 := by
  obtain ⟨X, t, hc, ht, hn, hcn, hs, he⟩ := exists_scattered_of_ladderPrinciple h
  have := FortTwoToC.hereditarilyParacompactSpace
  exact ⟨X ⊕ FortTwoToC.Space, inferInstance, inferInstance, inferInstance,
    fun hw ↦ FortTwoToC.not_weightAtMostContinuum (weightAtMostContinuum_sum_iff.mp hw).2,
    fun hp ↦ hn (hereditarilyParacompactSpace_sum_iff.mp hp).1,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, hereditarilyParacompact_t2_completelyNormal⟩,
    scatteredSpace_sum_iff.mpr ⟨hs, FortTwoToC.scatteredSpace⟩,
    eberleinCompactSpace_sum_iff.mpr ⟨he, FortTwoToC.eberleinCompactSpace⟩⟩

/-- The ladder principle gives the profile TBE-OP-5803: add the Cantor space, which is not
scattered, to the space for TBE-OP-5804. -/
public theorem op5803_of_ladderPrinciple (h : LadderPrinciple) :
    CompactProfile0000000011111100010010000110 := by
  obtain ⟨X, t, hc, ht, hw, hn, hcn, hs, he⟩ := op5804_of_ladderPrinciple h
  have hz : ZeroDimensionalSpace X :=
    zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace
  exact ⟨X ⊕ (ℕ → Bool), inferInstance, inferInstance, inferInstance,
    fun hwt ↦ hw (weightAtMostContinuum_sum_iff.mp hwt).1,
    fun hp ↦ hn (hereditarilyParacompactSpace_sum_iff.mp hp).1,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, inferInstance⟩,
    fun hsc ↦ countablePower_not_scattered (scatteredSpace_sum_iff.mp hsc).2,
    zeroDimensionalSpace_sum_iff.mpr ⟨hz, inferInstance⟩,
    eberleinCompactSpace_sum_iff.mpr ⟨he, compact_metrizable_eberleinCompact⟩⟩

end TopologyByExample.LadderCones
