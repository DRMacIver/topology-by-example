/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerPeakFirst
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Keeping the power at ℵ₁ below the power at ℵ₂

A poset of size at most κ satisfying the ℵ₂ chain condition has at
most κ antichains when κ^ℵ₁ = κ. Counting names via sequences of
antichains bounds the power of ℵ₁ by κ after forcing. Taking this
poset to be Add(ω₁, κ) produces equality while preserving CH and
the strict lower bound at ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- When κ^ℵ₁ = κ and κ ≥ ℵ₁, the size of Add(ω₁, κ) is at most κ. -/
theorem hasInjectionIn_addOmega1Poset_of_power {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hc : IsCardinalIn M κ) (h₁κ : aleph1In M ⊆ κ)
    (hpow : HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ) :
    HasInjectionIn M (addOmega1Poset M κ hκM).P κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have h₂W : zfNat.{u} 2 ⊆ ZFSet.omega := isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)
  have hWκ : ZFSet.omega ⊆ κ := fun _ h => h₁κ (omega_subset_alephNatIn 1 h)
  have hD := TransitiveModel.prod_mem hκM h1
  have hA := TransitiveModel.prod_mem hD h2
  have hDκ := hasInjectionIn_prod_of_bounds hκM hc hWκ hκM h1 (hasInjectionIn_refl hκM)
    (hasInjectionIn_of_subset h1 h₁κ)
  have hAκ := hasInjectionIn_prod_of_bounds hκM hc hWκ hD h2 hDκ
    (hasInjectionIn_of_subset h2 fun _ h ↦ hWκ (h₂W h))
  have hP := (addOmega1Poset M κ hκM).P_mem
  refine hasInjectionIn_trans hP (smallSubsetsIn_mem hA) hκM
    (hasInjectionIn_of_subset hP fun p hp ↦ ?_)
    (hasInjectionIn_smallSubsetsIn hκM hc hWκ hpow hA hAκ)
  obtain ⟨hpM, hsub, _, hdom⟩ := (mem_addOmega1Poset_P hκM).mp hp
  refine (mem_smallSubsetsIn hA).mpr ⟨hpM, hsub,
    hasInjectionIn_trans hpM (TransitiveModel.prod_mem (dom_mem hpM) h2) aleph1In_mem
      (hasInjectionIn_of_subset hpM ?_)
      (hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
        (dom_mem hpM) h2 (hasInjectionIn_trans (dom_mem hpM) hW aleph1In_mem hdom
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
        (hasInjectionIn_of_subset h2 (fun _ h => omega_subset_alephNatIn 1 (h₂W h))))⟩
  intro z hz
  obtain ⟨x, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hz⟩, hy⟩


/-- A bound for the number of subsets of the old ω₁, with no GCH assumption. -/
theorem aleph2CC_powerset_aleph1_bound (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hc : IsCardinalIn M.carrier κ)
    (hWκ : ZFSet.omega ⊆ κ) (hP : HasInjectionIn M.carrier P.P κ)
    (hpow : HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ) :
    let N := (M.extend P hG).carrier
    HasInjectionIn N (TransitiveModel.powersetIn N (aleph1In M.carrier)) κ := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hAnti : HasInjectionIn M.carrier (antichainsIn M.carrier P) κ := by
    refine hasInjectionIn_trans (antichainsIn_mem P) (smallSubsetsIn_mem P.P_mem) hκ
      (hasInjectionIn_of_subset (antichainsIn_mem P) ?_)
      (hasInjectionIn_smallSubsetsIn hκ hc hWκ hpow P.P_mem hP)
    intro A hA
    obtain ⟨hAM, hA'⟩ := (mem_antichainsIn P).mp hA
    exact (mem_smallSubsetsIn P.P_mem).mpr ⟨hAM, hA'.1, hcc A hAM hA'⟩
  have hNames := TransitiveModel.funsIn_mem h1 (antichainsIn_mem P)
  have hBound := hasInjectionIn_trans hNames (TransitiveModel.funsIn_mem h1 hκ) hκ
    (hasInjectionIn_funsIn_right h1 (antichainsIn_mem P) hκ hAnti) hpow
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN h1)) (hMN hNames) (hMN hκ)
    (ccc_powersetIn_injects_funsIn_antichains M P hG h1) (hBound.in_larger_model hMN)

