/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Cohen.Power
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.CountablyClosed
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Countable subsets of `ω₂` under CH

Under CH there are at most `ℵ₂` countable subsets of `ω₂` and at most `ℵ₂` functions from `ω` to
`ω₂`. So `ℵ₂` Cohen reals over a model of CH make the continuum `ℵ₂`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section CHCardinalBounds

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under `CH`, `|cntSubsetsIn M ω₂| ≤ ℵ₂` inside `M` (without needing `GCH`). -/
private theorem b2_hasInjectionIn_cntSubsets_aleph2_of_ch (hCH : CHIn M) :
    HasInjectionIn M (cntSubsetsIn M (aleph2In M)) (aleph2In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hC2M : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  -- `F : ω₂ → 𝒫(cntSubsetsIn M ω₂)` sends `δ ↦ { S ∈ cntSubsetsIn M ω₂ | S ⊆ δ }`.
  let F := ZFSet.sep (fun pr => ∃ δ ∈ aleph2In M,
    ∃ B ∈ TransitiveModel.powersetIn M (cntSubsetsIn M (aleph2In M)), pr = ZFSet.pair δ B ∧
      ∀ S ∈ cntSubsetsIn M (aleph2In M), S ∈ B ↔ S ⊆ δ)
    (ZFSet.prod (aleph2In M) (TransitiveModel.powersetIn M (cntSubsetsIn M (aleph2In M))))
  have hPC2M := TransitiveModel.powersetIn_mem hC2M
  have hFM : F ∈ M := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const hTrans h2M (Delta0Pred.bex_const hTrans hPC2M
      ((Delta0Pred.isPair hTrans hNe 1 0 2).and
        (Delta0Pred.ball_const hTrans hC2M
          ((Delta0Pred.mem hNe 0 1).iff (Delta0Pred.subset hTrans hNe 0 2)))))).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem h2M hPC2M)
  have hFFunc :
      ZFSet.IsFunc (aleph2In M) (TransitiveModel.powersetIn M (cntSubsetsIn M (aleph2In M)))
        F := by
    refine ⟨ZFSet.sep_subset, fun δ hδ2 => ?_⟩
    have hδM := hTrans h2M hδ2
    let Bδ := ZFSet.sep (fun S => S ⊆ δ) (cntSubsetsIn M (aleph2In M))
    have hBδM : Bδ ∈ M := TransitiveModel.sep_mem_of_definable
      (((Delta0Pred.subset hTrans hNe 1 0).spec hδM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) hC2M
    have hBδP : Bδ ∈ TransitiveModel.powersetIn M (cntSubsetsIn M (aleph2In M)) :=
      (TransitiveModel.mem_powersetIn hC2M).mpr ⟨hBδM, ZFSet.sep_subset⟩
    refine ⟨Bδ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ2, hBδP⟩, δ, hδ2, Bδ, hBδP, rfl,
      fun S hS => by simp only [ZFSet.mem_sep, hS, true_and, Bδ]⟩, fun B' hB' => ?_⟩
    obtain ⟨_, _, _, _, hB'P, hEq, hIff'⟩ := ZFSet.mem_sep.mp hB'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hB'Sub := ((TransitiveModel.mem_powersetIn hC2M).mp hB'P).2
    ext S; rw [ZFSet.mem_sep]
    exact ⟨fun hS => ⟨hB'Sub hS, (hIff' S (hB'Sub hS)).mp hS⟩,
      fun ⟨hSC, hSub⟩ => (hIff' S hSC).mpr hSub⟩
  have hFApp : ∀ δ ∈ aleph2In M,
      apply F δ = ZFSet.sep (fun S => S ⊆ δ) (cntSubsetsIn M (aleph2In M)) :=
    fun δ hδ2 => by
      have hPair := pair_apply_mem (isFunction_of_isFunc hFFunc)
        (by rw [dom_eq_of_isFunc hFFunc]; exact hδ2)
      obtain ⟨_, _, _, _, hBP, hEq, hIff⟩ := ZFSet.mem_sep.mp hPair
      obtain ⟨rfl, hBEq⟩ := ZFSet.pair_inj.mp hEq
      have hBSub := ((TransitiveModel.mem_powersetIn hC2M).mp hBP).2
      rw [hBEq]; ext S; rw [ZFSet.mem_sep]
      exact ⟨fun hS => ⟨hBSub hS, (hIff S (hBSub hS)).mp hS⟩,
        fun ⟨hSC, hSub⟩ => (hIff S hSC).mpr hSub⟩
  -- Every `S ∈ cntSubsetsIn M ω₂` is bounded below some `δ ∈ ω₂`.
  have hSubU : cntSubsetsIn M (aleph2In M) ⊆ ZFSet.sUnion (ran F) := fun S hS => by
    obtain ⟨hSM, hSSub, hSCnt⟩ := (mem_cntSubsetsIn h2M).mp hS
    have hSInj1 : HasInjectionIn M S (aleph1In M) :=
      hasInjectionIn_trans hSM hW h1M hSCnt
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
    obtain ⟨δ, hδ2, hδBound⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hSM hSSub hSInj1
    have hPair := pair_apply_mem (isFunction_of_isFunc hFFunc)
      (by rw [dom_eq_of_isFunc hFFunc]; exact hδ2)
    refine ZFSet.mem_sUnion.mpr ⟨apply F δ, mem_ran.mpr ⟨δ, hPair⟩, ?_⟩
    rw [hFApp δ hδ2]
    exact ZFSet.mem_sep.mpr ⟨hS, fun x hx => hδBound hx⟩
  -- For each `δ ∈ ω₂`, `apply F δ ↪ cntPartialFunsIn M δ 2 ↪ ω₁` via `S ↦ S × {∅}`.
  have hEach1 : ∀ δ ∈ aleph2In M, HasInjectionIn M (apply F δ) (aleph1In M) := by
    intro δ hδ2
    have hδM := hTrans h2M hδ2
    rw [hFApp δ hδ2]
    let Bδ := ZFSet.sep (fun S => S ⊆ δ) (cntSubsetsIn M (aleph2In M))
    have hBδM : Bδ ∈ M := TransitiveModel.sep_mem_of_definable
      (((Delta0Pred.subset hTrans hNe 1 0).spec hδM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) hC2M
    let Cδ := cntPartialFunsIn M δ (zfNat.{u} 2)
    have hCδM : Cδ ∈ M := cntPartialFunsIn_mem hδM hTwoM
    let emb := ZFSet.sep (fun pr => ∃ S ∈ Bδ, ∃ f ∈ Cδ, pr = ZFSet.pair S f ∧
      (∀ z ∈ f, ∃ x ∈ S, z = ZFSet.pair x ∅) ∧ (∀ x ∈ S, ZFSet.pair x ∅ ∈ f)) (ZFSet.prod Bδ Cδ)
    have hEmbM : emb ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ S ∈ ρ 1, ∃ f ∈ ρ 2, ρ 0 = ZFSet.pair S f ∧
            (∀ z ∈ f, ∃ x ∈ S, z = ZFSet.pair x (ρ 3)) ∧
            (∀ x ∈ S, ZFSet.pair x (ρ 3) ∈ f)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.isPair 0 7 1))).and
           (PureDelta0.ball 1 (PureDelta0.pair_mem 0 6 1)))))
      have hD1 := hRaw.toDefinable1 (M := M) [Bδ, Cδ, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hBδM hCδM)
    have hEmbInj : IsInjection Bδ Cδ emb := by
      refine ⟨⟨ZFSet.sep_subset, fun S hSB => ?_⟩, fun S₁ _ S₂ _ f _ h1 h2 => ?_⟩
      · obtain ⟨hSC, hSSub⟩ := ZFSet.mem_sep.mp hSB
        obtain ⟨hSM, _, hSCnt⟩ := (mem_cntSubsetsIn h2M).mp hSC
        let f := ZFSet.prod S {∅}
        have hfM : f ∈ M := TransitiveModel.prod_mem hSM (TransitiveModel.singleton_mem h0M)
        have hDomEq : dom f = S := by
          ext x; rw [mem_dom]; constructor
          · rintro ⟨y, hxy⟩; exact (ZFSet.pair_mem_prod.mp hxy).1
          · intro hx; exact ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩⟩
        have hfCδ : f ∈ Cδ := (mem_cntPartialFunsIn hδM hTwoM).mpr
          ⟨hfM, fun z hz => by
              obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
              exact ZFSet.pair_mem_prod.mpr ⟨hSSub hx, (ZFSet.mem_singleton.mp hy) ▸
                zfNat_mem_iff.mpr (by omega : 0 < 2)⟩,
            ⟨fun z hz => let ⟨x, _, y, _, h⟩ := ZFSet.mem_prod.mp hz; ⟨x, y, h⟩,
              fun _ y₁ y₂ h1 h2 => (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h1).2).trans
                (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h2).2).symm⟩,
            hDomEq.symm ▸ hSCnt⟩
        refine ⟨f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hSB, hfCδ⟩, S, hSB, f, hfCδ, rfl,
          fun z hz => by
            obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
            exact ⟨x, hx, by rw [ZFSet.mem_singleton.mp hy]⟩,
          fun x hx => ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩⟩, fun f' hf' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hf'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        ext z; rw [ZFSet.mem_prod]; constructor
        · intro hz
          obtain ⟨x, hx, rfl⟩ := hFwd z hz
          exact ⟨x, hx, ∅, ZFSet.mem_singleton.mpr rfl, rfl⟩
        · rintro ⟨x, hx, y, hy, rfl⟩; rw [ZFSet.mem_singleton.mp hy]; exact hBwd x hx
      · obtain ⟨_, _, _, _, _, hE1, hFwd1, hBwd1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨_, _, _, _, _, hE2, hFwd2, hBwd2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        ext x; constructor
        · intro hx
          obtain ⟨x', hx', hEq⟩ := hFwd2 _ (hBwd1 x hx)
          exact (ZFSet.pair_inj.mp hEq).1 ▸ hx'
        · intro hx
          obtain ⟨x', hx', hEq⟩ := hFwd1 _ (hBwd2 x hx)
          exact (ZFSet.pair_inj.mp hEq).1 ▸ hx'
    exact hasInjectionIn_trans hBδM hCδM h1M ⟨emb, hEmbM, hEmbInj⟩
      (b2_hasInjectionIn_cntPartialFunsIn_of_mem_aleph2_of_ch hCH hδ2)
  have hUProd := hasInjectionIn_sUnion_of_indexed_aleph1 h2M hFM (isFunction_of_isFunc hFFunc)
    (dom_eq_of_isFunc hFFunc) hEach1
  have hProd2 : HasInjectionIn M (ZFSet.prod (aleph2In M) (aleph1In M)) (aleph2In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem h2M h1M) (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map h2M h1M h2M h2M (hasInjectionIn_refl h2M)
        (hasInjectionIn_of_subset h1M (isOrdinal_aleph2In.isTransitive _
          (mem_cardSuccIn_of_isOrdinal h1M isOrdinal_aleph1In))))
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  exact hasInjectionIn_trans hC2M (TransitiveModel.sUnion_mem (ran_mem hFM)) h2M
    (hasInjectionIn_of_subset hC2M hSubU)
    (hasInjectionIn_trans (TransitiveModel.sUnion_mem (ran_mem hFM))
      (TransitiveModel.prod_mem h2M h1M) h2M hUProd hProd2)

