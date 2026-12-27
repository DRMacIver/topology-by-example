/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Axioms.HechlerBounding
public import TopologyByExample.Forcing.Boolean.Product.Extension
public import TopologyByExample.Forcing.Examples.NSVGammaNModel
public import TopologyByExample.Forcing.Extension.ProductComm
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
public import TopologyByExample.Forcing.NSVTower.CentredSentence
public import TopologyByExample.Forcing.Souslin.ProductCCC

/-!
# A model with a Souslin tree and an NSV tower

A countable transitive model of Martin's axiom for `σ`-centred posets with a binary Souslin tree
and a tower whose posets are `σ`-centred.

This file was written by Gemini (Google's AI model) and revised by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section NSVProdPreservesBinarySouslinTree

/-- Step 2 Souslin Tree Preservation (`nsvProdPoset`): After adding a single Cohen real `c` over
`M₀` (carrying an increasing `ω₁`-tower `B` and a normal binary Souslin tree `T₀`), forcing with
the finite-support NSV product `Q = nsvProdPoset M₀ M₁` preserves `T₀` as a normal binary Souslin
tree in `M₂ = M₁[H]`. -/
theorem nsvProdPoset_preserves_binarySouslinTree (M₀ : CTM.{u})
    {B T₀ : ZFSet.{u}} (hBM : B ∈ M₀.carrier) (hB : IsIncOmega1TowerIn M₀.carrier B)
    (hT₀M : T₀ ∈ M₀.carrier) (hST₀ : IsBinarySouslinTreeIn M₀.carrier T₀)
    {Gc : Set ZFSet.{u}}
    (hGc : IsGeneric (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) Gc)
    {H : Set ZFSet.{u}}
    (hH : IsGeneric (nsvProdPoset M₀.carrier
      (M₀.extend (cohenPoset M₀.carrier (zfNat 1)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) hGc).carrier
      (subset_genericExtension _ hGc.one_mem) hBM (cohenReal1_mem M₀ hGc)) H) :
    IsBinarySouslinTreeIn
      ((M₀.extend (cohenPoset M₀.carrier (zfNat 1)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) hGc).extend
        (nsvProdPoset M₀.carrier
          (M₀.extend (cohenPoset M₀.carrier (zfNat 1)
            (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) hGc).carrier
          (subset_genericExtension _ hGc.one_mem) hBM (cohenReal1_mem M₀ hGc)) hH).carrier T₀ := by
  have : TransitiveModel M₀.carrier := M₀.model
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset_c := cohenPoset M₀.carrier (zfNat 1) h1NatM
  let M₁ := M₀.extend poset_c hGc
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension poset_c hGc.one_mem
  have hST₁ : IsBinarySouslinTreeIn M₁.carrier T₀ :=
    cohenPoset_one_preserves_binarySouslinTree M₀ hT₀M hST₀ hGc
  have hT₀M₁ : T₀ ∈ M₁.carrier := hSub01 hT₀M
  let c := cohenReal1 M₀ hGc
  have hcM₁ : c ∈ M₁.carrier := cohenReal1_mem M₀ hGc
  let Q := nsvProdPoset M₀.carrier M₁.carrier hSub01 hBM hcM₁
  let Tpos₀ := b3SouslinTreePoset T₀ hT₀M hST₀
  let Tpos₁ := b3SouslinTreePoset T₀ hT₀M₁ hST₁
  have hProdCCC : HasCCC M₁.carrier (b3ProdPoset Q Tpos₁) := by
    refine prod_ccc_of_generic_ccc_for_souslin M₁ Q hT₀M₁ hST₁ fun G_T hG_T U hUM hUSub hUAnti => ?_
    obtain ⟨hG_T₀, hComm⟩ := prod_generic_comm M₀ poset_c Tpos₀ hGc Tpos₁ rfl rfl rfl hG_T
    let M₀' := M₀.extend Tpos₀ hG_T₀
    have : TransitiveModel M₀'.carrier := M₀'.model
    have hSub0' : M₀.carrier ⊆ M₀'.carrier := subset_genericExtension Tpos₀ hG_T₀.one_mem
    have h1NatM' : zfNat.{u} 1 ∈ M₀'.carrier :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
    let poset_c' := cohenPoset M₀'.carrier (zfNat 1) h1NatM'
    obtain ⟨hPcP, hPcLe, hPcOne⟩ := cohenPoset_one_eq_of_subset hSub0'
    obtain ⟨hGc', hExtEq⟩ := hComm poset_c' hPcP.symm hPcLe.symm hPcOne.symm
    let M₂' := M₀'.extend poset_c' hGc'
    have : TransitiveModel M₂'.carrier := M₂'.model
    have hSub0'2' : M₀'.carrier ⊆ M₂'.carrier := subset_genericExtension poset_c' hGc'.one_mem
    have h1Eq0' : aleph1In M₀'.carrier = aleph1In M₀.carrier :=
      ccc_aleph1In_eq M₀ Tpos₀ (b3SouslinTreePoset_hasCCC T₀ hT₀M hST₀) hG_T₀
    have hBTower' : IsIncOmega1TowerIn M₀'.carrier B := by
      refine ⟨⟨fun pr hpr => ?_, fun α hα => hB.1.2 α (h1Eq0' ▸ hα)⟩,
        fun α hα => hB.2.1 α (h1Eq0' ▸ hα),
        fun α hα β hβ => hB.2.2 α (h1Eq0' ▸ hα) β (h1Eq0' ▸ hβ)⟩
      obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hB.1.1 hpr)
      obtain ⟨haM₀, haSub⟩ :=
        (TransitiveModel.mem_powersetIn (M := M₀.carrier) TransitiveModel.omega_mem).mp ha
      exact ZFSet.pair_mem_prod.mpr ⟨h1Eq0'.symm ▸ hα,
        (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr ⟨hSub0' haM₀, haSub⟩⟩
    have hcEq : cohenReal1 M₀' hGc' = c := by
      ext n; rw [mem_cohenReal1_iff M₀' hGc', mem_cohenReal1_iff M₀ hGc]
    let Q' := nsvProdPoset M₀'.carrier M₂'.carrier hSub0'2' (hSub0' hBM) (cohenReal1_mem M₀' hGc')
    have hQ'CCC : HasCCC M₂'.carrier Q' :=
      nsvProdPoset_hasCCC M₀' (hSub0' hBM) hBTower' hGc'
    -- `Q.P ⊆ Q'.P` and compatibility matches!
    have hPSub : Q.P ⊆ Q'.P := by
      intro q hq
      obtain ⟨hqRaw, hqBad⟩ := mem_nsvProdP.mp hq
      refine mem_nsvProdP.mpr ⟨?_, hcEq.symm ▸ hqBad⟩
      obtain ⟨hqFin, hqTr⟩ := mem_nsvProdRaw.mp hqRaw
      have hClubsSub : clubsIn M₀.carrier ⊆ clubsIn M₀'.carrier := fun C hC => by
        obtain ⟨hCM₀, hC1, hC2, hC3⟩ := mem_clubsIn.mp hC
        exact mem_clubsIn.mpr ⟨hSub0' hCM₀, h1Eq0'.symm ▸ hC1,
          fun α hα => hC2 α (h1Eq0' ▸ hα), fun α hα => hC3 α (h1Eq0' ▸ hα)⟩
      have hIdxSub : nsvProdIdx M₀.carrier ⊆ nsvProdIdx M₀'.carrier := fun i hi => by
        obtain ⟨C, hC, n, hn, rfl⟩ := ZFSet.mem_prod.mp hi
        exact ZFSet.pair_mem_prod.mpr ⟨hClubsSub hC, hn⟩
      have hAllTrEq : nsvAllTriples M₀.carrier = nsvAllTriples M₀'.carrier := by
        unfold nsvAllTriples; rw [h1Eq0']
      have hAllCondEq : nsvAllConds M₀.carrier = nsvAllConds M₀'.carrier := by
        unfold nsvAllConds
        rw [hAllTrEq, nsvFinSubsetsIn_eq_of_subset hSub0' (hAllTrEq.symm ▸ nsvAllTriples_mem)]
      obtain ⟨hqM₀, hqSub, hqFn, hqDomFin⟩ :=
        (mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp hqFin
      have hqDomFin' : IsFiniteIn M₀'.carrier (dom q) := by
        have hMem : dom q ∈ nsvFinSubsetsIn M₀.carrier (nsvProdIdx M₀.carrier) :=
          (mem_nsvFinSubsetsIn nsvProdIdx_mem).mpr
            ⟨dom_mem hqM₀, fun i hi => let ⟨y, hy⟩ := mem_dom.mp hi
              (ZFSet.pair_mem_prod.mp (hqSub hy)).1, hqDomFin⟩
        rw [← nsvFinSubsetsIn_eq_of_subset hSub0' nsvProdIdx_mem] at hMem
        exact ((mem_nsvFinSubsetsIn (hSub0' nsvProdIdx_mem)).mp hMem).2.2
      refine mem_nsvProdRaw.mpr ⟨(mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mpr
        ⟨hSub0' hqM₀, fun pr hpr => by
          obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hqSub hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hIdxSub hi, hAllCondEq ▸ hv⟩,
         hqFn, hqDomFin'⟩, fun i hi C n hEq F₀ F₁ hpr => ?_⟩
      have hTrEq : nsvTriplesIn M₀'.carrier C = nsvTriplesIn M₀.carrier C := by
        unfold nsvTriplesIn; rw [h1Eq0']
      rw [hTrEq]; exact hqTr i hi C n hEq F₀ F₁ hpr
    have hUAnti' : Q'.IsAntichain U := by
      refine ⟨fun q hq => hPSub (hUSub hq), fun q₁ hq₁ q₂ hq₂ hne hComp => ?_⟩
      have hCross : ∀ n ∈ nsvCrossBad B q₁ q₂, n ∉ c := by
        rw [← hcEq]
        exact (nsvProdPoset_compat_iff hSub0'2' (hSub0' hBM) (cohenReal1_mem M₀' hGc')
          (hPSub (hUSub hq₁)) (hPSub (hUSub hq₂))).mp hComp
      exact hUAnti q₁ hq₁ q₂ hq₂ hne
        ((nsvProdPoset_compat_iff hSub01 hBM hcM₁ (hUSub hq₁) (hUSub hq₂)).mpr hCross)
    have hUCnt' : IsCountableIn M₂'.carrier U := hQ'CCC U (hExtEq ▸ hUM) hUAnti'
    -- Transfer `IsCountableIn` across `hExtEq : (M₁.extend Tpos₁ hG_T).carrier = M₂'.carrier`!
    obtain ⟨f, hfM₂', hfFunc, hfInj⟩ := hUCnt'
    exact ⟨f, hExtEq.symm ▸ hfM₂', hfFunc, hfInj⟩
  exact b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M₁ Q hT₀M₁ hST₁ hProdCCC hH

end NSVProdPreservesBinarySouslinTree

/-! ## Model 6b (`ST + MA(σ-centred) + ¬CH + ExistsSigmaCentredNSVTower`) -/

section Model6bNSV

/-- Model 6b (`ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂ + 2^{ℵ₁} = 𝔠 + ExistsSigmaCentredNSVTower`):
there exists a countable transitive model `M₆b` of ZFC simultaneously satisfying:
* a normal binary Souslin tree (`ExistsBinarySouslinTreeIn`),
* full `MA(σ-centred)` (`MartinAxiomSigmaCentredIn`),
* `¬ CH`, `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`,
* `𝔭 = 𝔠`, `𝔱 = 𝔠`, `¬ MA(ℵ₁)`,
* an increasing `ω₁`-tower whose NSV club posets `P(A, C)` are all `σ`-centred
  (`ExistsSigmaCentredNSVTowerIn`, hence also `ExistsNSVTowerIn`).

Constructed in three ccc forcing steps over `M₀ = L ⊨ GCH + ⋄`:
1. Add one Cohen real `c` via `Add(ω, 1)`, preserving `T₀` and `2^{ℵ₁} = ℵ₂`.
2. Force with the finite-support NSV product `Q = nsvProdPoset M₀ M₁`, which preserves `T₀`
   (`nsvProdPoset_preserves_binarySouslinTree`), preserves `2^{ℵ₁} = ℵ₂`, and makes every
   ground-model club poset `nsvPoset M₁ A C₀` `σ`-centred.
3. Force with the length-`ω₂` finite-support iteration of `σ`-centred posets of size `≤ ℵ₁` over
   `M₂`, which preserves `T₀` (`fsIter_sigmaCentred_preserves_binarySouslinTree`), forces
   `MA(σ-centred) + ¬CH + 𝔠 = ℵ₂ + 2^{ℵ₁} = 𝔠`, and keeps every club poset `nsvPoset M₆b A C`
   `σ`-centred via `ccc_club_contains_ground_club` and
   `nsvPoset_isSigmaCentredIn_of_separating_seq`. -/
theorem exists_ctm_model6b_st_ma_sigma_centred_nsv :
    ∃ M₆b : CTM.{u},
      ExistsBinarySouslinTreeIn M₆b.carrier ∧
      MartinAxiomSigmaCentredIn M₆b.carrier ∧
      ¬ CHIn M₆b.carrier ∧
      ContinuumEqAleph2In M₆b.carrier ∧
      PowerAleph1EqContinuumIn M₆b.carrier ∧
      ExistsSigmaCentredNSVTowerIn M₆b.carrier := by
  -- Step 0: Constructible ground model `M₀ ⊨ GCH + ⋄` carrying `B` (tower) and `T₀` (Souslin tree).
  obtain ⟨M₀, _, hGCH₀, hDiam₀⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  obtain ⟨B, hBM₀, hBTower₀⟩ := exists_incOmega1Tower_of_ch (gchIn_implies_chIn hGCH₀)
  obtain ⟨T₀, hT₀M₀, hST₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hDiam₀.2
  -- Step 1: Add one Cohen real `c` to obtain `M₁ = M₀[c]`.
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset_c := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have hCCC_c : HasCCC M₀.carrier poset_c := cohenPoset_hasCCC h1NatM
  have hcCnt : IsCountableIn M₀.carrier poset_c.P := by
    have h2NatM : zfNat.{u} 2 ∈ M₀.carrier :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
    have hDomP : ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2) ∈ M₀.carrier :=
      TransitiveModel.prod_mem (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem) h2NatM
    have hProd : IsCountableIn M₀.carrier
        (ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2)) :=
      isCountableIn_prod (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem) h2NatM
        (isCountableIn_prod h1NatM TransitiveModel.omega_mem
          (hasInjectionIn_of_subset h1NatM (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 1)))
          (hasInjectionIn_of_subset TransitiveModel.omega_mem fun _ h => h))
        (hasInjectionIn_of_subset h2NatM (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)))
    refine isCountableIn_of_subset poset_c.P_mem (nsvFinSubsetsIn_mem hDomP) (fun p hp => ?_)
      (isCountableIn_nsvFinSubsetsIn hDomP hProd)
    obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P h1NatM).mp hp
    exact (mem_nsvFinSubsetsIn hDomP).mpr
      ⟨hpM, hpSub, isFiniteIn_of_isFunction_dom_finite hpM hpFn hpFin⟩
  have hcInj : HasInjectionIn M₀.carrier poset_c.P (aleph2In M₀.carrier) :=
    hasInjectionIn_trans poset_c.P_mem TransitiveModel.omega_mem aleph2In_mem hcCnt
      (hasInjectionIn_of_subset TransitiveModel.omega_mem (omega_subset_alephNatIn 2))
  obtain ⟨Gc, hGc, _⟩ := exists_generic M₀ poset_c poset_c.one_mem_P
  let M₁ := M₀.extend poset_c hGc
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension poset_c hGc.one_mem
  have h1Eq01 : aleph1In M₁.carrier = aleph1In M₀.carrier :=
    ccc_aleph1In_eq M₀ poset_c hCCC_c hGc
  have h2Eq01 : aleph2In M₁.carrier = aleph2In M₀.carrier :=
    ccc_aleph2In_eq M₀ poset_c hCCC_c hGc
  have hPow1To2_1 : HasInjectionIn M₁.carrier
      (TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier)) (aleph2In M₁.carrier) :=
    (ccc_aleph2_poset_cardinal_bounds M₀ poset_c hCCC_c hcInj hGCH₀ hGc).2.1
  obtain ⟨A, hAM₁, hATower₁, hAEq⟩ := exists_cohen_intersected_tower M₀ hBM₀ hBTower₀ hGc
  let c := cohenReal1 M₀ hGc
  have hcM₁ : c ∈ M₁.carrier := cohenReal1_mem M₀ hGc
  have hcSub : c ⊆ ZFSet.omega := fun n hn => ((mem_cohenReal1_iff M₀ hGc).mp hn).1
  -- Step 2: Force with `Q = nsvProdPoset M₀ M₁`, preserving `T₀` and `2^{ℵ₁} = ℵ₂`.
  let Q := nsvProdPoset M₀.carrier M₁.carrier hSub01 hBM₀ hcM₁
  have hCCC_Q : HasCCC M₁.carrier Q := nsvProdPoset_hasCCC M₀ hBM₀ hBTower₀ hGc
  have hQInj : HasInjectionIn M₁.carrier Q.P (aleph2In M₁.carrier) :=
    hasInjectionIn_nsvProdPoset_aleph2 hSub01 hGCH₀ h2Eq01 hBM₀ hcM₁
  obtain ⟨H, hH, _⟩ := exists_generic M₁ Q Q.one_mem_P
  let M₂ := M₁.extend Q hH
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension Q hH.one_mem
  have h1Eq12 : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ Q hCCC_Q hH
  have hST₂ : IsBinarySouslinTreeIn M₂.carrier T₀ :=
    nsvProdPoset_preserves_binarySouslinTree M₀ hBM₀ hBTower₀ hT₀M₀ hST₀ hGc hH
  have hPow1To2_2 : HasInjectionIn M₂.carrier
      (TransitiveModel.powersetIn M₂.carrier (aleph1In M₂.carrier)) (aleph2In M₂.carrier) :=
    (ccc_aleph2_poset_pow1To2_of_pow1To2 M₁ Q hCCC_Q hQInj hPow1To2_1 hH).2
  -- Step 3: Length-`ω₂` FS iteration of `σ`-centred posets of size `≤ ℵ₁` over `M₂`.
  obtain ⟨book, hBookM, hBookFunc, hBookSC, hBookHit⟩ :=
    b3_exists_sigmaCentred_book (M := M₂.carrier) hPow1To2_2
  let P₂ := fsIterPoset M₂.carrier book hBookM hBookFunc (aleph2In M₂.carrier)
    (ZFSet.mem_insert _ _)
  have hCCC₂ : HasCCC M₂.carrier P₂ :=
    fsIter_hasCCC M₂ hBookM hBookFunc (aleph2In M₂.carrier) (ZFSet.mem_insert _ _)
  have hP₂Inj : HasInjectionIn M₂.carrier P₂.P (aleph2In M₂.carrier) :=
    hasInjectionIn_fsDomain_aleph2 (M := M₂.carrier)
  obtain ⟨K, hK, _⟩ := exists_generic M₂ P₂ P₂.one_mem_P
  let M₆b := M₂.extend P₂ hK
  have : TransitiveModel M₆b.carrier := M₆b.model
  have hSub26 : M₂.carrier ⊆ M₆b.carrier := subset_genericExtension P₂ hK.one_mem
  have h1Eq26 : aleph1In M₆b.carrier = aleph1In M₂.carrier := ccc_aleph1In_eq M₂ P₂ hCCC₂ hK
  obtain ⟨hPowWTo2, hPow1To2⟩ :=
    ccc_aleph2_poset_pow1To2_of_pow1To2 M₂ P₂ hCCC₂ hP₂Inj hPow1To2_2 hK
  -- Verify all Model 6b properties!
  have hST : ExistsBinarySouslinTreeIn M₆b.carrier :=
    ⟨T₀, hSub26 (hSub12 (hSub01 hT₀M₀)),
      fsIter_sigmaCentred_preserves_binarySouslinTree M₂ hBookM hBookFunc
        (fun β hβ2 hGood Gβ hGβ => (b3_fsIter_isSigmaCentred_iff M₂ hBookM hBookFunc
          (ZFSet.mem_insert_of_mem _ hβ2) (apply_mem_codomain hBookFunc hβ2) hGood.1).mp
          (hBookSC β hβ2 hGood) Gβ hGβ)
        (ZFSet.mem_insert _ _) hK (hSub12 (hSub01 hT₀M₀)) hST₂⟩
  have hMA1SC : b3MAaleph1SigmaCentred M₆b.carrier :=
    b3_fsIter_satisfies_MA_aleph1_sigmaCentred M₂ hBookM hBookFunc hBookHit hK
  have hNotCH : ¬ CHIn M₆b.carrier := m6b_ma_aleph1_sigmaCentred_implies_not_chIn hMA1SC
  have h2ToPowW : HasInjectionIn M₆b.carrier (aleph2In M₆b.carrier)
      (TransitiveModel.powersetIn M₆b.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  have hC2 : ContinuumEqAleph2In M₆b.carrier := ⟨h2ToPowW, hPowWTo2⟩
  have hMASC : MartinAxiomSigmaCentredIn M₆b.carrier :=
    b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMA1SC hC2
  have hP1 : PowerAleph1EqContinuumIn M₆b.carrier :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1To2 h2ToPowW
  have hSub16 : M₁.carrier ⊆ M₆b.carrier := fun _ hx => hSub26 (hSub12 hx)
  have h1Eq16 : aleph1In M₆b.carrier = aleph1In M₁.carrier := h1Eq26.trans h1Eq12
  have hAM₆ : A ∈ M₆b.carrier := hSub16 hAM₁
  have hATower₆ : IsIncOmega1TowerIn M₆b.carrier A := by
    refine ⟨⟨fun pr hpr => ?_, fun α hα => hATower₁.1.2 α (h1Eq16 ▸ hα)⟩,
      fun α hα => hATower₁.2.1 α (h1Eq16 ▸ hα),
      fun α hα β hβ => hATower₁.2.2 α (h1Eq16 ▸ hα) β (h1Eq16 ▸ hβ)⟩
    obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hATower₁.1.1 hpr)
    obtain ⟨haM₁, haSub⟩ :=
      (TransitiveModel.mem_powersetIn (M := M₁.carrier) TransitiveModel.omega_mem).mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨h1Eq16.symm ▸ hα,
      (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr ⟨hSub16 haM₁, haSub⟩⟩
  have hNSVSC : ExistsSigmaCentredNSVTowerIn M₆b.carrier := by
    refine ⟨A, hAM₆, hATower₆, fun C hCM₆ hClub₆ => ?_⟩
    obtain ⟨C₂, hC₂M₂, hClub₂, hC₂Sub⟩ :=
      ccc_club_contains_ground_club M₂ P₂ hCCC₂ hK hCM₆ hClub₆
    obtain ⟨C₁, hC₁M₁, hClub₁, hC₁Sub⟩ :=
      ccc_club_contains_ground_club M₁ Q hCCC_Q hH hC₂M₂ hClub₂
    obtain ⟨C₀, hC₀M₀, hClub₀, hC₀Sub⟩ :=
      ccc_club_contains_ground_club M₀ poset_c hCCC_c hGc hC₁M₁ hClub₁
    have hC₀In : C₀ ∈ clubsIn M₀.carrier := mem_clubsIn.mpr ⟨hC₀M₀, hClub₀⟩
    obtain ⟨XSeq, hXSeqM₂, hSep⟩ :=
      nsvProdPoset_generic_separates M₁ hSub01 h1Eq01 hBM₀ hcM₁ hcSub hAM₁ hAEq hH hC₀In
    have hC₀M₁ : C₀ ∈ M₁.carrier := hSub01 hC₀M₀
    have hC₀M₆ : C₀ ∈ M₆b.carrier := hSub16 hC₀M₁
    have hC₀SubC : C₀ ⊆ C := fun x hx => hC₂Sub (hC₁Sub (hC₀Sub hx))
    have hPEq : nsvPosetP M₆b.carrier A C₀ = nsvPosetP M₁.carrier A C₀ :=
      nsvPosetP_eq_of_aleph1_eq hSub16 h1Eq16 hC₀M₁
    refine nsvPoset_isSigmaCentredIn_of_separating_seq hAM₆ hCM₆ (hSub26 hXSeqM₂)
      fun F₀ F₁ hF => hSep F₀ F₁ (hPEq ▸ ?_)
    obtain ⟨F₀', hF₀', F₁', hF₁', hEq, hDisj⟩ := (mem_nsvPoset_P hAM₆ hCM₆).mp hF
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨hF₀M, hF₀S, hF₀Fin⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM₆)).mp hF₀'
    obtain ⟨hF₁M, hF₁S, hF₁Fin⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM₆)).mp hF₁'
    exact (mem_nsvPoset_P hAM₆ hC₀M₆).mpr
      ⟨F₀, (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hC₀M₆)).mpr
        ⟨hF₀M, fun t ht => nsvTriplesIn_anti hC₀SubC (hF₀S ht), hF₀Fin⟩,
       F₁, (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hC₀M₆)).mpr
        ⟨hF₁M, fun t ht => nsvTriplesIn_anti hC₀SubC (hF₁S ht), hF₁Fin⟩, rfl, hDisj⟩
  exact ⟨M₆b, hST, hMASC, hNotCH, hC2, hP1, hNSVSC⟩

/-- Relative consistency of `ExistsSigmaCentredNSVTowerIn` with ZFC (expressed via
`existsSigmaCentredNSVTowerSentence`). -/
theorem not_provable_zfc_not_existsSigmaCentredNSVTower :
    ¬ Provable zfcTheory (.not existsSigmaCentredNSVTowerSentence) := by
  apply not_provable_zfc_not_of_ctm
  obtain ⟨M, _, _, _, _, _, hNSVSC⟩ := exists_ctm_model6b_st_ma_sigma_centred_nsv.{0}
  exact ⟨M, satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩

end Model6bNSV

end TopologyByExample.Forcing
