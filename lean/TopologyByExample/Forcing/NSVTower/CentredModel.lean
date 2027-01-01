/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Logic.ZFC
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Sentence
import TopologyByExample.Forcing.NSVTower.ChainCondition
import TopologyByExample.Forcing.NSVTower.Extension
import TopologyByExample.Forcing.Preservation.ProductCCC
import TopologyByExample.Forcing.Preservation.SouslinProduct
import TopologyByExample.Forcing.Cohen.CCC
import TopologyByExample.Forcing.Cohen.ChainCondition
import TopologyByExample.Forcing.Combinatorics.SouslinTree.Diamond
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.Extension.ProductComm
import TopologyByExample.Forcing.Iteration.FiniteSupport.PowerBounds
import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
import TopologyByExample.Forcing.MartinAxiom.Hechler
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import TopologyByExample.Forcing.Preservation.PowerBounds
import TopologyByExample.Forcing.Preservation.SmallPower

/-!
# A model with a Souslin tree and an NSV tower

The product of the posets of a tower, forced after a Cohen real, preserves the binary Souslin trees
of the ground model. There is a countable transitive model of Martin's axiom for `σ`-centred posets
which has a binary Souslin tree and a tower whose posets are `σ`-centred, and in which the continuum
and `2^ℵ₁` are `ℵ₂`. So ZFC does not refute the existence of such a tower.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
The shared arguments for models with towers were written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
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
  have hn : zfNat.{u} 1 ∈ M₀.carrier := trans omega_mem (zfNat_mem_omega 1)
  let P := cohenPoset M₀.carrier (zfNat 1) hn
  let M₁ := M₀.extend P hGc
  have hs : M₀.carrier ⊆ M₁.carrier := subset_genericExtension P hGc.one_mem
  have hT₁ : IsBinarySouslinTreeIn M₁.carrier T₀ :=
    cohenPoset_preserves_binarySouslinTree M₀ hn hGc hT₀M hST₀
  have hc := cohenReal1_mem M₀ hGc
  let S := souslinTreePoset T₀ hT₀M hST₀
  let S₁ := souslinTreePoset T₀ (hs hT₀M) hT₁
  refine prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M₁ _ (hs hT₀M) hT₁
    (prod_hasCCC_of_thinIn (souslinTreePoset_hasCCC T₀ (hs hT₀M) hT₁) fun G hG U hU hUs hUa ↦ ?_) hH
  -- the Cohen real is generic over the extension of the ground model by the tree
  obtain ⟨hG₀, hcomm⟩ := prod_generic_comm M₀ P S hGc S₁ rfl rfl rfl hG
  let N := M₀.extend S hG₀
  have hs₀ : M₀.carrier ⊆ N.carrier := subset_genericExtension S hG₀.one_mem
  have h1 : aleph1In N.carrier = aleph1In M₀.carrier :=
    ccc_aleph1In_eq M₀ S (souslinTreePoset_hasCCC T₀ hT₀M hST₀) hG₀
  let P' := cohenPoset N.carrier (zfNat 1) (hs₀ hn)
  obtain ⟨e₁, e₂, e₃⟩ := cohenPoset_one_eq_of_subset hs₀
  obtain ⟨hGc', e⟩ := hcomm P' e₁.symm e₂.symm e₃.symm
  have hs' : N.carrier ⊆ (N.extend P' hGc').carrier := subset_genericExtension P' hGc'.one_mem
  have hc' : cohenReal1 N hGc' = cohenReal1 M₀ hGc := by
    ext n
    rw [mem_cohenReal1_iff N hGc', mem_cohenReal1_iff M₀ hGc]
  have hB' := hs₀ hBM
  have hP {q : ZFSet.{u}} (hq : q ∈ U) : q ∈ nsvProdP N.carrier B (cohenReal1 N hGc') :=
    have hq := mem_nsvProdP.mp (hUs hq)
    mem_nsvProdP.mpr ⟨nsvProdRaw_subset hs₀ h1 hq.1, hc' ▸ hq.2⟩
  obtain ⟨f, hf, hfi⟩ := nsvProdPoset_hasCCC N hB' (hB.mono hs₀ h1) hGc' U (e ▸ hU)
    ⟨fun q ↦ hP, fun q hq r hr hne h ↦ hUa q hq r hr hne
      ((nsvProdPoset_compat_iff hs hBM hc (hUs hq) (hUs hr)).mpr (hc' ▸
        (nsvProdPoset_compat_iff hs' hB' (cohenReal1_mem N hGc') (hP hq) (hP hr)).mp h))⟩
  exact ⟨f, e.symm ▸ hf, hfi⟩

end

/-! ## The model -/

section

/-- The two ccc forcings producing the tower have size at most `ℵ₂`, so we can retain the
ground-model bound `2^ℵ₂ ≤ ℵ₃` as well as `2^ℵ₁ ≤ ℵ₂`. -/
theorem exists_ctm_sigmaCentredNSVTower_with_power_bound : ∃ M : CTM.{u},
    HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier)) (aleph3In M.carrier) ∧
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
  have hp₂ := ccc_small_preserves_power_le_alephNat M₀ P hP hG (i := 2) (j := 3) hPi
    (hGCH _ aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  obtain ⟨A, hA, hAt, hAe⟩ := exists_cohen_intersected_tower M₀ hB hBt hG
  have hc : cohenReal1 M₀ hG ∈ M₁.carrier := cohenReal1_mem M₀ hG
  -- the product of the posets for all clubs
  let Q := nsvProdPoset M₀.carrier M₁.carrier hs hB hc
  have hQ : HasCCC M₁.carrier Q := nsvProdPoset_hasCCC M₀ hB hBt hG
  obtain ⟨H, hH, -⟩ := exists_generic M₁ Q Q.one_mem_P
  let M₂ := M₁.extend Q hH
  have hs' : M₁.carrier ⊆ M₂.carrier := subset_genericExtension Q hH.one_mem
  have h1' : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ Q hQ hH
  have hQi := hasInjectionIn_nsvProdPoset_aleph2 hs hGCH (ccc_aleph2In_eq M₀ P hP hG) hB hc
  refine ⟨M₂, ccc_small_preserves_power_le_alephNat M₁ Q hQ hH (i := 2) (j := 3) hQi hp₂,
    (ccc_aleph2_poset_pow1To2_of_pow1To2 M₁ Q hQ hQi hp hH).2,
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

/-- There is a countable transitive model of `2^ℵ₁ = ℵ₂` with a binary Souslin tree and an
increasing `ω₁`-tower whose posets `P(A, C)` for the clubs `C` are all `σ`-centred. -/
theorem exists_ctm_sigmaCentredNSVTower : ∃ M : CTM.{u},
    HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier) ∧
      ExistsSigmaCentredNSVTowerIn M.carrier ∧ ExistsBinarySouslinTreeIn M.carrier := by
  obtain ⟨M, -, h⟩ := exists_ctm_sigmaCentredNSVTower_with_power_bound.{u}
  exact ⟨M, h⟩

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
