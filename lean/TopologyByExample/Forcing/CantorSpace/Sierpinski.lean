/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.CantorSpace.Luzin
public import TopologyByExample.Forcing.CantorSpace.NullCodes
public import TopologyByExample.Forcing.CantorSpace.Rothberger
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Sierpiński sets under CH

Countably many null sets do not cover Cantor space. So CH gives a Sierpiński set.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Cardinality of `funsIn M ω (𝒫^M(ω))`: it injects into `𝒫^M(ω × ω)` in `M`. -/
theorem hasInjectionIn_funsIn_omega_powerset_omega :
    HasInjectionIn M
      (TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M ZFSet.omega.{u}))
      (TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW := TransitiveModel.powersetIn_mem hW
  have hWW := TransitiveModel.prod_mem hW hW
  have hPowWW := TransitiveModel.powersetIn_mem hWW
  let Dom := TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M ZFSet.omega.{u})
  have hDomM : Dom ∈ M := TransitiveModel.funsIn_mem hW hPowW
  let PowWW := TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hPowWWM : PowWW ∈ M := hPowWW
  let Φ := ZFSet.sep (fun pr => ∃ f ∈ Dom, ∃ R ∈ PowWW,
      pr = ZFSet.pair f R ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
        (ZFSet.pair n m ∈ R ↔ ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega.{u},
          ZFSet.pair n A ∈ f ∧ m ∈ A)) (ZFSet.prod Dom PowWW)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ R ∈ ρ 2, ρ 0 = ZFSet.pair f R ∧
          ∀ n ∈ ρ 3, ∀ m ∈ ρ 3, (ZFSet.pair n m ∈ R ↔ ∃ A ∈ ρ 4, ZFSet.pair n A ∈ f ∧ m ∈ A)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 2).iff
          (PureDelta0.bex 8 ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.mem 1 0))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [Dom, PowWW, ZFSet.omega.{u}, TransitiveModel.powersetIn M ZFSet.omega.{u}]
      (by simp [hDomM, hPowWWM, hW, hPowW])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hDomM hPowWW)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ R _ h1 h2 => ?_⟩
  · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hPowW).mp hf
    let R := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
        pr = ZFSet.pair n m ∧ ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega.{u},
          ZFSet.pair n A ∈ f ∧ m ∈ A) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    have hRM : R ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ m ∈ ρ 1, ρ 0 = ZFSet.pair n m ∧ ∃ A ∈ ρ 2, ZFSet.pair n A ∈ ρ 3 ∧ m ∈ A) :=
        PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 6).and (PureDelta0.mem 1 0)))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [ZFSet.omega.{u}, TransitiveModel.powersetIn M ZFSet.omega.{u}, f]
        (by simp [hW, hPowW, hfM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hWW
    have hRP : R ∈ TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
      (TransitiveModel.mem_powersetIn hWW).mpr ⟨hRM, ZFSet.sep_subset⟩
    refine ⟨R, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hRP⟩, f, hf, R, hRP, rfl,
      fun n hn m hm => ⟨fun h => by
        obtain ⟨_, _, _, _, _, hp, A, hAP, hnA, hmA⟩ := ZFSet.mem_sep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ⟨A, hAP, hnA, hmA⟩,
       fun ⟨A, hAP, hnA, hmA⟩ => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, n, hn, m, hm, rfl, A, hAP, hnA, hmA⟩⟩⟩,
      fun R' hR' => ?_⟩
    obtain ⟨_, _, _, _, hR'P, hEq, hIff⟩ := ZFSet.mem_sep.mp hR'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hR'Sub := ((TransitiveModel.mem_powersetIn hWW).mp hR'P).2
    apply ZFSet.ext; intro pr; constructor
    · intro hpr
      obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hR'Sub hpr)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, n, hn, m, hm, rfl,
        (hIff n hn m hm).mp hpr⟩
    · intro hpr
      obtain ⟨_, n, hn, m, hm, rfl, hEx⟩ := ZFSet.mem_sep.mp hpr
      exact (hIff n hn m hm).mpr hEx
  · obtain ⟨_, _, _, _, _, hEq1, hIff1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hEq2, hIff2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    have hF1 := ((TransitiveModel.mem_funsIn hW hPowW).mp hf₁).2
    have hF2 := ((TransitiveModel.mem_funsIn hW hPowW).mp hf₂).2
    apply ZFSet.ext; intro pr; constructor
    · intro hpr
      obtain ⟨n, hn, A, hAP, rfl⟩ := ZFSet.mem_prod.mp (hF1.1 hpr)
      obtain ⟨B, hnB, _⟩ := hF2.2 n hn
      have hBP := (ZFSet.pair_mem_prod.mp (hF2.1 hnB)).2
      have hAB : A = B := ZFSet.ext fun m => by
        constructor
        · intro hm
          have hmW := ((TransitiveModel.mem_powersetIn hW).mp hAP).2 hm
          obtain ⟨B', _, hnB', hmB'⟩ :=
            (hIff2 n hn m hmW).mp ((hIff1 n hn m hmW).mpr ⟨A, hAP, hpr, hm⟩)
          exact ((isFunction_of_isFunc hF2).2 n B' B hnB' hnB) ▸ hmB'
        · intro hm
          have hmW := ((TransitiveModel.mem_powersetIn hW).mp hBP).2 hm
          obtain ⟨A', _, hnA', hmA'⟩ :=
            (hIff1 n hn m hmW).mp ((hIff2 n hn m hmW).mpr ⟨B, hBP, hnB, hm⟩)
          exact ((isFunction_of_isFunc hF1).2 n A' A hnA' hpr) ▸ hmA'
      exact hAB ▸ hnB
    · intro hpr
      obtain ⟨n, hn, B, hBP, rfl⟩ := ZFSet.mem_prod.mp (hF2.1 hpr)
      obtain ⟨A, hnA, _⟩ := hF1.2 n hn
      have hAP := (ZFSet.pair_mem_prod.mp (hF1.1 hnA)).2
      have hAB : B = A := ZFSet.ext fun m => by
        constructor
        · intro hm
          have hmW := ((TransitiveModel.mem_powersetIn hW).mp hBP).2 hm
          obtain ⟨A', _, hnA', hmA'⟩ :=
            (hIff1 n hn m hmW).mp ((hIff2 n hn m hmW).mpr ⟨B, hBP, hpr, hm⟩)
          exact ((isFunction_of_isFunc hF1).2 n A' A hnA' hnA) ▸ hmA'
        · intro hm
          have hmW := ((TransitiveModel.mem_powersetIn hW).mp hAP).2 hm
          obtain ⟨B', _, hnB', hmB'⟩ :=
            (hIff2 n hn m hmW).mp ((hIff1 n hn m hmW).mpr ⟨A, hAP, hnA, hm⟩)
          exact ((isFunction_of_isFunc hF2).2 n B' B hnB' hpr) ▸ hmB'
      exact hAB ▸ hnA

/-- `HasInjectionIn M (rndLevel m) k` holds iff `2 ^ m ≤ k`. -/
private theorem hasInj_rndLevel_nat_iff (m k : ℕ) :
    HasInjectionIn M (rndLevel (zfNat.{u} m)) (zfNat.{u} k) ↔ 2 ^ m ≤ k := by
  classical
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let e : Fin (2 ^ m) ≃ (Fin m → Bool) :=
    (finCongr (by simp [Fintype.card_pi, Fintype.card_bool])).trans
      (Fintype.equivFin (Fin m → Bool)).symm
  exact rnd_hasInjectionIn_of_fin_card (rndLevel_mem (zfNat_mem_omega m))
    (TransitiveModel.trans hW (zfNat_mem_omega k))
    (fun i => rndOfFinBool.{u} (e i))
    (fun i₁ i₂ h => e.injective (rndOfFinBool_injective h))
    (fun s => ⟨fun hs =>
        let ⟨f, hf⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega m)).mp hs)
        ⟨e.symm f, by simp [hf]⟩,
      fun ⟨i, hi⟩ => hi ▸ (mem_rndLevel (zfNat_mem_omega m)).mpr (rndOfFinBool_isFunc _)⟩)
    (fun j : Fin k => zfNat.{u} j.val)
    (fun j₁ j₂ h => Fin.ext (zfNat_injective h))
    (fun y => ⟨fun hy => by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hy)
      exact ⟨⟨j, zfNat_mem_iff.mp hy⟩, rfl⟩,
      fun ⟨j, hj⟩ => hj ▸ zfNat_mem_iff.mpr j.isLt⟩)

