/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.NSVTower.Amalgamation
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Model
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.CCCClubs
public import TopologyByExample.Forcing.Preservation.PowerSetNames

/-!
# Subsets of `ℵ₂` in an extension

Bounds for the number of subsets of `ℵ₂` in a forcing extension, computed from the size of the
poset and from powers in the ground model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- In any forcing extension `M[G]` where `poset.P` injects into `κ` (`κ` an infinite cardinal in
`M`), `𝒫^{M[G]}(κ)` injects into `𝒫^M(κ)`. -/
theorem powerset_le_ground_of_inj (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (hPInj : HasInjectionIn M.carrier poset.P κ) :
    HasInjectionIn (M.extend poset hG).carrier
      (TransitiveModel.powersetIn (M.extend poset hG).carrier κ)
      (TransitiveModel.powersetIn M.carrier κ) := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hBound := forcing_powersetIn_bound M poset hG hκM
  have hPκInj : HasInjectionIn M.carrier (ZFSet.prod poset.P κ) κ :=
    hasInjectionIn_trans (TransitiveModel.prod_mem poset.P_mem hκM)
      (TransitiveModel.prod_mem hκM hκM) hκM
      (hasInjectionIn_prod_map poset.P_mem hκM hκM hκM hPInj (hasInjectionIn_refl hκM))
      (hasInjectionIn_card_prod_self hκM hκCard hWκ)
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_powersetIn_of_hasInjectionIn
    (TransitiveModel.prod_mem poset.P_mem hκM) hκM hPκInj
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub hκM))
    (hSub (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hκM)))
    (hSub (TransitiveModel.powersetIn_mem hκM)) hBound ⟨e, hSub heM, heInj⟩

