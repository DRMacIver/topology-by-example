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

The clopen sets used to embed the compactification of the ladder space
are point-finite, so that compactification is scattered. A Fort summand
raises the weight. A further Cantor summand removes scatteredness.
Both sums retain the nonparacompact subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.LadderCones

open CompactHausdorff OpenProblems.CompactProfiles

/-- The ladder compactification can be taken scattered. -/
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

/-- TBE-OP-5804. The Fort summand gives weight greater than the continuum. -/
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

/-- TBE-OP-5803. Cantor space supplies a non-scattered clopen subspace. -/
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
