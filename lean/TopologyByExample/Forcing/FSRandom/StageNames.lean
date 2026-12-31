/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.Stage
public import TopologyByExample.Forcing.FSRandom.TreeSpec
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Definability.Choice

/-!
# Enumerating the tree names at a random stage

Under CH the countable sets of conditions at a stage below `ω₂` have size at most
`ℵ₁` as a family. A countable sequence of them names a tree, so the tree names can
be enumerated by `ω₁`. Assign indices at successors to leave zero free. With this
table the order on effective trees has a nice name because the iteration is ccc.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) revised the enumeration using ground-model
selection under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under `CHIn M`, for every `α ∈ ω₂^M`, there exists a surjection
`e : ω₁^M → fsRndTreeNames M α` in `M` hitting every tree name at a non-empty ordinal `ξ ≠ ∅`. -/
theorem exists_surj_fsRndTreeNames_of_ch (hCH : CHIn M) {α : ZFSet.{u}} (hα2 : α ∈ aleph2In M) :
    ∃ e ∈ M, ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e ∧
      ∀ τ ∈ fsRndTreeNames M α, ∃ ξ ∈ aleph1In M, ξ ≠ ∅ ∧ ZFSet.pair ξ τ ∈ e := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hαM := TransitiveModel.trans aleph2In_mem hα2
  have hPM := fsDomain_mem (M := M) hαM
  have hCntM := cntSubsetsIn_mem hPM
  have hTNM := fsRndTreeNames_mem (M := M) hαM
  have hTNInj1 : HasInjectionIn M (fsRndTreeNames M α) (aleph1In M) := by
    have h1 := hasInjectionIn_funsIn_of_codomain hB hCntM h1M
      (hasInjectionIn_cntSubsets_fsDomain_aleph1 hCH hα2)
    have h2 := hasInjectionIn_funsIn_of_domain_inj hB hW h1M
      (omega_subset_aleph1In ZFSet.omega_zero) isCountableIn_rndBinSeqs
    exact hasInjectionIn_trans hTNM (TransitiveModel.funsIn_mem hB h1M) h1M h1
      (hasInjectionIn_trans (TransitiveModel.funsIn_mem hB h1M)
        (TransitiveModel.funsIn_mem hW h1M) h1M h2
        (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH))
  let τ₀ := ZFSet.prod rndBinSeqs.{u} {(∅ : ZFSet.{u})}
  have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M α) :=
    (mem_cntSubsetsIn hPM).mpr ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _,
      isCountableIn_of_isFiniteIn (TransitiveModel.empty_mem M) isFiniteIn_empty⟩
  have hτ₀TN : τ₀ ∈ fsRndTreeNames M α :=
    (TransitiveModel.mem_funsIn hB hCntM).mpr ⟨TransitiveModel.prod_mem hB
      (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)),
      fun z hz => by
        obtain ⟨s, hs, S, hS, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.mem_singleton.mp hS ▸ h0Cnt⟩,
      fun s hs => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.mem_singleton.mpr rfl⟩,
        fun S hS => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hS).2⟩⟩
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hTNM h1M hτ₀TN hTNInj1
  let R (ξ τ : ZFSet.{u}) := ∀ η ∈ aleph1In M, ξ = insert η η → apply e η = τ
  have hd : Definable2 M R := by zfdef
  have hall (ξ) (_ : ξ ∈ aleph1In M) : ∃ τ ∈ fsRndTreeNames M α, R ξ τ := by
    by_cases h : ∃ η ∈ aleph1In M, ξ = insert η η
    · obtain ⟨η, hη, rfl⟩ := h
      exact ⟨_, apply_mem_codomain hef hη, fun ζ _ hζ ↦ by rw [← insert_self_inj hζ]⟩
    · exact ⟨τ₀, hτ₀TN, fun η hη hξη ↦ (h ⟨η, hη, hξη⟩).elim⟩
  obtain ⟨f, hf, hff, hs⟩ := exists_selector_of_definable h1M hTNM hd hall
  refine ⟨f, hf, hff, fun τ hτ ↦ ?_⟩
  obtain ⟨η, hη, hητ⟩ := hes τ hτ
  have hξ := succ_mem_aleph1 hη
  refine ⟨_, hξ, fun h ↦ ZFSet.notMem_empty η (h ▸ ZFSet.mem_insert η η), ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hef) hητ, hs _ hξ _ hη rfl]
  exact pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hξ)

