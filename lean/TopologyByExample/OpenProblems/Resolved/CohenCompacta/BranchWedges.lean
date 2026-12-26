/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactProfiles
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Model
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.SouslinTree
import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Profiles
import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Profiles
import TopologyByExample.Operators.Sum
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CompactParacompactTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.WedgeSequences
import Mathlib.Topology.Order.IsLocallyClosed

/-!
# Completely normal compacta with two kinds of sequence

The branch compactum is a retract of each wedge, so sequential
compactness fails. Its partner contains a nontrivial convergent sequence.
A compact star provides continuum many disjoint open sets. A separable
extension of a Suslin space gives a separable wedge with a nonseparable
subspace instead.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Function TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved

open CompactHausdorff CompactProfiles Forcing.SmallSplitting

private def Ccc (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

private theorem wedge_with_branch {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [CompletelyNormalSpace X] [HereditarilySeparableSpace X]
    [CompactSpace Y] [T2Space Y] [CompletelyNormalSpace Y] [SequentialSpace Y]
    (hc : #X ≤ 𝔠) (hn : ¬ SeqCompactSpace X) (hy : #Y ≤ 𝔠)
    (hs : ¬ HereditarilySeparableSpace Y) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), CompactSpace Z ∧ T2Space Z ∧ #Z ≤ 𝔠 ∧
      CountablyTightSpace Z ∧ ¬ SeqCompactSpace Z ∧ HasNontrivialConvergentSequence Z ∧
      CompletelyNormalSpace Z ∧ ¬ HereditarilySeparableSpace Z ∧
      (SeparableSpace Y → SeparableSpace Z) ∧ (Ccc Z → Ccc Y) ∧
      (PreconnectedSpace X → PreconnectedSpace Y → PreconnectedSpace Z) ∧
      (ZeroDimensionalSpace X → ZeroDimensionalSpace Y → ZeroDimensionalSpace Z) := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦ hn inferInstance
  have hinf : ¬ Finite Y := fun _ ↦ hs countable_hereditarilySeparable
  have : Infinite Y := not_finite_iff_infinite.mp hinf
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
  have : SeqCompactSpace Y := seqCompactSpace_of_compactSpace_t2_sequentialSpace
  have := seqCompact_infinite_hasNontrivialConvergentSequence hinf
  exact ⟨Z, inferInstance, WedgeAt.compactSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    inferInstance, (mk_le_of_surjective hsur).trans (cardinalityAtMostContinuum_sum_iff.mpr
      ⟨hc, hy⟩), countablyTightSpace_of_continuous_surjective_compact_t2 hq hsur,
    fun h ↦ hn (WedgeAt.seqCompactSpace_iff.mp h).1,
    WedgeAt.hasNontrivialConvergentSequence_of_right,
    (WedgeAt.completelyNormalSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩,
    fun _ ↦ hs (Factors.hereditarilySeparable
      (WedgeAt.isClosedEmbedding_inr (x₀ := x) (y₀ := y) isClosed_singleton).isEmbedding),
    fun _ ↦ hsur.denseRange.separableSpace hq,
    ccc_of_continuous_surjective WedgeAt.continuous_retractRight hr,
    fun hx hy ↦ WedgeAt.preconnectedSpace_iff.mpr ⟨hx, hy⟩,
    fun hx hy ↦ (WedgeAt.zeroDimensionalSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨hx, hy⟩⟩

/-- A connected, separable example with a nonseparable subspace. -/
public theorem op5937_of_cohen_tree (h : CohenTreeHypothesis) :
    CompactProfile0011011000100100010000000001 := by
  obtain ⟨X, _, _, _, hc, hn, -, _, _, _⟩ := IntervalSplitting.op5934 h.1
  have := SuslinParovicenkoCone.compactSpace (h := h.2.1)
  have := SuslinParovicenkoCone.t2Space (h := h.2.1)
  have := SuslinParovicenkoCone.firstCountableTopology (h := h.2.1)
  have := SuslinParovicenkoCone.completelyNormalSpace (h := h.2.1)
  obtain ⟨Z, t, hk, ht, hz, hu, hv, he, hp, hs, hsep, -, hd, -⟩ :=
    wedge_with_branch hc hn SuslinParovicenkoCone.cardinalityAtMostContinuum
      (SuslinParovicenkoCone.not_hereditarilySeparableSpace (h := h.2.1))
  have := SuslinParovicenkoCone.connectedSpace (h := h.2.1)
  exact ⟨Z, t, hk, ht, hz, hsep SuslinParovicenkoCone.separableSpace, hu, hv, he, hp, hs,
    hd inferInstance inferInstance⟩

/-- Adjoining one isolated point to the connected example. -/
public theorem op5936_of_cohen_tree (h : CohenTreeHypothesis) :
    CompactProfile0011011000100100010000000000 := by
  obtain ⟨X, _, _, _, hc, _, hu, hv, he, hp, hs, _⟩ := op5937_of_cohen_tree h
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦ hv inferInstance
  refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hc, mk_le_aleph0.trans aleph0_le_continuum⟩,
    inferInstance, countablyTightSpace_sum_iff.mpr ⟨hu, sequential_countablyTight⟩,
    fun e ↦ hv (seqCompactSpace_sum_iff.mp e).1,
    hasNontrivialConvergentSequence_sum_iff.mpr (Or.inl he),
    completelyNormalSpace_sum_iff.mpr ⟨hp, inferInstance⟩,
    fun e ↦ hs (hereditarilySeparableSpace_sum_iff.mp e).1, ?_, not_preconnectedSpace_sum⟩
  intro hz
  have := (zeroDimensionalSpace_sum_iff.mp hz).1
  exact not_subsingleton X subsingleton_of_preconnected_totallyDisconnected

/-- A zero-dimensional, separable example with a nonseparable subspace. -/
public theorem op5938_of_cohen_tree (h : CohenTreeHypothesis) :
    CompactProfile0011011000100100010010000000 := by
  obtain ⟨X, _, _, _, hc, hn, -, _, _, _⟩ := op5935 h.1
  have := SuslinParovicenkoZeroDim.compactSpace (h := h.2.1)
  have := SuslinParovicenkoZeroDim.t2Space (h := h.2.1)
  have := SuslinParovicenkoZeroDim.firstCountableTopology (h := h.2.1)
  have := SuslinParovicenkoZeroDim.completelyNormalSpace (h := h.2.1)
  obtain ⟨Z, t, hk, ht, hz, hu, hv, he, hp, hs, hsep, -, -, hd⟩ :=
    wedge_with_branch hc hn SuslinParovicenkoZeroDim.cardinalityAtMostContinuum
      (SuslinParovicenkoZeroDim.not_hereditarilySeparableSpace (h := h.2.1))
  exact ⟨Z, t, hk, ht, hz, hsep SuslinParovicenkoZeroDim.separableSpace, hu, hv, he, hp, hs,
    hd inferInstance SuslinParovicenkoZeroDim.zeroDimensionalSpace⟩

/-- A connected example failing the countable chain condition. -/
public theorem op5869_of_cohen (h : CohenHypothesis) :
    CompactProfile0011000000100100010000000001 := by
  obtain ⟨X, _, _, _, hc, hn, -, _, _, _⟩ := IntervalSplitting.op5934 h
  let D := WithDiscreteTopology ℝ
  let J := Ioc (0 : ℝ) 1
  let Y := OnePoint (D × J)
  have : Nonempty D := ⟨(WithTopology.equiv ℝ ⊥).symm 0⟩
  have : Nonempty J := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  have : LocallyCompactSpace J := isLocallyClosed_Ioc.locallyCompactSpace
  have : FrechetUrysohnSpace (OnePoint D) := FortSpaces.frechetUrysohnSpace
  have : FrechetUrysohnSpace Y := frechetUrysohnSpace_onePoint_prod_Ioc
  have : CompletelyNormalSpace Y := completelyNormalSpace_onePoint_prod_Ioc
  have hy : #Y ≤ 𝔠 := onePoint_cardinalityAtMostContinuum_iff.mpr
    (cardinalityAtMostContinuum_prod ((mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real).le
      ((mk_set_le J).trans_eq mk_real))
  have hd : ¬ Ccc D := by
    intro hD
    refine DiscreteReals.not_countable (countable_univ_iff.mp
      (countable_of_injective_of_countable_image singleton_injective.injOn (hD _ ?_ ?_)))
    · rintro _ ⟨x, -, rfl⟩
      exact ⟨isOpen_discrete _, singleton_nonempty _⟩
    · rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ hne
      exact disjoint_singleton.mpr fun e ↦ hne (e ▸ rfl)
  have hw : ¬ Ccc Y := fun e ↦ hd (ccc_of_continuous_surjective continuous_fst
    Prod.fst_surjective (ccc_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe e))
  obtain ⟨Z, t, hk, ht, hz, hu, hv, he, hp, -, -, hccc, hpc, -⟩ :=
    wedge_with_branch hc hn hy (fun _ ↦ hw (by
      have := hereditarilySeparable_separable (X := Y)
      exact countableChainCondition_of_separableSpace))
  exact ⟨Z, t, hk, ht, hz, fun e ↦ hw (hccc e), hu, hv, he, hp,
    hpc inferInstance preconnectedSpace_onePoint_prod_Ioc⟩

end TopologyByExample.OpenProblems.Resolved
