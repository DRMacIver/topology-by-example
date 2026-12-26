/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactProfiles
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Model
import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Profiles
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
import TopologyByExample.Spaces.LongRay
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CompactParacompactTransfers
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.WedgeSequences

/-!
# A completely normal continuum of uncountable tightness

Wedge the connected branch space with the closed long ray. The latter
has uncountable tightness at its endpoint. The two summands are retracts,
so the wedge has uncountable tightness and fails sequential compactness.
The branch space is Deklan Webster's example for TBE-OP-5934.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Function OnePoint
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved

open CompactHausdorff CompactProfiles Forcing.SmallSplitting

private theorem closed_long_ray_not_countablyTight : ¬ CountablyTightSpace (OnePoint LongRay) := by
  intro h
  have hx : (∞ : OnePoint LongRay) ∈ closure (range OnePoint.some) :=
    OnePoint.denseRange_coe _
  obtain ⟨C, hs, hc, ht⟩ := h.out _ _ hx
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable (hc.preimage OnePoint.coe_injective)
  have hk : IsCompact (Iic b) := Icc_bot (a := b) ▸ isCompact_Icc
  have hsub : C ⊆ OnePoint.some '' Iic b := by
    intro x hC
    obtain ⟨z, rfl⟩ := hs hC
    exact ⟨z, hb hC, rfl⟩
  obtain ⟨z, -, he⟩ := closure_minimal hsub (hk.image continuous_coe).isClosed ht
  exact OnePoint.coe_ne_infty z he

/-- A connected example of uncountable tightness failing the countable chain condition. -/
public theorem op5860_of_cohen (h : CohenHypothesis) :
    CompactProfile0011000000000100010000000001 := by
  obtain ⟨X, _, _, _, hc, hn, -, _, _, _⟩ := IntervalSplitting.op5934 h
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦ hn inferInstance
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  let Y := OnePoint LongRay
  let Z := WedgeAt X Y x ∞
  have hy : #Y ≤ 𝔠 := by
    apply onePoint_cardinalityAtMostContinuum_iff.mpr
    change #(OmegaOne × Ico (0 : ℝ) 1) ≤ 𝔠
    have hw : #OmegaOne ≤ 𝔠 := by
      change #(Ordinal.ToType (Ordinal.omega 1)) ≤ 𝔠
      rw [mk_toType, Ordinal.card_omega]
      exact aleph_one_le_continuum
    exact cardinalityAtMostContinuum_prod hw ((mk_set_le _).trans_eq mk_real)
  have hk : CompactSpace Z := WedgeAt.compactSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  have hr : Surjective (WedgeAt.retractRight : Z → Y) :=
    fun b ↦ ⟨WedgeAt.inr b, WedgeAt.retractRight_inr b⟩
  have := seqCompact_infinite_hasNontrivialConvergentSequence (X := LongRay)
    (not_finite_iff_infinite.mpr inferInstance)
  have : HasNontrivialConvergentSequence Y := onePoint_hasNontrivialConvergentSequence_of_arg
  have hp : CompletelyNormalSpace Y :=
    (Homeomorph.completelyNormalSpace_iff ClosedLongRay.homeomorphWithTop).mpr inferInstance
  exact ⟨Z, inferInstance, hk, (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, inferInstance⟩, (mk_le_of_surjective WedgeAt.surjective_sumElim).trans
      (cardinalityAtMostContinuum_sum_iff.mpr ⟨hc, hy⟩),
    fun e ↦ LongRay.not_countableChainCondition (ccc_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe
      (ccc_of_continuous_surjective WedgeAt.continuous_retractRight hr e)),
    fun _ ↦ closed_long_ray_not_countablyTight
      (countablyTightSpace_of_continuous_surjective_compact_t2 WedgeAt.continuous_retractRight hr),
    fun h ↦ hn (WedgeAt.seqCompactSpace_iff.mp h).1,
    WedgeAt.hasNontrivialConvergentSequence_of_right,
    (WedgeAt.completelyNormalSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, hp⟩,
    WedgeAt.preconnectedSpace_iff.mpr ⟨inferInstance,
      compactSpace_or_preconnectedSpace_onePoint.resolve_left LongRay.not_compactSpace⟩⟩

end TopologyByExample.OpenProblems.Resolved
