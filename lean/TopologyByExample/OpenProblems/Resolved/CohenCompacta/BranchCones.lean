/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactProfiles
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.SouslinTree
import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Profiles
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
import TopologyByExample.Spaces.CompactHausdorffBatch12SuslinFedorchuk77
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Connected ccc compacta without convergent sequences

The connected branch compactum can serve as the height space of a cone.
Start with a small ccc compactum X and take its product with that branch
compactum, collapsing one horizontal slice. Another slice contains a copy
of X. This preserves the tightness and separability distinctions while
providing connected examples. Adjoining an isolated point then gives
disconnected examples of positive dimension.

The connected branch compactum is Deklan Webster's, from
`IntervalBranches.Profiles`. Evgenii Pavlov used the same cone, with a
connected component as height space, for TBE-OP-5862 and TBE-OP-5863.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved

open CompactHausdorff CompactProfiles Forcing.SmallSplitting

/-- A connected example with the same separability and countable tightness
as its base. The height space is the
connected branch compactum of `IntervalSplitting.op5934`. -/
public theorem connected_branch_cone (h : CohenHypothesis) {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hc : #X ≤ 𝔠)
    (hw : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (hn : ¬ HasNontrivialConvergentSequence X) (hp : ¬ CompletelyNormalSpace X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ T2Space Y ∧ #Y ≤ 𝔠 ∧
      (SeparableSpace Y ↔ SeparableSpace X) ∧
      (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable) ∧ (CountablyTightSpace Y ↔ CountablyTightSpace X) ∧
      ¬ HasNontrivialConvergentSequence Y ∧ ¬ CompletelyNormalSpace Y ∧ PreconnectedSpace Y := by
  obtain ⟨C, _, _, _, hy, ht, hs, -, _, _⟩ := IntervalSplitting.op5934 h
  have : Nontrivial C := not_subsingleton_iff_nontrivial.mp fun _ ↦ ht inferInstance
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦ hp inferInstance
  have := hereditarilySeparable_countablyTight (X := C)
  have := hereditarilySeparable_separable (X := C)
  obtain ⟨p, q, hne⟩ := exists_pair_ne C
  have he := PointedCone.isEmbedding_slice (X := X) p hne
  exact ⟨PointedCone X C q, inferInstance, PointedCone.compactSpace, PointedCone.t2Space,
    (mk_le_of_surjective PointedCone.quot_surjective).trans
      (cardinalityAtMostContinuum_prod hc hy),
    ⟨fun h ↦ Classical.byContradiction fun hx ↦ PointedCone.not_separableSpace hx p hne h,
      fun _ ↦ PointedCone.separableSpace⟩,
    PointedCone.ccc hw,
    ⟨fun _ ↦ countablyTight_of_isEmbedding he, fun _ ↦ PointedCone.countablyTightSpace⟩,
    PointedCone.not_hasNontrivialConvergentSequence hn hs,
    fun _ ↦ hp he.isInducing.completelyNormalSpace, PointedCone.preconnectedSpace⟩

/-- A disconnected example retaining a nontrivial connected subspace, with
the same separability and countable tightness as before. -/
public theorem branch_with_isolated_point {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [PreconnectedSpace X] (hc : #X ≤ 𝔠)
    (hw : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (hn : ¬ HasNontrivialConvergentSequence X) (hp : ¬ CompletelyNormalSpace X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ T2Space Y ∧ #Y ≤ 𝔠 ∧
      (SeparableSpace Y ↔ SeparableSpace X) ∧
      (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable) ∧ (CountablyTightSpace Y ↔ CountablyTightSpace X) ∧
      ¬ HasNontrivialConvergentSequence Y ∧ ¬ CompletelyNormalSpace Y ∧
      ¬ ZeroDimensionalSpace Y ∧ ¬ PreconnectedSpace Y := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦ hp inferInstance
  refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hc, mk_le_aleph0.trans aleph0_le_continuum⟩,
    separableSpace_sum_iff.trans (and_iff_left inferInstance),
    ccc_sum_iff.mpr ⟨hw, countableChainCondition_of_separableSpace⟩,
    countablyTightSpace_sum_iff.trans (and_iff_left sequential_countablyTight),
    fun e ↦ (hasNontrivialConvergentSequence_sum_iff.mp e).elim hn
      finite_not_hasNontrivialConvergentSequence,
    fun e ↦ hp (completelyNormalSpace_sum_iff.mp e).1, ?_, not_preconnectedSpace_sum⟩
  intro hz
  have := (zeroDimensionalSpace_sum_iff.mp hz).1
  exact not_subsingleton X subsingleton_of_preconnected_totallyDisconnected

/-- The nonseparable connected example of uncountable tightness. -/
public theorem op5885_of_cohen_tree (h : CohenTreeHypothesis) :
    CompactProfile0011001000000000000000000001 := by
  have ht := h.2.1
  have hs := h.2.2
  have h2 := Forcing.powerAleph1EqContinuumIn_univ_iff.mp h.1.1
  obtain ⟨Y, t, hk, hd, hy, he, hw, hu, hn, hp, hc⟩ := connected_branch_cone h.1
    (IrredSuslinFedorchuk77.cardinalityAtMostContinuum ht hs h2)
    (IrredSuslinFedorchuk77.ccc ht hs h2)
    (IrredSuslinFedorchuk77.not_hasNontrivialConvergentSequence ht hs h2)
    (IrredSuslinFedorchuk77.not_completelyNormalSpace ht hs h2)
  exact ⟨Y, t, hk, hd, hy, mt he.mp (IrredSuslinFedorchuk77.not_separableSpace ht hs h2),
    hw, mt hu.mp (IrredSuslinFedorchuk77.not_countablyTightSpace ht hs h2), hn, hp, hc⟩

/-- The nonseparable disconnected example of uncountable tightness. -/
public theorem op5884_of_cohen_tree (h : CohenTreeHypothesis) :
    CompactProfile0011001000000000000000000000 := by
  obtain ⟨X, _, _, _, hx, hs, hw, ht, hn, hp, _⟩ := op5885_of_cohen_tree h
  obtain ⟨Y, t, hk, hd, hy, he, hv, hu, ha, hb, hc⟩ := branch_with_isolated_point hx hw hn hp
  exact ⟨Y, t, hk, hd, hy, mt he.mp hs, hv, mt hu.mp ht, ha, hb, hc⟩

/-- The separable connected example of uncountable tightness. -/
public theorem op5912_of_cohen_tree (h : CohenTreeHypothesis) :
    CompactProfile0011011000000000000000000001 := by
  have hs := h.2.2
  have h2 := Forcing.powerAleph1EqContinuumIn_univ_iff.mp h.1.1
  let X := Fedorchuk77SepZd.Space hs h2
  have : SeparableSpace X := Fedorchuk77SepZd.separableSpace hs h2
  have ht := Fedorchuk77SepZd.not_countablyTightSpace hs h2
  have : Infinite X := not_finite_iff_infinite.mp fun _ ↦ ht sequential_countablyTight
  have hp : ¬ PerfectlyNormalSpace X := by
    intro _
    have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
    exact ht sequential_countablyTight
  have hx : #X ≤ 𝔠 := Fedorchuk77SepZd.cardinalityAtMostContinuum hs h2
  have hn := Fedorchuk77SepZd.not_hasNontrivialConvergentSequence hs h2
  obtain ⟨Y, t, hk, hd, hy, he, -, hu, ha, hb, hc⟩ := connected_branch_cone h.1
    (cardinalityAtMostContinuum_prod hx hx) countableChainCondition_of_separableSpace
    (prod_not_hasNontrivialConvergentSequence hn hn)
    (not_completelyNormalSpace_prod_of_not_perfectlyNormal_right hp)
  refine ⟨Y, t, hk, hd, hy, he.mpr inferInstance, fun h ↦ ht ?_, ha, hb, hc⟩
  have := hu.mp h
  exact countablyTightSpace_of_continuous_surjective_compact_t2
    (continuous_fst (Y := X)) Prod.fst_surjective

/-- The separable disconnected example of uncountable tightness. -/
public theorem op5911_of_cohen_tree (h : CohenTreeHypothesis) :
    CompactProfile0011011000000000000000000000 := by
  obtain ⟨X, _, _, _, hx, hs, ht, hn, hp, _⟩ := op5912_of_cohen_tree h
  obtain ⟨Y, t, hk, hd, hy, he, -, hu, ha, hb, hc⟩ :=
    branch_with_isolated_point hx countableChainCondition_of_separableSpace hn hp
  exact ⟨Y, t, hk, hd, hy, he.mpr hs, mt hu.mp ht, ha, hb, hc⟩

end TopologyByExample.OpenProblems.Resolved
