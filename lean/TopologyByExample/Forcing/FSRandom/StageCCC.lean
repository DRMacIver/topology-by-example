/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.StageEvaluation
import TopologyByExample.Forcing.Random.TreeEstimates

/-!
# The countable chain condition at a random stage

In an antichain, trees have pairwise null intersections. For any fixed positive
lower bound on the measure there can be only finitely many of them. The resulting
ccc preorder with largest element is a valid iterand.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) applied the common tree measure
under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- In any transitive extension `N ⊇ M` containing `GSet`, any set `A ⊆ ω₁^M` in `N` whose
effective trees `fsRndEffTree e GSet ξ` have pairwise zero-measure intersections is countable in
`N`. This simultaneously proves the ccc of every stage poset and productive ccc for `P_α × T`. -/
theorem fsRnd_tree_antichain_countable {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {α e GSet A : ZFSet.{u}} (hαM : α ∈ M) (heM : e ∈ M)
    (heFunc : ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e) (hGN : GSet ∈ N)
    (hAN : A ∈ N) (hASub : A ⊆ aleph1In M)
    (hInterZero : ∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η →
      rndMeas (fsRndEffTree e GSet ξ ∩ fsRndEffTree e GSet η) = 0) :
    IsCountableIn N A := by
  obtain ⟨F, hF, hg⟩ := fsRndEffTree_map_mem_ext hSub hαM heM heFunc hGN hAN hASub
  exact rnd_tree_antichain_countable hAN hF (fsRndEffTree e GSet) hg
    (fun ξ _ ↦ (fsRndEffTree_isPrunedTree e GSet ξ).1)
    (fun ξ _ ↦ fsRndEffTree_posMeas e GSet ξ) hInterZero

/-- Every stage satisfying `FSRandomStage` automatically satisfies `FSStageGood` (`FSIsPreorder ∧
FSIsCCC`). -/
theorem fsRandomStage_implies_stageGood (M : CTM.{u}) {book α F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hStage : FSRandomStage M.carrier α (fsIterLe M.carrier book α) F) :
    FSStageGood M.carrier α (fsIterLe M.carrier book α) F := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have hFN := hStage.2.1
  obtain ⟨e, heM, heFunc, _, hEvalSpec⟩ := fsRandomStage_eval_spec M hBookM hBookFunc hα2 hStage
  have hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F := by
    rw [fsIter_isPreorder_iff M hBookM hBookFunc hαIns hFN]
    intro K hK
    have hRel := (hEvalSpec K hK).1
    refine ⟨fun ξ hξ => (hRel ξ hξ ξ hξ).mpr (fun _ h => h),
      fun ξ hξ => (hRel ξ hξ ∅ (omega_subset_aleph1In ZFSet.omega_zero)).mpr
        (by rw [fsRndEffTree_empty]; exact (fsRndEffTree_isPrunedTree e _ ξ).1.1),
      fun ξ η ζ h1 h2 => ?_⟩
    have hξ := (mem_fsEvalRel.mp h1).1
    have hη := (mem_fsEvalRel.mp h1).2.1
    have hζ := (mem_fsEvalRel.mp h2).2.1
    exact (hRel ξ hξ ζ hζ).mpr (fun s hs =>
      ((hRel η hη ζ hζ).mp h2) (((hRel ξ hξ η hη).mp h1) hs))
  refine ⟨hPre, (fsIter_isCCC_iff M hBookM hBookFunc hαIns hFN hPre
    (fsIter_hasCCC M hBookM hBookFunc α hαIns)).mpr fun K hK => ?_⟩
  let MK := (M.extend Pα hK).carrier
  have : TransitiveModel MK := (M.extend Pα hK).model
  have hSubK : M.carrier ⊆ MK := subset_genericExtension Pα hK.toIsFilter.one_mem
  have hGSetMK : genericSet Pα K ∈ MK := genericSet_mem_genericExtension Pα hK.toIsFilter
  have hRel := (hEvalSpec K hK).1
  have hSurj := (hEvalSpec K hK).2
  intro A hAMK hAnti
  refine fsRnd_tree_antichain_countable hSubK hαM heM heFunc hGSetMK hAMK hAnti.1
    fun ξ hξA η hηA hne => ?_
  by_contra hne0
  have hPos : 0 < rndMeas (fsRndEffTree e (genericSet Pα K) ξ ∩
      fsRndEffTree e (genericSet Pα K) η) :=
    lt_of_le_of_ne (rndMeas_nonneg _) (Ne.symm hne0)
  have hITree : rndIsTree (fsRndEffTree e (genericSet Pα K) ξ ∩
      fsRndEffTree e (genericSet Pα K) η) :=
    rndIsTree_inter (fsRndEffTree_isPrunedTree e _ ξ).1 (fsRndEffTree_isPrunedTree e _ η).1
  let Q := rndPrune (fsRndEffTree e (genericSet Pα K) ξ ∩ fsRndEffTree e (genericSet Pα K) η)
  have hQMK : Q ∈ MK := rndPrune_mem (TransitiveModel.inter_mem
    (fsRndEffTree_mem_ext hSubK hαM heFunc (hAnti.1 hξA) hGSetMK)
    (fsRndEffTree_mem_ext hSubK hαM heFunc (hAnti.1 hηA) hGSetMK))
  have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hITree
    (hPos)
  have hQPos : 0 < rndMeas Q := by
    rw [rndMeas_rndPrune hITree]; exact hPos
  obtain ⟨ζ, hζ1, hζEq⟩ := hSurj Q hQMK hQPr hQPos
  exact hAnti.2 ξ hξA η hηA hne ⟨ζ, hζ1,
    (hRel ζ hζ1 ξ (hAnti.1 hξA)).mpr
      (hζEq ▸ fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1),
    (hRel ζ hζ1 η (hAnti.1 hηA)).mpr
      (hζEq ▸ fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).2)⟩

end TopologyByExample.Forcing