/-- Membership of the diagonal intersection `S = {s ∈ rndBinSeqs | ∀ i : ℕ, s ∈ apply (apply g i)
(2^(i+2))}` in `M`. -/
private theorem nullCodeInter_mem {𝒞₀ g : ZFSet.{u}} (h𝒞M : 𝒞₀ ∈ M) (hgM : g ∈ M)
    (hgFunc : ZFSet.IsFunc ZFSet.omega.{u} 𝒞₀ g) (h𝒞Sub : 𝒞₀ ⊆ nullCodesIn M) :
    ZFSet.sep (fun s => ∀ i : ℕ,
      s ∈ apply (apply g (zfNat.{u} i)) (zfNat.{u} (2 ^ (i + 2)))) rndBinSeqs.{u} ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod rndBinSeqs.{u} ZFSet.omega.{u})
  have hFSetM : FSet ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hB hW)
  have hLvInjDef : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ f ∈ ρ 4,
        (∀ pr ∈ f, ∃ s ∈ ρ 2, ∃ y ∈ ρ 1, pr = ZFSet.pair s y ∧ dom s = ρ 0) ∧
        (∀ s ∈ ρ 2, dom s = ρ 0 → ∃ y ∈ ρ 1, ZFSet.pair s y ∈ f) ∧
        (∀ s ∈ ρ 2, ∀ y₁ ∈ ρ 1, ∀ y₂ ∈ ρ 1,
          ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
        (∀ s₁ ∈ ρ 2, ∀ s₂ ∈ ρ 2, ∀ y ∈ ρ 1,
          ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) :=
    PureDelta0.bex 4
      ((PureDelta0.ball 0 (PureDelta0.bex 4 (PureDelta0.bex 4
        ((PureDelta0.isPair 1 0 2).and (rnd_pureDelta0_domEq 1 4))))).and
       ((PureDelta0.ball 3 ((rnd_pureDelta0_domEq 0 2).imp
          (PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 2)))).and
        ((PureDelta0.ball 3 (PureDelta0.ball 3 (PureDelta0.ball 4
          ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp
            (PureDelta0.eq 1 0)))))).and
         (PureDelta0.ball 3 (PureDelta0.ball 4 (PureDelta0.ball 4
          ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp
            (PureDelta0.eq 2 1)))))))))
  have hLvInjIff : ∀ m k : ℕ, HasInjectionIn M (rndLevel (zfNat.{u} m)) (zfNat.{u} k) ↔
      ∃ f ∈ FSet,
        (∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ y ∈ zfNat.{u} k,
          pr = ZFSet.pair s y ∧ dom s = zfNat.{u} m) ∧
        (∀ s ∈ rndBinSeqs.{u}, dom s = zfNat.{u} m → ∃ y ∈ zfNat.{u} k, ZFSet.pair s y ∈ f) ∧
        (∀ s ∈ rndBinSeqs.{u}, ∀ y₁ ∈ zfNat.{u} k, ∀ y₂ ∈ zfNat.{u} k,
          ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
        (∀ s₁ ∈ rndBinSeqs.{u}, ∀ s₂ ∈ rndBinSeqs.{u}, ∀ y ∈ zfNat.{u} k,
          ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂) := by
    intro m k; constructor
    · rintro ⟨f, hfM, hfInj⟩
      have hfSub : f ⊆ ZFSet.prod rndBinSeqs.{u} ZFSet.omega.{u} := fun pr hpr => by
        obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
        exact ZFSet.pair_mem_prod.mpr
          ⟨(ZFSet.mem_sep.mp hs).1, isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hy⟩
      refine ⟨f, (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hB hW)).mpr
        ⟨hfM, hfSub⟩, fun pr hpr => ?_, fun s hs hDom => ?_, fun s _ y₁ _ y₂ _ h1 h2 => ?_,
        fun s₁ _ s₂ _ y _ h1 h2 => ?_⟩
      · obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
        exact ⟨s, (ZFSet.mem_sep.mp hs).1, y, hy, rfl, (ZFSet.mem_sep.mp hs).2⟩
      · obtain ⟨y, hsy, _⟩ := hfInj.1.2 s (ZFSet.mem_sep.mpr ⟨hs, hDom⟩)
        exact ⟨y, (ZFSet.pair_mem_prod.mp (hfInj.1.1 hsy)).2, hsy⟩
      · exact (isFunction_of_isFunc hfInj.1).2 s y₁ y₂ h1 h2
      · have h1P := ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)
        have h2P := ZFSet.pair_mem_prod.mp (hfInj.1.1 h2)
        exact hfInj.2 s₁ h1P.1 s₂ h2P.1 y h1P.2 h1 h2
    · rintro ⟨f, hfPow, h1, h2, h3, h4⟩
      obtain ⟨hfM, _⟩ := (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hB hW)).mp hfPow
      refine ⟨f, hfM, ⟨fun pr hpr => ?_, fun s hs => ?_⟩, fun s₁ _ s₂ _ y _ h1' h2' => ?_⟩
      · obtain ⟨s, hsB, y, hy, rfl, hDom⟩ := h1 pr hpr
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hsB, hDom⟩, hy⟩
      · obtain ⟨hsB, hDom⟩ := ZFSet.mem_sep.mp hs
        obtain ⟨y, hy, hsy⟩ := h2 s hsB hDom
        refine ⟨y, hsy, fun y' hy' => ?_⟩
        obtain ⟨_, _, y'', hy'', hp, _⟩ := h1 _ hy'
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
        exact h3 s hsB y' hy'' y hy hy' hsy
      · obtain ⟨s₁', hs₁', y', hy', hp1, _⟩ := h1 _ h1'
        obtain ⟨s₂', hs₂', _, _, hp2, _⟩ := h1 _ h2'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp2
        exact h4 s₁ hs₁' s₂ hs₂' y hy' h1' h2'
  let sh1 : ℕ → ℕ := fun j => match j with | 0 => 1 | 1 => 0 | 2 => 8 | 3 => 4 | _ => 9
  let sh2 : ℕ → ℕ := fun j => match j with | 0 => 2 | 1 => 0 | 2 => 9 | 3 => 5 | _ => 10
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ i ∈ ρ 1, ∀ m ∈ ρ 1, (∃ z ∈ m, z = insert i i ∧ m = insert z z) →
        ∀ k ∈ ρ 1,
          (∃ f ∈ ρ 6,
            (∀ pr ∈ f, ∃ s' ∈ ρ 5, ∃ y ∈ k, pr = ZFSet.pair s' y ∧ dom s' = m) ∧
            (∀ s' ∈ ρ 5, dom s' = m → ∃ y ∈ k, ZFSet.pair s' y ∈ f) ∧
            (∀ s' ∈ ρ 5, ∀ y₁ ∈ k, ∀ y₂ ∈ k,
              ZFSet.pair s' y₁ ∈ f → ZFSet.pair s' y₂ ∈ f → y₁ = y₂) ∧
            (∀ s₁ ∈ ρ 5, ∀ s₂ ∈ ρ 5, ∀ y ∈ k,
              ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) →
          (∀ k' ∈ k, ¬ ∃ f ∈ ρ 6,
            (∀ pr ∈ f, ∃ s' ∈ ρ 5, ∃ y ∈ k', pr = ZFSet.pair s' y ∧ dom s' = m) ∧
            (∀ s' ∈ ρ 5, dom s' = m → ∃ y ∈ k', ZFSet.pair s' y ∈ f) ∧
            (∀ s' ∈ ρ 5, ∀ y₁ ∈ k', ∀ y₂ ∈ k',
              ZFSet.pair s' y₁ ∈ f → ZFSet.pair s' y₂ ∈ f → y₁ = y₂) ∧
            (∀ s₁ ∈ ρ 5, ∀ s₂ ∈ ρ 5, ∀ y ∈ k',
              ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) →
          ∀ c ∈ ρ 2, ZFSet.pair i c ∈ ρ 3 → ∀ T ∈ ρ 4, ZFSet.pair k T ∈ c → ρ 0 ∈ T) :=
    PureDelta0.ball 1 (PureDelta0.ball 2 ((pureDelta0_isAddTwo 1 0).imp
      (PureDelta0.ball 3 ((hLvInjDef.reindex sh1).imp
        ((PureDelta0.ball 0 (hLvInjDef.reindex sh2).not).imp
          (PureDelta0.ball 5 ((PureDelta0.pair_mem 3 0 7).imp
            (PureDelta0.ball 8 ((PureDelta0.pair_mem 2 0 1).imp (PureDelta0.mem 5 0))))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, 𝒞₀, g, PowB, rndBinSeqs.{u}, FSet]
    (by simp [hW, h𝒞M, hgM, hPowB, hB, hFSetM])
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) rndBinSeqs_mem
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  constructor
  · intro h i
    have hi2W := zfNat_mem_omega (i + 2)
    have hkW := zfNat_mem_omega (2 ^ (i + 2))
    have hGe := (hLvInjIff (i + 2) (2 ^ (i + 2))).mp
      ((hasInj_rndLevel_nat_iff (i + 2) (2 ^ (i + 2))).mpr (le_refl _))
    have hcPair := pair_apply_mem (isFunction_of_isFunc hgFunc)
      ((dom_eq_of_isFunc hgFunc).symm ▸ zfNat_mem_omega i)
    have hcMem : apply g (zfNat.{u} i) ∈ 𝒞₀ := (ZFSet.pair_mem_prod.mp (hgFunc.1 hcPair)).2
    have hcF := ((TransitiveModel.mem_funsIn hW hPowB).mp
      ((ZFSet.mem_sep.mp (h𝒞Sub hcMem)).2.1)).2
    have hTPair := pair_apply_mem (isFunction_of_isFunc hcF)
      ((dom_eq_of_isFunc hcF).symm ▸ hkW)
    have hTMem := (ZFSet.pair_mem_prod.mp (hcF.1 hTPair)).2
    refine h (zfNat i) (zfNat_mem_omega i) (zfNat (i + 2)) hi2W
      ⟨zfNat (i + 1), ZFSet.mem_insert _ _, rfl, rfl⟩ (zfNat (2 ^ (i + 2))) hkW hGe
      (fun k' hk' hBad => ?_) _ hcMem hcPair _ hTMem hTPair
    obtain ⟨kv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hkW hk')
    have hle := (hasInj_rndLevel_nat_iff (i + 2) kv).mp ((hLvInjIff (i + 2) kv).mpr hBad)
    have hlt := zfNat_mem_iff.mp hk'
    omega
  · intro h iW hiW mW hmW ⟨z, _, hz, hm2⟩ kW hkW hGe hMin c _ hic T _ hkT
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hiW
    obtain ⟨kv, rfl⟩ := mem_omega_iff.mp hkW
    have hmEq : mW = zfNat.{u} (i + 2) := by rw [hm2, hz]; rfl
    subst hmEq
    have hle := (hasInj_rndLevel_nat_iff (i + 2) kv).mp ((hLvInjIff (i + 2) kv).mpr hGe)
    have hEqK : kv = 2 ^ (i + 2) := by
      rcases eq_or_lt_of_le hle with hEq | hlt
      · exact hEq.symm
      · exfalso
        exact hMin (zfNat (2 ^ (i + 2))) (zfNat_mem_iff.mpr hlt)
          ((hLvInjIff (i + 2) (2 ^ (i + 2))).mp
            ((hasInj_rndLevel_nat_iff (i + 2) (2 ^ (i + 2))).mpr (le_refl _)))
    subst hEqK
    have hcEq : c = apply g (zfNat.{u} i) :=
      (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hic).symm
    subst hcEq
    have hcMem : apply g (zfNat.{u} i) ∈ 𝒞₀ := apply_mem_codomain hgFunc (zfNat_mem_omega i)
    have hcF := ((TransitiveModel.mem_funsIn hW hPowB).mp
      ((ZFSet.mem_sep.mp (h𝒞Sub hcMem)).2.1)).2
    have hTEq : T = apply (apply g (zfNat.{u} i)) (zfNat.{u} (2 ^ (i + 2))) :=
      (apply_eq_of_mem (isFunction_of_isFunc hcF) hkT).symm
    exact hTEq.symm ▸ h i

/-- Measure-theoretic avoidance of countably many `G_δ` null codes inside `M`:
for every countable `𝒞₀ ⊆ nullCodesIn M` in `M`, there is `x ∈ 2^ω` avoiding all `c ∈ 𝒞₀`. -/
private theorem measure_avoid_countable_nullCodes {𝒞₀ : ZFSet.{u}} (h𝒞M : 𝒞₀ ∈ M)
    (h𝒞Cnt : IsCountableIn M 𝒞₀) (h𝒞Sub : 𝒞₀ ⊆ nullCodesIn M) :
    ∃ x ∈ cantorRealsIn M, ∀ c ∈ 𝒞₀, ¬ InNullCode x c := by
  classical
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  by_cases hEmp : ∃ c₀, c₀ ∈ 𝒞₀
  · obtain ⟨c₀, hc₀⟩ := hEmp
    obtain ⟨g, hgM, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn h𝒞M hW hc₀ h𝒞Cnt
    let S := ZFSet.sep (fun s => ∀ i : ℕ,
        s ∈ apply (apply g (zfNat.{u} i)) (zfNat.{u} (2 ^ (i + 2)))) rndBinSeqs.{u}
    have hSM : S ∈ M := nullCodeInter_mem h𝒞M hgM hgFunc h𝒞Sub
    have hNullAt : ∀ i : ℕ, IsNullCodeIn M (apply g (zfNat.{u} i)) := fun i =>
      (ZFSet.mem_sep.mp (h𝒞Sub (apply_mem_codomain hgFunc (zfNat_mem_omega i)))).2
    have hSTree : rndIsTree S := ⟨ZFSet.sep_subset, fun s hs m hmW hSub => by
      obtain ⟨_, hsAll⟩ := ZFSet.mem_sep.mp hs
      have h0Pr := ((hNullAt 0).2 (2 ^ 2)).1
      exact ZFSet.mem_sep.mpr ⟨h0Pr.1.1 (h0Pr.1.2 s (hsAll 0) m hmW hSub),
        fun i => ((hNullAt i).2 (2 ^ (i + 2))).1.1.2 s (hsAll i) m hmW hSub⟩⟩
    have hSMeas : (1 : ℝ) / 2 ≤ rndMeas S := by
      rw [le_rndMeas_iff]
      intro n
      let L := rndLevelSet S n
      let Bad := Finset.univ \ L
      have hExIdx : ∀ f ∈ Bad, ∃ i : ℕ,
          rndOfFinBool.{u} f ∉ apply (apply g (zfNat.{u} i)) (zfNat.{u} (2 ^ (i + 2))) := by
        intro f hf
        have hfNotL : rndOfFinBool.{u} f ∉ S := fun hIn =>
          (Finset.mem_sdiff.mp hf).2 (mem_rndLevelSet.mpr hIn)
        by_contra hAll; push Not at hAll
        exact hfNotL (ZFSet.mem_sep.mpr
          ⟨mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc f⟩, hAll⟩)
      let idxOf (f : Fin n → Bool) : ℕ := if h : f ∈ Bad then Classical.choose (hExIdx f h) else 0
      let N : ℕ := Bad.sup idxOf + 1
      have hBadSub : Bad ⊆ (Finset.range N).biUnion (fun i =>
          Finset.univ \ rndLevelSet
            (apply (apply g (zfNat.{u} i)) (zfNat.{u} (2 ^ (i + 2)))) n) := by
        intro f hf
        have hLt : idxOf f < N := Nat.lt_succ_of_le (Finset.le_sup hf)
        have hNot := Classical.choose_spec (hExIdx f hf)
        have hEq : idxOf f = Classical.choose (hExIdx f hf) := by simp only [idxOf, hf, ↓reduceDIte]
        refine Finset.mem_biUnion.mpr ⟨idxOf f, Finset.mem_range.mpr hLt,
          Finset.mem_sdiff.mpr ⟨Finset.mem_univ f, fun hIn => hNot (hEq ▸ mem_rndLevelSet.mp hIn)⟩⟩
      have hEachLe : ∀ i : ℕ,
          ((Finset.univ \ rndLevelSet
            (apply (apply g (zfNat.{u} i)) (zfNat.{u} (2 ^ (i + 2)))) n).card : ℝ) ≤
          (2 : ℝ) ^ n / (2 : ℝ) ^ (i + 2) := by
        intro i
        let Ti := apply (apply g (zfNat.{u} i)) (zfNat.{u} (2 ^ (i + 2)))
        have hCardEq : (rndLevelSet Ti n).card = (cantorLevelSet Ti n).card := by
          congr 1; ext f
          simp only [rndLevelSet, cantorLevelSet, Finset.mem_filter, Finset.mem_univ, true_and]
          have hEqSep : rndOfFinBool.{u} f = ZFSet.sep (fun pr => ∃ j : Fin n,
              pr = ZFSet.pair (zfNat.{u} j.val) (if f j then zfNat.{u} 1 else ∅))
              (ZFSet.prod (zfNat.{u} n) (zfNat.{u} 2)) := by
            apply ZFSet.ext; intro pr; rw [ZFSet.mem_sep]; constructor
            · intro hpr
              obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc f).1 hpr)
              obtain ⟨j, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff f _ _).mp hpr
              refine ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr j.isLt, ?_⟩, j, rfl⟩
              cases f j <;> [exact zero_mem_two; exact zfNat_mem_iff.mpr (by omega)]
            · rintro ⟨_, j, rfl⟩
              exact (pair_mem_rndOfFinBool_iff f _ _).mpr ⟨j, rfl, rfl⟩
          rw [hEqSep]
        have hDen : 2 ^ (i + 2) * 2 ^ n ≤ (2 ^ (i + 2) + 1) * (rndLevelSet Ti n).card := by
          rw [hCardEq]; exact ((hNullAt i).2 (2 ^ (i + 2))).2 n
        have hSp : (Finset.univ \ rndLevelSet Ti n).card + (rndLevelSet Ti n).card = 2 ^ n := by
          rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ]
          have hLe : (rndLevelSet Ti n).card ≤ Fintype.card (Fin n → Bool) :=
            (Finset.card_le_card (Finset.subset_univ _)).trans (by simp)
          have hC : Fintype.card (Fin n → Bool) = 2 ^ n := by simp
          omega
        have hNatLe : (2 ^ (i + 2)) * (Finset.univ \ rndLevelSet Ti n).card ≤ 2 ^ n := by
          have hMul : (2 ^ (i + 2) + 1) * (Finset.univ \ rndLevelSet Ti n).card +
              (2 ^ (i + 2) + 1) * (rndLevelSet Ti n).card = (2 ^ (i + 2) + 1) * 2 ^ n := by
            rw [← Nat.mul_add, hSp]
          have hExp : (2 ^ (i + 2) + 1) * 2 ^ n = 2 ^ (i + 2) * 2 ^ n + 2 ^ n := by ring
          have hLe1 : (2 ^ (i + 2) + 1) * (Finset.univ \ rndLevelSet Ti n).card ≤ 2 ^ n := by
            omega
          exact (Nat.mul_le_mul_right _ (Nat.le_succ _)).trans hLe1
        rw [le_div_iff₀ (by positivity : (0 : ℝ) < (2 : ℝ) ^ (i + 2))]
        have hR : ((2 ^ (i + 2) : ℕ) : ℝ) * ((Finset.univ \ rndLevelSet Ti n).card : ℝ) ≤
            ((2 ^ n : ℕ) : ℝ) := by exact_mod_cast hNatLe
        push_cast at hR
        linarith
      have hGeo : ∑ i ∈ Finset.range N, (1 : ℝ) / (2 : ℝ) ^ (i + 2) ≤ 1 / 2 := by
        have hInd : ∀ r : ℕ, ∑ i ∈ Finset.range r, (1 : ℝ) / (2 : ℝ) ^ (i + 2) =
            1 / 2 - 1 / (2 : ℝ) ^ (r + 1) := by
          intro r; induction r with
          | zero => norm_num
          | succ r ih =>
            rw [Finset.sum_range_succ, ih]
            have hPow : (2 : ℝ) ^ (r + 1 + 1) = 2 * (2 : ℝ) ^ (r + 1) := by ring
            have hPos : (0 : ℝ) < (2 : ℝ) ^ (r + 1) := by positivity
            field_simp [hPow]; ring
        rw [hInd N]
        have hPos : (0 : ℝ) < 1 / (2 : ℝ) ^ (N + 1) := by positivity
        linarith
      have hBadReal : (Bad.card : ℝ) ≤ (2 : ℝ) ^ n / 2 := by
        have h1 : (Bad.card : ℝ) ≤ ∑ i ∈ Finset.range N,
            ((Finset.univ \ rndLevelSet (apply (apply g (zfNat.{u} i))
              (zfNat.{u} (2 ^ (i + 2)))) n).card : ℝ) := by
          exact_mod_cast (Finset.card_le_card hBadSub).trans Finset.card_biUnion_le
        have h2 : ∑ i ∈ Finset.range N,
            ((Finset.univ \ rndLevelSet (apply (apply g (zfNat.{u} i))
              (zfNat.{u} (2 ^ (i + 2)))) n).card : ℝ) ≤
            ∑ i ∈ Finset.range N, (2 : ℝ) ^ n / (2 : ℝ) ^ (i + 2) :=
          Finset.sum_le_sum fun i _ => hEachLe i
        have h3 : ∑ i ∈ Finset.range N, (2 : ℝ) ^ n / (2 : ℝ) ^ (i + 2) =
            (2 : ℝ) ^ n * ∑ i ∈ Finset.range N, (1 : ℝ) / (2 : ℝ) ^ (i + 2) := by
          rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => by ring
        calc (Bad.card : ℝ) ≤ (2 : ℝ) ^ n * ∑ i ∈ Finset.range N, (1 : ℝ) / (2 : ℝ) ^ (i + 2) :=
              h1.trans (h2.trans (le_of_eq h3))
          _ ≤ (2 : ℝ) ^ n * (1 / 2) := mul_le_mul_of_nonneg_left hGeo (by positivity)
          _ = (2 : ℝ) ^ n / 2 := by ring
      have hSp : (Bad.card : ℝ) + (L.card : ℝ) = (2 : ℝ) ^ n := by
        have hNat : Bad.card + L.card = 2 ^ n := by
          rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ]
          have hLe : L.card ≤ Fintype.card (Fin n → Bool) :=
            (Finset.card_le_card (Finset.subset_univ L)).trans (by simp)
          have hC : Fintype.card (Fin n → Bool) = 2 ^ n := by simp
          omega
        exact_mod_cast hNat
      unfold rndDensity
      rw [le_div_iff₀ (by positivity : (0 : ℝ) < (2 : ℝ) ^ n)]
      linarith
    have hPrunePr : rndIsPrunedTree (rndPrune S) :=
      rndPrune_isPrunedTree_of_pos hSTree (by linarith)
    obtain ⟨x, hxC, hxInPr⟩ := exists_branch_of_rndIsPrunedTree (rndPrune_mem hSM) hPrunePr
    refine ⟨x, hxC, fun c hc𝒞 hNull => ?_⟩
    obtain ⟨iW, hiW, hic⟩ := hgSurj c hc𝒞
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hiW
    have hcEq : c = apply g (zfNat.{u} i) :=
      (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hic).symm
    refine hNull (2 ^ (i + 2)) fun s hsB hsx => ?_
    have hsS : s ∈ S := ZFSet.sep_subset (hxInPr s hsB hsx)
    exact hcEq ▸ (ZFSet.mem_sep.mp hsS).2 i
  · push Not at hEmp
    let z0 := ZFSet.prod ZFSet.omega.{u} {(∅ : ZFSet.{u})}
    have hz0In : z0 ∈ cantorRealsIn M := mem_cantorRealsIn.mpr
      ⟨TransitiveModel.prod_mem hW (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)),
       fun pr hpr => let ⟨n, hn, b, hb, hE⟩ := ZFSet.mem_prod.mp hpr
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hb ▸ zero_mem_two⟩,
       fun n hn => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
         fun b hb => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
    exact ⟨z0, hz0In, fun c hc => (hEmp c hc).elim⟩

/-- Under `CHIn M`, there exists a Sierpiński set in `2^ω` inside `M`. -/
theorem chIn_implies_existsSierpinskiSetIn (hCH : CHIn M) : ExistsSierpinskiSetIn M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  have hPowW := TransitiveModel.powersetIn_mem hW
  have hWW := TransitiveModel.prod_mem hW hW
  have hFunsM := TransitiveModel.funsIn_mem hW hPowB
  have hFunsWM := TransitiveModel.funsIn_mem hW hPowW
  have h𝒞Inj1 : HasInjectionIn M (nullCodesIn M) (aleph1In M) :=
    hasInjectionIn_trans nullCodesIn_mem hPowW aleph1In_mem
      (hasInjectionIn_trans nullCodesIn_mem hFunsM hPowW
        (hasInjectionIn_of_subset nullCodesIn_mem ZFSet.sep_subset)
        (hasInjectionIn_trans hFunsM hFunsWM hPowW
          (hasInjectionIn_funsIn_of_codomain hW hPowB hPowW
            (hasInjectionIn_powersetIn_of_hasInjectionIn hB hW isCountableIn_rndBinSeqs))
          (hasInjectionIn_trans hFunsWM (TransitiveModel.powersetIn_mem hWW) hPowW
            hasInjectionIn_funsIn_omega_powerset_omega
            (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW
              hasInjectionIn_omega_prod_omega)))) hCH
  let z0 := ZFSet.prod ZFSet.omega.{u} {(∅ : ZFSet.{u})}
  have hz0In : z0 ∈ cantorRealsIn M := mem_cantorRealsIn.mpr
    ⟨TransitiveModel.prod_mem hW (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)),
     fun pr hpr => let ⟨n, hn, b, hb, hE⟩ := ZFSet.mem_prod.mp hpr
       hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hb ▸ zero_mem_two⟩,
     fun n hn => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
       fun b hb => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
  obtain ⟨c₀, _, hc₀Null, _⟩ := exists_avoidPrefixCode hz0In
  have hc₀In : c₀ ∈ nullCodesIn M := ZFSet.mem_sep.mpr ⟨hc₀Null.1, hc₀Null⟩
  -- `Avoid x c` is `¬ InNullCode x c`, i.e., `∃ k ∈ ω, ∃ T ∈ PowB, pair k T ∈ c ∧ InTreeBody x T`.
  have hAvDef : Definable2 M (fun x c =>
      ∃ k ∈ ZFSet.omega.{u}, ∃ T ∈ PowB, ZFSet.pair k T ∈ c ∧ InTreeBody x T) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k ∈ ρ 2, ∃ T ∈ ρ 3, ZFSet.pair k T ∈ ρ 1 ∧ ∀ s ∈ ρ 4, s ⊆ ρ 0 → s ∈ T) :=
      PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 3).and
        (PureDelta0.ball 6 ((PureDelta0.subset 0 3).imp (PureDelta0.mem 0 1)))))
    exact (hRaw.toDefinable2 (M := M) [ZFSet.omega.{u}, PowB, rndBinSeqs.{u}]
      (by simp [hW, hPowB, hB])).of_iff fun _ _ => by
        simp only [InTreeBody, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]
  have hAvIff : ∀ x c, c ∈ nullCodesIn M →
      ((∃ k ∈ ZFSet.omega.{u}, ∃ T ∈ PowB, ZFSet.pair k T ∈ c ∧ InTreeBody x T) ↔
        ¬ InNullCode x c) := by
    intro x c hc
    have hcF := ((TransitiveModel.mem_funsIn hW hPowB).mp (ZFSet.mem_sep.mp hc).1).2
    constructor
    · rintro ⟨kW, hkW, T, _, hkT, hxT⟩ hNull
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
      have hTeq := apply_eq_of_mem (isFunction_of_isFunc hcF) hkT
      exact hNull k (hTeq ▸ hxT)
    · intro hNot
      unfold InNullCode at hNot; push Not at hNot
      obtain ⟨k, hxIn⟩ := hNot
      have hkT := pair_apply_mem (isFunction_of_isFunc hcF)
        ((dom_eq_of_isFunc hcF).symm ▸ zfNat_mem_omega k)
      exact ⟨zfNat k, zfNat_mem_omega k, apply c (zfNat k),
        (ZFSet.pair_mem_prod.mp (hcF.1 hkT)).2, hkT, hxIn⟩
  obtain ⟨S, hSM, hSUnc, hSSub, hSMeet⟩ := chIn_exists_diagonal_set hCH nullCodesIn_mem hc₀In
    h𝒞Inj1 hAvDef
    (fun 𝒞₀ h𝒞M h𝒞Cnt h𝒞Sub => by
      obtain ⟨x, hxC, hxAv⟩ := measure_avoid_countable_nullCodes h𝒞M h𝒞Cnt h𝒞Sub
      exact ⟨x, hxC, fun c hc => (hAvIff x c (h𝒞Sub hc)).mpr (hxAv c hc)⟩)
    (fun y hy => by
      obtain ⟨c, _, hcNull, hyNull⟩ := exists_avoidPrefixCode hy
      have hcIn : c ∈ nullCodesIn M := ZFSet.mem_sep.mpr ⟨hcNull.1, hcNull⟩
      exact ⟨c, hcIn, fun hAv => ((hAvIff y c hcIn).mp hAv) hyNull⟩)
  refine ⟨S, hSM, hSUnc, hSSub, fun c _ hcNull => ?_⟩
  have hcIn : c ∈ nullCodesIn M := ZFSet.mem_sep.mpr ⟨hcNull.1, hcNull⟩
  have hEq : ZFSet.sep (fun x => ¬ ∃ k ∈ ZFSet.omega.{u}, ∃ T ∈ PowB,
      ZFSet.pair k T ∈ c ∧ InTreeBody x T) S = ZFSet.sep (fun x => InNullCode x c) S := by
    ext x; simp only [ZFSet.mem_sep, hAvIff x c hcIn, not_not]
  exact hEq ▸ hSMeet c hcIn

end

end TopologyByExample.Forcing
