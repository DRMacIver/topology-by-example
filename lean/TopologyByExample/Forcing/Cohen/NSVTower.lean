/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.ChainCondition
public import TopologyByExample.Forcing.Cohen.ClubGuessing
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
# Cohen reals and a tower

Let `B` be an increasing `ω₁`-tower in the ground model, and intersect its members with a Cohen real
`c`. Then for each club `C` of the ground model the poset `P(A, C)` of the new sequence `A` is ccc
in the extension by `c`. So there is a model of `𝔠 = ℵ₂` with the principle `♣*` and an increasing
`ω₁`-tower whose posets for all clubs are ccc.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- For every condition `p` of `nsvPoset M₁ A C₀` the singleton `{((C₀, 0), p)}` is a condition of
`nsvProdPoset`. -/
private theorem cohen_one_nsv_singleton_mem (M₀ : CTM.{u})
    {B : ZFSet.{u}} (hBM₀ : B ∈ M₀.carrier)
    {Gc : Set ZFSet.{u}}
    (hGc : IsGeneric (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))) Gc)
    {A : ZFSet.{u}} (hAM₁ : A ∈ (M₀.extend _ hGc).carrier)
    (hAEq : ∀ α ∈ aleph1In M₀.carrier, apply A α = apply B α ∩ cohenReal1 M₀ hGc)
    {C₀ : ZFSet.{u}} (hC₀M₀ : C₀ ∈ M₀.carrier) (hC₀Club : IsClubIn M₀.carrier C₀) :
    let poset_c := cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))
    let M₁ := M₀.extend poset_c hGc
    have : TransitiveModel M₀.carrier := M₀.model
    have : TransitiveModel M₁.carrier := M₁.model
    let Q := nsvProdPoset M₀.carrier M₁.carrier (subset_genericExtension poset_c hGc.one_mem)
      hBM₀ (cohenReal1_mem M₀ hGc)
    let P0 := nsvPoset M₁.carrier A C₀ hAM₁ (subset_genericExtension poset_c hGc.one_mem hC₀M₀)
    ∀ p ∈ P0.P, ({ZFSet.pair (ZFSet.pair C₀ (∅ : ZFSet.{u})) p} : ZFSet.{u}) ∈ Q.P := by
  let h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset_c := cohenPoset M₀.carrier (zfNat 1) h1NatM
  let M₁ := M₀.extend poset_c hGc
  have : TransitiveModel M₀.carrier := M₀.model
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension poset_c hGc.one_mem
  have hCCC_c : HasCCC M₀.carrier poset_c := cohenPoset_hasCCC h1NatM
  have h1Eq : aleph1In M₁.carrier = aleph1In M₀.carrier := ccc_aleph1In_eq M₀ poset_c hCCC_c hGc
  let c := cohenReal1 M₀ hGc
  have hcM₁ : c ∈ M₁.carrier := cohenReal1_mem M₀ hGc
  let Q := nsvProdPoset M₀.carrier M₁.carrier hSub01 hBM₀ hcM₁
  let P0 := nsvPoset M₁.carrier A C₀ hAM₁ (hSub01 hC₀M₀)
  let idx := ZFSet.pair C₀ (∅ : ZFSet.{u})
  have hC₀In : C₀ ∈ clubsIn M₀.carrier := mem_clubsIn.mpr ⟨hC₀M₀, hC₀Club⟩
  have hIdxIn : idx ∈ nsvProdIdx M₀.carrier :=
    ZFSet.pair_mem_prod.mpr ⟨hC₀In, ZFSet.omega_zero⟩
  have hNSVBasicEq : ∀ ξ ∈ aleph1In M₀.carrier, ∀ α ∈ aleph1In M₀.carrier, ∀ k,
      nsvBasicSet A ξ α k = nsvBasicSet B ξ α k ∩ c := by
    intro ξ hξ α hα k; ext n
    simp only [nsvBasicSet_mem_iff, ZFSet.mem_inter, hAEq α hα, hAEq ξ hξ]
    tauto
  have hInQP : ∀ p ∈ P0.P, ({ZFSet.pair idx p} : ZFSet.{u}) ∈ Q.P := by
    intro p hpP
    obtain ⟨F₀, hF₀, F₁, hF₁, rfl, hDisj⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp hpP
    have hSM₀ := nsvTriplesIn_mem (M := M₀.carrier) hC₀M₀
    have hTriEq : nsvTriplesIn M₁.carrier C₀ = nsvTriplesIn M₀.carrier C₀ := by
      ext t; simp only [mem_nsvTriplesIn, h1Eq]
    have hFinEq : finSubsetsIn M₁.carrier (nsvTriplesIn M₁.carrier C₀) =
        finSubsetsIn M₀.carrier (nsvTriplesIn M₀.carrier C₀) := by
      rw [hTriEq]; exact finSubsetsIn_eq_of_subset hSub01 hSM₀
    have hF₀M₀ : F₀ ∈ finSubsetsIn M₀.carrier (nsvTriplesIn M₀.carrier C₀) := hFinEq ▸ hF₀
    have hF₁M₀ : F₁ ∈ finSubsetsIn M₀.carrier (nsvTriplesIn M₀.carrier C₀) := hFinEq ▸ hF₁
    have hF₀All : F₀ ∈ finSubsetsIn M₀.carrier (nsvAllTriples M₀.carrier) := by
      obtain ⟨hM, hS, hFin⟩ := (mem_finSubsetsIn hSM₀).mp hF₀M₀
      exact (mem_finSubsetsIn nsvAllTriples_mem).mpr ⟨hM, fun t ht => by
        obtain ⟨ξ, hξ, α, hα, k, hk, rfl, _, _⟩ := mem_nsvTriplesIn.mp (hS ht)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩, hk⟩, hFin⟩
    have hF₁All : F₁ ∈ finSubsetsIn M₀.carrier (nsvAllTriples M₀.carrier) := by
      obtain ⟨hM, hS, hFin⟩ := (mem_finSubsetsIn hSM₀).mp hF₁M₀
      exact (mem_finSubsetsIn nsvAllTriples_mem).mpr ⟨hM, fun t ht => by
        obtain ⟨ξ, hξ, α, hα, k, hk, rfl, _, _⟩ := mem_nsvTriplesIn.mp (hS ht)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩, hk⟩, hFin⟩
    have hpAll : ZFSet.pair F₀ F₁ ∈ nsvAllConds M₀.carrier :=
      ZFSet.pair_mem_prod.mpr ⟨hF₀All, hF₁All⟩
    have hpM₀ : ZFSet.pair F₀ F₁ ∈ M₀.carrier := TransitiveModel.trans nsvAllConds_mem hpAll
    have hSingRaw : ({ZFSet.pair idx (ZFSet.pair F₀ F₁)} : ZFSet.{u}) ∈ nsvProdRaw M₀.carrier := by
      rw [mem_nsvProdRaw (M := M₀.carrier)]
      refine ⟨(mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mpr
        ⟨TransitiveModel.singleton_mem (TransitiveModel.pair_mem
          (TransitiveModel.trans nsvProdIdx_mem hIdxIn) hpM₀),
        fun z hz => by
          rw [ZFSet.mem_singleton.mp hz]; exact ZFSet.pair_mem_prod.mpr ⟨hIdxIn, hpAll⟩,
        ⟨fun z hz => ⟨idx, ZFSet.pair F₀ F₁, ZFSet.mem_singleton.mp hz⟩,
         fun x y₁ y₂ h1 h2 => (ZFSet.pair_inj.mp ((ZFSet.mem_singleton.mp h1).trans
           (ZFSet.mem_singleton.mp h2).symm)).2⟩, ?_⟩, fun i _ C n hiEq F₀' F₁' hmem => ?_⟩
      · have hDomEq : dom ({ZFSet.pair idx (ZFSet.pair F₀ F₁)} : ZFSet.{u}) = {idx} := by
          ext x; simp only [mem_dom, ZFSet.mem_singleton, ZFSet.pair_inj]
          exact ⟨fun ⟨_, h, _⟩ => h, fun h => ⟨ZFSet.pair F₀ F₁, h, rfl⟩⟩
        rw [hDomEq]
        exact isFiniteIn_insert (TransitiveModel.trans nsvProdIdx_mem hIdxIn)
          (TransitiveModel.empty_mem M₀.carrier) isFiniteIn_empty
      · obtain ⟨hiIdx, hFF⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hmem)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hiEq.symm.trans hiIdx)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hFF
        exact ⟨((mem_finSubsetsIn hSM₀).mp hF₀M₀).2.1,
          ((mem_finSubsetsIn hSM₀).mp hF₁M₀).2.1⟩
    refine (mem_nsvProdP (M₀ := M₀.carrier)).mpr ⟨hSingRaw, fun n hnBad hnc => ?_⟩
    obtain ⟨_, i, F₀', F₁', hmem, t₀, ht₀, t₁, ht₁,
      ⟨ξ₀, α₀, k₀, ht₀Eq, h0⟩, ⟨ξ₁, α₁, k₁, ht₁Eq, h1⟩⟩ := ZFSet.mem_sep.mp hnBad
    obtain ⟨_, hFF⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hmem)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hFF
    have hξ₀1 : ξ₀ ∈ aleph1In M₀.carrier := by
      obtain ⟨ξ', hξ', α', _, k', _, hE, _, _⟩ := mem_nsvTriplesIn.mp
        (((mem_finSubsetsIn hSM₀).mp hF₀M₀).2.1 ht₀)
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₀Eq.symm.trans hE)).1).1.symm ▸ hξ'
    have hα₀1 : α₀ ∈ aleph1In M₀.carrier := by
      obtain ⟨ξ', _, α', hα', k', _, hE, _, _⟩ := mem_nsvTriplesIn.mp
        (((mem_finSubsetsIn hSM₀).mp hF₀M₀).2.1 ht₀)
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₀Eq.symm.trans hE)).1).2.symm ▸ hα'
    have hξ₁1 : ξ₁ ∈ aleph1In M₀.carrier := by
      obtain ⟨ξ', hξ', α', _, k', _, hE, _, _⟩ := mem_nsvTriplesIn.mp
        (((mem_finSubsetsIn hSM₀).mp hF₁M₀).2.1 ht₁)
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₁Eq.symm.trans hE)).1).1.symm ▸ hξ'
    have hα₁1 : α₁ ∈ aleph1In M₀.carrier := by
      obtain ⟨ξ', _, α', hα', k', _, hE, _, _⟩ := mem_nsvTriplesIn.mp
        (((mem_finSubsetsIn hSM₀).mp hF₁M₀).2.1 ht₁)
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₁Eq.symm.trans hE)).1).2.symm ▸ hα'
    have h0A : n ∈ nsvBasicSet A ξ₀ α₀ k₀ := by
      rw [hNSVBasicEq ξ₀ hξ₀1 α₀ hα₀1 k₀]; exact ZFSet.mem_inter.mpr ⟨h0, hnc⟩
    have h1A : n ∈ nsvBasicSet A ξ₁ α₁ k₁ := by
      rw [hNSVBasicEq ξ₁ hξ₁1 α₁ hα₁1 k₁]; exact ZFSet.mem_inter.mpr ⟨h1, hnc⟩
    exact hDisj t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ ht₀Eq ξ₁ α₁ k₁ ht₁Eq n h0A h1A
  exact hInQP