/-- Under `CH`, `|funsIn M ω ω₂| ≤ ℵ₂` inside `M` (Hausdorff's formula under `CH` alone). -/
theorem b2_hasInjectionIn_funsIn_omega_aleph2_of_ch (hCH : CHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (aleph2In M)) (aleph2In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW2M := TransitiveModel.prod_mem hW h2M
  have hFW2M := TransitiveModel.funsIn_mem hW h2M
  -- Every `f ∈ funsIn M ω ω₂` is a countable subset of `ω × ω₂`, and `ω × ω₂ ↪ ω₂`!
  have hSub : TransitiveModel.funsIn M ZFSet.omega (aleph2In M) ⊆
      cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)) := fun f hf => by
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW h2M).mp hf
    refine (mem_cntSubsetsIn hW2M).mpr ⟨hfM, hfFunc.1, ?_⟩
    -- `f` is bijective with `ω` via `n ↦ (n, f(n))`!
    let e := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ z ∈ f,
      pr = ZFSet.pair z n ∧ ∃ y ∈ aleph2In M, z = ZFSet.pair n y) (ZFSet.prod f ZFSet.omega.{u})
    have heM : e ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair z n ∧ ∃ y ∈ ρ 3, z = ZFSet.pair n y) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 0 1 2).and
          (PureDelta0.bex 5 (PureDelta0.isPair 2 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, f, aleph2In M] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hfM hW)
    refine ⟨e, heM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ n _ h1 h2 => ?_⟩
    · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      refine ⟨n,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hn⟩, n, hn, _, hz, rfl, y, hy, rfl⟩,
        fun n' hn' => ?_⟩
      obtain ⟨_, n'', _, _, _, hEq, y', _, hZ⟩ := ZFSet.mem_sep.mp hn'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact (ZFSet.pair_inj.mp hZ).1.symm
    · obtain ⟨_, n₁, _, _, hz1, hE1, y₁, _, hZ1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, n₂, _, _, hz2, hE2, y₂, _, hZ2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      rw [hZ1] at hz1; rw [hZ2] at hz2
      rw [hZ1, hZ2, (isFunction_of_isFunc hfFunc).2 n y₁ y₂ hz1 hz2]
  have hW2Inj2 : HasInjectionIn M (ZFSet.prod ZFSet.omega (aleph2In M)) (aleph2In M) :=
    hasInjectionIn_trans hW2M (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map hW h2M h2M h2M
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 2)) (hasInjectionIn_refl h2M))
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  -- Push `cntSubsetsIn M (ω × ω₂)` into `cntSubsetsIn M ω₂` along `hW2Inj2`!
  obtain ⟨ι, hιM, hιInj⟩ := hW2Inj2
  let push := ZFSet.sep (fun pr => ∃ S ∈ cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)),
    ∃ T ∈ cntSubsetsIn M (aleph2In M), pr = ZFSet.pair S T ∧
      (∀ u ∈ T, ∃ x ∈ S, ZFSet.pair x u ∈ ι) ∧
      (∀ x ∈ S, ∀ u ∈ aleph2In M, ZFSet.pair x u ∈ ι → u ∈ T))
    (ZFSet.prod (cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)))
      (cntSubsetsIn M (aleph2In M)))
  have hCW2M := cntSubsetsIn_mem hW2M
  have hC2M := cntSubsetsIn_mem h2M
  have hPushM : push ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ S ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair S T ∧
          (∀ u ∈ T, ∃ x ∈ S, ZFSet.pair x u ∈ ρ 3) ∧
          (∀ x ∈ S, ∀ u ∈ ρ 4, ZFSet.pair x u ∈ ρ 3 → u ∈ T)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
         (PureDelta0.ball 1 (PureDelta0.ball 7
           ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.mem 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)), cntSubsetsIn M (aleph2In M), ι,
        aleph2In M] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hCW2M hC2M)
  have hPushInj : IsInjection (cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)))
      (cntSubsetsIn M (aleph2In M)) push := by
    refine ⟨⟨ZFSet.sep_subset, fun S hS => ?_⟩, fun S₁ hS₁ S₂ hS₂ T _ h1 h2 => ?_⟩
    · obtain ⟨hSM, hSSub, hSCnt⟩ := (mem_cntSubsetsIn hW2M).mp hS
      let T := ZFSet.sep (fun u => ∃ x ∈ S, ZFSet.pair x u ∈ ι) (aleph2In M)
      have hTM : T ∈ M := TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTrans hSM
          (Delta0Pred.pair_mem_const hTrans (TransitiveModel.nonempty (M := M))
            hιM 0 1)).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ]) h2M
      have hTCnt : IsCountableIn M T := by
        let surj := ZFSet.sep (fun pr => ∃ x ∈ S, ∃ u ∈ T, pr = ZFSet.pair x u ∧ ZFSet.pair x u ∈ ι)
          (ZFSet.prod S T)
        have hSurjM : surj ∈ M := TransitiveModel.sep_mem_of_definable
          ((Delta0Pred.bex_const hTrans hSM (Delta0Pred.bex_const hTrans hTM
            ((Delta0Pred.isPair hTrans (TransitiveModel.nonempty (M := M)) 1 0 2).and
              (Delta0Pred.pair_mem_const hTrans (TransitiveModel.nonempty (M := M))
                hιM 1 0)))).toDefinable.of_iff
            fun _ _ => by simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem hSM hTM)
        refine isCountableIn_of_hasSurjectionIn hTM hSM ⟨surj, hSurjM, ⟨ZFSet.sep_subset,
          fun x hx => ?_⟩, fun u hu => ?_⟩ hSCnt
        · obtain ⟨u, hxu, huu⟩ := hιInj.1.2 x (hSSub hx)
          have huT : u ∈ T := ZFSet.mem_sep.mpr
            ⟨(ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2, x, hx, hxu⟩
          refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, huT⟩, x, hx, u, huT, rfl, hxu⟩,
            fun u' hu' => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hxu'⟩ := ZFSet.mem_sep.mp hu'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact huu u' hxu'
        · obtain ⟨_, x, hx, hxu⟩ := ZFSet.mem_sep.mp hu
          exact ⟨x, hx,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hu⟩, x, hx, u, hu, rfl, hxu⟩⟩
      have hTC2 : T ∈ cntSubsetsIn M (aleph2In M) :=
        (mem_cntSubsetsIn h2M).mpr ⟨hTM, ZFSet.sep_subset, hTCnt⟩
      refine ⟨T, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hS, hTC2⟩, S, hS, T, hTC2, rfl,
        fun u hu => (ZFSet.mem_sep.mp hu).2,
        fun x hx u hu hxu => ZFSet.mem_sep.mpr ⟨hu, x, hx, hxu⟩⟩,
        fun T' hT' => ?_⟩
      obtain ⟨_, _, _, _, hT'C, hEq, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hT'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hT'Sub := ((mem_cntSubsetsIn h2M).mp hT'C).2.1
      ext u; rw [ZFSet.mem_sep]
      exact ⟨fun hu => ⟨hT'Sub hu, hFwd u hu⟩, fun ⟨hu2, x, hx, hxu⟩ => hBwd x hx u hu2 hxu⟩
    · obtain ⟨_, _, _, _, _, hE1, hFwd1, hBwd1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, _, _, _, _, hE2, hFwd2, hBwd2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      have hS₁Sub := ((mem_cntSubsetsIn hW2M).mp hS₁).2.1
      have hS₂Sub := ((mem_cntSubsetsIn hW2M).mp hS₂).2.1
      ext x; constructor
      · intro hx
        obtain ⟨u, hxu, _⟩ := hιInj.1.2 x (hS₁Sub hx)
        have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2
        obtain ⟨x', hx', hx'u⟩ := hFwd2 u (hBwd1 x hx u hu2 hxu)
        rwa [hιInj.2 x (hS₁Sub hx) x' (hS₂Sub hx') u hu2 hxu hx'u]
      · intro hx
        obtain ⟨u, hxu, _⟩ := hιInj.1.2 x (hS₂Sub hx)
        have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2
        obtain ⟨x', hx', hx'u⟩ := hFwd1 u (hBwd2 x hx u hu2 hxu)
        rwa [hιInj.2 x (hS₂Sub hx) x' (hS₁Sub hx') u hu2 hxu hx'u]
  exact hasInjectionIn_trans hFW2M hCW2M h2M (hasInjectionIn_of_subset hFW2M hSub)
    (hasInjectionIn_trans hCW2M hC2M h2M ⟨push, hPushM, hPushInj⟩
      (b2_hasInjectionIn_cntSubsets_aleph2_of_ch hCH))

