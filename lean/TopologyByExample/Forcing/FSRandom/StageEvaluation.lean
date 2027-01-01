/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.StageNames
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The order in a random stage extension

The order named by a random stage is inclusion of the effective trees in the
extension. Every pruned tree of positive measure occurs, and the map from indices
to trees belongs to the extension.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) applied the common tree measure
under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Given a specific enumeration `e ∈ M` witnessing `FSRandomStageWith`, the stage relation
evaluates to inclusion of `fsRndEffTree e` and hits every pruned positive-measure tree in `M[K]`. -/
theorem fsRandomStageWith_eval_spec (M : CTM.{u}) {book α F e : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : e ∈ M.carrier)
    (hStage : FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) F e) :
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    ∀ K : Set ZFSet.{u}, ∀ hK : IsGeneric Pα K,
      (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
        ZFSet.pair ξ η ∈ fsEvalRel M.carrier F (genericSet Pα K) ↔
          fsRndEffTree e (genericSet Pα K) ξ ⊆ fsRndEffTree e (genericSet Pα K) η) ∧
      (∀ T ∈ (M.extend Pα hK).carrier, rndIsPrunedTree T → 0 < rndMeas T →
        ∃ ξ ∈ aleph1In M.carrier, fsRndEffTree e (genericSet Pα K) ξ = T) := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαIns
  obtain ⟨_, hFN, heFunc, heSurj, hIff⟩ := hStage
  refine fun K hK => ⟨fun ξ hξ η hη => ?_, fun T hTMK hPr hPos => ?_⟩
  · constructor
    · intro hRel
      obtain ⟨_, _, p, hpF, hpG⟩ := mem_fsEvalRel.mp hRel
      have hpK := (mem_genericSet hK.toIsFilter.subset).mp hpG
      have hpP := hK.toIsFilter.subset hpK
      have hNM : FSNameMem Pα.P Pα.le F p ξ η := fun q hq hqp =>
        ⟨q, hq, Pα.le_refl q hq, p, hpF, hpP, hqp⟩
      exact (fsRndEffSub_iff_forall_generic M hBookM hBookFunc hα2 heFunc hpP hξ hη).mp
        ((hIff p hpP ξ hξ η hη).mp hNM) K hK hpK
    · intro hSub
      obtain ⟨p, hpK, hpSub⟩ :=
        exists_cond_forcing_effSub M hBookM hBookFunc hα2 heM heFunc hξ hη hK hSub
      have hNM := (hIff p (hK.toIsFilter.subset hpK) ξ hξ η hη).mpr hpSub
      exact (fsNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFN
        (hK.toIsFilter.subset hpK) hξ hη).mp hNM K hK hpK
  · obtain ⟨σ, hσM, hσName, hTeq⟩ := hTMK
    obtain ⟨τ, hτFuns, _, hτIff⟩ := ccc_nice_antichain_map M Pα rndBinSeqs_mem hσM hσName
    obtain ⟨hτM, hτFunc⟩ :=
      (TransitiveModel.mem_funsIn rndBinSeqs_mem (antichainsIn_mem Pα)).mp hτFuns
    have hτTN : τ ∈ fsRndTreeNames M.carrier α := by
      refine (TransitiveModel.mem_funsIn rndBinSeqs_mem (cntSubsetsIn_mem Pα.P_mem)).mpr
        ⟨hτM, fun pr hpr => ?_, hτFunc.2⟩
      obtain ⟨s, hs, A, hAAnt, rfl⟩ := ZFSet.mem_prod.mp (hτFunc.1 hpr)
      obtain ⟨hAM, hAA⟩ := (mem_antichainsIn (M := M.carrier) (poset := Pα)).mp hAAnt
      exact ZFSet.pair_mem_prod.mpr
        ⟨hs, (mem_cntSubsetsIn Pα.P_mem).mpr ⟨hAM, hAA.1, hCCCα A hAM hAA⟩⟩
    obtain ⟨ξ, hξ1, hξne, hξτ⟩ := heSurj τ hτTN
    have hApp : apply e ξ = τ := apply_eq_of_mem (isFunction_of_isFunc heFunc) hξτ
    have hEvalEq : fsRndEvalTree τ (genericSet Pα K) = T := ZFSet.ext fun s => by
      rw [mem_fsRndEvalTree]
      constructor
      · rintro ⟨hsB, t, htτ, htG⟩
        exact hTeq.symm ▸ (hτIff s hsB K hK).mpr
          ⟨t, htτ, (mem_genericSet hK.toIsFilter.subset).mp htG⟩
      · intro hsT
        have hsB := hPr.1.1 hsT
        obtain ⟨t, htτ, htK⟩ := (hτIff s hsB K hK).mp (hTeq ▸ hsT)
        exact ⟨hsB, t, htτ, (mem_genericSet hK.toIsFilter.subset).mpr htK⟩
    refine ⟨ξ, hξ1, ?_⟩
    unfold fsRndEffTree
    rw [hApp, hEvalEq]
    simp only [hξne, hPr, hPos, ne_eq, not_false_eq_true, and_self, ↓reduceIte]

