/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Product.Extension
public import TopologyByExample.Forcing.Extension.ProductComm
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
public import TopologyByExample.Forcing.NSVTower.Amalgamation
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Extension
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.Preservation.CCCClubs
public import TopologyByExample.Forcing.Preservation.SouslinProduct
public import TopologyByExample.Forcing.Souslin.ProductCCC

/-!
# A model with a Souslin tree and an NSV tower

The product of the posets of a tower, forced after a Cohen real, preserves the binary Souslin trees
of the ground model. There is a countable transitive model of Martin's axiom for `σ`-centred posets
which has a binary Souslin tree and a tower whose posets are `σ`-centred, and in which the continuum
and `2^ℵ₁` are `ℵ₂`. So ZFC does not refute the existence of such a tower.

This file was written by Gemini (Google's AI model) and revised by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

section

/-- Let `B` be an increasing `ω₁`-tower and `T₀` a binary Souslin tree in `M₀`, and let `M₁ = M₀[c]`
for a Cohen real `c`. If `H` is generic over `M₁` for the product `nsvProdPoset M₀ M₁`, then `T₀` is
a binary Souslin tree in `M₁[H]`. -/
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
  let Tpos₀ := souslinTreePoset T₀ hT₀M hST₀
  let Tpos₁ := souslinTreePoset T₀ hT₀M₁ hST₁
  have hProdCCC : HasCCC M₁.carrier (prodPoset Q Tpos₁) := by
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
      ccc_aleph1In_eq M₀ Tpos₀ (souslinTreePoset_hasCCC T₀ hT₀M hST₀) hG_T₀
    have hBTower' : IsIncOmega1TowerIn M₀'.carrier B := hB.mono hSub0' h1Eq0'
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
        rw [hAllTrEq, finSubsetsIn_eq_of_subset hSub0' (hAllTrEq.symm ▸ nsvAllTriples_mem)]
      obtain ⟨hqM₀, hqSub, hqFn, hqDomFin⟩ :=
        (mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp hqFin
      have hqDomFin' : IsFiniteIn M₀'.carrier (dom q) := by
        have hMem : dom q ∈ finSubsetsIn M₀.carrier (nsvProdIdx M₀.carrier) :=
          (mem_finSubsetsIn nsvProdIdx_mem).mpr
            ⟨dom_mem hqM₀, fun i hi => let ⟨y, hy⟩ := mem_dom.mp hi
              (ZFSet.pair_mem_prod.mp (hqSub hy)).1, hqDomFin⟩
        rw [← finSubsetsIn_eq_of_subset hSub0' nsvProdIdx_mem] at hMem
        exact ((mem_finSubsetsIn (hSub0' nsvProdIdx_mem)).mp hMem).2.2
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
  exact prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M₁ Q hT₀M₁ hST₁ hProdCCC hH

end

/-! ## The model -/

section

/-- There is a countable transitive model of `2^ℵ₁ = ℵ₂` with a binary Souslin tree and an
increasing `ω₁`-tower whose posets `P(A, C)` for the clubs `C` are all `σ`-centred. -/
theorem exists_ctm_sigmaCentredNSVTower : ∃ M : CTM.{u},
    HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier) ∧
      ExistsSigmaCentredNSVTowerIn M.carrier ∧ ExistsBinarySouslinTreeIn M.carrier := by
  obtain ⟨M₀, -, hGCH, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨T, hT, hST⟩ := diamondIn_implies_existsBinarySouslinTreeIn hd.2
  obtain ⟨B, hB, hBt⟩ := exists_incOmega1Tower_of_ch (gchIn_implies_chIn hGCH)
  -- one Cohen real
  have hn : zfNat.{u} 1 ∈ M₀.carrier := trans omega_mem (zfNat_mem_omega 1)
  let P := cohenPoset M₀.carrier (zfNat 1) hn
  have hP : HasCCC M₀.carrier P := cohenPoset_hasCCC hn
  have hPi : HasInjectionIn M₀.carrier P.P (aleph2In M₀.carrier) :=
    hasInjectionIn_trans P.P_mem omega_mem aleph2In_mem cohenPoset_one_isCountableIn
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))
  obtain ⟨G, hG, -⟩ := exists_generic M₀ P P.one_mem_P
  let M₁ := M₀.extend P hG
  have hs : M₀.carrier ⊆ M₁.carrier := subset_genericExtension P hG.one_mem
  have h1 : aleph1In M₁.carrier = aleph1In M₀.carrier := ccc_aleph1In_eq M₀ P hP hG
  have hp := (ccc_aleph2_poset_cardinal_bounds M₀ P hP hPi hGCH hG).2.1
  obtain ⟨A, hA, hAt, hAe⟩ := exists_cohen_intersected_tower M₀ hB hBt hG
  have hc : cohenReal1 M₀ hG ∈ M₁.carrier := cohenReal1_mem M₀ hG
  -- the product of the posets for all clubs
  let Q := nsvProdPoset M₀.carrier M₁.carrier hs hB hc
  have hQ : HasCCC M₁.carrier Q := nsvProdPoset_hasCCC M₀ hB hBt hG
  obtain ⟨H, hH, -⟩ := exists_generic M₁ Q Q.one_mem_P
  let M₂ := M₁.extend Q hH
  have hs' : M₁.carrier ⊆ M₂.carrier := subset_genericExtension Q hH.one_mem
  have h1' : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ Q hQ hH
  refine ⟨M₂, (ccc_aleph2_poset_pow1To2_of_pow1To2 M₁ Q hQ
    (hasInjectionIn_nsvProdPoset_aleph2 hs hGCH (ccc_aleph2In_eq M₀ P hP hG) hB hc) hp hH).2,
    ⟨A, hs' hA, hAt.mono hs' h1', fun C hC hCc ↦ ?_⟩, T, hs' (hs hT),
      nsvProdPoset_preserves_binarySouslinTree M₀ hB hBt hT hST hG hH⟩
  obtain ⟨C₁, hC₁, hC₁c, hC₁C⟩ := ccc_club_contains_ground_club M₁ Q hQ hH hC hCc
  obtain ⟨C₀, hC₀, hC₀c, hC₀C⟩ := ccc_club_contains_ground_club M₀ P hP hG hC₁ hC₁c
  obtain ⟨X, hX, hXs⟩ := nsvProdPoset_generic_separates M₁ hs h1 hB hc
    (fun n hn ↦ ((mem_cohenReal1_iff M₀ hG).mp hn).1) hA hAe hH (mem_clubsIn.mpr ⟨hC₀, hC₀c⟩)
  refine nsvPoset_isSigmaCentredIn_of_separating_seq (hs' hA) hC hX fun F₀ F₁ hF ↦
    hXs F₀ F₁ ?_
  rw [← nsvPosetP_eq_of_aleph1_eq hs' h1' (hs hC₀)]
  exact nsvPosetP_anti hC (hs' (hs hC₀)) (fun _ h ↦ hC₁C (hC₀C h)) hF

/-- There is a countable transitive model of ZFC and `MA(σ-centred)` in which `2^ℵ₁ = 𝔠 = ℵ₂`, there
is a binary Souslin tree, and there is an increasing `ω₁`-tower whose posets `P(A, C)` for the clubs
`C` are all `σ`-centred. -/
theorem exists_ctm_st_ma_sigma_centred_nsv :
    ∃ M : CTM.{u},
      ExistsBinarySouslinTreeIn M.carrier ∧
      MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      ExistsSigmaCentredNSVTowerIn M.carrier := by
  obtain ⟨M₀, hp, hA, T, hT, hST⟩ := exists_ctm_sigmaCentredNSVTower.{u}
  obtain ⟨P, hP, hPi, h⟩ := exists_forces_martinAxiomAleph1SigmaCentredIn M₀ hp
  obtain ⟨G, hG, -⟩ := exists_generic M₀ P P.one_mem_P
  obtain ⟨hpω, hp1⟩ := ccc_aleph2_poset_pow1To2_of_pow1To2 M₀ P hP hPi hp hG
  obtain ⟨hMA, hS⟩ := h G hG
  have h2 := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem hMA.not_chIn
  exact ⟨M₀.extend P hG, ⟨T, subset_genericExtension P hG.one_mem hT, hS T hT hST⟩,
    ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMA ⟨h2, hpω⟩, hMA.not_chIn, ⟨h2, hpω⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      hp1 h2, hA.extend M₀ P hP hG⟩

/-- ZFC does not prove the negation of `existsSigmaCentredNSVTowerSentence`. -/
theorem not_provable_zfc_not_existsSigmaCentredNSVTower :
    ¬ Provable zfcTheory (.not existsSigmaCentredNSVTowerSentence) := by
  apply not_provable_zfc_not_of_ctm
  obtain ⟨M, _, _, _, _, _, hNSVSC⟩ := exists_ctm_st_ma_sigma_centred_nsv.{0}
  exact ⟨M, satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩

end

end TopologyByExample.Forcing