/-- If `𝔠 = ℵ₂` and `𝒫(ℵ₂)` injects into `ℵ_k` in `M`, then `¬ (ℵ_ω ≤ 2^𝔠)`. -/
theorem not_powerContinuumGeAlephOmega_of_alephNat {M : Set ZFSet.{u}}
    [TransitiveModel M] {k : ℕ} (hC2 : ContinuumEqAleph2In M)
    (hPow2ToK : HasInjectionIn M (TransitiveModel.powersetIn M (aleph2In M)) (alephNatIn M k)) :
    ¬ PowerContinuumGeAlephOmegaIn M := by
  intro hGe
  have hPPWToPow2 : HasInjectionIn M
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega))
      (TransitiveModel.powersetIn M (aleph2In M)) :=
    hasInjectionIn_powersetIn_of_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph2In_mem hC2.2
  have hSuccToAω : HasInjectionIn M (alephNatIn M (k + 1)) (alephOmegaIn M) :=
    hasInjectionIn_of_subset (alephNatIn_mem (k + 1)) (alephNatIn_subset_alephOmegaIn (k + 1))
  have hSuccToK : HasInjectionIn M (alephNatIn M (k + 1)) (alephNatIn M k) :=
    hasInjectionIn_trans (alephNatIn_mem (k + 1)) alephOmegaIn_mem (alephNatIn_mem k) hSuccToAω
      (hasInjectionIn_trans alephOmegaIn_mem
        (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
        (alephNatIn_mem k) hGe
        (hasInjectionIn_trans
          (TransitiveModel.powersetIn_mem
            (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
          (TransitiveModel.powersetIn_mem aleph2In_mem) (alephNatIn_mem k) hPPWToPow2 hPow2ToK))
  exact not_hasInjectionIn_cardSuccIn (alephNatIn_mem k) hSuccToK

/-- If `M₀` satisfies GCH, then `2 ^ ℵ₂ ≤ ℵ₅` in the extension of `M₀` by `Add(ω₁, ℵ₃)`. -/
theorem addOmega1_aleph3_pow2_le_aleph5 (M₀ : CTM.{u}) (hGCH₀ : GCHIn M₀.carrier)
    {G₁ : Set ZFSet.{u}}
    (hG₁ : IsGeneric (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
      (aleph3In_mem (M := M₀.carrier))) G₁) :
    HasInjectionIn (M₀.extend (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
      (aleph3In_mem (M := M₀.carrier))) hG₁).carrier
      (TransitiveModel.powersetIn (M₀.extend (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
        (aleph3In_mem (M := M₀.carrier))) hG₁).carrier
        (aleph2In (M₀.extend (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
          (aleph3In_mem (M := M₀.carrier))) hG₁).carrier))
      (alephNatIn (M₀.extend (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
        (aleph3In_mem (M := M₀.carrier))) hG₁).carrier 5) := by
  let pos1 := addOmega1Poset M₀.carrier (aleph3In M₀.carrier) (aleph3In_mem (M := M₀.carrier))
  let M₁ := M₀.extend pos1 hG₁
  have : TransitiveModel M₀.carrier := M₀.model
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub : M₀.carrier ⊆ M₁.carrier := subset_genericExtension pos1 hG₁.one_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH₀
  have hClosed : IsCountablyClosedIn M₀.carrier pos1 :=
    addOmega1Poset_isCountablyClosed (aleph3In_mem (M := M₀.carrier))
  have hcc : HasAleph2CC M₀.carrier pos1 :=
    addOmega1Poset_aleph2_cc_of_ch hCH₀ (aleph3In_mem (M := M₀.carrier))
  have h2Eq : aleph2In M₁.carrier = aleph2In M₀.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M₀ pos1 hClosed hcc hG₁ 2
  have h5Eq : alephNatIn M₁.carrier 5 = alephNatIn M₀.carrier 5 :=
    aleph2CC_and_countablyClosed_preserves_alephNat M₀ pos1 hClosed hcc hG₁ 5
  -- In `M₀`: `pos1.P ⊆ 𝒫((ℵ₃ × ω₁) × 2)`, and `|(ℵ₃ × ω₁) × 2| ≤ ℵ₃`, so `|pos1.P| ≤ 2^{ℵ₃} = ℵ₄`.
  have h3M : aleph3In M₀.carrier ∈ M₀.carrier := aleph3In_mem
  have h1M : aleph1In M₀.carrier ∈ M₀.carrier := aleph1In_mem
  have h2M : aleph2In M₀.carrier ∈ M₀.carrier := aleph2In_mem
  have h4M : alephNatIn M₀.carrier 4 ∈ M₀.carrier := alephNatIn_mem 4
  have h5M : alephNatIn M₀.carrier 5 ∈ M₀.carrier := alephNatIn_mem 5
  have hTwoM : zfNat.{u} 2 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have h1Sub3 : aleph1In M₀.carrier ⊆ aleph3In M₀.carrier :=
    isOrdinal_aleph3In.isTransitive _ (alephNatIn_mem_of_lt (m := 1) (n := 3) (by omega))
  have hTwoSub3 : zfNat.{u} 2 ⊆ aleph3In M₀.carrier := fun x hx =>
    omega_subset_alephNatIn 3 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hx)
  have hDomTo3 : HasInjectionIn M₀.carrier
      (ZFSet.prod (ZFSet.prod (aleph3In M₀.carrier) (aleph1In M₀.carrier)) (zfNat.{u} 2))
      (aleph3In M₀.carrier) :=
    hasInjectionIn_trans
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem h3M h1M) hTwoM)
      (TransitiveModel.prod_mem h3M h3M) h3M
      (hasInjectionIn_prod_map (TransitiveModel.prod_mem h3M h1M) hTwoM h3M h3M
        (hasInjectionIn_trans (TransitiveModel.prod_mem h3M h1M)
          (TransitiveModel.prod_mem h3M h3M) h3M
          (hasInjectionIn_prod_map h3M h1M h3M h3M (hasInjectionIn_refl h3M)
            (hasInjectionIn_of_subset h1M h1Sub3))
          (hasInjectionIn_card_prod_self h3M isCardinalIn_aleph3In (omega_subset_alephNatIn 3)))
        (hasInjectionIn_of_subset hTwoM hTwoSub3))
      (hasInjectionIn_card_prod_self h3M isCardinalIn_aleph3In (omega_subset_alephNatIn 3))
  have hPSubPow : pos1.P ⊆ TransitiveModel.powersetIn M₀.carrier
      (ZFSet.prod (ZFSet.prod (aleph3In M₀.carrier) (aleph1In M₀.carrier)) (zfNat.{u} 2)) :=
    fun p hp => let ⟨hpM, hpSub, _, _⟩ := (mem_addOmega1Poset_P h3M).mp hp
      (TransitiveModel.mem_powersetIn
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem h3M h1M) hTwoM)).mpr ⟨hpM, hpSub⟩
  have hPTo4 : HasInjectionIn M₀.carrier pos1.P (alephNatIn M₀.carrier 4) :=
    hasInjectionIn_trans pos1.P_mem
      (TransitiveModel.powersetIn_mem
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem h3M h1M) hTwoM)) h4M
      (hasInjectionIn_of_subset pos1.P_mem hPSubPow)
      (hasInjectionIn_trans
        (TransitiveModel.powersetIn_mem
          (TransitiveModel.prod_mem (TransitiveModel.prod_mem h3M h1M) hTwoM))
        (TransitiveModel.powersetIn_mem h3M) h4M
        (hasInjectionIn_powersetIn_of_hasInjectionIn
          (TransitiveModel.prod_mem (TransitiveModel.prod_mem h3M h1M) hTwoM) h3M hDomTo3)
        (hGCH₀ (aleph3In M₀.carrier) h3M isCardinalIn_aleph3In (omega_subset_alephNatIn 3)))
  have h2Sub4 : aleph2In M₀.carrier ⊆ alephNatIn M₀.carrier 4 :=
    (isOrdinal_alephNatIn 4).isTransitive _ (alephNatIn_mem_of_lt (m := 2) (n := 4) (by omega))
  have hP2To4 : HasInjectionIn M₀.carrier (ZFSet.prod pos1.P (aleph2In M₀.carrier))
      (alephNatIn M₀.carrier 4) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem pos1.P_mem h2M)
      (TransitiveModel.prod_mem h4M h4M) h4M
      (hasInjectionIn_prod_map pos1.P_mem h2M h4M h4M hPTo4 (hasInjectionIn_of_subset h2M h2Sub4))
      (hasInjectionIn_card_prod_self h4M (isCardinalIn_alephNatIn 4) (omega_subset_alephNatIn 4))
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_trans
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem pos1.P_mem h2M))
    (TransitiveModel.powersetIn_mem h4M) h5M
    (hasInjectionIn_powersetIn_of_hasInjectionIn
      (TransitiveModel.prod_mem pos1.P_mem h2M) h4M hP2To4)
    (hGCH₀ (alephNatIn M₀.carrier 4) h4M (isCardinalIn_alephNatIn 4) (omega_subset_alephNatIn 4))
  rw [h2Eq, h5Eq]
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub h2M))
    (hSub (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem pos1.P_mem h2M))) (hSub h5M)
    (forcing_powersetIn_bound M₀ pos1 hG₁ h2M) ⟨e, hSub heM, heInj⟩

end

end TopologyByExample.Forcing