/-- Any stage satisfying `FSRandomStage` evaluates to the inclusion preorder on `fsRndEffTree`
and hits every pruned positive-measure binary tree in `M[K]`. -/
theorem fsRandomStage_eval_spec (M : CTM.{u}) {book α F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hStage : FSRandomStage M.carrier α (fsIterLe M.carrier book α) F) :
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    ∃ e ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (fsRndTreeNames M.carrier α) e ∧
      (∀ τ ∈ fsRndTreeNames M.carrier α, ∃ ξ ∈ aleph1In M.carrier, ξ ≠ ∅ ∧ ZFSet.pair ξ τ ∈ e) ∧
      ∀ K : Set ZFSet.{u}, ∀ hK : IsGeneric Pα K,
        (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
          ZFSet.pair ξ η ∈ fsEvalRel M.carrier F (genericSet Pα K) ↔
            fsRndEffTree e (genericSet Pα K) ξ ⊆ fsRndEffTree e (genericSet Pα K) η) ∧
        (∀ T ∈ (M.extend Pα hK).carrier, rndIsPrunedTree T → 0 < rndMeas T →
          ∃ ξ ∈ aleph1In M.carrier, fsRndEffTree e (genericSet Pα K) ξ = T) := by
  obtain ⟨hα, hFN, e, heM, heFunc, heSurj, hIff⟩ := hStage
  exact ⟨e, heM, heFunc, heSurj,
    fsRandomStageWith_eval_spec M hBookM hBookFunc hα2 heM ⟨hα, hFN, heFunc, heSurj, hIff⟩⟩

/-- The effective tree is a definable function of its index, with parameters the
enumeration and the generic filter. -/
theorem definable_fsRndEffTree {e GSet : ZFSet.{u}} (he : e ∈ M) (hG : GSet ∈ M) :
    Definable2 M fun ξ T ↦ T = fsRndEffTree e GSet ξ := by
  have hB := rndBinSeqs_mem (M := M)
  let Good ξ := ξ ≠ ∅ ∧ rndIsPrunedTree (fsRndEvalTree (apply e ξ) GSet) ∧
    0 < rndMeas (fsRndEvalTree (apply e ξ) GSet)
  have hd : Definable1 M Good := by
    unfold Good fsRndEvalTree nameValue
    zfdef [definable_rndIsPrunedTree (M := M), definable_pos_rndMeas (M := M)]
  have heq : Definable2 M fun ξ T ↦
      (Good ξ ∧ T = fsRndEvalTree (apply e ξ) GSet) ∨ (¬Good ξ ∧ T = rndBinSeqs) := by
    unfold fsRndEvalTree nameValue
    zfdef [hd]
  refine heq.of_iff fun ρ _ ↦ ?_
  classical
  change _ ↔ ρ 1 = if Good (ρ 0) then fsRndEvalTree (apply e (ρ 0)) GSet else rndBinSeqs
  by_cases h : Good (ρ 0) <;> simp [h]

/-- Lookup function `Tmap : A → 𝒫^N(2^{<ω})` sending `ξ ↦ fsRndEffTree e GSet ξ` inside any
transitive extension `N ⊇ M`. -/
theorem fsRndEffTree_map_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {α e GSet A : ZFSet.{u}} (hαM : α ∈ M) (heM : e ∈ M)
    (heFunc : ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e) (hGN : GSet ∈ N)
    (hAN : A ∈ N) (hASub : A ⊆ aleph1In M) :
    ∃ Tmap ∈ N, ∀ ξ T, ZFSet.pair ξ T ∈ Tmap ↔ ξ ∈ A ∧ T = fsRndEffTree e GSet ξ := by
  have hB := rndBinSeqs_mem (M := N)
  obtain ⟨F, hF, hf, hs⟩ :=
    exists_selector_of_definable hAN (TransitiveModel.powersetIn_mem hB)
      (definable_fsRndEffTree (hSub heM) hGN) fun ξ hξ ↦
        ⟨_, (TransitiveModel.mem_powersetIn hB).mpr
          ⟨fsRndEffTree_mem_ext hSub hαM heFunc (hASub hξ) hGN,
            (fsRndEffTree_isPrunedTree e GSet ξ).1.1⟩, rfl⟩
  refine ⟨F, hF, fun ξ T ↦ ?_⟩
  constructor
  · intro h
    have hi := (ZFSet.pair_mem_prod.mp (hf.1 h)).1
    exact ⟨hi, ((pair_mem_iff_eq_apply hf hi).mp h).trans (hs _ hi)⟩
  · rintro ⟨hi, rfl⟩
    exact (pair_mem_iff_eq_apply hf hi).mpr (hs _ hi).symm

end TopologyByExample.Forcing