/-- If `M ⊨ CH`, then forcing with `Add(ω, ω₂)` over `M` gives `𝔠 = ℵ₂`. GCH is not needed. -/
theorem cohenPoset_aleph2_continuumEqAleph2_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    ContinuumEqAleph2In
      (M.extend (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) hG).carrier := by
  let poset := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  let MG := (M.extend poset hG).carrier
  have hccc : HasCCC M.carrier poset := cohenPoset_hasCCC (M := M.carrier) aleph2In_mem
  have h2Eq : aleph2In MG = aleph2In M.carrier := ccc_aleph2In_eq M poset hccc hG
  -- Ground-model bound: `funsIn M ω (antichainsIn M poset) ↪ ω₂^M`.
  obtain ⟨fW, hfWM, hfWInj, hFWM⟩ : ∃ fW ∈ M.carrier,
      IsInjection (TransitiveModel.funsIn M.carrier ZFSet.omega (antichainsIn M.carrier poset))
        (aleph2In M.carrier) fW ∧
      TransitiveModel.funsIn M.carrier ZFSet.omega (antichainsIn M.carrier poset) ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
    have hPInj : HasInjectionIn M.carrier poset.P (aleph2In M.carrier) :=
      hasInjectionIn_cohenPoset_card h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
    -- Push `antichainsIn M poset ⊆ cntSubsetsIn M poset.P` into `cntSubsetsIn M ω₂ ↪ ω₂`.
    obtain ⟨ι, hιM, hιInj⟩ := hPInj
    have hAntTo2 :
        HasInjectionIn M.carrier (antichainsIn M.carrier poset) (aleph2In M.carrier) := by
      let push := ZFSet.sep (fun pr => ∃ A ∈ antichainsIn M.carrier poset,
        ∃ T ∈ cntSubsetsIn M.carrier (aleph2In M.carrier), pr = ZFSet.pair A T ∧
          (∀ u ∈ T, ∃ p ∈ A, ZFSet.pair p u ∈ ι) ∧
          (∀ p ∈ A, ∀ u ∈ aleph2In M.carrier, ZFSet.pair p u ∈ ι → u ∈ T))
        (ZFSet.prod (antichainsIn M.carrier poset) (cntSubsetsIn M.carrier (aleph2In M.carrier)))
      have hAM := antichainsIn_mem poset
      have hC2M := cntSubsetsIn_mem h2M
      have hPushM : push ∈ M.carrier := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ A ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair A T ∧
              (∀ u ∈ T, ∃ p ∈ A, ZFSet.pair p u ∈ ρ 3) ∧
              (∀ p ∈ A, ∀ u ∈ ρ 4, ZFSet.pair p u ∈ ρ 3 → u ∈ T)) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
             (PureDelta0.ball 1 (PureDelta0.ball 7
               ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.mem 0 2)))))))
        have hD1 := hRaw.toDefinable1 (M := M.carrier)
          [antichainsIn M.carrier poset, cntSubsetsIn M.carrier (aleph2In M.carrier), ι,
            aleph2In M.carrier] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hAM hC2M)
      have hTrans := TransitiveModel.trans (M := M.carrier)
      have hNe := TransitiveModel.nonempty (M := M.carrier)
      have hPushInj : IsInjection (antichainsIn M.carrier poset)
          (cntSubsetsIn M.carrier (aleph2In M.carrier)) push := by
        refine ⟨⟨ZFSet.sep_subset, fun A hA => ?_⟩, fun A₁ hA₁ A₂ hA₂ T _ h1 h2 => ?_⟩
        · obtain ⟨hAM', hAAnti⟩ := (mem_antichainsIn poset).mp hA
          have hACnt := hccc A hAM' hAAnti
          let T := ZFSet.sep (fun u => ∃ p ∈ A, ZFSet.pair p u ∈ ι) (aleph2In M.carrier)
          have hTM : T ∈ M.carrier := TransitiveModel.sep_mem_of_definable
            ((Delta0Pred.bex_const hTrans hAM'
              (Delta0Pred.pair_mem_const hTrans hNe hιM 0 1)).toDefinable.of_iff fun _ _ => by
                simp only [envCons_zero, envCons_succ]) h2M
          have hTCnt : IsCountableIn M.carrier T := by
            let surj := ZFSet.sep (fun pr => ∃ p ∈ A, ∃ u ∈ T, pr = ZFSet.pair p u ∧
              ZFSet.pair p u ∈ ι) (ZFSet.prod A T)
            have hSurjM : surj ∈ M.carrier := TransitiveModel.sep_mem_of_definable
              ((Delta0Pred.bex_const hTrans hAM' (Delta0Pred.bex_const hTrans hTM
                ((Delta0Pred.isPair hTrans hNe 1 0 2).and
                  (Delta0Pred.pair_mem_const hTrans hNe hιM 1 0)))).toDefinable.of_iff fun _ _ => by
                    simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem hAM' hTM)
            refine isCountableIn_of_hasSurjectionIn hTM hAM' ⟨surj, hSurjM, ⟨ZFSet.sep_subset,
              fun p hp => ?_⟩, fun u hu => ?_⟩ hACnt
            · obtain ⟨u, hpu, huu⟩ := hιInj.1.2 p (hAAnti.1 hp)
              have huT : u ∈ T := ZFSet.mem_sep.mpr
                ⟨(ZFSet.pair_mem_prod.mp (hιInj.1.1 hpu)).2, p, hp, hpu⟩
              refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, huT⟩, p, hp, u, huT, rfl,
                hpu⟩, fun u' hu' => ?_⟩
              obtain ⟨_, _, _, _, _, hEq, hpu'⟩ := ZFSet.mem_sep.mp hu'
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact huu u' hpu'
            · obtain ⟨_, p, hp, hpu⟩ := ZFSet.mem_sep.mp hu
              exact ⟨p, hp, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hu⟩, p, hp, u, hu, rfl,
                hpu⟩⟩
          have hTC2 : T ∈ cntSubsetsIn M.carrier (aleph2In M.carrier) :=
            (mem_cntSubsetsIn h2M).mpr ⟨hTM, ZFSet.sep_subset, hTCnt⟩
          refine ⟨T, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hA, hTC2⟩, A, hA, T, hTC2, rfl,
            fun u hu => (ZFSet.mem_sep.mp hu).2, fun p hp u hu hpu =>
              ZFSet.mem_sep.mpr ⟨hu, p, hp, hpu⟩⟩, fun T' hT' => ?_⟩
          obtain ⟨_, _, _, _, hT'C, hEq, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hT'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          have hT'Sub := ((mem_cntSubsetsIn h2M).mp hT'C).2.1
          ext u; rw [ZFSet.mem_sep]
          exact ⟨fun hu => ⟨hT'Sub hu, hFwd u hu⟩, fun ⟨hu2, p, hp, hpu⟩ => hBwd p hp u hu2 hpu⟩
        · obtain ⟨_, _, _, _, _, hE1, hFwd1, hBwd1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
          obtain ⟨_, _, _, _, _, hE2, hFwd2, hBwd2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
          have hA₁Sub := ((mem_antichainsIn poset).mp hA₁).2.1
          have hA₂Sub := ((mem_antichainsIn poset).mp hA₂).2.1
          ext p; constructor
          · intro hp
            obtain ⟨u, hpu, _⟩ := hιInj.1.2 p (hA₁Sub hp)
            have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hpu)).2
            obtain ⟨p', hp', hp'u⟩ := hFwd2 u (hBwd1 p hp u hu2 hpu)
            rwa [hιInj.2 p (hA₁Sub hp) p' (hA₂Sub hp') u hu2 hpu hp'u]
          · intro hp
            obtain ⟨u, hpu, _⟩ := hιInj.1.2 p (hA₂Sub hp)
            have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hpu)).2
            obtain ⟨p', hp', hp'u⟩ := hFwd1 u (hBwd2 p hp u hu2 hpu)
            rwa [hιInj.2 p (hA₂Sub hp) p' (hA₁Sub hp') u hu2 hpu hp'u]
      exact hasInjectionIn_trans hAM hC2M h2M ⟨push, hPushM, hPushInj⟩
        (b2_hasInjectionIn_cntSubsets_aleph2_of_ch hCH)
    have hFWM := TransitiveModel.funsIn_mem TransitiveModel.omega_mem (antichainsIn_mem poset)
    obtain ⟨fW, hfWM, hfWInj⟩ := hasInjectionIn_trans hFWM
      (TransitiveModel.funsIn_mem TransitiveModel.omega_mem h2M) h2M
      (hasInjectionIn_funsIn_of_codomain TransitiveModel.omega_mem (antichainsIn_mem poset) h2M
        hAntTo2)
      (b2_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH)
    exact ⟨fW, hfWM, hfWInj, hFWM⟩
  have h1 := ccc_powersetIn_injects_funsIn_antichains M poset hG
    (TransitiveModel.omega_mem (M := M.carrier))
  have h2ToPowW := cohenPoset_hasInjectionIn_powersetIn_omega M (aleph2In_mem (M := M.carrier)) hG
  have : TransitiveModel MG := (M.extend poset hG).model
  refine ⟨by rw [h2Eq]; exact h2ToPowW,
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (subset_genericExtension poset hG.one_mem hFWM) aleph2In_mem h1
      ⟨fW, subset_genericExtension poset hG.one_mem hfWM, by rw [h2Eq]; exact hfWInj⟩⟩

end CHCardinalBounds

end TopologyByExample.Forcing