/-- Helper: if `fsRndEffTree e K ξ ⊆ fsRndEffTree e K η` in `M[K]`, then some `p ∈ K` satisfies
`fsRndEffSub M α (fsIterLe M book α) e p ξ η`. -/
theorem exists_cond_forcing_effSub (M : CTM.{u}) {book α e ξ η : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : e ∈ M.carrier)
    (heFunc : ZFSet.IsFunc (aleph1In M.carrier) (fsRndTreeNames M.carrier α) e)
    (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K)
    (hSub : fsRndEffTree e (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K) ξ ⊆
      fsRndEffTree e (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K) η) :
    ∃ p ∈ K, fsRndEffSub M.carrier α (fsIterLe M.carrier book α) e p ξ η := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hP := Pα.P_mem
  have hl := Pα.le_mem
  have hξM := TransitiveModel.trans h1M hξ
  have hηM := TransitiveModel.trans h1M hη
  have hmem : Definable3 M.carrier (fsRndEffMem M.carrier α Pα.le e) :=
    definable_fsRndEffMem (.const hαM) (.const hl) (.const heM) (.var 0) (.var 1) (.var 2)
  have hd : Definable1 M.carrier fun q ↦
      ∀ s ∈ rndBinSeqs, fsRndEffMem M.carrier α Pα.le e q ξ s →
        ∃ u ∈ Pα.P, Pα.Le u q ∧ fsRndEffMem M.carrier α Pα.le e u η s := by
    unfold ForcingPoset.Le
    zfdef [hmem]
  obtain ⟨p, hp, h⟩ := hK.exists_forall_below hd fun q hq s hs hqs ↦ by
    have hsξ := (fsRndEffMem_iff_forall_generic M hBookM hBookFunc hα2 heFunc
      (hK.subset hq) hξ hs).mp hqs K hK hq
    obtain ⟨u, hu, huq, hus⟩ :=
      exists_cond_forcing_effMem M hBookM hBookFunc hα2 heFunc hη hK hq (hSub hsξ)
    exact ⟨u, hK.subset hu, huq, hus⟩
  refine ⟨p, hp, fun s hs q hq hqp hqs v hv hvq ↦ ?_⟩
  obtain ⟨u, hu, huv, hus⟩ := h v hv (Pα.le_trans hvq hqp) s hs fun w hw hwv ↦
    hqs w hw (Pα.le_trans hwv hvq)
  obtain ⟨r, hr, hru, hCase⟩ := hus u hu (Pα.le_refl u hu)
  exact ⟨r, hr, Pα.le_trans hru huv, hCase⟩