/-- A cardinal equinumerous with the power set of ℵ₁ absorbs the ℵ₁ power. -/
theorem hasInjectionIn_power_aleph1_of_equinumerous {κ : ZFSet.{u}}
    (hκ : κ ∈ M) (hL : HasInjectionIn M κ (TransitiveModel.powersetIn M (aleph1In M)))
    (hU : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) κ) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ :=
  powerSet_absorbs_aleph1 aleph1In_mem isCardinalIn_aleph1In (fun _ h ↦ h) hκ hL hU

/-- Add κ subsets of ω₁. The old power at ℵ₂ stays strictly larger,
and any property W supplied by the generic construction is retained. -/
theorem exists_ctm_peak_second_from (M : CTM.{u}) (hCH : CHIn M.carrier)
    {κ Λ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hΛ : Λ ∈ M.carrier)
    (hc : IsCardinalIn M.carrier κ) (hc' : IsCardinalIn M.carrier Λ) (hκΛ : κ ∈ Λ)
    (hΩ : alephOmegaIn M.carrier ⊆ κ)
    (hi : HasInjectionIn M.carrier
      (cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier))) κ)
    (hpow : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ)
    (hL : HasInjectionIn M.carrier Λ (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)))
    (W : CTM.{u} → Prop)
    (hw : ∀ G, ∀ hG : IsGeneric (addOmega1Poset M.carrier κ hκ) G, W (M.extend _ hG)) :
    ∃ M : CTM.{u}, W M ∧ CHIn M.carrier ∧
      PowerAleph1GeAlephOmegaIn M.carrier ∧
      ∃ κ ∈ M.carrier, ∃ Λ ∈ M.carrier,
      IsCardinalIn M.carrier κ ∧ IsCardinalIn M.carrier Λ ∧ κ ∈ Λ ∧
      alephOmegaIn M.carrier ⊆ κ ∧
      HasInjectionIn M.carrier
        (cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier)))
        (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)) ∧
      HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ ∧
      HasInjectionIn M.carrier Λ (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)) := by
  have h₁κ : aleph1In M.carrier ⊆ κ := fun _ h => hΩ (alephNatIn_subset_alephOmegaIn 1 h)
  have h₂κ : aleph2In M.carrier ⊆ κ := fun _ h => hΩ (alephNatIn_subset_alephOmegaIn 2 h)
  have hωκ : ZFSet.omega ⊆ κ := fun _ h => hΩ (alephNatIn_subset_alephOmegaIn 0 h)
  let P := addOmega1Poset M.carrier κ hκ
  have hClosed : IsCountablyClosedIn M.carrier P := addOmega1Poset_isCountablyClosed hκ
  have hcc : HasAleph2CC M.carrier P := addOmega1Poset_aleph2_cc_of_ch hCH hκ
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hLower := addOmega1Poset_adds_kappa_subsets M hκ hG
  have hΩN : alephOmegaIn N.carrier ⊆ κ := by
    rw [aleph2CC_and_countablyClosed_preserves_alephOmega M P hClosed hcc hG]
    exact hΩ
  refine ⟨N, hw G hG, countablyClosed_preserves_chIn M P hClosed hG hCH, ?_,
    κ, hMN hκ, Λ, hMN hΛ,
    aleph2CC_preserves_cardinals_ge_aleph2 M P hcc hG hκ hc h₂κ,
    aleph2CC_preserves_cardinals_ge_aleph2 M P hcc hG hΛ hc'
      (fun _ h => hc'.1.isTransitive _ hκΛ (h₂κ h)), hκΛ, hΩN, ?_, ?_, ?_⟩
  · exact hasInjectionIn_trans alephOmegaIn_mem (hMN hκ)
      (TransitiveModel.powersetIn_mem aleph1In_mem)
      (hasInjectionIn_of_subset alephOmegaIn_mem hΩN) hLower
  · have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
    have hd : aleph1In M.carrier ⊆ cardSuccIn M.carrier (alephOmegaIn M.carrier) :=
      fun _ hx ↦ (isOrdinal_cardSuccIn hA).isTransitive _
        (mem_cardSuccIn_of_isOrdinal hA isOrdinal_alephOmegaIn)
        (alephNatIn_subset_alephOmegaIn 1 hx)
    rw [aleph2CC_and_countablyClosed_preserves_alephOmega M P hClosed hcc hG,
      aleph2CC_and_countablyClosed_preserves_cardSuccIn M P hClosed hcc hG hA
        isCardinalIn_alephOmegaIn (alephNatIn_subset_alephOmegaIn 1),
      aleph2CC_and_countablyClosed_preserves_cardSuccIn M P hClosed hcc hG (cardSuccIn_mem hA)
        (isCardinalIn_cardSuccIn hA) hd]
    exact hasInjectionIn_trans (hMN (cardSuccIn_mem (cardSuccIn_mem hA))) (hMN hκ)
      (TransitiveModel.powersetIn_mem aleph1In_mem) (hi.in_larger_model hMN) hLower
  · refine hasInjectionIn_power_aleph1_of_equinumerous (hMN hκ) hLower ?_
    rw [countablyClosed_aleph1In_eq M P hClosed hG]
    exact aleph2CC_powerset_aleph1_bound M P hcc hG hκ hc hωκ
      (hasInjectionIn_addOmega1Poset_of_power hκ hc h₁κ hpow) hpow
  · have h₂ : aleph2In N.carrier = aleph2In M.carrier :=
      aleph2CC_and_countablyClosed_preserves_alephNat M P hClosed hcc hG 2
    rw [h₂]
    have h₂M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
    exact hasInjectionIn_trans (hMN hΛ) (hMN (TransitiveModel.powersetIn_mem h₂M))
      (TransitiveModel.powersetIn_mem (hMN h₂M)) (hL.in_larger_model hMN)
      (hasInjectionIn_old_powerset hMN h₂M)

/-- The second extension has CH, a large power at ℵ₁, and a strictly
larger power at ℵ₂. We retain explicit bounds κ and Λ for the final forcing. -/
theorem exists_ctm_peak_second (W : CTM.{u} → Prop)
    (hw : ∀ (M : CTM.{u}), CHIn M.carrier → ∀ κ, ∀ hκ : κ ∈ M.carrier,
      alephOmegaIn M.carrier ⊆ κ → ∀ G, ∀ hG : IsGeneric (addOmega1Poset M.carrier κ hκ) G,
        W (M.extend _ hG)) :
    ∃ M : CTM.{u}, W M ∧ CHIn M.carrier ∧ Singular.OldBound M.carrier ∧
      PowerAleph1GeAlephOmegaIn M.carrier ∧
      ∃ κ ∈ M.carrier, ∃ Λ ∈ M.carrier,
      IsCardinalIn M.carrier κ ∧ IsCardinalIn M.carrier Λ ∧ κ ∈ Λ ∧
      alephOmegaIn M.carrier ⊆ κ ∧
      HasInjectionIn M.carrier
        (cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier)))
        (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)) ∧
      HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ ∧
      HasInjectionIn M.carrier Λ (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)) := by
  obtain ⟨M, hCH, ho, κ, hκ, Λ, hΛ, hc, hc', hκΛ, hΩ, hEq, hpow, hL⟩ := exists_ctm_peak_first.{u}
  have hi : HasInjectionIn M.carrier
      (cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier))) κ := by
    rw [hEq]
    exact hasInjectionIn_refl hκ
  obtain ⟨N, ⟨hwN, hoN⟩, hchN, hN⟩ := exists_ctm_peak_second_from M hCH hκ hΛ hc hc' hκΛ
    hΩ hi hpow hL (fun N ↦ W N ∧ Singular.OldBound N.carrier)
    (fun G hG ↦ ⟨hw M hCH κ hκ hΩ G hG,
      Singular.oldBound_closed M _ (addOmega1Poset_isCountablyClosed hκ) hG ho⟩)
  exact ⟨N, hwN, hchN, hoN, hN⟩

assert_standard_axioms exists_ctm_peak_second_from
assert_standard_axioms exists_ctm_peak_second

end TopologyByExample.Forcing
