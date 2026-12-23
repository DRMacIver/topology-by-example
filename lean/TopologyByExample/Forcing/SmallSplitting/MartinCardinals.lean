/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Martin
public import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.IndependentSplitting.Centring
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomExtension.Borel
import all TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# Martin's axiom for a ccc poset and cardinal characteristics

Let `T` be a ccc poset. The product of `T` with a `σ`-centred poset is ccc. So Martin's axiom at
`ℵ₁` for the posets whose product with `T` is ccc implies `𝔱 > ℵ₁`, `𝔟 > ℵ₁` and `cov(ℳ) > ℵ₁`. The
continuum can have any value.

* `MartinAxiomFor.not_towerNumberEqAleph1In`: `𝔱 > ℵ₁`.
* `MartinAxiomFor.not_boundingNumberEqAleph1In`: `𝔟 > ℵ₁`.
* `MartinAxiomFor.not_meagreCoveringEqAleph1In`: `cov(ℳ) > ℵ₁`.

The proof of the first statement is adapted from
`TopologyByExample.Forcing.Examples.MartinAxiomConsequences`, which was written by Gemini (Google's
AI model) working under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The conditions of the Mathias poset of a tower are centred by their first coordinates. -/
private theorem mathiasTowerPoset_isCentring {T : ZFSet.{u}} (hTM : T ∈ M)
    (hT : ZFSet.IsFunc (aleph1In M) (powersetIn M ZFSet.omega) T) :
    IndependentSplitting.IsCentring M (mathiasTowerPoset M hTM hT).P (mathiasTowerPoset M hTM hT).le
      (finSubsetsIn M ZFSet.omega) (ZFSet.pairSep (fun s p ↦ ∃ F ∈ finSubsetsIn M (aleph1In M),
        p = ZFSet.pair s F) (finSubsetsIn M ZFSet.omega) (mathiasTowerPoset M hTM hT).P) := by
  have h1 := aleph1In_mem (M := M)
  have hW := finSubsetsIn_mem (M := M) omega_mem
  have hF := finSubsetsIn_mem (M := M) h1
  have hP := (mathiasTowerPoset M hTM hT).P_mem
  have h0 : ∅ ∈ finSubsetsIn M (aleph1In M) :=
    (mem_finSubsetsIn h1).mpr ⟨empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
  have hm {s F : ZFSet.{u}} (hs : s ∈ finSubsetsIn M ZFSet.omega)
      (hF : F ∈ finSubsetsIn M (aleph1In M)) :
      ZFSet.pair s F ∈ (mathiasTowerPoset M hTM hT).P ∧ ZFSet.pair s (ZFSet.pair s F) ∈
        ZFSet.pairSep (fun s p ↦ ∃ F ∈ finSubsetsIn M (aleph1In M), p = ZFSet.pair s F)
          (finSubsetsIn M ZFSet.omega) (mathiasTowerPoset M hTM hT).P := by
    have h : ZFSet.pair s F ∈ (mathiasTowerPoset M hTM hT).P := ZFSet.pair_mem_prod.mpr ⟨hs, hF⟩
    exact ⟨h, ZFSet.mem_pairSep.mpr ⟨s, hs, _, h, rfl, F, hF, rfl⟩⟩
  refine ⟨hW, pairSep_mem (by zfdef) hW hP, isCountableIn_finSubsetsIn_omega, fun p hp ↦ ?_,
    fun s hs ↦ ⟨_, hm hs h0⟩, fun s hs p _ q _ hp hq ↦ ?_⟩
  · obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ⟨s, hs, (hm hs hF).2⟩
  · obtain ⟨_, _, _, _, he, F₁, hF₁, rfl⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨_, _, _, _, he, F₂, hF₂, rfl⟩ := ZFSet.mem_pairSep.mp hq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hF₁M, hs₁, hf₁⟩ := (mem_finSubsetsIn h1).mp hF₁
    obtain ⟨hF₂M, hs₂, hf₂⟩ := (mem_finSubsetsIn h1).mp hF₂
    have hU : F₁ ∪ F₂ ∈ finSubsetsIn M (aleph1In M) := (mem_finSubsetsIn h1).mpr
      ⟨union_mem hF₁M hF₂M, fun α hα ↦ (ZFSet.mem_union.mp hα).elim (fun h ↦ hs₁ h) fun h ↦ hs₂ h,
        isFiniteIn_union hF₁M hF₂M hf₁ hf₂⟩
    exact ⟨_, (hm hs hU).1, (hm hs hU).2, (mathiasTowerPoset_le_iff hTM hT hs hU hs hF₁).mpr
      ⟨fun _ h ↦ h, fun α hα ↦ ZFSet.mem_union.mpr (.inl hα), fun _ h h' ↦ (h' h).elim⟩,
      (mathiasTowerPoset_le_iff hTM hT hs hU hs hF₂).mpr
        ⟨fun _ h ↦ h, fun α hα ↦ ZFSet.mem_union.mpr (.inr hα), fun _ h h' ↦ (h' h).elim⟩⟩

