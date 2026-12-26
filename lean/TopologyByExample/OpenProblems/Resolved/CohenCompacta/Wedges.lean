/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactProfiles
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.SouslinTree
import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Profiles
import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Profiles
import TopologyByExample.Operators.Sum
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CompactParacompactTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
import TopologyByExample.Theorems.WedgeSequences

/-!
# Nonseparable ccc compacta failing sequential compactness

Attach a compact Suslin interval to the connected branch compactum, or a
Suslin double arrow to the binary branch compactum. The two summands
provide different sequences. One is injective and converges, the other
has no convergent subsequence. The Suslin summand is a nonseparable
retract. The countable chain condition and countable tightness transfer
to the wedge from the disjoint sum.

The branch compacta are Deklan Webster's examples for TBE-OP-5934 and
TBE-OP-5935. Adjoining an isolated point to the connected wedge gives a
disconnected example of positive dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Function TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved

open CompactHausdorff CompactProfiles Forcing.SmallSplitting

private theorem wedge_profile {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [CompletelyNormalSpace X] [HereditarilySeparableSpace X]
    [CompactSpace Y] [T2Space Y] [CompletelyNormalSpace Y] [FirstCountableTopology Y]
    (hc : #X ≤ 𝔠) (hn : ¬ SeqCompactSpace X) (hs : ¬ SeparableSpace Y)
    (hy : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), CompactSpace Z ∧ T2Space Z ∧ #Z ≤ 𝔠 ∧
      ¬ SeparableSpace Z ∧
      (∀ S : Set (Set Z), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable) ∧ CountablyTightSpace Z ∧ ¬ SeqCompactSpace Z ∧
      HasNontrivialConvergentSequence Z ∧ CompletelyNormalSpace Z ∧
      (PreconnectedSpace X → PreconnectedSpace Y → PreconnectedSpace Z) ∧
      (ZeroDimensionalSpace X → ZeroDimensionalSpace Y → ZeroDimensionalSpace Z) := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦ hn inferInstance
  have : Infinite Y := not_finite_iff_infinite.mp fun _ ↦ hs inferInstance
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  let Z := WedgeAt X Y x y
  let q : X ⊕ Y → Z := Sum.elim WedgeAt.inl WedgeAt.inr
  have hq : Continuous q := WedgeAt.continuous_inl.sumElim WedgeAt.continuous_inr
  have hsur : Surjective q := WedgeAt.surjective_sumElim
  have hr : Surjective (WedgeAt.retractRight : Z → Y) :=
    fun b ↦ ⟨WedgeAt.inr b, WedgeAt.retractRight_inr b⟩
  have : T2Space Z :=
    (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
  have := hereditarilySeparable_separable (X := X)
  have : CountablyTightSpace (X ⊕ Y) := countablyTightSpace_sum_iff.mpr
    ⟨hereditarilySeparable_countablyTight, sequential_countablyTight⟩
  have := seqCompact_infinite_hasNontrivialConvergentSequence (X := Y)
    (not_finite_iff_infinite.mpr inferInstance)
  exact ⟨Z, inferInstance, WedgeAt.compactSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    inferInstance, (mk_le_of_surjective hsur).trans (cardinalityAtMostContinuum_sum_iff.mpr
      ⟨hc, arhangelskii_firstCountable_compact_t2⟩),
    fun _ ↦ hs (hr.denseRange.separableSpace WedgeAt.continuous_retractRight),
    ccc_of_continuous_surjective hq hsur (ccc_sum_iff.mpr
      ⟨countableChainCondition_of_separableSpace, hy⟩),
    countablyTightSpace_of_continuous_surjective_compact_t2 hq hsur,
    fun h ↦ hn (WedgeAt.seqCompactSpace_iff.mp h).1,
    WedgeAt.hasNontrivialConvergentSequence_of_right,
    (WedgeAt.completelyNormalSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩,
    fun hx hy ↦ WedgeAt.preconnectedSpace_iff.mpr ⟨hx, hy⟩,
    fun hx hy ↦ (WedgeAt.zeroDimensionalSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨hx, hy⟩⟩

/-- A connected example using the compact Suslin interval. -/
public theorem op5903_of_cohen_tree (h : CohenTreeHypothesis) :
    CompactProfile0011001000100100010000000001 := by
  obtain ⟨X, _, _, _, hc, hn, -, _, _, _⟩ := IntervalSplitting.op5934 h.1
  let L := SuslinLine.chosenLine h.2.1
  have hy := ccc_of_continuous_surjective (SuslinDoubleArrow.continuous_proj L)
    (SuslinDoubleArrow.surjective_proj L) (SuslinDoubleArrow.countableChainCondition L)
  obtain ⟨Z, t, hk, ht, hz, hs, hw, hu, hv, he, hp, hd, -⟩ :=
    wedge_profile hc hn (SuslinCantorCone.height_not_separable L) hy
  exact ⟨Z, t, hk, ht, hz, hs, hw, hu, hv, he, hp, hd inferInstance inferInstance⟩

/-- A disconnected example of positive dimension by adjoining an isolated point. -/
public theorem op5902_of_cohen_tree (h : CohenTreeHypothesis) :
    CompactProfile0011001000100100010000000000 := by
  obtain ⟨X, _, _, _, hc, hs, hw, hu, hv, he, hp, _⟩ := op5903_of_cohen_tree h
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦ hs inferInstance
  refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hc, mk_le_aleph0.trans aleph0_le_continuum⟩,
    fun e ↦ hs (separableSpace_sum_iff.mp e).1,
    ccc_sum_iff.mpr ⟨hw, countableChainCondition_of_separableSpace⟩,
    countablyTightSpace_sum_iff.mpr ⟨hu, sequential_countablyTight⟩,
    fun e ↦ hv (seqCompactSpace_sum_iff.mp e).1,
    hasNontrivialConvergentSequence_sum_iff.mpr (Or.inl he),
    completelyNormalSpace_sum_iff.mpr ⟨hp, inferInstance⟩, ?_, not_preconnectedSpace_sum⟩
  intro hz
  have := (zeroDimensionalSpace_sum_iff.mp hz).1
  exact not_subsingleton X subsingleton_of_preconnected_totallyDisconnected

/-- A zero-dimensional example using the Suslin double arrow. -/
public theorem op5904_of_cohen_tree (h : CohenTreeHypothesis) :
    CompactProfile0011001000100100010010000000 := by
  obtain ⟨X, _, _, _, hc, hn, -, _, _, _⟩ := op5935 h.1
  let L := SuslinLine.chosenLine h.2.1
  obtain ⟨Z, t, hk, ht, hz, hs, hw, hu, hv, he, hp, -, hd⟩ :=
    wedge_profile hc hn (SuslinDoubleArrow.not_separableSpace L)
      (SuslinDoubleArrow.countableChainCondition L)
  exact ⟨Z, t, hk, ht, hz, hs, hw, hu, hv, he, hp,
    hd inferInstance (SuslinDoubleArrow.zeroDimensionalSpace L)⟩

end TopologyByExample.OpenProblems.Resolved