/-- At any stage `α ∈ ω₂^M` of ANY `fsIterPoset` over `M ⊨ CH`, there exists
`F ∈ fsNicePreorders M` satisfying `FSRandomStage M α (fsIterLe M book α) F`. -/
theorem exists_fsRandomStage_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) :
    ∃ F ∈ fsNicePreorders M.carrier,
      FSRandomStage M.carrier α (fsIterLe M.carrier book α) F := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  have h11M : ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∈ M.carrier :=
    TransitiveModel.prod_mem h1M h1M
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαIns
  obtain ⟨e, heM, heFunc, heSurj⟩ := exists_surj_fsRndTreeNames_of_ch hCH hα2
  -- Build `Pα`-name `τ_R = { (check Pα.one (ξ, η), p) | ξ, η ∈ ω₁^M, p ∈ Pα.P, fsRndEffSub p ξ η }`
  let CSet := dom (check Pα.one (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)))
  have hCheckDef : Definable2 M.carrier (fun u y => y = check Pα.one u) :=
    definable2_check Pα.one_mem
  have hCSetM : CSet ∈ M.carrier := dom_mem (check_mem Pα.one_mem h11M)
  let τR := ZFSet.sep (fun z => ∃ c ∈ CSet, ∃ p ∈ Pα.P, z = ZFSet.pair c p ∧
      ∃ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier,
        c = check Pα.one (ZFSet.pair ξ η) ∧ fsRndEffSub M.carrier α Pα.le e p ξ η)
    (ZFSet.prod CSet Pα.P)
  have hτRM : τR ∈ M.carrier := by
    have hP := Pα.P_mem
    have hsub : Definable3 M.carrier (fsRndEffSub M.carrier α Pα.le e) :=
      definable_fsRndEffSub (.const hαM) (.const Pα.le_mem) (.const heM) (.var 0) (.var 1) (.var 2)
    exact TransitiveModel.sep_mem_of_definable (by zfdef [hsub, hCheckDef])
      (TransitiveModel.prod_mem hCSetM hP)
  have hτRName : IsName Pα.P τR := isName_iff.mpr fun z hz => by
    obtain ⟨_, _, _, p, hp, rfl, ξ, _, η, _, rfl, _⟩ := ZFSet.mem_sep.mp hz
    exact ⟨check Pα.one (ZFSet.pair ξ η), p, rfl, hp, isName_check Pα.one_mem_P _⟩
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M Pα h11M hτRM hτRName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn h11M (antichainsIn_mem Pα)).mp hFFuns
  have hFN : F ∈ fsNicePreorders M.carrier := by
    refine (TransitiveModel.mem_funsIn h11M (cntSubsetsIn_mem hP2M)).mpr ⟨hFM, fun pr hpr => ?_,
      hFFunc.2⟩
    obtain ⟨u, hu, A, hAAnt, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hpr)
    obtain ⟨hAM, hAA⟩ := (mem_antichainsIn (M := M.carrier) (poset := Pα)).mp hAAnt
    exact ZFSet.pair_mem_prod.mpr ⟨hu, (mem_cntSubsetsIn hP2M).mpr
      ⟨hAM, fun t ht => fsDomain_mono hαM h2M hαSub (hAA.1 ht), hCCCα A hAM hAA⟩⟩
  have hValIff : ∀ K : Set ZFSet.{u}, IsGeneric Pα K → ∀ ξ ∈ aleph1In M.carrier,
      ∀ η ∈ aleph1In M.carrier,
      ZFSet.pair ξ η ∈ val K τR ↔
        fsRndEffTree e (genericSet Pα K) ξ ⊆ fsRndEffTree e (genericSet Pα K) η := by
    intro K hK ξ hξ η hη
    constructor
    · intro hIn
      obtain ⟨c, p, hcp, hpK, hValEq⟩ := mem_val.mp hIn
      obtain ⟨_, _, _, _, _, hEq, ξ', hξ', η', hη', hchk, hsub⟩ := ZFSet.mem_sep.mp hcp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rw [hchk, val_check hK.toIsFilter.one_mem] at hValEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hValEq
      exact (fsRndEffSub_iff_forall_generic M hBookM hBookFunc hα2 heFunc
        (hK.toIsFilter.subset hpK) hξ hη).mp hsub K hK hpK
    · intro hSub
      obtain ⟨p, hpK, hpSub⟩ :=
        exists_cond_forcing_effSub M hBookM hBookFunc hα2 heM heFunc hξ hη hK hSub
      refine mem_val.mpr ⟨check Pα.one (ZFSet.pair ξ η), p, ?_, hpK,
        val_check hK.toIsFilter.one_mem _⟩
      have hcMem : check Pα.one (ZFSet.pair ξ η) ∈ CSet :=
        mem_dom.mpr ⟨Pα.one, mem_check.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, rfl⟩⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hcMem, hK.toIsFilter.subset hpK⟩,
        _, hcMem, p, hK.toIsFilter.subset hpK, rfl, ξ, hξ, η, hη, rfl, hpSub⟩
  refine ⟨F, hFN, hα2, hFN, e, heM, heFunc, heSurj, fun p hp ξ hξ η hη => ?_⟩
  have hSubIff := fsRndEffSub_iff_forall_generic M hBookM hBookFunc hα2 heFunc hp hξ hη
  dsimp only at hSubIff
  rw [fsNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFN hp hξ hη, hSubIff]
  refine forall_congr' fun K => imp_congr_right fun hK => imp_congr_right fun _ => ?_
  rw [mem_fsEvalRel]
  have hF := hFIff (ZFSet.pair ξ η) (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩) K hK
  rw [hValIff K hK ξ hξ η hη] at hF
  exact ⟨fun ⟨_, _, t, htF, htG⟩ => hF.mpr ⟨t, htF, (mem_genericSet hK.toIsFilter.subset).mp htG⟩,
    fun hSub => let ⟨t, htF, htK⟩ := hF.mp hSub
      ⟨hξ, hη, t, htF, (mem_genericSet hK.toIsFilter.subset).mpr htK⟩⟩

end TopologyByExample.Forcing