/-- Martin's axiom at `ℵ₁` for the posets whose product with a ccc poset is ccc implies
`𝔱 > ℵ₁`. -/
theorem MartinAxiomFor.not_towerNumberEqAleph1In {T' : ForcingPoset M} (hT' : HasCCC M T')
    (hMA : MartinAxiomFor M T') : ¬ TowerNumberEqAleph1In M := by
  rintro ⟨T, hTM, hTower⟩
  let poset := mathiasTowerPoset M hTM hTower.2.1
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hFMω := finSubsetsIn_mem (M := M) hW
  have hFM1 := finSubsetsIn_mem (M := M) hω1M
  have hSC : IsSigmaCentredIn M poset :=
    (mathiasTowerPoset_isCentring hTM hTower.2.1).isSigmaCentredIn rfl rfl
  have hPInj : HasInjectionIn M poset.P (aleph1In M) :=
    hasInjectionIn_trans poset.P_mem (prod_mem hω1M hω1M) hω1M
      (hasInjectionIn_prod_map hFMω hFM1 hω1M hω1M
        (hasInjectionIn_trans hFMω hW hω1M isCountableIn_finSubsetsIn_omega
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
        (hasInjectionIn_finSubsetsIn hω1M hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
          (hasInjectionIn_refl hω1M)))
      (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Dense, hDα, hEk⟩ := mathiasTower_dense_family hTM hTower
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ :=
    hMA poset (b3_prod_hasCCC_of_sigmaCentred poset T' hSC hT') hPInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  let S := ZFSet.sep (fun n => ∃ p ∈ H, ∃ s ∈ finSubsetsIn M ZFSet.omega,
      ∃ F ∈ finSubsetsIn M (aleph1In M), p = ZFSet.pair s F ∧ n ∈ s) ZFSet.omega
  have hSM : S ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ s ∈ ρ 2, ∃ F ∈ ρ 3, p = ZFSet.pair s F ∧ ρ 0 ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 3 1))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [H, finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M)] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hHM
        · exact hFMω
        · exact hFM1)
    exact sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hW
  have hSInf : IsInfiniteSubOmega S := by
    refine ⟨ZFSet.sep_subset, fun k hkW => ?_⟩
    obtain ⟨p, hpH, hpE⟩ := hHMeet _ (hEk k hkW)
    obtain ⟨_, s, hs, F, hF, rfl, n, hns, hkn⟩ := ZFSet.mem_sep.mp hpE
    exact ⟨n, ZFSet.mem_sep.mpr ⟨((mem_finSubsetsIn hW).mp hs).2.1 hns,
      ZFSet.pair s F, hpH, s, hs, F, hF, rfl, hns⟩, hkn⟩
  obtain ⟨α, hα1, hNotSub⟩ := hTower.2.2.2.2 S
    ((mem_powersetIn hW).mpr ⟨hSM, ZFSet.sep_subset⟩) hSInf
  apply hNotSub
  obtain ⟨p₀, hp₀H, hp₀D⟩ := hHMeet _ (hDα α hα1)
  obtain ⟨_, s₀, hs₀, F₀, hF₀, rfl, hαF₀⟩ := ZFSet.mem_sep.mp hp₀D
  refine ⟨ZFSet.sUnion s₀, sUnion_finSubset_omega_mem hs₀, fun n hnS hNn => ?_⟩
  obtain ⟨hnW, p₁, hp₁H, s₁, hs₁, F₁, hF₁, rfl, hns₁⟩ := ZFSet.mem_sep.mp hnS
  obtain ⟨p₂, hp₂H, hp₂₀, hp₂₁⟩ := hHDir _ hp₀H _ hp₁H
  obtain ⟨s₂, hs₂, F₂, hF₂, rfl⟩ := ZFSet.mem_prod.mp (hHSub hp₂H)
  have hle₀ := (mathiasTowerPoset_le_iff hTM hTower.2.1 hs₂ hF₂ hs₀ hF₀).mp hp₂₀
  have hle₁ := (mathiasTowerPoset_le_iff hTM hTower.2.1 hs₂ hF₂ hs₁ hF₁).mp hp₂₁
  have hnNot : n ∉ s₀ := fun hns₀ => by
    have hSub : n ⊆ ZFSet.sUnion s₀ := fun z hz => ZFSet.mem_sUnion.mpr ⟨n, hns₀, hz⟩
    exact ZFSet.mem_irrefl _ (hSub hNn)
  exact hle₀.2.2 n (hle₁.1 hns₁) hnNot α hαF₀

/-- Martin's axiom at `ℵ₁` for the posets whose product with a ccc poset is ccc implies
`𝔟 > ℵ₁`. -/
theorem MartinAxiomFor.not_boundingNumberEqAleph1In {T : ForcingPoset M} (hT : HasCCC M T)
    (hMA : MartinAxiomFor M T) : ¬ BoundingNumberEqAleph1In M :=
  b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In fun Q hQ ↦
    hMA Q (b3_prod_hasCCC_of_sigmaCentred Q T hQ hT)

/-- Martin's axiom at `ℵ₁` for the posets whose product with a ccc poset is ccc implies
`cov(ℳ) > ℵ₁`. -/
theorem MartinAxiomFor.not_meagreCoveringEqAleph1In {T : ForcingPoset M} (hT : HasCCC M T)
    (hMA : MartinAxiomFor M T) : ¬ MeagreCoveringEqAleph1In M :=
  not_meagreCoveringEqAleph1In_of_countable_forcing fun P hP ↦
    hMA P (b3_prod_hasCCC_of_sigmaCentred P T (isSigmaCentredIn_of_isCountableIn P hP) hT)
      (hasInjectionIn_trans P.P_mem omega_mem aleph1In_mem hP
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))

end TopologyByExample.Forcing.CoherentTree
