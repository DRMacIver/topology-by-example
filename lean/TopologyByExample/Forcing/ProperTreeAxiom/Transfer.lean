/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Names
import TopologyByExample.Forcing.AxiomConsistency
import all TopologyByExample.Forcing.Examples.PFAModelCore

/-!
# Kept properties in ultrapowers

Let `N` be the ultrapower of `M` by a normal fine ultrafilter. If names for a small poset are forced
over `M` to name a proper poset which keeps an iterable property, then this is also forced over
`N`: generic filters over `N` are generic over `M`, and the property passes down from the extensions
of `M` to those of `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- The first uncountable cardinal grows with the model. -/
theorem aleph1In_subset_of_subset {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    (h' : N ⊆ N') : aleph1In N ⊆ aleph1In N' := by
  intro α hα
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨e, he, hinj⟩ := isCountableIn_of_mem_aleph1In hα
  have hc : IsCountableIn N' α := ⟨e, h' he, hinj⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hα) (isOrdinal_aleph1In (M := N')) with h | h | h
  · exact h
  · exact (not_isCountableIn_aleph1In (h ▸ hc)).elim
  · exact (not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem
      (h' (trans aleph1In_mem hα)) ((ho.mem hα).isTransitive _ h) hc)).elim

/-- Generic extensions of a smaller model are smaller. -/
theorem extend_subset_extend {N M : CTM.{u}} (h : N.carrier ⊆ M.carrier)
    (P : ForcingPoset N.carrier) (P' : ForcingPoset M.carrier) (hP : P.P = P'.P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hG' : IsGeneric P' G) :
    (N.extend P hG).carrier ⊆ (M.extend P' hG').carrier := by
  rintro _ ⟨τ, hτ, hn, rfl⟩
  exact ⟨τ, h hτ, hP ▸ hn, rfl⟩

section Ultrapower

variable {φ : ZFFormula} {M : CTM.{u}} {κ lam U W A L o : ZFSet.{u}}

/-- The embedding does not move the elements of `V_κ`. -/
theorem ultrapowerEmb_eq_self (hSC : IsSupercompactIn M.carrier κ) (hlam : lam ∈ M.carrier)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U) {x : ZFSet.{u}}
    (hx : x ∈ vStageIn M.carrier κ) :
    ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlam hU x = x :=
  j_U_eq_self_of_mem_vStageIn hSC.1 hSC.2.1 hSC.2.2.1.1.1
    (fun _ hα ↦ exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα) hlam hU hx

/-- Elements of `κ` belong to `V_κ`. -/
theorem mem_vStageIn_of_mem (hSC : IsSupercompactIn M.carrier κ) {x : ZFSet.{u}} (hx : x ∈ κ) :
    x ∈ vStageIn M.carrier κ :=
  (mem_vStageIn_iff hSC.1 hSC.2.2.1.1.1).mpr ⟨trans hSC.1 hx, ZFSet.rank_lt_of_mem hx⟩

/-- The ultrapower has the same first uncountable cardinal. -/
theorem aleph1In_ultrapower (hSC : IsSupercompactIn M.carrier κ) (hlam : lam ∈ M.carrier)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U) :
    aleph1In (ultrapowerCTM M hSC.1 hSC.2.1 hlam hU).carrier = aleph1In M.carrier := by
  let j := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlam hU
  let ρ : ℕ → ZFSet.{u} := envCons ZFSet.omega (envCons (aleph1In M.carrier) fun _ ↦ ∅)
  have hρ (i : ℕ) : ρ i ∈ M.carrier := by
    rcases i with _ | _ | i
    exacts [omega_mem, aleph1In_mem, TransitiveModel.empty_mem _]
  have h := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlam hU (isCardSuccF 0 1) ρ hρ).mp
    ((realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl)
  have h1 : j (aleph1In M.carrier) = aleph1In M.carrier :=
    ultrapowerEmb_eq_self hSC hlam hU
      (mem_vStageIn_of_mem hSC (aleph1In_mem_of_isSupercompactIn hSC))
  have hw : j ZFSet.omega = ZFSet.omega :=
    ultrapowerEmb_eq_self hSC hlam hU (mem_vStageIn_of_mem hSC hSC.2.1)
  have h' := (realize_isCardSuccF_omega (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlam hU).carrier)
    (w := 0) (w1 := 1) (ρ := j ∘ ρ) hw
    (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlam hU aleph1In_mem)).mp h
  exact h'.symm.trans h1

/-- **Transfer to the ultrapower.** Names for a small poset which keeps the property over `M` are
names for a poset which keeps the property over the ultrapower. -/
theorem NamesKeeping.ultrapower (hφ : IsIterable.{u} φ) (P : ForcingPoset M.carrier)
    (hSC : IsSupercompactIn M.carrier κ) (h1 : P.one = ∅)
    (hP1 : ∀ K (hK : IsGeneric P K), aleph1In (M.extend P hK).carrier = aleph1In M.carrier)
    (hcc : HasKappaCC M.carrier P κ) (hlam : lam ∈ M.carrier)
    (hlamc : IsCardinalIn M.carrier lam) (hκ : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : P.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : P.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hAH : A ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLH : L ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hoH : o ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hpow : HasInjectionIn M.carrier (powersetIn M.carrier (ZFSet.prod (dom A) P.P)) lam)
    (hW : W ∈ vStageIn M.carrier κ) (h : NamesKeeping φ W M P.P P.le A L o) :
    NamesKeeping φ W (ultrapowerCTM M hSC.1 hSC.2.1 hlam hU) P.P P.le A L o := by
  let N := ultrapowerCTM M hSC.1 hSC.2.1 hlam hU
  have hsub {x : ZFSet.{u}} (hx : x ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam)) :
      x ∈ N.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlam hlamc.1 hU _ hx
  have hgood : IsGoodStageTriple N.carrier P.P P.le A L o :=
    isProperIn_ultrapower_transfer M P hSC h1 hcc hlam hlamc hκ hU hPH hLeH hAH hLH hoH hpow h.good
  have hNM : N.carrier ⊆ M.carrier := ultrapowerCarrier_subset hSC.1 hSC.2.1 hlam hU
  have hWM := ((mem_vStageIn_iff hSC.1 hSC.2.2.1.1.1).mp hW).1
  have hWN : W ∈ N.carrier := ultrapowerEmb_eq_self hSC hlam hU hW ▸
    ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlam hU hWM
  have ⟨_, _, _, hA', hL', ho', _⟩ := h.good
  let P' : ForcingPoset N.carrier := ⟨P.P, P.le, P.one, hsub hPH, hsub hLeH,
    trans (hsub hPH) P.one_mem_P, P.one_mem_P, P.le_subset, P.le_refl, P.le_trans, P.le_one⟩
  refine ⟨hsub hAH, hsub hLH, hsub hoH, hgood,
    (forces_keepF_iff P' h1 hWN (hsub hAH) (hsub hLH) (hsub hoH) hA' hL' ho').mpr fun K hK ↦ ?_⟩
  have hKM : IsGeneric P K := isGeneric_of_ultrapower_generic M P hSC hlam hlamc.1 hU hPH hLeH hK
  have hNK : (N.extend P' hK).carrier ⊆ (M.extend P hKM).carrier :=
    extend_subset_extend hNM P' P rfl hK hKM
  obtain ⟨Q, hP, hle, hone, -⟩ :=
    exists_poset_of_good P' h1 (hsub hAH) (hsub hLH) (hsub hoH) hgood hK
  obtain ⟨R, hPR, hleR, honeR, hR⟩ :=
    exists_poset_of_good P h1 h.mem₁ h.mem₂ h.mem₃ h.good hKM
  have hPP : Q.P = R.P := hP.trans hPR.symm
  have hLL : Q.le = R.le := hle.trans hleR.symm
  have hWK : W ∈ (M.extend P hKM).carrier := subset_genericExtension _ hKM.one_mem hWM
  have hk : Keeps φ W (M.extend P hKM) R := (keeps_of_forcesAt R hWK hPR hleR honeR).mp
    ((forces_keepF_iff P h1 hWM h.mem₁ h.mem₂ h.mem₃ hA' hL' ho').mp h.keep K hKM)
  refine (keeps_of_forcesAt Q (subset_genericExtension _ hK.one_mem hWN) hP hle hone).mpr
    fun H hH ↦ ?_
  -- The filter `H` is generic over the extension of `M`.
  have hHM : IsGeneric R H := by
    have hθ := cardSuccIn_mem (M := (M.extend P hKM).carrier)
      (subset_genericExtension P hKM.one_mem hlam)
    have hθc := isCardinalIn_cardSuccIn (M := (M.extend P hKM).carrier)
      (subset_genericExtension P hKM.one_mem hlam)
    have hv := (val_and_powerset_mem_heredCardLtIn M P hSC hcc hlam hlamc hκ hA' hAH hpow hKM).1
    refine ⟨⟨hPP ▸ hH.subset, honeR.trans hone.symm ▸ hH.one_mem, fun p q hp hq h ↦ ?_,
      fun p q hp hq ↦ ?_⟩, fun D hD hd ↦ ?_⟩
    · refine hH.upward hp (hPP ▸ hq) ?_
      change _ ∈ Q.le
      exact hLL ▸ h
    · obtain ⟨r, hr, h1, h2⟩ := hH.directed hp hq
      refine ⟨r, hr, ?_, ?_⟩
      · change _ ∈ R.le
        exact hLL ▸ h1
      · change _ ∈ R.le
        exact hLL ▸ h2
    · have hDR : D ∩ R.P ∈ (M.extend P hKM).carrier := sep_mem_of_definable
        ((Delta0Pred.mem_const R.P_mem 0).toDefinable.of_iff fun _ _ ↦ Iff.rfl) hD
      have hDH := subset_mem_heredCardLtIn_of_mem hθ hθc hDR (hPR ▸ hv)
        (fun z hz ↦ (ZFSet.mem_sep.mp hz).2)
      have hDN : D ∩ R.P ∈ (N.extend P' hK).carrier :=
        heredCardLtIn_extension_subset_ultrapower M P hSC hcc hlam hlamc hκ hU hPH hLeH hK _ hDH
      obtain ⟨q, hq, hqD⟩ := hH.meets_dense _ hDN fun p hp ↦ by
        obtain ⟨r, hr, hrp⟩ := hd p (hPP ▸ hp)
        refine ⟨r, ZFSet.mem_sep.mpr ⟨hr, hrp.mem_left⟩, ?_⟩
        change _ ∈ Q.le
        exact hLL ▸ hrp
      exact ⟨q, hq, (ZFSet.mem_sep.mp hqD).1⟩
  have hsub₂ : ((N.extend P' hK).extend Q hH).carrier ⊆ ((M.extend P hKM).extend R hHM).carrier :=
    extend_subset_extend hNK Q R hPP hH hHM
  refine hφ.down _ _ W hsub₂ (subset_antisymm ?_ (aleph1In_subset_of_subset hsub₂))
    (subset_genericExtension _ hH.one_mem (subset_genericExtension _ hK.one_mem hWN)) (hk H hHM)
  rw [proper_preserves_aleph1 _ R hR hHM, hP1 K hKM, ← aleph1In_ultrapower hSC hlam hU]
  exact aleph1In_subset_of_subset
    ((subset_genericExtension P' hK.one_mem).trans (subset_genericExtension Q hH.one_mem))

end Ultrapower

end TopologyByExample.Forcing