/-- In `M₁ = M₀[Add(ω, 1)]`, for every club `C₀ ∈ clubsIn M₀`, `nsvPoset M₁ A C₀` has CCC (by
embedding into the `(C₀, 0)`-coordinate of `nsvProdPoset`). -/
theorem cohenPoset_one_nsvPoset_hasCCC (M₀ : CTM.{u})
    {B : ZFSet.{u}} (hBM₀ : B ∈ M₀.carrier) (hBTower : IsIncOmega1TowerIn M₀.carrier B)
    {Gc : Set ZFSet.{u}}
    (hGc : IsGeneric (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))) Gc)
    {A : ZFSet.{u}} (hAM₁ : A ∈ (M₀.extend _ hGc).carrier)
    (hAEq : ∀ α ∈ aleph1In M₀.carrier, apply A α = apply B α ∩ cohenReal1 M₀ hGc)
    {C₀ : ZFSet.{u}} (hC₀M₀ : C₀ ∈ M₀.carrier) (hC₀Club : IsClubIn M₀.carrier C₀) :
    HasCCC (M₀.extend _ hGc).carrier
      (nsvPoset (M₀.extend _ hGc).carrier A C₀ hAM₁
        (subset_genericExtension _ hGc.one_mem hC₀M₀)) := by
  let h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset_c := cohenPoset M₀.carrier (zfNat 1) h1NatM
  let M₁ := M₀.extend poset_c hGc
  have : TransitiveModel M₀.carrier := M₀.model
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension poset_c hGc.one_mem
  have hCCC_c : HasCCC M₀.carrier poset_c := cohenPoset_hasCCC h1NatM
  have h1Eq : aleph1In M₁.carrier = aleph1In M₀.carrier := ccc_aleph1In_eq M₀ poset_c hCCC_c hGc
  let c := cohenReal1 M₀ hGc
  have hcM₁ : c ∈ M₁.carrier := cohenReal1_mem M₀ hGc
  have hcSub : c ⊆ ZFSet.omega := fun n hn => ((mem_cohenReal1_iff M₀ hGc).mp hn).1
  let Q := nsvProdPoset M₀.carrier M₁.carrier hSub01 hBM₀ hcM₁
  have hQCCC : HasCCC M₁.carrier Q := nsvProdPoset_hasCCC M₀ hBM₀ hBTower hGc
  let P0 := nsvPoset M₁.carrier A C₀ hAM₁ (hSub01 hC₀M₀)
  -- Embed `p ∈ P0.P` as the singleton function `{(pair C₀ ∅, p)} ∈ Q.P`!
  let idx := ZFSet.pair C₀ (∅ : ZFSet.{u})
  have hC₀In : C₀ ∈ clubsIn M₀.carrier := mem_clubsIn.mpr ⟨hC₀M₀, hC₀Club⟩
  have hIdxIn : idx ∈ nsvProdIdx M₀.carrier :=
    ZFSet.pair_mem_prod.mpr ⟨hC₀In, ZFSet.omega_zero⟩
  have hIdxM₁ : idx ∈ M₁.carrier :=
    hSub01 (TransitiveModel.pair_mem hC₀M₀ (TransitiveModel.empty_mem M₀.carrier))
  -- Check that `{(idx, p)} ∈ Q.P` for every `p ∈ P0.P` and preserves incompatibility!
  have hNSVBasicEq : ∀ ξ ∈ aleph1In M₀.carrier, ∀ α ∈ aleph1In M₀.carrier, ∀ k,
      nsvBasicSet A ξ α k = nsvBasicSet B ξ α k ∩ c := by
    intro ξ hξ α hα k; ext n
    simp only [nsvBasicSet_mem_iff, ZFSet.mem_inter, hAEq α hα, hAEq ξ hξ]
    tauto
  have hInQP : ∀ p ∈ P0.P, ({ZFSet.pair idx p} : ZFSet.{u}) ∈ Q.P :=
    cohen_one_nsv_singleton_mem M₀ hBM₀ hGc hAM₁ hAEq hC₀M₀ hC₀Club
  -- Now map any antichain `X` in `P0` injectively to an antichain in `Q`!
  intro X hXM₁ hXAnti
  let emb := ZFSet.sep (fun z => ∃ p ∈ X, ∃ q ∈ Q.P, z = ZFSet.pair p q ∧
      (∀ w ∈ q, w = ZFSet.pair idx p) ∧ ZFSet.pair idx p ∈ q) (ZFSet.prod X Q.P)
  have hEmbM : emb ∈ M₁.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair p q ∧
          (∀ w ∈ q, w = ZFSet.pair (ρ 3) p) ∧ ZFSet.pair (ρ 3) p ∈ q) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.isPair 6 2 0)).and (PureDelta0.pair_mem 5 1 0))))
    have hD1 := hRaw.toDefinable1 (M := M₁.carrier) [X, Q.P, idx] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hXM₁
      · exact Q.P_mem
      · exact hIdxM₁)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hXM₁ Q.P_mem)
  have hEmbInj : IsInjection X Q.P emb := by
    refine ⟨⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ q _ h1 h2 => ?_⟩
    · have hqIn : ({ZFSet.pair idx p} : ZFSet.{u}) ∈ Q.P := hInQP p (hXAnti.1 hp)
      refine ⟨{ZFSet.pair idx p}, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hqIn⟩,
        p, hp, {ZFSet.pair idx p}, hqIn, rfl, fun w hw => ZFSet.mem_singleton.mp hw,
        ZFSet.mem_singleton.mpr rfl⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, hall, hmem⟩ := ZFSet.mem_sep.mp hq'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      ext w; rw [ZFSet.mem_singleton]; exact ⟨hall w, fun h => h ▸ hmem⟩
    · obtain ⟨_, _, _, _, _, hp1, hall1, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, _, hmem2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact (ZFSet.pair_inj.mp (hall1 _ hmem2)).2.symm
  let Y := ran emb
  have hYM : Y ∈ M₁.carrier := ran_mem hEmbM
  have hYAnti : Q.IsAntichain Y := by
    refine ⟨fun q hq => by
      obtain ⟨p, hpq⟩ := mem_ran.mp hq
      exact (ZFSet.pair_mem_prod.mp (hEmbInj.1.1 hpq)).2, fun q₁ hq₁ q₂ hq₂ hne hComp => ?_⟩
    obtain ⟨p₁, h1⟩ := mem_ran.mp hq₁; obtain ⟨p₂, h2⟩ := mem_ran.mp hq₂
    have hp₁X := (ZFSet.pair_mem_prod.mp (hEmbInj.1.1 h1)).1
    have hp₂X := (ZFSet.pair_mem_prod.mp (hEmbInj.1.1 h2)).1
    have hpne : p₁ ≠ p₂ := fun h => hne ((isFunction_of_isFunc hEmbInj.1).2 p₁ q₁ q₂ h1 (h ▸ h2))
    obtain ⟨_, _, _, _, _, heq1, hall1, hmem1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, heq2, hall2, hmem2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    have hq₁Eq : q₁ = {ZFSet.pair idx p₁} := ZFSet.ext fun w => by
      rw [ZFSet.mem_singleton]; exact ⟨hall1 w, fun h => h ▸ hmem1⟩
    have hq₂Eq : q₂ = {ZFSet.pair idx p₂} := ZFSet.ext fun w => by
      rw [ZFSet.mem_singleton]; exact ⟨hall2 w, fun h => h ▸ hmem2⟩
    -- From `Q.Compat q₁ q₂`, deduce `P0.Compat p₁ p₂`!
    obtain ⟨F₀, hF₀, F₁, hF₁, hp₁Eq, hD₁⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp (hXAnti.1 hp₁X)
    obtain ⟨G₀, hG₀, G₁, hG₁, hp₂Eq, hD₂⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp (hXAnti.1 hp₂X)
    have hCross := (nsvProdPoset_compat_iff hSub01 hBM₀ hcM₁
      (ZFSet.pair_mem_prod.mp (hEmbInj.1.1 h1)).2
      (ZFSet.pair_mem_prod.mp (hEmbInj.1.1 h2)).2).mp hComp
    have hCompP0 : P0.Compat p₁ p₂ := by
      rw [hp₁Eq, hp₂Eq, nsvPoset_compat_iff hAM₁ (hSub01 hC₀M₀) (hp₁Eq ▸ hXAnti.1 hp₁X)
        (hp₂Eq ▸ hXAnti.1 hp₂X)]
      have hSM₀ := nsvTriplesIn_mem (M := M₀.carrier) hC₀M₀
      have hTriEq : nsvTriplesIn M₁.carrier C₀ = nsvTriplesIn M₀.carrier C₀ := by
        ext t; simp only [mem_nsvTriplesIn, h1Eq]
      have hFinEq : finSubsetsIn M₁.carrier (nsvTriplesIn M₁.carrier C₀) =
          finSubsetsIn M₀.carrier (nsvTriplesIn M₀.carrier C₀) := by
        rw [hTriEq]; exact finSubsetsIn_eq_of_subset hSub01 hSM₀
      have hMem1 : ZFSet.pair idx (ZFSet.pair F₀ F₁) ∈ q₁ := hp₁Eq ▸ hmem1
      have hMem2 : ZFSet.pair idx (ZFSet.pair G₀ G₁) ∈ q₂ := hp₂Eq ▸ hmem2
      refine ⟨fun t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ ht₀Eq ξ₁ α₁ k₁ ht₁Eq n hn₀ hn₁ => ?_,
        fun t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ ht₀Eq ξ₁ α₁ k₁ ht₁Eq n hn₀ hn₁ => ?_⟩
      · have hξ₀1 : ξ₀ ∈ aleph1In M₀.carrier := by
          obtain ⟨ξ', hξ', _, _, _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_finSubsetsIn hSM₀).mp (hFinEq ▸ hF₀)).2.1 ht₀)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₀Eq.symm.trans hE)).1).1.symm ▸ hξ'
        have hα₀1 : α₀ ∈ aleph1In M₀.carrier := by
          obtain ⟨_, _, α', hα', _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_finSubsetsIn hSM₀).mp (hFinEq ▸ hF₀)).2.1 ht₀)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₀Eq.symm.trans hE)).1).2.symm ▸ hα'
        have hξ₁1 : ξ₁ ∈ aleph1In M₀.carrier := by
          obtain ⟨ξ', hξ', _, _, _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_finSubsetsIn hSM₀).mp (hFinEq ▸ hG₁)).2.1 ht₁)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₁Eq.symm.trans hE)).1).1.symm ▸ hξ'
        have hα₁1 : α₁ ∈ aleph1In M₀.carrier := by
          obtain ⟨_, _, α', hα', _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_finSubsetsIn hSM₀).mp (hFinEq ▸ hG₁)).2.1 ht₁)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₁Eq.symm.trans hE)).1).2.symm ▸ hα'
        rw [hNSVBasicEq ξ₀ hξ₀1 α₀ hα₀1 k₀, ZFSet.mem_inter] at hn₀
        rw [hNSVBasicEq ξ₁ hξ₁1 α₁ hα₁1 k₁, ZFSet.mem_inter] at hn₁
        exact hCross n (ZFSet.mem_sep.mpr ⟨hcSub hn₀.2, idx, F₀, F₁, G₀, G₁,
          hMem1, hMem2, Or.inl ⟨t₀, ht₀, t₁, ht₁, ⟨ξ₀, α₀, k₀, ht₀Eq, hn₀.1⟩,
            ⟨ξ₁, α₁, k₁, ht₁Eq, hn₁.1⟩⟩⟩) hn₀.2
      · have hξ₀1 : ξ₀ ∈ aleph1In M₀.carrier := by
          obtain ⟨ξ', hξ', _, _, _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_finSubsetsIn hSM₀).mp (hFinEq ▸ hG₀)).2.1 ht₀)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₀Eq.symm.trans hE)).1).1.symm ▸ hξ'
        have hα₀1 : α₀ ∈ aleph1In M₀.carrier := by
          obtain ⟨_, _, α', hα', _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_finSubsetsIn hSM₀).mp (hFinEq ▸ hG₀)).2.1 ht₀)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₀Eq.symm.trans hE)).1).2.symm ▸ hα'
        have hξ₁1 : ξ₁ ∈ aleph1In M₀.carrier := by
          obtain ⟨ξ', hξ', _, _, _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_finSubsetsIn hSM₀).mp (hFinEq ▸ hF₁)).2.1 ht₁)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₁Eq.symm.trans hE)).1).1.symm ▸ hξ'
        have hα₁1 : α₁ ∈ aleph1In M₀.carrier := by
          obtain ⟨_, _, α', hα', _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_finSubsetsIn hSM₀).mp (hFinEq ▸ hF₁)).2.1 ht₁)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₁Eq.symm.trans hE)).1).2.symm ▸ hα'
        rw [hNSVBasicEq ξ₀ hξ₀1 α₀ hα₀1 k₀, ZFSet.mem_inter] at hn₀
        rw [hNSVBasicEq ξ₁ hξ₁1 α₁ hα₁1 k₁, ZFSet.mem_inter] at hn₁
        exact hCross n (ZFSet.mem_sep.mpr ⟨hcSub hn₀.2, idx, F₀, F₁, G₀, G₁,
          hMem1, hMem2, Or.inr ⟨t₀, ht₀, t₁, ht₁, ⟨ξ₀, α₀, k₀, ht₀Eq, hn₀.1⟩,
            ⟨ξ₁, α₁, k₁, ht₁Eq, hn₁.1⟩⟩⟩) hn₀.2
    exact hXAnti.2 p₁ hp₁X p₂ hp₂X hpne hCompP0
  have hXInjY : HasInjectionIn M₁.carrier X Y :=
    ⟨emb, hEmbM, ⟨fun z hz => by
      obtain ⟨p, hp, q, _, rfl⟩ := ZFSet.mem_prod.mp (hEmbInj.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hp, mem_ran.mpr ⟨p, hz⟩⟩, hEmbInj.1.2⟩,
      fun p₁ hp₁ p₂ hp₂ q _ h1 h2 => hEmbInj.2 p₁ hp₁ p₂ hp₂ q
        (ZFSet.pair_mem_prod.mp (hEmbInj.1.1 h1)).2 h1 h2⟩
  exact isCountableIn_of_hasInjectionIn hXM₁ hYM hXInjY (hQCCC Y hYM hYAnti)

/-- The Cohen model over `L`: forcing with `Add(ω, 1) * Add(ω, ω₂)` gives a model with `𝔠 = ℵ₂`
in which `♣*` holds and there is an NSV tower. -/
theorem exists_ctm_cohen_nsvTower_profile :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      ClubGuessingStarIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier ∧
      ExistsNSVTowerIn M.carrier := by
  obtain ⟨M₀, _, hGCH₀, hDS₀, hD₀⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH₀
  have hClub₀ : ClubGuessingStarIn M₀.carrier := diamondStarIn_implies_clubGuessingStarIn hDS₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD₀
  obtain ⟨B₀, hB₀M, hB₀⟩ := exists_incOmega1Tower_of_ch hCH₀
  -- Step 1: Add one Cohen real `c` to get `M₁ = M₀[c]` with `GCH`, `♣*`, `ST`, and NSV tower `A`.
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let pos1 := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have hCCC1 : HasCCC M₀.carrier pos1 := cohenPoset_hasCCC h1NatM
  obtain ⟨Gc, hGc, _⟩ := exists_generic M₀ pos1 pos1.one_mem_P
  let M₁ := M₀.extend pos1 hGc
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension pos1 hGc.one_mem
  have h1Eq01 : aleph1In M₁.carrier = aleph1In M₀.carrier := ccc_aleph1In_eq M₀ pos1 hCCC1 hGc
  have hGCH₁ : GCHIn M₁.carrier :=
    countable_forcing_preserves_gchIn M₀ pos1
      (isCountableIn_cohenPoset_of_isCountableIn h1NatM
        (isCountableIn_of_isFiniteIn h1NatM (isFiniteIn_zfNat 1))) hGc hGCH₀
  have hCH₁ : CHIn M₁.carrier := gchIn_implies_chIn hGCH₁
  have hClub₁ : ClubGuessingStarIn M₁.carrier :=
    cohenPoset_preserves_clubGuessingStarIn M₀ h1NatM hGc hClub₀
  have hS₁ : IsBinarySouslinTreeIn M₁.carrier S₀ :=
    cohenPoset_preserves_binarySouslinTree M₀ h1NatM hGc hS₀M hS₀
  obtain ⟨T₁, hT₁M, hT₁⟩ := chIn_implies_towerNumberEqAleph1In hCH₁
  obtain ⟨A, hAM₁, hATower₁, hAEq⟩ := exists_cohen_intersected_tower M₀ hB₀M hB₀ hGc
  -- Step 2: Force over `M₁` with `Add(ω, ω₂^{M₁})`.
  let pos2 := cohenPoset M₁.carrier (aleph2In M₁.carrier) aleph2In_mem
  have hCCC2 : HasCCC M₁.carrier pos2 := cohenPoset_hasCCC aleph2In_mem
  have hP2Inj : HasInjectionIn M₁.carrier pos2.P (aleph2In M₁.carrier) :=
    hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨G, hG, _⟩ := exists_generic M₁ pos2 pos2.one_mem_P
  let M₂ := M₁.extend pos2 hG
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension pos2 hG.one_mem
  have h1Eq12 : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ pos2 hCCC2 hG
  obtain ⟨hC2, hP1, hNotCH, hNotD⟩ := cohenPoset_aleph2_cardinal_axioms M₁ hGCH₁ hG
  obtain ⟨_, _, hNotPowGe⟩ := ccc_aleph2_poset_cardinal_bounds M₁ pos2 hCCC2 hP2Inj hGCH₁ hG
  have hB1 := cohenPoset_preserves_boundingNumberEqAleph1 M₁ hCH₁ aleph2In_mem hG
  have hT1₂ : TowerNumberEqAleph1In M₂.carrier :=
    ⟨T₁, hSub12 hT₁M, cohenPoset_preserves_omega1_tower M₁ aleph2In_mem hG hT₁M hT₁⟩
  have hNotTC := not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1₂
  have hST : ExistsBinarySouslinTreeIn M₂.carrier :=
    ⟨S₀, hSub12 (hSub01 hS₀M),
      cohenPoset_preserves_binarySouslinTree M₁ aleph2In_mem hG (hSub01 hS₀M) hS₁⟩
  have hClub : ClubGuessingStarIn M₂.carrier :=
    cohenPoset_preserves_clubGuessingStarIn M₁ aleph2In_mem hG hClub₁
  have hS1 := cohenPoset_preserves_splitting_aleph1 M₁ hCH₁ aleph2In_mem hG
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn M₂.carrier :=
    fun hPC => hNotTC (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC)
  have hNSV : ExistsNSVTowerIn M₂.carrier := by
    have hATower₂ : IsIncOmega1TowerIn M₂.carrier A := by
      refine ⟨⟨fun pr hpr => ?_, fun α hα => hATower₁.1.2 α (h1Eq12 ▸ hα)⟩,
        fun α hα => hATower₁.2.1 α (h1Eq12 ▸ hα),
        fun α hα β hβ => hATower₁.2.2 α (h1Eq12 ▸ hα) β (h1Eq12 ▸ hβ)⟩
      obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hATower₁.1.1 hpr)
      obtain ⟨haM₁,
        haSub⟩ := (TransitiveModel.mem_powersetIn (M := M₁.carrier) TransitiveModel.omega_mem).mp ha
      exact ZFSet.pair_mem_prod.mpr ⟨h1Eq12.symm ▸ hα,
        (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr ⟨hSub12 haM₁, haSub⟩⟩
    refine ⟨A, hSub12 hAM₁, hATower₂, fun C hCM₂ hCClub => ?_⟩
    obtain ⟨C₁, hC₁M₁, hC₁Club,
      hC₁Sub⟩ := ccc_club_contains_ground_club M₁ pos2 hCCC2 hG hCM₂ hCClub
    obtain ⟨C₀, hC₀M₀, hC₀Club,
      hC₀Sub⟩ := ccc_club_contains_ground_club M₀ pos1 hCCC1 hGc hC₁M₁ hC₁Club
    have hCCC₀ := cohenPoset_one_nsvPoset_hasCCC M₀ hB₀M hB₀ hGc hAM₁ hAEq hC₀M₀ hC₀Club
    have hPres := cohenPoset_preserves_hasCCC M₁ aleph2In_mem hG
      (nsvPoset M₁.carrier A C₀ hAM₁ (hSub01 hC₀M₀)) hCCC₀
    have hPEq : nsvPosetP M₂.carrier A C₀ = nsvPosetP M₁.carrier A C₀ :=
      nsvPosetP_eq_of_aleph1_eq hSub12 h1Eq12 (hSub01 hC₀M₀)
    have hCCC₀₂ : HasCCC M₂.carrier
        (nsvPoset M₂.carrier A C₀ (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀))) := by
      intro X hXM hXAnti
      refine hPres X hXM ⟨fun p hp => by
          change p ∈ nsvPosetP M₁.carrier A C₀; rw [← hPEq]; exact hXAnti.1 hp, ?_⟩
      intro p hp q hq hne hComp
      obtain ⟨w, hwP, hwp, hwq⟩ := hComp
      have hp1 : p ∈ nsvPosetP M₁.carrier A C₀ := hPEq ▸ hXAnti.1 hp
      have hq1 : q ∈ nsvPosetP M₁.carrier A C₀ := hPEq ▸ hXAnti.1 hq
      have hw1 : w ∈ nsvPosetP M₁.carrier A C₀ := hwP
      obtain ⟨Fp0, _, Fp1, _, hpEq, _⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp hp1
      obtain ⟨Fq0, _, Fq1, _, hqEq, _⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp hq1
      obtain ⟨Fw0, _, Fw1, _, hwEq, _⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp hw1
      have h1 := (nsvPoset_le_iff hAM₁ (hSub01 hC₀M₀) (hwEq ▸ hw1) (hpEq ▸ hp1)).mp
        (hwEq ▸ hpEq ▸ hwp)
      have h2 := (nsvPoset_le_iff hAM₁ (hSub01 hC₀M₀) (hwEq ▸ hw1) (hqEq ▸ hq1)).mp
        (hwEq ▸ hqEq ▸ hwq)
      have hw2 : ZFSet.pair Fw0 Fw1 ∈ nsvPosetP M₂.carrier A C₀ := by
        rw [hPEq, ← hwEq]; exact hw1
      have hle1 : (nsvPoset M₂.carrier A C₀ (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀))).Le
          (ZFSet.pair Fw0 Fw1) p := by
        rw [hpEq]
        exact (nsvPoset_le_iff (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀)) hw2
          (hpEq ▸ hXAnti.1 hp)).mpr h1
      have hle2 : (nsvPoset M₂.carrier A C₀ (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀))).Le
          (ZFSet.pair Fw0 Fw1) q := by
        rw [hqEq]
        exact (nsvPoset_le_iff (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀)) hw2
          (hqEq ▸ hXAnti.1 hq)).mpr h2
      exact hXAnti.2 p hp q hq hne ⟨ZFSet.pair Fw0 Fw1, hw2, hle1, hle2⟩
    exact nsvPoset_hasCCC_of_subset (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀)) hCM₂
      (fun x hx => hC₁Sub (hC₀Sub hx)) hCCC₀₂
  exact ⟨M₂, hNotCH, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2,
    hNotPowGe, hP1, hB1, hT1₂, hNotTC, hNotD, hST, hClub, hS1, hNotPC,
    fun hMA => hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA),
    fun hMA => martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA hS1,
    hNSV⟩

end

end TopologyByExample.Forcing
