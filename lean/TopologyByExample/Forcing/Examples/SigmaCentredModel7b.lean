/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart1
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Model 7b: ST + not(s = aleph1) + large 2^{aleph1}

Split from `SigmaCentredAndCompletion` for parallel compilation.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ## Part 2D: Model 7b (`ST + ¬(𝔰 = ℵ₁) + ¬(𝔟 = ℵ₁) + 𝔠 = ℵ₂ + 2^{ℵ₁} > 𝔠`) -/

section Part2DModel7b

/-- Helper for `b3_hasInjectionIn_funsIn_omega_aleph1_of_ch`: under `CHIn M`, `ω^ω ↪ ω₁^M`. -/
private theorem b3_ch_omega_funs_inj_aleph1 {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega ZFSet.omega) (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have hWW : TransitiveModel.funsIn M ZFSet.omega ZFSet.omega ∈ M :=
    TransitiveModel.funsIn_mem hW hW
  have hPWW := TransitiveModel.powersetIn_mem (M := M) (TransitiveModel.prod_mem hW hW)
  have hProdInj : HasInjectionIn M (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega :=
    hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) (fun _ h => h)
  have hPowInj : HasInjectionIn M (TransitiveModel.powersetIn M
    (ZFSet.prod ZFSet.omega ZFSet.omega))
      (TransitiveModel.powersetIn M ZFSet.omega) := by
    obtain ⟨e, heM, heInj⟩ := hProdInj
    let Φ := ZFSet.sep (fun pr =>
      ∃ X ∈ TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega ZFSet.omega),
        ∃ Y ∈ TransitiveModel.powersetIn M ZFSet.omega, pr = ZFSet.pair X Y ∧
          (∀ y ∈ Y, ∃ x ∈ X, ZFSet.pair x y ∈ e) ∧ ∀ x ∈ X, ∀ y ∈ ZFSet.omega, ZFSet.pair x y ∈ e →
            y ∈ Y)
      (ZFSet.prod (TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega ZFSet.omega))
        (TransitiveModel.powersetIn M ZFSet.omega))
    have hΦM : Φ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ X ∈ ρ 1, ∃ Y ∈ ρ 2, ρ 0 = ZFSet.pair X Y ∧
            (∀ y ∈ Y, ∃ x ∈ X, ZFSet.pair x y ∈ ρ 3) ∧
            ∀ x ∈ X, ∀ y ∈ ρ 4, ZFSet.pair x y ∈ ρ 3 → y ∈ Y) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
           (PureDelta0.ball 1 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 7).imp
             (PureDelta0.mem 0 2)))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega ZFSet.omega),
         TransitiveModel.powersetIn M ZFSet.omega, e, ZFSet.omega] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hPWW hPW)
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun X hX => ?_⟩, fun X₁ hX₁ X₂ hX₂ Y _ h1 h2 => ?_⟩
    · obtain ⟨hXM, hXSub⟩ := (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hW hW)).mp hX
      let Y := ZFSet.sep (fun y => ∃ x ∈ X, ZFSet.pair x y ∈ e) ZFSet.omega
      have hYM : Y ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ZFSet.pair x (ρ 0) ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
        have hD1 := hRaw.toDefinable1 (M := M) [X, e] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hW
      have hYIn : Y ∈ TransitiveModel.powersetIn M ZFSet.omega :=
        (TransitiveModel.mem_powersetIn hW).mpr ⟨hYM, ZFSet.sep_subset⟩
      refine ⟨Y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hX, hYIn⟩, X, hX, Y, hYIn, rfl,
        fun y hy => (ZFSet.mem_sep.mp hy).2, fun x hx y hy hxy => ZFSet.mem_sep.mpr ⟨hy, x, hx,
          hxy⟩⟩,
        fun Y' hY' => ?_⟩
      obtain ⟨_, _, _, _, hY'In, hp, ha, hb⟩ := ZFSet.mem_sep.mp hY'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hY'Sub := ((TransitiveModel.mem_powersetIn hW).mp hY'In).2
      exact ZFSet.ext fun y => ⟨fun hy => ZFSet.mem_sep.mpr ⟨hY'Sub hy, ha y hy⟩,
        fun hy => let ⟨hyW, x, hx, hxy⟩ := ZFSet.mem_sep.mp hy; hb x hx y hyW hxy⟩
    · obtain ⟨_, _, _, _, _, hp1, ha1, hb1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, ha2, hb2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      have hSub1 := ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hW hW)).mp hX₁).2
      have hSub2 := ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hW hW)).mp hX₂).2
      exact ZFSet.ext fun x => ⟨fun hx => by
        obtain ⟨y, hxy, _⟩ := heInj.1.2 x (hSub1 hx)
        have hyW := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
        obtain ⟨x', hx', hx'y⟩ := ha2 y (hb1 x hx y hyW hxy)
        exact heInj.2 x' (hSub2 hx') x (hSub1 hx) y hyW hx'y hxy ▸ hx',
       fun hx => by
        obtain ⟨y, hxy, _⟩ := heInj.1.2 x (hSub2 hx)
        have hyW := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
        obtain ⟨x', hx', hx'y⟩ := ha1 y (hb2 x hx y hyW hxy)
        exact heInj.2 x' (hSub1 hx') x (hSub2 hx) y hyW hx'y hxy ▸ hx'⟩
  exact hasInjectionIn_trans hWW hPWW h1M
    (hasInjectionIn_of_subset hWW fun f hf =>
      let ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hW).mp hf
      (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hW hW)).mpr ⟨hfM, hfF.1⟩)
    (hasInjectionIn_trans hPWW hPW h1M hPowInj hCH)

/-- Helper for `b3_hasInjectionIn_funsIn_omega_aleph1_of_ch`: for `δ ∈ ω₁^M`, `funsIn M ω δ ↪ ω₁^M`.
-/
private theorem b3_ch_funs_omega_delta_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    (hWWInj1 : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega ZFSet.omega) (aleph1In M))
    {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega δ) (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hWW : TransitiveModel.funsIn M ZFSet.omega ZFSet.omega ∈ M :=
    TransitiveModel.funsIn_mem hW hW
  have hδM := TransitiveModel.trans h1M hδ
  have hδCnt : IsCountableIn M δ := hasInjectionIn_of_mem_cardSuccIn hW hδ
  obtain ⟨e, heM, heInj⟩ := hδCnt
  have hFδM := TransitiveModel.funsIn_mem (M := M) hW hδM
  let Φ := ZFSet.sep (fun pr => ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega δ,
      ∃ g ∈ TransitiveModel.funsIn M ZFSet.omega ZFSet.omega, pr = ZFSet.pair f g ∧
        ∀ n ∈ ZFSet.omega, ∀ y ∈ δ, ZFSet.pair n y ∈ f → ∀ z ∈ ZFSet.omega, ZFSet.pair y z ∈ e →
          ZFSet.pair n z ∈ g)
    (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega δ)
      (TransitiveModel.funsIn M ZFSet.omega ZFSet.omega))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair f g ∧
          ∀ n ∈ ρ 3, ∀ y ∈ ρ 4, ZFSet.pair n y ∈ f → ∀ z ∈ ρ 3, ZFSet.pair y z ∈ ρ 5 →
            ZFSet.pair n z ∈ g) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 10).imp (PureDelta0.pair_mem 2 0 3))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M ZFSet.omega δ, TransitiveModel.funsIn M ZFSet.omega ZFSet.omega,
       ZFSet.omega, δ, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFδM hWW)
  have hInjWW : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega δ)
      (TransitiveModel.funsIn M ZFSet.omega ZFSet.omega) := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
    · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hδM).mp hf
      let g := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, z = ZFSet.pair n k ∧
          ∃ y ∈ δ, ZFSet.pair n y ∈ f ∧ ZFSet.pair y k ∈ e) (ZFSet.prod ZFSet.omega ZFSet.omega)
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ n ∈ ρ 1, ∃ k ∈ ρ 1, ρ 0 = ZFSet.pair n k ∧
              ∃ y ∈ ρ 2, ZFSet.pair n y ∈ ρ 3 ∧ ZFSet.pair y k ∈ ρ 4) :=
          PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 6).and (PureDelta0.pair_mem 0 1 7)))))
        have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, δ, f, e] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ])
          (TransitiveModel.prod_mem hW hW)
      have hgF : ZFSet.IsFunc ZFSet.omega ZFSet.omega g := ⟨ZFSet.sep_subset, fun n hn => by
        obtain ⟨y, hny, _⟩ := hfF.2 n hn
        have hyδ := (ZFSet.pair_mem_prod.mp (hfF.1 hny)).2
        obtain ⟨k, hyk, _⟩ := heInj.1.2 y hyδ
        have hkW := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyk)).2
        refine ⟨k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hkW⟩, n, hn, k, hkW, rfl,
          y, hyδ, hny, hyk⟩, fun k' hk' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, y', _, hny', hy'k'⟩ := ZFSet.mem_sep.mp hk'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hyEq : y' = y := (isFunction_of_isFunc hfF).2 n y' y hny' hny
        exact (isFunction_of_isFunc heInj.1).2 y k' k (hyEq ▸ hy'k') hyk⟩
      have hgIn : g ∈ TransitiveModel.funsIn M ZFSet.omega ZFSet.omega :=
        (TransitiveModel.mem_funsIn hW hW).mpr ⟨hgM, hgF⟩
      refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hgIn⟩, f, hf, g, hgIn, rfl,
        fun n hn y hy hny k hk hyk => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩,
          n, hn, k, hk, rfl, y, hy, hny, hyk⟩⟩, fun g' hg' => ?_⟩
      obtain ⟨_, _, _, _, hg'In, hp, hComp⟩ := ZFSet.mem_sep.mp hg'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hg'F := ((TransitiveModel.mem_funsIn hW hW).mp hg'In).2
      exact ZFSet.ext fun z => ⟨fun hz => by
        obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hg'F.1 hz)
        obtain ⟨y, hny, _⟩ := hfF.2 n hn; have hyδ := (ZFSet.pair_mem_prod.mp (hfF.1 hny)).2
        obtain ⟨k₀, hyk₀,
          _⟩ := heInj.1.2 y hyδ; have hk₀W := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyk₀)).2
        have hEq := (isFunction_of_isFunc hg'F).2 n k k₀ hz (hComp n hn y hyδ hny k₀ hk₀W hyk₀)
        exact hEq ▸ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hk₀W⟩, n, hn, k₀, hk₀W, rfl,
          y, hyδ, hny, hyk₀⟩,
       fun hz => by
        obtain ⟨_, n, hn, k, hk, rfl, y, hy, hny, hyk⟩ := ZFSet.mem_sep.mp hz
        exact hComp n hn y hy hny k hk hyk⟩
    · obtain ⟨_, _, _, _, hgIn, hp1, hC1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, hC2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      have hf₁F := ((TransitiveModel.mem_funsIn hW hδM).mp hf₁).2
      have hf₂F := ((TransitiveModel.mem_funsIn hW hδM).mp hf₂).2
      have hgF := ((TransitiveModel.mem_funsIn hW hW).mp hgIn).2
      exact ZFSet.ext fun z => ⟨fun hz => by
        obtain ⟨n, hn, y₁, hy₁, rfl⟩ := ZFSet.mem_prod.mp (hf₁F.1 hz)
        obtain ⟨y₂, hny₂, _⟩ := hf₂F.2 n hn; have hy₂ := (ZFSet.pair_mem_prod.mp (hf₂F.1 hny₂)).2
        obtain ⟨k₁, hy₁k₁,
          _⟩ := heInj.1.2 y₁ hy₁; have hk₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hy₁k₁)).2
        obtain ⟨k₂, hy₂k₂,
          _⟩ := heInj.1.2 y₂ hy₂; have hk₂ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hy₂k₂)).2
        have hkEq := (isFunction_of_isFunc hgF).2 n k₁ k₂ (hC1 n hn y₁ hy₁ hz k₁ hk₁ hy₁k₁)
          (hC2 n hn y₂ hy₂ hny₂ k₂ hk₂ hy₂k₂)
        exact (heInj.2 y₁ hy₁ y₂ hy₂ k₂ hk₂ (hkEq ▸ hy₁k₁) hy₂k₂) ▸ hny₂,
       fun hz => by
        obtain ⟨n, hn, y₂, hy₂, rfl⟩ := ZFSet.mem_prod.mp (hf₂F.1 hz)
        obtain ⟨y₁, hny₁, _⟩ := hf₁F.2 n hn; have hy₁ := (ZFSet.pair_mem_prod.mp (hf₁F.1 hny₁)).2
        obtain ⟨k₁, hy₁k₁,
          _⟩ := heInj.1.2 y₁ hy₁; have hk₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hy₁k₁)).2
        obtain ⟨k₂, hy₂k₂,
          _⟩ := heInj.1.2 y₂ hy₂; have hk₂ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hy₂k₂)).2
        have hkEq := (isFunction_of_isFunc hgF).2 n k₁ k₂ (hC1 n hn y₁ hy₁ hny₁ k₁ hk₁ hy₁k₁)
          (hC2 n hn y₂ hy₂ hz k₂ hk₂ hy₂k₂)
        exact (heInj.2 y₂ hy₂ y₁ hy₁ k₁ hk₁ (hkEq.symm ▸ hy₂k₂) hy₁k₁) ▸ hny₁⟩
  exact hasInjectionIn_trans hFδM hWW h1M hInjWW hWWInj1

/-- Under `CHIn M`, `funsIn M ω ω₁^M ↪ ω₁^M`. -/
private theorem b3_hasInjectionIn_funsIn_omega_aleph1_of_ch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (aleph1In M))
      (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have hWW : TransitiveModel.funsIn M ZFSet.omega ZFSet.omega ∈ M :=
    TransitiveModel.funsIn_mem hW hW
  have hW1 : TransitiveModel.funsIn M ZFSet.omega (aleph1In M) ∈ M :=
    TransitiveModel.funsIn_mem hW h1M
  -- First, `ω^ω ↪ ω₁^M` via `ω^ω ⊆ 𝒫(ω × ω) ↔ 𝒫(ω) ↪ ω₁^M`!
  have hWWInj1 : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega ZFSet.omega) (aleph1In M) :=
    b3_ch_omega_funs_inj_aleph1 hCH
  -- Every `f : ω → ω₁` lands in some `δ ∈ ω₁`, so `funsIn ω ω₁ = ⋃_{δ ∈ ω₁} funsIn ω δ`!
  let Fset := ZFSet.sep (fun S => ∃ δ ∈ aleph1In M,
      (∀ f ∈ S, f ∈ TransitiveModel.funsIn M ZFSet.omega (aleph1In M) ∧ ran f ⊆ δ) ∧
      ∀ f ∈ TransitiveModel.funsIn M ZFSet.omega (aleph1In M), ran f ⊆ δ → f ∈ S)
    (TransitiveModel.powersetIn M (TransitiveModel.funsIn M ZFSet.omega (aleph1In M)))
  have hFsetM : Fset ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ δ ∈ ρ 1, (∀ f ∈ ρ 0, f ∈ ρ 2 ∧ ∀ y ∈ ran f, y ∈ δ) ∧
          ∀ f ∈ ρ 2, (∀ y ∈ ran f, y ∈ δ) → f ∈ ρ 0) :=
      PureDelta0.bex 1
        ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and (PureDelta0.ball_ran 0
          (PureDelta0.mem 0 2)))).and
         (PureDelta0.ball 3 ((PureDelta0.ball_ran 0 (PureDelta0.mem 0 2)).imp
           (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M,
      TransitiveModel.funsIn M ZFSet.omega (aleph1In M)]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl)
      (TransitiveModel.powersetIn_mem hW1)
  have hFsetInj : HasInjectionIn M Fset (aleph1In M) := by
    let map := ZFSet.sep (fun pr => ∃ δ ∈ aleph1In M, ∃ S ∈ Fset, pr = ZFSet.pair δ S ∧
        (∀ f ∈ S, f ∈ TransitiveModel.funsIn M ZFSet.omega (aleph1In M) ∧ ran f ⊆ δ) ∧
        ∀ f ∈ TransitiveModel.funsIn M ZFSet.omega (aleph1In M), ran f ⊆ δ → f ∈ S)
      (ZFSet.prod (aleph1In M) Fset)
    have hMapM : map ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ δ ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair δ S ∧
            (∀ f ∈ S, f ∈ ρ 3 ∧ ∀ y ∈ ran f, y ∈ δ) ∧
            ∀ f ∈ ρ 3, (∀ y ∈ ran f, y ∈ δ) → f ∈ S) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (PureDelta0.ball_ran 0
            (PureDelta0.mem 0 3)))).and
           (PureDelta0.ball 5 ((PureDelta0.ball_ran 0 (PureDelta0.mem 0 3)).imp
             (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, Fset,
        TransitiveModel.funsIn M ZFSet.omega (aleph1In M)]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]; rfl)
        (TransitiveModel.prod_mem h1M hFsetM)
    have hSurj : HasSurjectionIn M (aleph1In M) Fset := by
      refine ⟨map, hMapM, ⟨ZFSet.sep_subset, fun δ hδ => ?_⟩, fun S hS => ?_⟩
      · have hδM := TransitiveModel.trans h1M hδ
        have hFδ := TransitiveModel.funsIn_mem (M := M) hW hδM
        have hFδIn : TransitiveModel.funsIn M ZFSet.omega δ ∈ Fset := by
          refine ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hW1).mpr ⟨hFδ, fun f hf => ?_⟩,
            δ, hδ, fun f hf => ⟨?_, fun y hy => ?_⟩, fun f hf hRan => ?_⟩
          · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hδM).mp hf
            exact (TransitiveModel.mem_funsIn hW h1M).mpr ⟨hfM, fun z hz => by
              obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
              exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive _ hδ hy⟩, hfF.2⟩
          · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hδM).mp hf
            exact (TransitiveModel.mem_funsIn hW h1M).mpr ⟨hfM, fun z hz => by
              obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
              exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive _ hδ hy⟩, hfF.2⟩
          · obtain ⟨_, hfF⟩ := (TransitiveModel.mem_funsIn hW hδM).mp hf
            obtain ⟨n, hny⟩ := mem_ran.mp hy; exact (ZFSet.pair_mem_prod.mp (hfF.1 hny)).2
          · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW h1M).mp hf
            exact (TransitiveModel.mem_funsIn hW hδM).mpr ⟨hfM, fun z hz => by
              obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
              exact ZFSet.pair_mem_prod.mpr ⟨hn, hRan (mem_ran.mpr ⟨n, hz⟩)⟩, hfF.2⟩
        refine ⟨TransitiveModel.funsIn M ZFSet.omega δ, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hFδIn⟩, δ, hδ, _, hFδIn, rfl,
            fun f hf => ?_, fun f hf hRan => ?_⟩, fun S' hS' => ?_⟩
        · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hδM).mp hf
          exact ⟨(TransitiveModel.mem_funsIn hW h1M).mpr ⟨hfM, fun z hz => by
              obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
              exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive _ hδ hy⟩, hfF.2⟩,
            fun y hy => let ⟨_, hny⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hfF.1 hny)).2⟩
        · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW h1M).mp hf
          exact (TransitiveModel.mem_funsIn hW hδM).mpr ⟨hfM, fun z hz => by
            obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hn, hRan (mem_ran.mpr ⟨n, hz⟩)⟩, hfF.2⟩
        · obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact ZFSet.ext fun f => ⟨fun hf => by
            obtain ⟨hf1, hRan⟩ := h1 f hf
            obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW h1M).mp hf1
            exact (TransitiveModel.mem_funsIn hW hδM).mpr ⟨hfM, fun z hz => by
              obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
              exact ZFSet.pair_mem_prod.mpr ⟨hn, hRan (mem_ran.mpr ⟨n, hz⟩)⟩, hfF.2⟩,
           fun hf => by
            obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hδM).mp hf
            exact h2 f ((TransitiveModel.mem_funsIn hW h1M).mpr ⟨hfM, fun z hz => by
              obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
              exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive _ hδ hy⟩, hfF.2⟩)
              (fun y hy => let ⟨_, hny⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hfF.1 hny)).2)⟩
      · obtain ⟨_, δ, hδ, h1, h2⟩ := ZFSet.mem_sep.mp hS
        exact ⟨δ, hδ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hS⟩, δ, hδ, S, hS, rfl, h1,
          h2⟩⟩
    exact hasInjectionIn_of_hasSurjectionIn hFsetM h1M hSurj
  have hEachInj : ∀ S ∈ Fset, HasInjectionIn M S (aleph1In M) := fun S hS => by
    obtain ⟨hSIn, δ, hδ, h1, h2⟩ := ZFSet.mem_sep.mp hS
    have hSM := ((TransitiveModel.mem_powersetIn hW1).mp hSIn).1
    have hδM := TransitiveModel.trans h1M hδ
    have hδCnt : IsCountableIn M δ := hasInjectionIn_of_mem_cardSuccIn hW hδ
    have hEqS : S = TransitiveModel.funsIn M ZFSet.omega δ := ZFSet.ext fun f =>
      ⟨fun hf => let ⟨hf1, hRan⟩ := h1 f hf; let ⟨hfM,
        hfF⟩ := (TransitiveModel.mem_funsIn hW h1M).mp hf1
        (TransitiveModel.mem_funsIn hW hδM).mpr ⟨hfM, fun z hz => by
          obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hn, hRan (mem_ran.mpr ⟨n, hz⟩)⟩, hfF.2⟩,
       fun hf => let ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hδM).mp hf
        h2 f ((TransitiveModel.mem_funsIn hW h1M).mpr ⟨hfM, fun z hz => by
          obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive _ hδ hy⟩, hfF.2⟩)
          (fun y hy => let ⟨_, hny⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hfF.1 hny)).2)⟩
    rw [hEqS]
    exact b3_ch_funs_omega_delta_inj hWWInj1 hδ
  have hSubUnion : TransitiveModel.funsIn M ZFSet.omega (aleph1In M) ⊆ ZFSet.sUnion Fset := by
    intro f hf
    obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW h1M).mp hf
    have hRanCnt : IsCountableIn M (ran f) := hasInjectionIn_of_hasSurjectionIn (ran_mem hfM) hW
      ⟨f, hfM, ⟨fun z hz => by
          obtain ⟨n, hn, _, _, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩, hfF.2⟩,
        fun y hy => let ⟨n, hny⟩ := mem_ran.mp hy; ⟨n, (ZFSet.pair_mem_prod.mp (hfF.1 hny)).1, hny⟩⟩
    obtain ⟨δ, hδ1, hδB⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hfM)
      (fun y hy => let ⟨_, hny⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hfF.1 hny)).2) hRanCnt
    have hδM := TransitiveModel.trans h1M hδ1
    refine ZFSet.mem_sUnion.mpr ⟨TransitiveModel.funsIn M ZFSet.omega δ, ?_,
      (TransitiveModel.mem_funsIn hW hδM).mpr ⟨hfM, fun z hz => by
        obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, hδB y (mem_ran.mpr ⟨n, hz⟩)⟩, hfF.2⟩⟩
    refine ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hW1).mpr
      ⟨TransitiveModel.funsIn_mem hW hδM, fun g hg => ?_⟩, δ, hδ1, fun g hg => ⟨?_, fun y hy => ?_⟩,
      fun g hg hRan => ?_⟩
    · obtain ⟨hgM, hgF⟩ := (TransitiveModel.mem_funsIn hW hδM).mp hg
      exact (TransitiveModel.mem_funsIn hW h1M).mpr ⟨hgM, fun z hz => by
        obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hgF.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive _ hδ1 hy⟩, hgF.2⟩
    · obtain ⟨hgM, hgF⟩ := (TransitiveModel.mem_funsIn hW hδM).mp hg
      exact (TransitiveModel.mem_funsIn hW h1M).mpr ⟨hgM, fun z hz => by
        obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hgF.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive _ hδ1 hy⟩, hgF.2⟩
    · obtain ⟨_, hgF⟩ := (TransitiveModel.mem_funsIn hW hδM).mp hg
      obtain ⟨_, hny⟩ := mem_ran.mp hy; exact (ZFSet.pair_mem_prod.mp (hgF.1 hny)).2
    · obtain ⟨hgM, hgF⟩ := (TransitiveModel.mem_funsIn hW h1M).mp hg
      exact (TransitiveModel.mem_funsIn hW hδM).mpr ⟨hgM, fun z hz => by
        obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hgF.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, hRan (mem_ran.mpr ⟨n, hz⟩)⟩, hgF.2⟩
  exact hasInjectionIn_trans hW1 (TransitiveModel.sUnion_mem hFsetM) h1M
    (hasInjectionIn_of_subset hW1 hSubUnion)
      (hasInjectionIn_sUnion_of_aleph1 hFsetM hFsetInj hEachInj)

/-- Helper for `b3_hasInjectionIn_funsIn_omega_aleph2_of_ch`: choose an injection `γ ↪ ω₁^M` for
every `γ ∈ ω₂^M`. -/
private theorem b3_aleph2_chosen_injs {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ eAll ∈ M, ZFSet.IsFunc (aleph2In M)
      (TransitiveModel.powersetIn M (ZFSet.prod (aleph2In M) (aleph1In M))) eAll ∧
      ∀ γ ∈ aleph2In M, IsInjection γ (aleph1In M) (apply eAll γ) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let B := TransitiveModel.powersetIn M (ZFSet.prod (aleph2In M) (aleph1In M))
  have hBM : B ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem h2M h1M)
  have hStepDef : Definable3 M (fun γ _ e => γ ∈ aleph2In M → IsInjection γ (aleph1In M) e) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ∈ ρ 3 → (∀ z ∈ ρ 2, ∃ a ∈ ρ 0, ∃ b ∈ ρ 4, z = ZFSet.pair a b) ∧
          (∀ a ∈ ρ 0, ∃ b ∈ ρ 4, ZFSet.pair a b ∈ ρ 2 ∧ ∀ b' ∈ ρ 4, ZFSet.pair a b' ∈ ρ 2 →
            b' = b) ∧
          ∀ a₁ ∈ ρ 0, ∀ a₂ ∈ ρ 0, ∀ b ∈ ρ 4, ZFSet.pair a₁ b ∈ ρ 2 → ZFSet.pair a₂ b ∈ ρ 2 →
            a₁ = a₂) :=
      (PureDelta0.mem 0 3).imp
        ((PureDelta0.ball 2 (PureDelta0.bex 1 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2)))).and
         ((PureDelta0.ball 0 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 4).and
            (PureDelta0.ball 6 ((PureDelta0.pair_mem 2 0 5).imp (PureDelta0.eq 0 1)))))).and
          (PureDelta0.ball 0 (PureDelta0.ball 1 (PureDelta0.ball 6
            ((PureDelta0.pair_mem 2 0 5).imp ((PureDelta0.pair_mem 1 0 5).imp
              (PureDelta0.eq 2 1))))))))
    obtain ⟨φ, _, hReal⟩ := hRaw.exists_formula
    let σ : ℕ → ZFSet.{u} := fun | 0 => aleph2In M | _ => aleph1In M
    have hσ : ∀ i, σ i ∈ M := fun | 0 => h2M | _ + 1 => h1M
    let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 1 | _ => 3
    refine ⟨φ.reindex mp, σ, hσ, fun ρ hρ => ?_⟩
    rw [realize_reindex]
    refine Iff.trans ?_ (hReal M TransitiveModel.trans _ (fun i =>
      interleave_mem hρ hσ (mp i))).symm
    have h0 : interleave ρ σ (mp 0) = ρ 0 := interleave_even ρ σ 0
    have h2 : interleave ρ σ (mp 2) = ρ 2 := interleave_even ρ σ 2
    have h3 : interleave ρ σ (mp 3) = aleph2In M := interleave_odd ρ σ 0
    have h4 : interleave ρ σ (mp 4) = aleph1In M := interleave_odd ρ σ 1
    dsimp only [Function.comp_apply]; rw [h0, h2, h3, h4]
    refine imp_congr_right fun _ => ?_
    constructor
    · rintro ⟨⟨hSub, hTot⟩, hInj⟩
      exact ⟨fun z hz => ZFSet.mem_prod.mp (hSub hz), fun a ha => by
        obtain ⟨b, hab, hu⟩ := hTot a ha
        exact ⟨b, (ZFSet.pair_mem_prod.mp (hSub hab)).2, hab, fun b' _ hab' => hu b' hab'⟩, hInj⟩
    · rintro ⟨hSub, hTot, hInj⟩
      have hSub' : ρ 2 ⊆ ZFSet.prod (ρ 0) (aleph1In M) := fun z hz => by
        obtain ⟨a, ha, b, hb, rfl⟩ := hSub z hz; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      exact ⟨⟨hSub', fun a ha => let ⟨b, _, hab, hu⟩ := hTot a ha
        ⟨b, hab, fun b' hab' => hu b' (ZFSet.pair_mem_prod.mp (hSub' hab')).2 hab'⟩⟩, hInj⟩
  obtain ⟨eAll, heAllIn, heAllSpec⟩ := exists_ord_seq_of_step h2M isOrdinal_aleph2In hBM
    ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h2M h1M)).mpr
      ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim⟩) hStepDef
    (fun γ hγ2 _ _ _ _ => by
      obtain ⟨e, heM, heInj⟩ := hasInjectionIn_of_mem_cardSuccIn h1M hγ2
      exact ⟨e, (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h2M h1M)).mpr ⟨heM,
        fun z hz => let ⟨a, ha, b, hb, hE⟩ := ZFSet.mem_prod.mp (heInj.1.1 hz)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph2In.isTransitive _ hγ2 ha, hb⟩⟩,
        fun _ => heInj⟩)
  obtain ⟨heAllM, heAllF⟩ := (TransitiveModel.mem_funsIn h2M hBM).mp heAllIn
  exact ⟨eAll, heAllM, heAllF, fun γ hγ2 => heAllSpec γ hγ2 hγ2⟩

/-- Under `CHIn M`, `funsIn M ω ω₂^M ↪ ω₂^M`. -/
private theorem b3_hasInjectionIn_funsIn_omega_aleph2_of_ch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (aleph2In M))
      (aleph2In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW1 := TransitiveModel.funsIn_mem (M := M) hW h1M
  have hW2 := TransitiveModel.funsIn_mem (M := M) hW h2M
  have hW1Inj := b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hCH
  -- Map each `f ∈ funsIn ω ω₂` to `(γ, f_in_ω₁)` using a chosen injection `γ ↪ ω₁` for each `γ ∈
  -- ω₂`!
  -- Actually simpler: build `Fset = { funsIn ω γ | γ ∈ ω₂ }` and use
  -- `hasInjectionIn_sUnion_of_card`!
  obtain ⟨eAll, heAllM, heAll⟩ := b3_aleph2_chosen_injs (M := M)
  -- Inject `funsIn ω ω₂` into `ω₂ × funsIn ω ω₁` via `f ↦ (least γ with ran f ⊆ γ, eAll(γ) ∘ f)`!
  let Φ := ZFSet.sep (fun pr => ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega (aleph2In M),
      ∃ γ ∈ aleph2In M, ∃ g ∈ TransitiveModel.funsIn M ZFSet.omega (aleph1In M),
        pr = ZFSet.pair f (ZFSet.pair γ g) ∧ ran f ⊆ γ ∧ (∀ δ ∈ γ, ¬ (ran f ⊆ δ)) ∧
        ∃ e ∈ ran eAll, ZFSet.pair γ e ∈ eAll ∧
          ∀ n ∈ ZFSet.omega, ∀ y ∈ γ, ZFSet.pair n y ∈ f → ∀ ξ ∈ aleph1In M, ZFSet.pair y ξ ∈ e →
            ZFSet.pair n ξ ∈ g)
    (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega (aleph2In M))
      (ZFSet.prod (aleph2In M) (TransitiveModel.funsIn M ZFSet.omega (aleph1In M))))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ γg ∈ ρ 7, ρ 0 = ZFSet.pair f γg ∧ ∃ γ ∈ ρ 2, ∃ g ∈ ρ 3, γg = ZFSet.pair γ g ∧
          (∀ y ∈ ran f, y ∈ γ) ∧ (∀ δ ∈ γ, ¬ (∀ y ∈ ran f, y ∈ δ)) ∧
          ∃ e ∈ ran (ρ 4), ZFSet.pair γ e ∈ ρ 4 ∧
            ∀ n ∈ ρ 5, ∀ y ∈ γ, ZFSet.pair n y ∈ f → ∀ ξ ∈ ρ 6, ZFSet.pair y ξ ∈ e →
              ZFSet.pair n ξ ∈ g) :=
      PureDelta0.bex 1 (PureDelta0.bex 8 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball_ran 3 (PureDelta0.mem 0 2)).and
           ((PureDelta0.ball 1 (PureDelta0.ball_ran 4 (PureDelta0.mem 0 1)).not).and
            (PureDelta0.bex_ran 8 ((PureDelta0.pair_mem 2 0 9).and
              (PureDelta0.ball 10 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 6).imp
                (PureDelta0.ball 13 ((PureDelta0.pair_mem 1 0 3).imp
                  (PureDelta0.pair_mem 2 0 4)))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M ZFSet.omega (aleph2In M), aleph2In M,
       TransitiveModel.funsIn M ZFSet.omega (aleph1In M), eAll, ZFSet.omega, aleph1In M,
       ZFSet.prod (aleph2In M) (TransitiveModel.funsIn M ZFSet.omega (aleph1In M))] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW2
        · exact h2M
        · exact hW1
        · exact heAllM
        · exact hW
        · exact h1M
        · exact TransitiveModel.prod_mem h2M hW1)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact ⟨fun ⟨f, hf, _, _, hp, γ, hγ, g, hg, hE, h⟩ => ⟨f, hf, γ, hγ, g, hg, hE ▸ hp, h⟩,
        fun ⟨f, hf, γ, hγ, g, hg, hp, h⟩ => ⟨f, hf, ZFSet.pair γ g, ZFSet.pair_mem_prod.mpr ⟨hγ,
          hg⟩,
          hp, γ, hγ, g, hg, rfl,
            h⟩⟩) (TransitiveModel.prod_mem hW2 (TransitiveModel.prod_mem h2M hW1))
  have hΦInj : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (aleph2In M))
      (ZFSet.prod (aleph2In M) (TransitiveModel.funsIn M ZFSet.omega (aleph1In M))) := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ γg _ h1 h2 => ?_⟩
    · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW h2M).mp hf
      have hRanInj : HasInjectionIn M (ran f) (aleph1In M) :=
        hasInjectionIn_trans (ran_mem hfM) hW h1M
          (hasInjectionIn_of_hasSurjectionIn (ran_mem hfM) hW ⟨f, hfM,
            ⟨fun z hz => by
              obtain ⟨n, hn, _, _, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
              exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩, hfF.2⟩,
            fun y hy => let ⟨n, hny⟩ := mem_ran.mp hy; ⟨n, (ZFSet.pair_mem_prod.mp (hfF.1 hny)).1,
              hny⟩⟩)
          (hasInjectionIn_of_subset hW omega_subset_aleph1In)
      obtain ⟨γ₀, hγ₀2, hγ₀B⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hfM)
        (fun y hy => let ⟨_, hny⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hfF.1 hny)).2) hRanInj
      let S : Set Ordinal.{u} := { rk | ∃ γ ∈ aleph2In M, rk = γ.rank ∧ ran f ⊆ γ }
      obtain ⟨γ, hγ2, hγrk, hγSub⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨γ₀.rank, γ₀, hγ₀2, rfl, hγ₀B⟩
      have hMin : ∀ δ ∈ γ, ¬ (ran f ⊆ δ) := fun δ hδ hSub =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨δ, isOrdinal_aleph2In.isTransitive _ hγ2 hδ, rfl, hSub⟩ (hγrk ▸ ZFSet.rank_lt_of_mem hδ)
      have hγM := TransitiveModel.trans h2M hγ2
      have heApp :=
        pair_apply_mem (isFunction_of_isFunc heAll.1) ((dom_eq_of_isFunc heAll.1).symm ▸ hγ2)
      let e := apply eAll γ
      have heM : e ∈ M := TransitiveModel.trans (ran_mem heAllM) (mem_ran.mpr ⟨γ, heApp⟩)
      have heInj : IsInjection γ (aleph1In M) e := heAll.2 γ hγ2
      let g := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ ξ ∈ aleph1In M, z = ZFSet.pair n ξ ∧
          ∃ y ∈ γ, ZFSet.pair n y ∈ f ∧ ZFSet.pair y ξ ∈ e) (ZFSet.prod ZFSet.omega (aleph1In M))
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ n ∈ ρ 1, ∃ ξ ∈ ρ 2, ρ 0 = ZFSet.pair n ξ ∧ ∃ y ∈ ρ 3, ZFSet.pair n y ∈ ρ 4 ∧
              ZFSet.pair y ξ ∈ ρ 5) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 0 1 8)))))
        have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, aleph1In M, γ, f, e] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ])
          (TransitiveModel.prod_mem hW h1M)
      have hgF : ZFSet.IsFunc ZFSet.omega (aleph1In M) g := ⟨ZFSet.sep_subset, fun n hn => by
        obtain ⟨y, hny, _⟩ := hfF.2 n hn; have hyγ := hγSub (mem_ran.mpr ⟨n, hny⟩)
        obtain ⟨ξ, hyξ,
          _⟩ := heInj.1.2 y hyγ; have hξ1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyξ)).2
        refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hξ1⟩, n, hn, ξ, hξ1, rfl,
          y, hyγ, hny, hyξ⟩, fun ξ' hξ' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, y', _, hny', hy'ξ'⟩ := ZFSet.mem_sep.mp hξ'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact (isFunction_of_isFunc heInj.1).2 y ξ' ξ
          (((isFunction_of_isFunc hfF).2 n y' y hny' hny) ▸ hy'ξ') hyξ⟩
      have hgIn : g ∈ TransitiveModel.funsIn M ZFSet.omega (aleph1In M) :=
        (TransitiveModel.mem_funsIn hW h1M).mpr ⟨hgM, hgF⟩
      refine ⟨ZFSet.pair γ g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf,
        ZFSet.pair_mem_prod.mpr ⟨hγ2, hgIn⟩⟩,
        f, hf, γ, hγ2, g, hgIn, rfl, hγSub, hMin, e, mem_ran.mpr ⟨γ, heApp⟩, heApp,
        fun n hn y hy hny ξ hξ hyξ => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hξ⟩,
          n, hn, ξ, hξ, rfl, y, hy, hny, hyξ⟩⟩, fun γg' hγg' => ?_⟩
      obtain ⟨_, _, _, γ', hγ'2, g', hg'In, hp, hγ'Sub, hMin', e', _, hγ'e',
        hComp⟩ := ZFSet.mem_sep.mp hγg'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hγEq : γ' = γ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hγ'2)
            (isOrdinal_aleph2In.mem hγ2) with hlt | heq | hgt
        · exact (hMin γ' hlt hγ'Sub).elim
        · exact heq
        · exact (hMin' γ hgt hγSub).elim
      rcases hγEq with rfl
      have heEq : e' = e := (isFunction_of_isFunc heAll.1).2 γ' e' e hγ'e' heApp
      subst heEq
      have hg'F := ((TransitiveModel.mem_funsIn hW h1M).mp hg'In).2
      congr 1
      exact ZFSet.ext fun z => ⟨fun hz => by
        obtain ⟨n, hn, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hg'F.1 hz)
        obtain ⟨y, hny, _⟩ := hfF.2 n hn; have hyγ := hγSub (mem_ran.mpr ⟨n, hny⟩)
        obtain ⟨ξ₀, hyξ₀,
          _⟩ := heInj.1.2 y hyγ; have hξ₀1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyξ₀)).2
        have hEq := (isFunction_of_isFunc hg'F).2 n ξ ξ₀ hz (hComp n hn y hyγ hny ξ₀ hξ₀1 hyξ₀)
        exact hEq ▸ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hξ₀1⟩, n, hn, ξ₀, hξ₀1, rfl,
          y, hyγ, hny, hyξ₀⟩,
       fun hz => by
        obtain ⟨_, n, hn, ξ, hξ, rfl, y, hy, hny, hyξ⟩ := ZFSet.mem_sep.mp hz
        exact hComp n hn y hy hny ξ hξ hyξ⟩
    · obtain ⟨_, _, _, γ, hγ2, g, hgIn, hp1, hSub1, _, e₁, _, hγe₁, hC1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, γ', _, g', _, hp2, hSub2, _, e₂, _, hγe₂, hC2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hpEq⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      have heEq : e₁ = e₂ := (isFunction_of_isFunc heAll.1).2 γ e₁ e₂ hγe₁ hγe₂
      subst heEq
      have heInj : IsInjection γ (aleph1In M) e₁ :=
        (apply_eq_of_mem (isFunction_of_isFunc heAll.1) hγe₁) ▸ heAll.2 γ hγ2
      have hf₁F := ((TransitiveModel.mem_funsIn hW h2M).mp hf₁).2
      have hf₂F := ((TransitiveModel.mem_funsIn hW h2M).mp hf₂).2
      have hgF := ((TransitiveModel.mem_funsIn hW h1M).mp hgIn).2
      exact ZFSet.ext fun z => ⟨fun hz => by
        obtain ⟨n, hn, y₁, _, rfl⟩ := ZFSet.mem_prod.mp (hf₁F.1 hz)
        have hy₁ := hSub1 (mem_ran.mpr ⟨n, hz⟩)
        obtain ⟨y₂, hny₂, _⟩ := hf₂F.2 n hn; have hy₂ := hSub2 (mem_ran.mpr ⟨n, hny₂⟩)
        obtain ⟨ξ₁, hy₁ξ₁,
          _⟩ := heInj.1.2 y₁ hy₁; have hξ₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hy₁ξ₁)).2
        obtain ⟨ξ₂, hy₂ξ₂,
          _⟩ := heInj.1.2 y₂ hy₂; have hξ₂ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hy₂ξ₂)).2
        have hξEq := (isFunction_of_isFunc hgF).2 n ξ₁ ξ₂ (hC1 n hn y₁ hy₁ hz ξ₁ hξ₁ hy₁ξ₁)
          (hC2 n hn y₂ hy₂ hny₂ ξ₂ hξ₂ hy₂ξ₂)
        exact (heInj.2 y₁ hy₁ y₂ hy₂ ξ₂ hξ₂ (hξEq ▸ hy₁ξ₁) hy₂ξ₂) ▸ hny₂,
       fun hz => by
        obtain ⟨n, hn, y₂, _, rfl⟩ := ZFSet.mem_prod.mp (hf₂F.1 hz)
        have hy₂ := hSub2 (mem_ran.mpr ⟨n, hz⟩)
        obtain ⟨y₁, hny₁, _⟩ := hf₁F.2 n hn; have hy₁ := hSub1 (mem_ran.mpr ⟨n, hny₁⟩)
        obtain ⟨ξ₁, hy₁ξ₁,
          _⟩ := heInj.1.2 y₁ hy₁; have hξ₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hy₁ξ₁)).2
        obtain ⟨ξ₂, hy₂ξ₂,
          _⟩ := heInj.1.2 y₂ hy₂; have hξ₂ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hy₂ξ₂)).2
        have hξEq := (isFunction_of_isFunc hgF).2 n ξ₁ ξ₂ (hC1 n hn y₁ hy₁ hny₁ ξ₁ hξ₁ hy₁ξ₁)
          (hC2 n hn y₂ hy₂ hz ξ₂ hξ₂ hy₂ξ₂)
        exact (heInj.2 y₂ hy₂ y₁ hy₁ ξ₁ hξ₁ (hξEq.symm ▸ hy₂ξ₂) hy₁ξ₁) ▸ hny₁⟩
  exact hasInjectionIn_trans hW2 (TransitiveModel.prod_mem h2M hW1) h2M hΦInj
    (hasInjectionIn_trans (TransitiveModel.prod_mem h2M hW1) (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map h2M hW1 h2M h2M (hasInjectionIn_refl h2M)
        (hasInjectionIn_trans hW1 h1M h2M hW1Inj (hasInjectionIn_of_subset h1M
          (isOrdinal_aleph2In.isTransitive _ (aleph1In_mem_aleph2In)))))
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))

/-- Helper for `b3_ch_ccc_powerset_omega_bound`: `insert κ κ ↪ κ` for any infinite cardinal `κ`. -/
private theorem b3_card_insert_self_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hWκ : ZFSet.omega ⊆ κ) :
    HasInjectionIn M (insert κ κ) κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ ZFSet.omega_zero
  let K1 := insert κ κ
  have hK1M : K1 ∈ M := TransitiveModel.insert_mem hκM hκM
  -- `κ` is infinite (`ω ⊆ κ`), so `insert κ κ ↪ κ` by shifting `ω` up by 1!
  let sh := ZFSet.sep (fun z => ∃ x ∈ K1, ∃ y ∈ κ, z = ZFSet.pair x y ∧
      ((x = κ ∧ y = ∅) ∨ (x ∈ ZFSet.omega ∧ y = insert x x) ∨ (x ≠ κ ∧ x ∉ ZFSet.omega ∧ y = x)))
    (ZFSet.prod K1 κ)
  have hShM : sh ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair x y ∧
          ((x = ρ 2 ∧ y = ρ 3) ∨
           (x ∈ ρ 4 ∧ (∀ t ∈ y, t = x ∨ t ∈ x) ∧ x ∈ y ∧ ∀ t ∈ x, t ∈ y) ∨
           (x ≠ ρ 2 ∧ x ∉ ρ 4 ∧ y = x))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.eq 1 4).and (PureDelta0.eq 0 5)).or
         (((PureDelta0.mem 1 6).and ((PureDelta0.ball 0 ((PureDelta0.eq 0 2).or
           (PureDelta0.mem 0 2))).and
            ((PureDelta0.mem 1 0).and (PureDelta0.ball 1 (PureDelta0.mem 0 1))))).or
          ((PureDelta0.eq 1 4).not.and ((PureDelta0.mem 1 6).not.and (PureDelta0.eq 0 1)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [K1, κ, ∅, ZFSet.omega] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hK1M
      · exact hκM
      · exact TransitiveModel.empty_mem M
      · exact hW)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun x => and_congr_right fun _ => exists_congr fun y =>
        and_congr_right fun _ => and_congr_right fun _ => or_congr_right (or_congr_left
          (and_congr_right fun _ => ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun t =>
            ⟨fun ht => ZFSet.mem_insert_iff.mpr (h1 t ht),
             fun ht => (ZFSet.mem_insert_iff.mp ht).elim (· ▸ h2) (h3 t)⟩,
            fun h => h ▸ ⟨fun t ht => ZFSet.mem_insert_iff.mp ht, ZFSet.mem_insert _ _,
              fun t ht => ZFSet.mem_insert_of_mem _ ht⟩⟩)))
      (TransitiveModel.prod_mem hK1M hκM)
  refine ⟨sh, hShM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ y _ h1 h2 => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hx with hEqx | hxκ
    · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, h0κ⟩, x, hx, ∅, h0κ, rfl,
        Or.inl ⟨hEqx, rfl⟩⟩, fun y' hy' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, ⟨_, rfl⟩ | ⟨hκW, _⟩ | ⟨hne, _⟩⟩ := ZFSet.mem_sep.mp hy'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
      · obtain ⟨rfl,
          rfl⟩ := ZFSet.pair_inj.mp hp; exact (ZFSet.mem_irrefl κ (hWκ (hEqx ▸ hκW))).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hne hEqx).elim
    · have hxNe : x ≠ κ := fun h => ZFSet.mem_irrefl κ (h ▸ hxκ)
      by_cases hxW : x ∈ ZFSet.omega
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hxW
        have hSκ : insert (zfNat n) (zfNat n) ∈ κ := hWκ (zfNat_mem_omega (n + 1))
        refine ⟨insert (zfNat n) (zfNat n), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hSκ⟩,
          zfNat n, hx, insert (zfNat n) (zfNat n), hSκ, rfl, Or.inr (Or.inl ⟨hxW, rfl⟩)⟩,
            fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, ⟨hEq, _⟩ | ⟨_, rfl⟩ | ⟨_, hNotW, _⟩⟩ := ZFSet.mem_sep.mp hy'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hxNe hEq).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNotW hxW).elim
      · refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hxκ⟩, x, hx, x, hxκ, rfl,
          Or.inr (Or.inr ⟨hxNe, hxW, rfl⟩)⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, ⟨hEq, _⟩ | ⟨hW', _⟩ | ⟨_, _, rfl⟩⟩ := ZFSet.mem_sep.mp hy'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hxNe hEq).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hxW hW').elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  · obtain ⟨_, _, _, _, _, hp1, hC1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hp2, hC2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    rcases hC1 with ⟨rfl, hy0⟩ | ⟨hx1W, hy1⟩ | ⟨_, hx1NW, hy1⟩ <;>
      rcases hC2 with ⟨rfl, hy0'⟩ | ⟨hx2W, hy2⟩ | ⟨_, hx2NW, hy2⟩
    · rfl
    · exact (ZFSet.notMem_empty x₂ (hy0 ▸ hy2 ▸ ZFSet.mem_insert _ _)).elim
    · exact (hx2NW (hy2 ▸ hy0 ▸ ZFSet.omega_zero)).elim
    · exact (ZFSet.notMem_empty x₁ (hy0' ▸ hy1 ▸ ZFSet.mem_insert _ _)).elim
    · obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hx1W; obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hx2W
      have hEq : zfNat (n₁ + 1) = zfNat (n₂ + 1) := hy1.symm.trans hy2
      exact congrArg zfNat (Nat.succ.inj (zfNat_injective hEq))
    · obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hx1W
      exact (hx2NW (hy2 ▸ hy1 ▸ zfNat_mem_omega (n₁ + 1))).elim
    · exact (hx1NW (hy1 ▸ hy0' ▸ ZFSet.omega_zero)).elim
    · obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hx2W
      exact (hx1NW (hy1 ▸ hy2 ▸ zfNat_mem_omega (n₂ + 1))).elim
    · exact hy1.symm.trans hy2
-- Map `f ∈ funsIn ω K1` to `A ∈ antichainsIn` via `A = { p ∈ poset.P | eP(p) ∈ ran f }`!

/-- Helper for `b3_ch_ccc_powerset_omega_bound`: surjection from `Domψ ⊆ funsIn ω (insert κ κ)` onto
`antichainsIn poset`. -/
private theorem b3_ch_ccc_surj_antichains {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (hCCC : HasCCC M poset)
    {κ eP : ZFSet.{u}} (hκM : κ ∈ M) (hePM : eP ∈ M) (hePInj : IsInjection poset.P κ eP) :
    ∃ Domψ ∈ M, Domψ ⊆ TransitiveModel.funsIn M ZFSet.omega (insert κ κ) ∧
      HasSurjectionIn M Domψ (antichainsIn M poset) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hAntM : antichainsIn M poset ∈ M := antichainsIn_mem poset
  let K1 := insert κ κ
  have hK1M : K1 ∈ M := TransitiveModel.insert_mem hκM hκM
  have hFκM := TransitiveModel.funsIn_mem (M := M) hW hK1M
  let ψ := ZFSet.sep (fun pr => ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega K1,
      ∃ A ∈ antichainsIn M poset, pr = ZFSet.pair f A ∧
        (∀ p ∈ A, ∃ y ∈ κ, ZFSet.pair p y ∈ eP ∧ y ∈ ran f) ∧
        ∀ p ∈ poset.P, ∀ y ∈ κ, ZFSet.pair p y ∈ eP → y ∈ ran f → p ∈ A)
    (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega K1) (antichainsIn M poset))
  have hψM : ψ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair f A ∧
          (∀ p ∈ A, ∃ y ∈ ρ 3, ZFSet.pair p y ∈ ρ 4 ∧ y ∈ ran f) ∧
          ∀ p ∈ ρ 5, ∀ y ∈ ρ 3, ZFSet.pair p y ∈ ρ 4 → y ∈ ran f → p ∈ A) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and
          (PureDelta0.mem_ran 0 3)))).and
         (PureDelta0.ball 7 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 8).imp
           ((PureDelta0.mem_ran 0 3).imp (PureDelta0.mem 1 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M ZFSet.omega K1, antichainsIn M poset, κ, eP, poset.P]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hFκM
        · exact hAntM
        · exact hκM
        · exact hePM
        · exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFκM hAntM)
  let Domψ := dom ψ
  have hDomψM : Domψ ∈ M := dom_mem hψM
  have hSurjAnt : HasSurjectionIn M Domψ (antichainsIn M poset) := by
    refine ⟨ψ, hψM, ⟨fun z hz => by
        obtain ⟨f, _, A, hA, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨A, hz⟩, hA⟩,
       fun f hf => by
        obtain ⟨A, hfA⟩ := mem_dom.mp hf
        refine ⟨A, hfA, fun A' hfA' => ?_⟩
        obtain ⟨_, _, _, _, hAIn, hp1, h1a, h1b⟩ := ZFSet.mem_sep.mp hfA
        obtain ⟨_, _, _, _, hA'In, hp2, h2a, h2b⟩ := ZFSet.mem_sep.mp hfA'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        have hSubA := ((mem_antichainsIn poset).mp hAIn).2.1
        have hSubA' := ((mem_antichainsIn poset).mp hA'In).2.1
        exact ZFSet.ext fun p =>
          ⟨fun hp => let ⟨y, hy, hpy, hyf⟩ := h2a p hp; h1b p (hSubA' hp) y hy hpy hyf,
           fun hp => let ⟨y, hy, hpy, hyf⟩ := h1a p hp; h2b p (hSubA hp) y hy hpy hyf⟩⟩,
      fun A hA => ?_⟩
    obtain ⟨hAM, hAAnti⟩ := (mem_antichainsIn poset).mp hA
    obtain ⟨eA, heAM, heAInj⟩ := hCCC A hAM hAAnti
    let f := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ y ∈ K1, z = ZFSet.pair n y ∧
        ((∃ p ∈ A, ZFSet.pair p n ∈ eA ∧ ZFSet.pair p y ∈ eP) ∨
         (¬ (∃ p ∈ A, ZFSet.pair p n ∈ eA) ∧ y = κ))) (ZFSet.prod ZFSet.omega K1)
    have hfM : f ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair n y ∧
            ((∃ p ∈ ρ 3, ZFSet.pair p n ∈ ρ 4 ∧ ZFSet.pair p y ∈ ρ 5) ∨
             (¬ (∃ p ∈ ρ 3, ZFSet.pair p n ∈ ρ 4) ∧ y = ρ 6))) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.pair_mem 0 1 8))).or
           ((PureDelta0.bex 5 (PureDelta0.pair_mem 0 2 7)).not.and (PureDelta0.eq 0 8)))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, K1, A, eA, eP, κ] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hW hK1M)
    have hfF : ZFSet.IsFunc ZFSet.omega K1 f := ⟨ZFSet.sep_subset, fun n hn => by
      by_cases hEx : ∃ p ∈ A, ZFSet.pair p n ∈ eA
      · obtain ⟨p, hpA, hpn⟩ := hEx
        obtain ⟨y, hpy, _⟩ := hePInj.1.2 p (hAAnti.1 hpA)
        have hyκ := (ZFSet.pair_mem_prod.mp (hePInj.1.1 hpy)).2
        refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_insert_of_mem _ hyκ⟩,
          n, hn, y, ZFSet.mem_insert_of_mem _ hyκ, rfl, Or.inl ⟨p, hpA, hpn, hpy⟩⟩, fun y' hy' =>
            ?_⟩
        obtain ⟨_, _, _, _, _, hp, ⟨p', hp'A, hp'n, hp'y'⟩ | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hy'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          have hpEq := heAInj.2 p' hp'A p hpA n hn hp'n hpn
          exact (isFunction_of_isFunc hePInj.1).2 p y' y (hpEq ▸ hp'y') hpy
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo ⟨p, hpA, hpn⟩).elim
      · refine ⟨κ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_insert _ _⟩,
          n, hn, κ, ZFSet.mem_insert _ _, rfl, Or.inr ⟨hEx, rfl⟩⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, ⟨p', hp'A, hp'n, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hy'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hEx ⟨p', hp'A, hp'n⟩).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl⟩
    have hfIn : f ∈ TransitiveModel.funsIn M ZFSet.omega K1 :=
      (TransitiveModel.mem_funsIn hW hK1M).mpr ⟨hfM, hfF⟩
    have hfA : ZFSet.pair f A ∈ ψ := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hfIn, hA⟩, f, hfIn, A, hA, rfl, fun p hpA => by
        obtain ⟨n, hpn,
          _⟩ := heAInj.1.2 p hpA; have hnW := (ZFSet.pair_mem_prod.mp (heAInj.1.1 hpn)).2
        obtain ⟨y, hpy,
          _⟩ := hePInj.1.2 p (hAAnti.1 hpA); have hyκ := (ZFSet.pair_mem_prod.mp (hePInj.1.1 hpy)).2
        exact ⟨y, hyκ, hpy, mem_ran.mpr ⟨n, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, ZFSet.mem_insert_of_mem _ hyκ⟩, n, hnW, y,
            ZFSet.mem_insert_of_mem _ hyκ, rfl, Or.inl ⟨p, hpA, hpn, hpy⟩⟩⟩⟩,
       fun p hpP y hyκ hpy hyf => by
        obtain ⟨n, hny⟩ := mem_ran.mp hyf
        obtain ⟨_, _, _, _, _, hp, ⟨p', hp'A, _, hp'y⟩ | ⟨_, hyκ'⟩⟩ := ZFSet.mem_sep.mp hny
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact hePInj.2 p' (hAAnti.1 hp'A) p hpP y hyκ hp'y hpy ▸ hp'A
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact (ZFSet.mem_irrefl κ (hyκ' ▸ hyκ)).elim⟩
    exact ⟨f, mem_dom.mpr ⟨A, hfA⟩, hfA⟩
  -- Compose `antichainsIn ↪ Domψ ⊆ funsIn ω K1 ↪ funsIn ω κ ↪ κ`!
  exact ⟨Domψ, hDomψM, fun f hf => by
    obtain ⟨A, hfA⟩ := mem_dom.mp hf
    exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hfA)).1, hSurjAnt⟩

/-- Helper for `b3_ch_ccc_powerset_omega_bound`: `funsIn M ω (insert κ κ) ↪ funsIn M ω κ`. -/
private theorem b3_ch_ccc_funs_k1_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hK1Inj : HasInjectionIn M (insert κ κ) κ) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (insert κ κ))
      (TransitiveModel.funsIn M ZFSet.omega κ) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let K1 := insert κ κ
  have hK1M : K1 ∈ M := TransitiveModel.insert_mem hκM hκM
  have hFκM := TransitiveModel.funsIn_mem (M := M) hW hK1M
  obtain ⟨e, heM, heInj⟩ := hK1Inj
  have hFκM' := TransitiveModel.funsIn_mem (M := M) hW hκM
  let Ψ := ZFSet.sep (fun pr => ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega K1,
      ∃ g ∈ TransitiveModel.funsIn M ZFSet.omega κ, pr = ZFSet.pair f g ∧
        ∀ n ∈ ZFSet.omega, ∀ y ∈ K1, ZFSet.pair n y ∈ f → ∀ z ∈ κ, ZFSet.pair y z ∈ e →
          ZFSet.pair n z ∈ g)
    (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega K1)
      (TransitiveModel.funsIn M ZFSet.omega κ))
  have hΨM : Ψ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair f g ∧
          ∀ n ∈ ρ 3, ∀ y ∈ ρ 4, ZFSet.pair n y ∈ f → ∀ z ∈ ρ 5, ZFSet.pair y z ∈ ρ 6 →
            ZFSet.pair n z ∈ g) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 11).imp (PureDelta0.pair_mem 2 0 3))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M ZFSet.omega K1,
       TransitiveModel.funsIn M ZFSet.omega κ, ZFSet.omega, K1, κ, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFκM hFκM')
  refine ⟨Ψ, hΨM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
  · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hK1M).mp hf
    let g := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ k ∈ κ, z = ZFSet.pair n k ∧
        ∃ y ∈ K1, ZFSet.pair n y ∈ f ∧ ZFSet.pair y k ∈ e) (ZFSet.prod ZFSet.omega κ)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ k ∈ ρ 2, ρ 0 = ZFSet.pair n k ∧ ∃ y ∈ ρ 3, ZFSet.pair n y ∈ ρ 4 ∧
            ZFSet.pair y k ∈ ρ 5) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 0 1 8)))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, κ, K1, f, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hW hκM)
    have hgF : ZFSet.IsFunc ZFSet.omega κ g := ⟨ZFSet.sep_subset, fun n hn => by
      obtain ⟨y, hny, _⟩ := hfF.2 n hn; have hy := (ZFSet.pair_mem_prod.mp (hfF.1 hny)).2
      obtain ⟨k, hyk, _⟩ := heInj.1.2 y hy; have hk := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyk)).2
      refine ⟨k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩, n, hn, k, hk, rfl,
        y, hy, hny, hyk⟩, fun k' hk' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, y', _, hny', hy'k'⟩ := ZFSet.mem_sep.mp hk'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (isFunction_of_isFunc heInj.1).2 y k' k
        (((isFunction_of_isFunc hfF).2 n y' y hny' hny) ▸ hy'k') hyk⟩
    have hgIn : g ∈ TransitiveModel.funsIn M ZFSet.omega κ :=
      (TransitiveModel.mem_funsIn hW hκM).mpr ⟨hgM, hgF⟩
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hgIn⟩, f, hf, g, hgIn, rfl,
      fun n hn y hy hny k hk hyk => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩,
        n, hn, k, hk, rfl, y, hy, hny, hyk⟩⟩, fun g' hg' => ?_⟩
    obtain ⟨_, _, _, _, hg'In, hp, hC⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hg'F := ((TransitiveModel.mem_funsIn hW hκM).mp hg'In).2
    exact ZFSet.ext fun z => ⟨fun hz => by
      obtain ⟨n, hn, k, _, rfl⟩ := ZFSet.mem_prod.mp (hg'F.1 hz)
      obtain ⟨y, hny, _⟩ := hfF.2 n hn; have hy := (ZFSet.pair_mem_prod.mp (hfF.1 hny)).2
      obtain ⟨k₀, hyk₀,
        _⟩ := heInj.1.2 y hy; have hk₀ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyk₀)).2
      have hEq := (isFunction_of_isFunc hg'F).2 n k k₀ hz (hC n hn y hy hny k₀ hk₀ hyk₀)
      exact hEq ▸ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hk₀⟩, n, hn, k₀, hk₀, rfl,
        y, hy, hny, hyk₀⟩,
     fun hz => by
      obtain ⟨_, n, hn, k, hk, rfl, y, hy, hny, hyk⟩ := ZFSet.mem_sep.mp hz
      exact hC n hn y hy hny k hk hyk⟩
  · obtain ⟨_, _, _, _, hgIn, hp1, hC1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hp2, hC2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hf₁F := ((TransitiveModel.mem_funsIn hW hK1M).mp hf₁).2
    have hf₂F := ((TransitiveModel.mem_funsIn hW hK1M).mp hf₂).2
    have hgF := ((TransitiveModel.mem_funsIn hW hκM).mp hgIn).2
    exact ZFSet.ext fun z => ⟨fun hz => by
      obtain ⟨n, hn, y₁, hy₁, rfl⟩ := ZFSet.mem_prod.mp (hf₁F.1 hz)
      obtain ⟨y₂, hny₂, _⟩ := hf₂F.2 n hn; have hy₂ := (ZFSet.pair_mem_prod.mp (hf₂F.1 hny₂)).2
      obtain ⟨k₁, hy₁k₁,
        _⟩ := heInj.1.2 y₁ hy₁; have hk₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hy₁k₁)).2
      obtain ⟨k₂, hy₂k₂,
        _⟩ := heInj.1.2 y₂ hy₂; have hk₂ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hy₂k₂)).2
      have hkEq := (isFunction_of_isFunc hgF).2 n k₁ k₂ (hC1 n hn y₁ hy₁ hz k₁ hk₁ hy₁k₁)
        (hC2 n hn y₂ hy₂ hny₂ k₂ hk₂ hy₂k₂)
      exact (heInj.2 y₁ hy₁ y₂ hy₂ k₂ hk₂ (hkEq ▸ hy₁k₁) hy₂k₂) ▸ hny₂,
     fun hz => by
      obtain ⟨n, hn, y₂, hy₂, rfl⟩ := ZFSet.mem_prod.mp (hf₂F.1 hz)
      obtain ⟨y₁, hny₁, _⟩ := hf₁F.2 n hn; have hy₁ := (ZFSet.pair_mem_prod.mp (hf₁F.1 hny₁)).2
      obtain ⟨k₁, hy₁k₁,
        _⟩ := heInj.1.2 y₁ hy₁; have hk₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hy₁k₁)).2
      obtain ⟨k₂, hy₂k₂,
        _⟩ := heInj.1.2 y₂ hy₂; have hk₂ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hy₂k₂)).2
      have hkEq := (isFunction_of_isFunc hgF).2 n k₁ k₂ (hC1 n hn y₁ hy₁ hny₁ k₁ hk₁ hy₁k₁)
        (hC2 n hn y₂ hy₂ hz k₂ hk₂ hy₂k₂)
      exact (heInj.2 y₂ hy₂ y₁ hy₁ k₁ hk₁ (hkEq.symm ▸ hy₂k₂) hy₁k₁) ▸ hny₁⟩

/-- Helper for `b3_ch_ccc_powerset_omega_bound`: `funsIn M ω (antichainsIn M poset) ↪ κ`. -/
private theorem b3_ch_ccc_funs_ant_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {κ : ZFSet.{u}} (hκM : κ ∈ M)
    (hFunsκ : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) κ)
    (hAntInjκ : HasInjectionIn M (antichainsIn M poset) κ) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (antichainsIn M poset)) κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hAntM : antichainsIn M poset ∈ M := antichainsIn_mem poset
  let FA := TransitiveModel.funsIn M ZFSet.omega (antichainsIn M poset)
  have hFAM : FA ∈ M := TransitiveModel.funsIn_mem hW hAntM
  obtain ⟨e, heM, heInj⟩ := hAntInjκ
  have hFκM := TransitiveModel.funsIn_mem (M := M) hW hκM
  let Ψ := ZFSet.sep (fun pr => ∃ f ∈ FA, ∃ g ∈ TransitiveModel.funsIn M ZFSet.omega κ,
      pr = ZFSet.pair f g ∧ ∀ n ∈ ZFSet.omega, ∀ A ∈ antichainsIn M poset, ZFSet.pair n A ∈ f →
        ∀ y ∈ κ, ZFSet.pair A y ∈ e → ZFSet.pair n y ∈ g)
    (ZFSet.prod FA (TransitiveModel.funsIn M ZFSet.omega κ))
  have hΨM : Ψ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair f g ∧
          ∀ n ∈ ρ 3, ∀ A ∈ ρ 4, ZFSet.pair n A ∈ f → ∀ y ∈ ρ 5, ZFSet.pair A y ∈ ρ 6 →
            ZFSet.pair n y ∈ g) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 11).imp (PureDelta0.pair_mem 2 0 3))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [FA, TransitiveModel.funsIn M ZFSet.omega κ, ZFSet.omega,
       antichainsIn M poset, κ, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFAM hFκM)
  have hFAInjFκ : HasInjectionIn M FA (TransitiveModel.funsIn M ZFSet.omega κ) := by
    refine ⟨Ψ, hΨM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
    · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hAntM).mp hf
      let g := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ k ∈ κ, z = ZFSet.pair n k ∧
          ∃ A ∈ antichainsIn M poset, ZFSet.pair n A ∈ f ∧ ZFSet.pair A k ∈ e)
        (ZFSet.prod ZFSet.omega κ)
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ n ∈ ρ 1, ∃ k ∈ ρ 2, ρ 0 = ZFSet.pair n k ∧ ∃ A ∈ ρ 3, ZFSet.pair n A ∈ ρ 4 ∧
              ZFSet.pair A k ∈ ρ 5) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 0 1 8)))))
        have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, κ, antichainsIn M poset, f, e]
          (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ])
          (TransitiveModel.prod_mem hW hκM)
      have hgF : ZFSet.IsFunc ZFSet.omega κ g := ⟨ZFSet.sep_subset, fun n hn => by
        obtain ⟨A, hnA, _⟩ := hfF.2 n hn; have hA := (ZFSet.pair_mem_prod.mp (hfF.1 hnA)).2
        obtain ⟨k, hAk, _⟩ := heInj.1.2 A hA; have hk := (ZFSet.pair_mem_prod.mp (heInj.1.1 hAk)).2
        refine ⟨k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩, n, hn, k, hk, rfl,
          A, hA, hnA, hAk⟩, fun k' hk' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, A', _, hnA', hA'k'⟩ := ZFSet.mem_sep.mp hk'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact (isFunction_of_isFunc heInj.1).2 A k' k
          (((isFunction_of_isFunc hfF).2 n A' A hnA' hnA) ▸ hA'k') hAk⟩
      have hgIn : g ∈ TransitiveModel.funsIn M ZFSet.omega κ :=
        (TransitiveModel.mem_funsIn hW hκM).mpr ⟨hgM, hgF⟩
      refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hgIn⟩, f, hf, g, hgIn, rfl,
        fun n hn A hA hnA k hk hAk => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩,
          n, hn, k, hk, rfl, A, hA, hnA, hAk⟩⟩, fun g' hg' => ?_⟩
      obtain ⟨_, _, _, _, hg'In, hp, hC⟩ := ZFSet.mem_sep.mp hg'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hg'F := ((TransitiveModel.mem_funsIn hW hκM).mp hg'In).2
      exact ZFSet.ext fun z => ⟨fun hz => by
        obtain ⟨n, hn, k, _, rfl⟩ := ZFSet.mem_prod.mp (hg'F.1 hz)
        obtain ⟨A, hnA, _⟩ := hfF.2 n hn; have hA := (ZFSet.pair_mem_prod.mp (hfF.1 hnA)).2
        obtain ⟨k₀, hAk₀,
          _⟩ := heInj.1.2 A hA; have hk₀ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hAk₀)).2
        have hEq := (isFunction_of_isFunc hg'F).2 n k k₀ hz (hC n hn A hA hnA k₀ hk₀ hAk₀)
        exact hEq ▸ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hk₀⟩, n, hn, k₀, hk₀, rfl,
          A, hA, hnA, hAk₀⟩,
       fun hz => by
        obtain ⟨_, n, hn, k, hk, rfl, A, hA, hnA, hAk⟩ := ZFSet.mem_sep.mp hz
        exact hC n hn A hA hnA k hk hAk⟩
    · obtain ⟨_, _, _, _, hgIn, hp1, hC1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, hC2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      have hf₁F := ((TransitiveModel.mem_funsIn hW hAntM).mp hf₁).2
      have hf₂F := ((TransitiveModel.mem_funsIn hW hAntM).mp hf₂).2
      have hgF := ((TransitiveModel.mem_funsIn hW hκM).mp hgIn).2
      exact ZFSet.ext fun z => ⟨fun hz => by
        obtain ⟨n, hn, A₁, hA₁, rfl⟩ := ZFSet.mem_prod.mp (hf₁F.1 hz)
        obtain ⟨A₂, hnA₂, _⟩ := hf₂F.2 n hn; have hA₂ := (ZFSet.pair_mem_prod.mp (hf₂F.1 hnA₂)).2
        obtain ⟨k₁, hA₁k₁,
          _⟩ := heInj.1.2 A₁ hA₁; have hk₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hA₁k₁)).2
        obtain ⟨k₂, hA₂k₂,
          _⟩ := heInj.1.2 A₂ hA₂; have hk₂ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hA₂k₂)).2
        have hkEq := (isFunction_of_isFunc hgF).2 n k₁ k₂ (hC1 n hn A₁ hA₁ hz k₁ hk₁ hA₁k₁)
          (hC2 n hn A₂ hA₂ hnA₂ k₂ hk₂ hA₂k₂)
        exact (heInj.2 A₁ hA₁ A₂ hA₂ k₂ hk₂ (hkEq ▸ hA₁k₁) hA₂k₂) ▸ hnA₂,
       fun hz => by
        obtain ⟨n, hn, A₂, hA₂, rfl⟩ := ZFSet.mem_prod.mp (hf₂F.1 hz)
        obtain ⟨A₁, hnA₁, _⟩ := hf₁F.2 n hn; have hA₁ := (ZFSet.pair_mem_prod.mp (hf₁F.1 hnA₁)).2
        obtain ⟨k₁, hA₁k₁,
          _⟩ := heInj.1.2 A₁ hA₁; have hk₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hA₁k₁)).2
        obtain ⟨k₂, hA₂k₂,
          _⟩ := heInj.1.2 A₂ hA₂; have hk₂ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hA₂k₂)).2
        have hkEq := (isFunction_of_isFunc hgF).2 n k₁ k₂ (hC1 n hn A₁ hA₁ hnA₁ k₁ hk₁ hA₁k₁)
          (hC2 n hn A₂ hA₂ hz k₂ hk₂ hA₂k₂)
        exact (heInj.2 A₂ hA₂ A₁ hA₁ k₁ hk₁ (hkEq.symm ▸ hA₂k₂) hA₁k₁) ▸ hnA₁⟩
  exact hasInjectionIn_trans hFAM hFκM hκM hFAInjFκ hFunsκ

/-- Under `CHIn M`, any ccc forcing `poset` with `poset.P ↪ κ` (`κ ∈ {ω₁^M, ω₂^M}`) satisfies
`𝒫^{M[G]}(ω) ↪ κ` in `M[G]` (hence preserves `CH` when `κ = ω₁^M`, and gives `𝔠 ≤ ℵ₂` when
`κ = ω₂^M`). -/
private theorem b3_ch_ccc_powerset_omega_bound (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hCCC : HasCCC M.carrier poset) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hWκ : ZFSet.omega ⊆ κ)
    (hFunsκ : HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier ZFSet.omega κ) κ)
    (hPInj : HasInjectionIn M.carrier poset.P κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    HasInjectionIn (M.extend poset hG).carrier
      (TransitiveModel.powersetIn (M.extend poset hG).carrier ZFSet.omega) κ := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub := subset_genericExtension poset hG.one_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hAntM : antichainsIn M.carrier poset ∈ M.carrier := antichainsIn_mem poset
  -- `antichainsIn M poset ↪ funsIn M ω κ ↪ κ` (every antichain is countable by ccc!)
  have hAntInjκ : HasInjectionIn M.carrier (antichainsIn M.carrier poset) κ := by
    obtain ⟨eP, hePM, hePInj⟩ := hPInj
    have hK1M : insert κ κ ∈ M.carrier := TransitiveModel.insert_mem hκM hκM
    have hFκM := TransitiveModel.funsIn_mem (M := M.carrier) hW hK1M
    have hK1Inj : HasInjectionIn M.carrier (insert κ κ) κ := b3_card_insert_self_inj hκM hWκ
    obtain ⟨Domψ, hDomψM, hDomSub, hSurjAnt⟩ :=
      b3_ch_ccc_surj_antichains poset hCCC hκM hePM hePInj
    have hFK1Inj := b3_ch_ccc_funs_k1_inj hκM hK1Inj
    exact hasInjectionIn_trans hAntM hDomψM hκM
      (hasInjectionIn_of_hasSurjectionIn hAntM hDomψM hSurjAnt)
      (hasInjectionIn_trans hDomψM hFκM hκM (hasInjectionIn_of_subset hDomψM hDomSub)
        (hasInjectionIn_trans hFκM (TransitiveModel.funsIn_mem hW hκM) hκM hFK1Inj hFunsκ))
  let FA := TransitiveModel.funsIn M.carrier ZFSet.omega (antichainsIn M.carrier poset)
  have hFAM : FA ∈ M.carrier := TransitiveModel.funsIn_mem hW hAntM
  have hFAInjκ : HasInjectionIn M.carrier FA κ :=
    b3_ch_ccc_funs_ant_inj poset hκM hFunsκ hAntInjκ
  -- Surjection `FA → 𝒫^{MG}(ω)` inside `MG` via `f ↦ { n ∈ ω | ∃ p ∈ f(n), p ∈ G }`!
  let PW := TransitiveModel.powersetIn MG ZFSet.omega
  have hPWMG : PW ∈ MG := TransitiveModel.powersetIn_mem (hSub hW)
  have hGSetMG : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  let ev := ZFSet.sep (fun pr => ∃ f ∈ FA, ∃ X ∈ PW, pr = ZFSet.pair f X ∧
      (∀ n ∈ X, ∃ S ∈ ran f, ZFSet.pair n S ∈ f ∧ ∃ t ∈ S, t ∈ genericSet poset G) ∧
      ∀ n ∈ ZFSet.omega, (∃ S ∈ ran f, ZFSet.pair n S ∈ f ∧ ∃ t ∈ S, t ∈ genericSet poset G) →
        n ∈ X)
    (ZFSet.prod FA PW)
  have hevMG : ev ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ X ∈ ρ 2, ρ 0 = ZFSet.pair f X ∧
          (∀ n ∈ X, ∃ S ∈ ran f, ZFSet.pair n S ∈ f ∧ ∃ t ∈ S, t ∈ ρ 3) ∧
          ∀ n ∈ ρ 4, (∃ S ∈ ran f, ZFSet.pair n S ∈ f ∧ ∃ t ∈ S, t ∈ ρ 3) → n ∈ X) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
            (PureDelta0.bex 0 (PureDelta0.mem 0 8))))).and
         (PureDelta0.ball 6 ((PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
            (PureDelta0.bex 0 (PureDelta0.mem 0 8)))).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG) [FA, PW, genericSet poset G, ZFSet.omega] (fun z hz =>
      by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hSub hFAM
      · exact hPWMG
      · exact hGSetMG
      · exact hSub hW)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (hSub hFAM) hPWMG)
  have hSurjPW : HasSurjectionIn MG FA PW := by
    refine ⟨ev, hevMG, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun X hX => ?_⟩
    · let X := ZFSet.sep (fun n => ∃ S ∈ ran f, ZFSet.pair n S ∈ f ∧ ∃ t ∈ S,
        t ∈ genericSet poset G)
        ZFSet.omega
      have hXMG : X ∈ MG := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ S ∈ ran (ρ 1), ZFSet.pair (ρ 0) S ∈ ρ 1 ∧ ∃ t ∈ S, t ∈ ρ 2) :=
          PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and (PureDelta0.bex 0
            (PureDelta0.mem 0 4)))
        have hD1 := hRaw.toDefinable1 (M := MG) [f, genericSet poset G] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact hSub (TransitiveModel.trans hFAM hf)
          · exact hGSetMG)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ])
          (hSub hW)
      have hXIn : X ∈ PW := (TransitiveModel.mem_powersetIn (M := MG) (hSub hW)).mpr ⟨hXMG,
        ZFSet.sep_subset⟩
      refine ⟨X, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hXIn⟩, f, hf, X, hXIn, rfl,
        fun n hn => (ZFSet.mem_sep.mp hn).2, fun n hn h => ZFSet.mem_sep.mpr ⟨hn, h⟩⟩, fun X' hX' =>
          ?_⟩
      obtain ⟨_, _, _, _, hX'In, hp, h1, h2⟩ := ZFSet.mem_sep.mp hX'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hX'Sub := ((TransitiveModel.mem_powersetIn (M := MG) (hSub hW)).mp hX'In).2
      exact ZFSet.ext fun n => ⟨fun hn => ZFSet.mem_sep.mpr ⟨hX'Sub hn, h1 n hn⟩,
        fun hn => let ⟨hnW, h⟩ := ZFSet.mem_sep.mp hn; h2 n hnW h⟩
    · obtain ⟨hXMG, hXSub⟩ := (TransitiveModel.mem_powersetIn (M := MG) (hSub hW)).mp hX
      obtain ⟨τ, hτM, hτName, hXEq⟩ := hXMG
      obtain ⟨f, hfFA, _, hfIff⟩ := ccc_nice_antichain_map M poset hW hτM hτName
      have hfFn := ((TransitiveModel.mem_funsIn hW hAntM).mp hfFA).2
      refine ⟨f, hfFA, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfFA, hX⟩, f, hfFA, X, hX, rfl,
        fun n hnX => ?_, fun n hnW ⟨S, _, hfS, t, htS, htG⟩ => ?_⟩⟩
      · have hnW := hXSub hnX
        obtain ⟨t, htF, htG⟩ := (hfIff n hnW G hG).mp (hXEq.symm ▸ hnX)
        have hApp := pair_apply_mem (isFunction_of_isFunc hfFn) ((dom_eq_of_isFunc hfFn).symm ▸ hnW)
        exact ⟨apply f n, mem_ran.mpr ⟨n, hApp⟩, hApp, t, htF, (mem_genericSet hG.subset).mpr htG⟩
      · have hApp := pair_apply_mem (isFunction_of_isFunc hfFn) ((dom_eq_of_isFunc hfFn).symm ▸ hnW)
        have hSEq : S = apply f n := (isFunction_of_isFunc hfFn).2 n S _ hfS hApp
        rw [← hXEq]
        exact (hfIff n hnW G hG).mpr ⟨t, hSEq ▸ htS, (mem_genericSet hG.subset).mp htG⟩
  obtain ⟨eFA, heFAM, heFAInj⟩ := hFAInjκ
  exact hasInjectionIn_trans (M := MG) hPWMG (hSub hFAM) (hSub hκM)
    (hasInjectionIn_of_hasSurjectionIn hPWMG (hSub hFAM) hSurjPW) ⟨eFA, hSub heFAM, heFAInj⟩

/-- For any `α ∈ ω₂^M`, `fsDomain M α ↪ ω₁^M`. -/
private theorem b3_hasInjectionIn_fsDomain_aleph1 {M : Set ZFSet.{u}} [TransitiveModel M]
    {α : ZFSet.{u}} (hα2 : α ∈ aleph2In M) : HasInjectionIn M (fsDomain M α) (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hαM : α ∈ M := TransitiveModel.trans aleph2In_mem hα2
  have hαInj : HasInjectionIn M α (aleph1In M) := hasInjectionIn_of_mem_cardSuccIn h1M hα2
  have hProdInj : HasInjectionIn M (ZFSet.prod α (aleph1In M)) (aleph1In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem hαM h1M) (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hαM h1M h1M h1M hαInj (hasInjectionIn_refl h1M))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In)
  have hSub : fsDomain M α ⊆ b3FinSubsetsIn M (ZFSet.prod α (aleph1In M)) := fun p hp => by
    obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_fsDomain hαM).mp hp
    refine (mem_b3FinSubsetsIn (TransitiveModel.prod_mem hαM h1M)).mpr ⟨hpM, hpSub, ?_⟩
    -- `p` is in bijection with `dom p` (which is finite)!
    obtain ⟨n, e, heM, heBij⟩ := hpFin
    let g := ZFSet.sep (fun z => ∃ i ∈ zfNat n, ∃ pr ∈ p, z = ZFSet.pair i pr ∧
        ∃ γ ∈ dom p, ∃ ξ ∈ aleph1In M, ZFSet.pair i γ ∈ e ∧ pr = ZFSet.pair γ ξ)
      (ZFSet.prod (zfNat n) p)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ i ∈ ρ 1, ∃ pr ∈ ρ 2, ρ 0 = ZFSet.pair i pr ∧
            ∃ γ ∈ ρ 3, ∃ ξ ∈ ρ 4, ZFSet.pair i γ ∈ ρ 5 ∧ pr = ZFSet.pair γ ξ) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.pair_mem 3 1 9).and
            (PureDelta0.isPair 1 0 2))))))
      have hD1 := hRaw.toDefinable1 (M := M) [zfNat n, p, dom p, aleph1In M, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)
        · exact hpM
        · exact dom_mem hpM
        · exact h1M
        · exact heM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem (TransitiveModel.trans TransitiveModel.omega_mem
          (zfNat_mem_omega n)) hpM)
    refine ⟨n, g, hgM, ⟨⟨ZFSet.sep_subset, fun i hi => ?_⟩, fun i₁ hi₁ i₂ hi₂ pr _ h1 h2 => ?_⟩,
      ⟨ZFSet.sep_subset, fun i hi => ?_⟩, fun pr hpr => ?_⟩
    · obtain ⟨γ, hiγ, _⟩ := heBij.1.1.2 i hi
      have hγD := (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hiγ)).2
      obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγD
      have hξ1 := (ZFSet.pair_mem_prod.mp (hpSub hγξ)).2
      refine ⟨ZFSet.pair γ ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hγξ⟩, i, hi,
        ZFSet.pair γ ξ, hγξ, rfl, γ, hγD, ξ, hξ1, hiγ, rfl⟩, fun pr' hpr' => ?_⟩
      obtain ⟨_, _, _, _, hpr'p, hp, γ', _, ξ', _, hiγ', rfl⟩ := ZFSet.mem_sep.mp hpr'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hγEq := (isFunction_of_isFunc heBij.1.1).2 i γ' γ hiγ' hiγ
      subst hγEq
      exact congrArg (ZFSet.pair γ') (hpFn.2 γ' ξ' ξ hpr'p hγξ)
    · obtain ⟨_, _, _, _, _, hp1, γ₁, hγ₁, ξ₁, _, hi₁γ₁, hE1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, γ₂, hγ₂, ξ₂, _, hi₂γ₂, hE2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hE1.symm.trans hE2)
      exact heBij.1.2 i₁ hi₁ i₂ hi₂ γ₁ hγ₁ hi₁γ₁ hi₂γ₂
    · obtain ⟨γ, hiγ, _⟩ := heBij.1.1.2 i hi
      have hγD := (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hiγ)).2
      obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγD
      have hξ1 := (ZFSet.pair_mem_prod.mp (hpSub hγξ)).2
      refine ⟨ZFSet.pair γ ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hγξ⟩, i, hi,
        ZFSet.pair γ ξ, hγξ, rfl, γ, hγD, ξ, hξ1, hiγ, rfl⟩, fun pr' hpr' => ?_⟩
      obtain ⟨_, _, _, _, hpr'p, hp, γ', _, ξ', _, hiγ', rfl⟩ := ZFSet.mem_sep.mp hpr'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hγEq := (isFunction_of_isFunc heBij.1.1).2 i γ' γ hiγ' hiγ
      subst hγEq
      exact congrArg (ZFSet.pair γ') (hpFn.2 γ' ξ' ξ hpr'p hγξ)
    · obtain ⟨γ, _, ξ, hξ1, rfl⟩ := ZFSet.mem_prod.mp (hpSub hpr)
      have hγD : γ ∈ dom p := mem_dom.mpr ⟨ξ, hpr⟩
      obtain ⟨i, hi, hiγ⟩ := heBij.2.2 γ hγD
      exact ⟨i, hi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hpr⟩, i, hi, ZFSet.pair γ ξ,
        hpr, rfl, γ, hγD, ξ, hξ1, hiγ, rfl⟩⟩
  exact hasInjectionIn_trans (fsDomain_mem hαM) (b3FinSubsetsIn_mem
    (TransitiveModel.prod_mem hαM h1M)) h1M
    (hasInjectionIn_of_subset (fsDomain_mem hαM) hSub)
    (b3_hasInjectionIn_finSubsetsIn (TransitiveModel.prod_mem hαM h1M) h1M isCardinalIn_aleph1In
      omega_subset_aleph1In hProdInj)

/-- Helper for `b3_exists_nonprincipal_ultrafilter_of_ch`: every initial stage `ran (f ↾ γ)` has
SFIP. -/
private theorem b3_uf_sfip_stage {M : Set ZFSet.{u}} [TransitiveModel M]
    {enum f : ZFSet.{u}}
    (hfFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) f)
    (hfSpec : ∀ β ∈ aleph1In M,
      let PW := TransitiveModel.powersetIn M ZFSet.omega
      let FinPW := b3FinSubsetsIn M PW
      let HasSFIPWith (r X : ZFSet.{u}) : Prop :=
        ∀ F ∈ FinPW, (∀ B ∈ F, B ∈ ran r) → ∀ n ∈ ZFSet.omega,
          ∃ m ∈ ZFSet.omega, n ∈ m ∧ m ∈ X ∧ ∀ B ∈ F, m ∈ B
      ∃ X ∈ PW, ZFSet.pair β X ∈ enum ∧
        ((HasSFIPWith (restrict f β) X ∧ apply f β = X) ∨
         (¬ HasSFIPWith (restrict f β) X ∧ apply f β = ZFSet.omega \ X))) :
    ∀ γ ∈ aleph1In M, ∀ F ∈ b3FinSubsetsIn M (TransitiveModel.powersetIn M ZFSet.omega),
      (∀ B ∈ F, B ∈ ran (restrict f γ)) →
      ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ ∀ B ∈ F, m ∈ B := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let PW := TransitiveModel.powersetIn M ZFSet.omega
  have hPWM : PW ∈ M := TransitiveModel.powersetIn_mem hW
  let FinPW := b3FinSubsetsIn M PW
  let HasSFIPWith (r X : ZFSet.{u}) : Prop :=
    ∀ F ∈ FinPW, (∀ B ∈ F, B ∈ ran r) → ∀ n ∈ ZFSet.omega,
      ∃ m ∈ ZFSet.omega, n ∈ m ∧ m ∈ X ∧ ∀ B ∈ F, m ∈ B
  intro γ hγ1
  refine ZFSet.mem_wf.induction
    (C := fun δ => δ ∈ aleph1In M → ∀ F ∈ FinPW, (∀ B ∈ F, B ∈ ran (restrict f δ)) →
      ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ ∀ B ∈ F, m ∈ B)
    γ (fun δ ih hδ1 F hFPW hFSub n hnW => ?_) hγ1
  -- Every finite `F ⊆ ran (restrict f δ)` has a maximum index `β₀ ∈ δ` (if nonempty)!
  by_cases hEmpty : F = ∅
  · obtain ⟨nNat, rfl⟩ := mem_omega_iff.mp hnW
    exact ⟨zfNat (nNat + 1), zfNat_mem_omega _, ZFSet.mem_insert _ _, fun B hB =>
      (ZFSet.notMem_empty _ (hEmpty ▸ hB)).elim⟩
  · obtain ⟨hFM, _, sz, e, heM, heBij⟩ := (mem_b3FinSubsetsIn hPWM).mp hFPW
    have hMaxIdx : ∀ (k : ℕ) (S g : ZFSet.{u}), S ∈ M → (∀ B ∈ S, B ∈ ran (restrict f δ)) →
        g ∈ M → IsBijection (zfNat k) S g → S ≠ ∅ →
        ∃ β ∈ δ, ∀ B ∈ S, B = apply f β ∨ B ∈ ran (restrict f β) := by
      intro k
      induction k with
      | zero =>
        intro S g _ _ _ hgBij hNe
        exact (hNe (ZFSet.ext fun x => ⟨fun hx => let ⟨i, hi, _⟩ := hgBij.2.2 x hx
          (ZFSet.notMem_empty _ hi).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)).elim
      | succ r ihr =>
        intro S g hSM hSSub hgM hgBij _
        obtain ⟨B₀, hB₀S, hS'M, hg'M, hg'Bij⟩ := b3_isBijection_sdiff_singleton hSM hgM hgBij
        obtain ⟨β₀, hβ₀B₀⟩ := mem_ran.mp (hSSub B₀ hB₀S)
        obtain ⟨hβ₀f, β₀', hβ₀'δ, B₀', hE⟩ := mem_restrict.mp hβ₀B₀
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
        have hApp0 : B₀ = apply f β₀ := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hβ₀f).symm
        by_cases hS'Empty : S \ {B₀} = ∅
        · refine ⟨β₀, hβ₀'δ, fun B hBS => Or.inl ?_⟩
          by_contra hne
          have hBIn : B ∈ S \ {B₀} := ZFSet.mem_sdiff.mpr ⟨hBS, fun h =>
            hne (hApp0 ▸ ZFSet.mem_singleton.mp h)⟩
          exact ZFSet.notMem_empty B (hS'Empty ▸ hBIn)
        · obtain ⟨β₁, hβ₁δ, hβ₁Spec⟩ := ihr (S \ {B₀}) (restrict g (zfNat r)) hS'M
            (fun B hB => hSSub B (ZFSet.mem_sdiff.mp hB).1) hg'M hg'Bij hS'Empty
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem
              (isOrdinal_aleph1In.isTransitive _ hδ1 hβ₀'δ))
              (isOrdinal_aleph1In.mem (isOrdinal_aleph1In.isTransitive _ hδ1 hβ₁δ)) with hlt | heq |
                hgt
          · refine ⟨β₁, hβ₁δ, fun B hBS => ?_⟩
            by_cases hEq : B = B₀
            · exact Or.inr (hEq ▸ mem_ran.mpr ⟨β₀, mem_restrict.mpr ⟨hβ₀f, β₀, hlt, B₀, rfl⟩⟩)
            · exact hβ₁Spec B (ZFSet.mem_sdiff.mpr ⟨hBS, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
          · refine ⟨β₀, hβ₀'δ, fun B hBS => ?_⟩
            by_cases hEq : B = B₀
            · exact Or.inl (hEq ▸ hApp0)
            · exact heq ▸ hβ₁Spec B (ZFSet.mem_sdiff.mpr ⟨hBS, fun h =>
                hEq (ZFSet.mem_singleton.mp h)⟩)
          · refine ⟨β₀, hβ₀'δ, fun B hBS => ?_⟩
            by_cases hEq : B = B₀
            · exact Or.inl (hEq ▸ hApp0)
            · rcases hβ₁Spec B (ZFSet.mem_sdiff.mpr ⟨hBS, fun h =>
                hEq (ZFSet.mem_singleton.mp h)⟩) with rfl | hR
              · exact Or.inr (mem_ran.mpr ⟨β₁,
                  mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hfFunc)
                  ((dom_eq_of_isFunc hfFunc).symm ▸ isOrdinal_aleph1In.isTransitive _ hδ1 hβ₁δ),
                  β₁, hgt, apply f β₁, rfl⟩⟩)
              · obtain ⟨α', hα'B⟩ := mem_ran.mp hR
                obtain ⟨hα'f, α'', hα''β₁, B', hE'⟩ := mem_restrict.mp hα'B
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE'
                exact Or.inr (mem_ran.mpr ⟨α', mem_restrict.mpr ⟨hα'f, α',
                  (isOrdinal_aleph1In.mem
                    (isOrdinal_aleph1In.isTransitive _ hδ1 hβ₀'δ)).isTransitive _ hgt hα''β₁,
                  B, rfl⟩⟩)
    obtain ⟨β, hβδ, hβSpec⟩ := hMaxIdx sz F e hFM hFSub heM heBij hEmpty
    have hβ1 := isOrdinal_aleph1In.isTransitive _ hδ1 hβδ
    let F' := F \ {apply f β}
    have hF'In : F' ∈ FinPW := by
      have hSubF' : F' ⊆ F := fun B hB => (ZFSet.mem_sdiff.mp hB).1
      have hF'M : F' ∈ M := TransitiveModel.sdiff_mem hFM
        (TransitiveModel.singleton_mem (TransitiveModel.trans hPWM (apply_mem_codomain hfFunc hβ1)))
      exact (mem_b3FinSubsetsIn hPWM).mpr ⟨hF'M, fun B hB =>
        ((mem_b3FinSubsetsIn hPWM).mp hFPW).2.1 (hSubF' hB),
        isFiniteIn_of_subset hF'M hFM hSubF' ((mem_b3FinSubsetsIn hPWM).mp hFPW).2.2⟩
    have hF'Sub : ∀ B ∈ F', B ∈ ran (restrict f β) := fun B hB => by
      obtain ⟨hBF, hBne⟩ := ZFSet.mem_sdiff.mp hB
      exact (hβSpec B hBF).elim (fun h => (hBne (ZFSet.mem_singleton.mpr h)).elim) id
    obtain ⟨X, hXPW, _, hBranch⟩ := hfSpec β hβ1
    rcases hBranch with ⟨hSF, hAppEq⟩ | ⟨hNotSF, hAppEq⟩
    · obtain ⟨m, hmW, hnm, hmX, hmF'⟩ := hSF F' hF'In hF'Sub n hnW
      refine ⟨m, hmW, hnm, fun B hBF => ?_⟩
      by_cases hEq : B = apply f β
      · exact hEq ▸ hAppEq.symm ▸ hmX
      · exact hmF' B (ZFSet.mem_sdiff.mpr ⟨hBF, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
    · -- `¬ HasSFIPWith (restrict f β) X` gives `F₁ ∈ FinPW`, `n₁ ∈ ω` with `⋂ F₁ ∩ X ⊆ n₁`!
      dsimp only [HasSFIPWith] at hNotSF
      push Not at hNotSF
      obtain ⟨F₁, hF₁In, hF₁Sub, n₁, hn₁W, hBad⟩ := hNotSF
      obtain ⟨hF'M, hF'PW, hF'Fin⟩ := (mem_b3FinSubsetsIn hPWM).mp hF'In
      obtain ⟨hF₁M, hF₁PW, hF₁Fin⟩ := (mem_b3FinSubsetsIn hPWM).mp hF₁In
      have hUIn : F' ∪ F₁ ∈ FinPW := (mem_b3FinSubsetsIn hPWM).mpr
        ⟨TransitiveModel.union_mem hF'M hF₁M, fun B hB => (ZFSet.mem_union.mp hB).elim
          (fun h => hF'PW h) (fun h => hF₁PW h), isFiniteIn_union hF'M hF₁M hF'Fin hF₁Fin⟩
      have hUSub : ∀ B ∈ F' ∪ F₁, B ∈ ran (restrict f β) := fun B hB =>
        (ZFSet.mem_union.mp hB).elim (hF'Sub B) (hF₁Sub B)
      have hMaxN : ∃ N ∈ ZFSet.omega, (n = N ∨ n ∈ N) ∧ (n₁ = N ∨ n₁ ∈ N) := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hnW)
            (isOrdinal_omega.mem hn₁W) with hlt | heq | hgt
        · exact ⟨n₁, hn₁W, Or.inr hlt, Or.inl rfl⟩
        · exact ⟨n, hnW, Or.inl rfl, Or.inl heq.symm⟩
        · exact ⟨n, hnW, Or.inl rfl, Or.inr hgt⟩
      obtain ⟨N, hNW, hnN, hn₁N⟩ := hMaxN
      obtain ⟨m, hmW, hNm, hmU⟩ := ih β hβδ hβ1 (F' ∪ F₁) hUIn hUSub N hNW
      have hnm : n ∈ m := hnN.elim (· ▸ hNm) (fun h =>
        (isOrdinal_omega.mem hmW).isTransitive _ hNm h)
      have hn₁m : n₁ ∈ m := hn₁N.elim (· ▸ hNm) (fun h =>
        (isOrdinal_omega.mem hmW).isTransitive _ hNm h)
      have hmNotX : m ∉ X := fun hmX => let ⟨B, hBF₁, hmB⟩ := hBad m hmW hn₁m hmX
        hmB (hmU B (ZFSet.mem_union.mpr (Or.inr hBF₁)))
      refine ⟨m, hmW, hnm, fun B hBF => ?_⟩
      by_cases hEq : B = apply f β
      · exact hEq ▸ hAppEq.symm ▸ ZFSet.mem_sdiff.mpr ⟨hmW, hmNotX⟩
      · exact hmU B (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sdiff.mpr
          ⟨hBF, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)))

/-- Helper for `b3_exists_nonprincipal_ultrafilter_of_ch`: finite subsets of `U = ran f` have SFIP.
-/
private theorem b3_uf_sfip_union {M : Set ZFSet.{u}} [TransitiveModel M]
    {f : ZFSet.{u}}
    (hfFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) f)
    (hSFIPStage : ∀ γ ∈ aleph1In M,
      ∀ F ∈ b3FinSubsetsIn M (TransitiveModel.powersetIn M ZFSet.omega),
      (∀ B ∈ F, B ∈ ran (restrict f γ)) → ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ ∀ B ∈ F,
        m ∈ B) :
    ∀ F ∈ b3FinSubsetsIn M (TransitiveModel.powersetIn M ZFSet.omega), F ⊆ ran f →
      ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ ∀ B ∈ F, m ∈ B := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let PW := TransitiveModel.powersetIn M ZFSet.omega
  have hPWM : PW ∈ M := TransitiveModel.powersetIn_mem hW
  let FinPW := b3FinSubsetsIn M PW
  let U := ran f
  intro F hFPW hFU n hnW
  obtain ⟨hFM, _, sz, e, heM, heBij⟩ := (mem_b3FinSubsetsIn hPWM).mp hFPW
  -- Every finite `F ⊆ ran f` lies in `ran (restrict f γ)` for some `γ ∈ ω₁`!
  have hBoundF : ∀ (k : ℕ) (S g : ZFSet.{u}), S ∈ M → S ⊆ U → g ∈ M → IsBijection (zfNat k) S g →
      ∃ γ ∈ aleph1In M, ∀ B ∈ S, B ∈ ran (restrict f γ) := by
    intro k
    induction k with
    | zero =>
      intro S g _ _ _ hgBij
      refine ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun B hB => ?_⟩
      obtain ⟨i, hi, _⟩ := hgBij.2.2 B hB; exact (ZFSet.notMem_empty _ hi).elim
    | succ r ihr =>
      intro S g hSM hSU hgM hgBij
      obtain ⟨B₀, hB₀S, hS'M, hg'M, hg'Bij⟩ := b3_isBijection_sdiff_singleton hSM hgM hgBij
      obtain ⟨γ₁, hγ₁1, hγ₁Spec⟩ := ihr (S \ {B₀}) (restrict g (zfNat r)) hS'M
        (fun B hB => hSU (ZFSet.mem_sdiff.mp hB).1) hg'M hg'Bij
      obtain ⟨α₀, hα₀B₀⟩ := mem_ran.mp (hSU hB₀S)
      have hα₀1 := (ZFSet.pair_mem_prod.mp (hfFunc.1 hα₀B₀)).1
      have hLim := isSuccLimit_rank_of_isCardinalIn h1M isCardinalIn_aleph1In omega_subset_aleph1In
      have hSucc1 : ∀ x ∈ aleph1In M, insert x x ∈ aleph1In M := fun x hx => by
        have hLt : x.rank < (aleph1In M).rank := by
          rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_aleph1In.mem hx).toZFSet_rank_eq,
            isOrdinal_aleph1In.toZFSet_rank_eq]; exact hx
        rw [← isOrdinal_aleph1In.toZFSet_rank_eq, ← (isOrdinal_aleph1In.mem hx).toZFSet_rank_eq,
          ← toZFSet_succ]
        exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα₀1)
          (isOrdinal_aleph1In.mem hγ₁1) with hlt | heq | hgt
      · refine ⟨γ₁, hγ₁1, fun B hBS => ?_⟩
        by_cases hEq : B = B₀
        · exact hEq ▸ mem_ran.mpr ⟨α₀, mem_restrict.mpr ⟨hα₀B₀, α₀, hlt, B₀, rfl⟩⟩
        · exact hγ₁Spec B (ZFSet.mem_sdiff.mpr ⟨hBS, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
      · refine ⟨insert α₀ α₀, hSucc1 α₀ hα₀1, fun B hBS => ?_⟩
        by_cases hEq : B = B₀
        · exact hEq ▸ mem_ran.mpr ⟨α₀, mem_restrict.mpr ⟨hα₀B₀, α₀, ZFSet.mem_insert _ _, B₀, rfl⟩⟩
        · obtain ⟨α', hα'B⟩ := mem_ran.mp (hγ₁Spec B (ZFSet.mem_sdiff.mpr ⟨hBS, fun h =>
            hEq (ZFSet.mem_singleton.mp h)⟩))
          obtain ⟨hα'f, _, hα'γ, _, hE⟩ := mem_restrict.mp hα'B
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
          exact mem_ran.mpr ⟨α', mem_restrict.mpr ⟨hα'f, α', ZFSet.mem_insert_of_mem _ (heq ▸ hα'γ),
            B, rfl⟩⟩
      · refine ⟨insert α₀ α₀, hSucc1 α₀ hα₀1, fun B hBS => ?_⟩
        by_cases hEq : B = B₀
        · exact hEq ▸ mem_ran.mpr ⟨α₀, mem_restrict.mpr ⟨hα₀B₀, α₀, ZFSet.mem_insert _ _, B₀, rfl⟩⟩
        · obtain ⟨α', hα'B⟩ := mem_ran.mp (hγ₁Spec B (ZFSet.mem_sdiff.mpr ⟨hBS, fun h =>
            hEq (ZFSet.mem_singleton.mp h)⟩))
          obtain ⟨hα'f, _, hα'γ, _, hE⟩ := mem_restrict.mp hα'B
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
          exact mem_ran.mpr ⟨α', mem_restrict.mpr ⟨hα'f, α', ZFSet.mem_insert_of_mem _
            ((isOrdinal_aleph1In.mem hα₀1).isTransitive _ hgt hα'γ), B, rfl⟩⟩
  obtain ⟨γ, hγ1, hγSpec⟩ := hBoundF sz F e hFM hFU heM heBij
  exact hSFIPStage γ hγ1 F hFPW hγSpec n hnW

/-- Pure ZFC under `CHIn M`: there exists a non-principal ultrafilter `U ∈ M` on `ω`. -/
private theorem b3_exists_nonprincipal_ultrafilter_of_ch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) :
    ∃ U ∈ M, U ⊆ TransitiveModel.powersetIn M ZFSet.omega ∧
      ZFSet.omega ∈ U ∧
      (∀ A ∈ U, ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ m ∈ A) ∧
      (∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U) ∧
      (∀ A ∈ TransitiveModel.powersetIn M ZFSet.omega, A ∈ U ∨ (ZFSet.omega \ A) ∈ U) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let PW := TransitiveModel.powersetIn M ZFSet.omega
  have hPWM : PW ∈ M := TransitiveModel.powersetIn_mem hW
  have hWIn : ZFSet.omega ∈ PW := (TransitiveModel.mem_powersetIn hW).mpr ⟨hW, fun _ h => h⟩
  let FinPW := b3FinSubsetsIn M PW
  have hFinPWM : FinPW ∈ M := b3FinSubsetsIn_mem hPWM
  -- Surjection `enum : ω₁ → PW` from `CHIn M`!
  obtain ⟨iPW, hiPWM, hiPWInj⟩ := hCH
  let enum := ZFSet.sep (fun z => ∃ α ∈ aleph1In M, ∃ X ∈ PW, z = ZFSet.pair α X ∧
      (ZFSet.pair X α ∈ iPW ∨ (¬ (∃ Y ∈ PW, ZFSet.pair Y α ∈ iPW) ∧ X = ZFSet.omega)))
    (ZFSet.prod (aleph1In M) PW)
  have hEnumM : enum ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ X ∈ ρ 2, ρ 0 = ZFSet.pair α X ∧
          (ZFSet.pair X α ∈ ρ 3 ∨ (¬ (∃ Y ∈ ρ 2, ZFSet.pair Y α ∈ ρ 3) ∧ X = ρ 4))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.pair_mem 0 1 5).or
         ((PureDelta0.bex 4 (PureDelta0.pair_mem 0 2 6)).not.and (PureDelta0.eq 0 6)))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, PW, iPW, ZFSet.omega] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M hPWM)
  have hEnumFunc : ZFSet.IsFunc (aleph1In M) PW enum := ⟨ZFSet.sep_subset, fun α hα => by
    by_cases hEx : ∃ Y ∈ PW, ZFSet.pair Y α ∈ iPW
    · obtain ⟨Y, hYPW, hYα⟩ := hEx
      refine ⟨Y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hYPW⟩, α, hα, Y, hYPW, rfl,
        Or.inl hYα⟩, fun X' hX' => ?_⟩
      obtain ⟨_, _, _, _, hX'PW, hp, h1 | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hX'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hiPWInj.2 X' hX'PW Y hYPW α hα h1 hYα
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo ⟨Y, hYPW, hYα⟩).elim
    · refine ⟨ZFSet.omega, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hWIn⟩, α, hα,
        ZFSet.omega, hWIn, rfl, Or.inr ⟨hEx, rfl⟩⟩, fun X' hX' => ?_⟩
      obtain ⟨_, _, _, _, hX'PW, hp, h1 | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hX'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hEx ⟨X', hX'PW, h1⟩).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl⟩
  have hEnumSurj : ∀ X ∈ PW, ∃ α ∈ aleph1In M, ZFSet.pair α X ∈ enum := fun X hX => by
    obtain ⟨α, hXα, _⟩ := hiPWInj.1.2 X hX
    have hα1 := (ZFSet.pair_mem_prod.mp (hiPWInj.1.1 hXα)).2
    exact ⟨α, hα1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hX⟩, α, hα1, X, hX, rfl,
      Or.inl hXα⟩⟩
  -- `Step α r y`: let `X = enum(α)`; if `X` has SFIP with `ran r` then `y = X` else `y = ω \ X`!
  let HasSFIPWith (r X : ZFSet.{u}) : Prop :=
    ∀ F ∈ FinPW, (∀ B ∈ F, B ∈ ran r) → ∀ n ∈ ZFSet.omega,
      ∃ m ∈ ZFSet.omega, n ∈ m ∧ m ∈ X ∧ ∀ B ∈ F, m ∈ B
  let Step (α r y : ZFSet.{u}) : Prop :=
    ∃ X ∈ PW, ZFSet.pair α X ∈ enum ∧
      ((HasSFIPWith r X ∧ y = X) ∨ (¬ HasSFIPWith r X ∧ y = ZFSet.omega \ X))
  have hStepDef : Definable3 M Step := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- 0=α, 1=r, 2=y, 3=PW, 4=enum, 5=FinPW, 6=ω
        ∃ X ∈ ρ 3, ZFSet.pair (ρ 0) X ∈ ρ 4 ∧
          (((∀ F ∈ ρ 5, (∀ B ∈ F, B ∈ ran (ρ 1)) → ∀ n ∈ ρ 6,
               ∃ m ∈ ρ 6, n ∈ m ∧ m ∈ X ∧ ∀ B ∈ F, m ∈ B) ∧ ρ 2 = X) ∨
           ((¬ (∀ F ∈ ρ 5, (∀ B ∈ F, B ∈ ran (ρ 1)) → ∀ n ∈ ρ 6,
               ∃ m ∈ ρ 6, n ∈ m ∧ m ∈ X ∧ ∀ B ∈ F, m ∈ B)) ∧
            (∀ z ∈ ρ 2, z ∈ ρ 6 ∧ z ∉ X) ∧ ∀ z ∈ ρ 6, z ∉ X → z ∈ ρ 2))) :=
      have hSF : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∀ F ∈ ρ 6, (∀ B ∈ F, B ∈ ran (ρ 2)) → ∀ n ∈ ρ 7,
            ∃ m ∈ ρ 7, n ∈ m ∧ m ∈ ρ 0 ∧ ∀ B ∈ F, m ∈ B) :=
        PureDelta0.ball 6 ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 4)).imp
          (PureDelta0.ball 8 (PureDelta0.bex 9 ((PureDelta0.mem 1 0).and
            ((PureDelta0.mem 0 3).and (PureDelta0.ball 2 (PureDelta0.mem 1 0)))))))
      PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
        ((hSF.and (PureDelta0.eq 3 0)).or
         ((hSF.not).and ((PureDelta0.ball 3 ((PureDelta0.mem 0 8).and (PureDelta0.mem 0 1).not)).and
           (PureDelta0.ball 7 ((PureDelta0.mem 0 1).not.imp (PureDelta0.mem 0 4)))))))
    obtain ⟨φ, _, hReal⟩ := hRaw.exists_formula
    let σ : ℕ → ZFSet.{u} := fun | 0 => PW | 1 => enum | 2 => FinPW | _ => ZFSet.omega
    have hσ : ∀ i, σ i ∈ M := fun | 0 => hPWM | 1 => hEnumM | 2 => hFinPWM | _ + 3 => hW
    let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 1 | 4 => 3 | 5 => 5 | _ => 7
    refine ⟨φ.reindex mp, σ, hσ, fun ρ hρ => ?_⟩
    rw [realize_reindex]
    refine Iff.trans ?_ (hReal M TransitiveModel.trans _ (fun i =>
      interleave_mem hρ hσ (mp i))).symm
    have h0 : interleave ρ σ (mp 0) = ρ 0 := interleave_even ρ σ 0
    have h1 : interleave ρ σ (mp 1) = ρ 1 := interleave_even ρ σ 1
    have h2 : interleave ρ σ (mp 2) = ρ 2 := interleave_even ρ σ 2
    have h3 : interleave ρ σ (mp 3) = PW := interleave_odd ρ σ 0
    have h4 : interleave ρ σ (mp 4) = enum := interleave_odd ρ σ 1
    have h5 : interleave ρ σ (mp 5) = FinPW := interleave_odd ρ σ 2
    have h6 : interleave ρ σ (mp 6) = ZFSet.omega := interleave_odd ρ σ 3
    dsimp only [Function.comp_apply]; rw [h0, h1, h2, h3, h4, h5, h6]
    refine exists_congr fun X => and_congr_right fun _ => and_congr_right fun _ =>
      or_congr_right (and_congr_right fun _ => ⟨fun h => h ▸ ⟨fun z hz => ZFSet.mem_sdiff.mp hz,
          fun z hz hzx => ZFSet.mem_sdiff.mpr ⟨hz, hzx⟩⟩,
        fun ⟨ha, hb⟩ => ZFSet.ext fun z => ⟨fun hz => ZFSet.mem_sdiff.mpr (ha z hz),
          fun hz => let ⟨hzw, hzx⟩ := ZFSet.mem_sdiff.mp hz; hb z hzw hzx⟩⟩)
  obtain ⟨f, hfIn, hfSpec⟩ := exists_ord_seq_of_step h1M isOrdinal_aleph1In hPWM hWIn hStepDef
    (fun α hα r _ _ _ => by
      obtain ⟨X, hαX, _⟩ := hEnumFunc.2 α hα
      have hXPW := (ZFSet.pair_mem_prod.mp (hEnumFunc.1 hαX)).2
      by_cases hSF : HasSFIPWith r X
      · exact ⟨X, hXPW, X, hXPW, hαX, Or.inl ⟨hSF, rfl⟩⟩
      · have hCompIn : ZFSet.omega \ X ∈ PW := (TransitiveModel.mem_powersetIn hW).mpr
          ⟨TransitiveModel.sdiff_mem hW (TransitiveModel.trans hPWM hXPW),
            fun z hz => (ZFSet.mem_sdiff.mp hz).1⟩
        exact ⟨ZFSet.omega \ X, hCompIn, X, hXPW, hαX, Or.inr ⟨hSF, rfl⟩⟩)
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn h1M hPWM).mp hfIn
  -- Prove by transfinite induction on `γ ∈ ω₁` that `ran (restrict f γ)` has SFIP!
  have hSFIPStage := b3_uf_sfip_stage hfFunc hfSpec
  let U := ran f
  have hUM : U ∈ M := ran_mem hfM
  have hUPW : U ⊆ PW := fun X hX =>
    let ⟨_, hαX⟩ := mem_ran.mp hX; (ZFSet.pair_mem_prod.mp (hfFunc.1 hαX)).2
  have hSFIPU := b3_uf_sfip_union hfFunc hSFIPStage
  have hDichU : ∀ A ∈ PW, A ∈ U ∨ (ZFSet.omega \ A) ∈ U := fun A hAPW => by
    obtain ⟨α, hα1, hαA⟩ := hEnumSurj A hAPW
    obtain ⟨X, _, hαX, hBranch⟩ := hfSpec α hα1
    have hXEq : X = A := (isFunction_of_isFunc hEnumFunc).2 α X A hαX hαA
    subst hXEq
    have hAppIn : apply f α ∈ U := mem_ran.mpr ⟨α, pair_apply_mem (isFunction_of_isFunc hfFunc)
      ((dom_eq_of_isFunc hfFunc).symm ▸ hα1)⟩
    rcases hBranch with ⟨_, hEq⟩ | ⟨_, hEq⟩
    · exact Or.inl (hEq ▸ hAppIn)
    · exact Or.inr (hEq ▸ hAppIn)
  have hInfU : ∀ A ∈ U, ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ m ∈ A := fun A hAU n hnW => by
    have hSingIn : ({A} : ZFSet.{u}) ∈ FinPW := (mem_b3FinSubsetsIn hPWM).mpr
      ⟨TransitiveModel.singleton_mem (TransitiveModel.trans hUM hAU),
        fun x hx => ZFSet.mem_singleton.mp hx ▸ hUPW hAU,
        isFiniteIn_insert (TransitiveModel.trans hUM hAU)
          (TransitiveModel.empty_mem M) isFiniteIn_empty⟩
    obtain ⟨m, hmW, hnm, hmA⟩ := hSFIPU {A} hSingIn (fun x hx =>
      ZFSet.mem_singleton.mp hx ▸ hAU) n hnW
    exact ⟨m, hmW, hnm, hmA A (ZFSet.mem_singleton.mpr rfl)⟩
  refine ⟨U, hUM, hUPW, ?_, hInfU, ?_, hDichU⟩
  · rcases hDichU ZFSet.omega hWIn with hW' | hComp
    · exact hW'
    · obtain ⟨m, hmW, _, hmC⟩ := hInfU (ZFSet.omega \ ZFSet.omega) hComp ∅ ZFSet.omega_zero
      exact ((ZFSet.mem_sdiff.mp hmC).2 hmW).elim
  · intro A hAU B hBU
    have hAM := TransitiveModel.trans hUM hAU; have hBM := TransitiveModel.trans hUM hBU
    have hABIn : A ∩ B ∈ PW := (TransitiveModel.mem_powersetIn hW).mpr
      ⟨TransitiveModel.inter_mem hAM hBM, fun x hx =>
        ((TransitiveModel.mem_powersetIn hW).mp (hUPW hAU)).2 (ZFSet.mem_inter.mp hx).1⟩
    rcases hDichU (A ∩ B) hABIn with hIn | hOut
    · exact hIn
    · let T := insert A (insert B (insert (ZFSet.omega \ (A ∩ B)) (∅ : ZFSet.{u})))
      have hOutM := TransitiveModel.trans hUM hOut
      have hTM : T ∈ M := TransitiveModel.insert_mem hAM
        (TransitiveModel.insert_mem hBM (TransitiveModel.insert_mem hOutM
          (TransitiveModel.empty_mem M)))
      have hTFin : IsFiniteIn M T := isFiniteIn_insert hAM
        (TransitiveModel.insert_mem hBM (TransitiveModel.insert_mem hOutM
          (TransitiveModel.empty_mem M)))
        (isFiniteIn_insert hBM (TransitiveModel.insert_mem hOutM (TransitiveModel.empty_mem M))
          (isFiniteIn_insert hOutM (TransitiveModel.empty_mem M) isFiniteIn_empty))
      have hTU : T ⊆ U := fun x hx => by
        rcases ZFSet.mem_insert_iff.mp hx with rfl | h
        · exact hAU
        · rcases ZFSet.mem_insert_iff.mp h with rfl | h'
          · exact hBU
          · rcases ZFSet.mem_insert_iff.mp h' with rfl | h''
            · exact hOut
            · exact (ZFSet.notMem_empty _ h'').elim
      obtain ⟨m, _, _, hmT⟩ := hSFIPU T ((mem_b3FinSubsetsIn hPWM).mpr ⟨hTM, fun x hx =>
        hUPW (hTU hx), hTFin⟩)
        hTU ∅ ZFSet.omega_zero
      have hmA := hmT A (ZFSet.mem_insert _ _)
      have hmB := hmT B (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
      have hmOut := hmT (ZFSet.omega \ (A ∩ B))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))
      exact ((ZFSet.mem_sdiff.mp hmOut).2 (ZFSet.mem_inter.mpr ⟨hmA, hmB⟩)).elim

/-- In any transitive model `M`, there exists a surjection
`eStems : ω₁^M → (b3FinSubsetsIn M ω × finSeqs ω) × ω₁^M` with `eStems(∅) = ((∅, ∅), ∅)`. -/
private theorem b3_exists_eStems {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ eStems ∈ M,
      IsSurjection (aleph1In M)
        (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega))
          (aleph1In M)) eStems ∧
      apply eStems ∅ = ZFSet.pair (ZFSet.pair ∅ ∅) ∅ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let S := ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega)
  have hFinWM : b3FinSubsetsIn M ZFSet.omega ∈ M := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M := finSeqs_mem_of_mem hW
  have hSM : S ∈ M := TransitiveModel.prod_mem hFinWM hFSWM
  let T := ZFSet.prod S (aleph1In M)
  have hTM : T ∈ M := TransitiveModel.prod_mem hSM h1M
  have h00In : ZFSet.pair ∅ ∅ ∈ S := ZFSet.pair_mem_prod.mpr
    ⟨(mem_b3FinSubsetsIn hW).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩,
     mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩⟩
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  let t0 := ZFSet.pair (ZFSet.pair ∅ ∅) ∅
  have ht0T : t0 ∈ T := ZFSet.pair_mem_prod.mpr ⟨h00In, h01⟩
  have hSInj1 : HasInjectionIn M S (aleph1In M) :=
    hasInjectionIn_trans hSM (TransitiveModel.prod_mem hW hW) h1M
      (hasInjectionIn_prod_map hFinWM hFSWM hW hW
        (b3_hasInjectionIn_finSubsetsIn hW hW (isCardinalIn_alephNatIn 0) (fun _ h => h)
          (hasInjectionIn_refl hW))
        (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFSWM))
      (hasInjectionIn_trans (TransitiveModel.prod_mem hW hW) hW h1M
        (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) (fun _ h => h))
        (hasInjectionIn_of_subset hW omega_subset_aleph1In))
  have hTInj1 : HasInjectionIn M T (aleph1In M) :=
    hasInjectionIn_trans hTM (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hSM h1M h1M h1M hSInj1 (hasInjectionIn_refl h1M))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In)
  obtain ⟨j, hjM, hjInj⟩ := hTInj1
  -- Invert `j : T ↪ ω₁` to a surjection `e₀ : ω₁ → T`, then swap `∅` with `j(t0)` so `e(∅) = t0`!
  obtain ⟨ξ₀, ht0ξ₀, _⟩ := hjInj.1.2 t0 ht0T
  have hξ₀1 := (ZFSet.pair_mem_prod.mp (hjInj.1.1 ht0ξ₀)).2
  classical
  let y₀ := if h : ∃ t ∈ T, ZFSet.pair t ∅ ∈ j then h.choose else t0
  have hy₀T : y₀ ∈ T := by
    dsimp only [y₀]; split_ifs with h
    · exact h.choose_spec.1
    · exact ht0T
  have hy₀Spec : ∀ t ∈ T, ZFSet.pair t ∅ ∈ j → t = y₀ := fun t ht ht0 => by
    dsimp only [y₀]; split_ifs with h
    · exact hjInj.2 t ht h.choose h.choose_spec.1 ∅ h01 ht0 h.choose_spec.2
    · exact (h ⟨t, ht, ht0⟩).elim
  let e := ZFSet.sep (fun z => ∃ α ∈ aleph1In M, ∃ t ∈ T, z = ZFSet.pair α t ∧
      ((α = ∅ ∧ t = t0) ∨ (α = ξ₀ ∧ ξ₀ ≠ ∅ ∧ t = y₀) ∨
       (α ≠ ∅ ∧ α ≠ ξ₀ ∧ (ZFSet.pair t α ∈ j ∨ (¬ (∃ t' ∈ T, ZFSet.pair t' α ∈ j) ∧ t = t0)))))
    (ZFSet.prod (aleph1In M) T)
  have heM : e ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair α t ∧
          ((α = ρ 3 ∧ t = ρ 4) ∨ (α = ρ 5 ∧ ρ 5 ≠ ρ 3 ∧ t = ρ 6) ∨
           (α ≠ ρ 3 ∧ α ≠ ρ 5 ∧ (ZFSet.pair t α ∈ ρ 7 ∨ (¬ (∃ t' ∈ ρ 2, ZFSet.pair t' α ∈ ρ 7) ∧
             t = ρ 4))))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.eq 1 5).and (PureDelta0.eq 0 6)).or
         (((PureDelta0.eq 1 7).and ((PureDelta0.eq 7 5).not.and (PureDelta0.eq 0 8))).or
          ((PureDelta0.eq 1 5).not.and ((PureDelta0.eq 1 7).not.and
            ((PureDelta0.pair_mem 0 1 9).or
             ((PureDelta0.bex 4 (PureDelta0.pair_mem 0 2 10)).not.and (PureDelta0.eq 0 6)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, T, ∅, t0, ξ₀, y₀, j] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact h1M
      · exact hTM
      · exact TransitiveModel.empty_mem M
      · exact TransitiveModel.trans hTM ht0T
      · exact TransitiveModel.trans h1M hξ₀1
      · exact TransitiveModel.trans hTM hy₀T
      · exact hjM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M hTM)
  have heFunc : ZFSet.IsFunc (aleph1In M) T e := ⟨ZFSet.sep_subset, fun α hα => by
    by_cases h0 : α = ∅
    · refine ⟨t0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, ht0T⟩, α, hα, t0, ht0T, rfl,
        Or.inl ⟨h0, rfl⟩⟩, fun t' ht' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, ⟨_, rfl⟩ | ⟨h1, h2, _⟩ | ⟨h1, _⟩⟩ := ZFSet.mem_sep.mp ht'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h2 (h1.symm.trans h0)).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h1 h0).elim
    · by_cases h1 : α = ξ₀
      · refine ⟨y₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hy₀T⟩, α, hα, y₀, hy₀T, rfl,
          Or.inr (Or.inl ⟨h1, h1 ▸ h0, rfl⟩)⟩, fun t' ht' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, ⟨h0', _⟩ | ⟨_, _, rfl⟩ | ⟨_, hne, _⟩⟩ := ZFSet.mem_sep.mp ht'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h0 h0').elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hne h1).elim
      · by_cases hEx : ∃ t ∈ T, ZFSet.pair t α ∈ j
        · obtain ⟨t, htT, htα⟩ := hEx
          refine ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, htT⟩, α, hα, t, htT, rfl,
            Or.inr (Or.inr ⟨h0, h1, Or.inl htα⟩)⟩, fun t' ht' => ?_⟩
          obtain ⟨_, _, _, _, ht'T, hp, ⟨h0', _⟩ | ⟨h1', _⟩ | ⟨_, _, ht'α | ⟨hNo,
            _⟩⟩⟩ := ZFSet.mem_sep.mp ht'
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h0 h0').elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h1 h1').elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hjInj.2 t' ht'T t htT α hα ht'α htα
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo ⟨t, htT, htα⟩).elim
        · refine ⟨t0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, ht0T⟩, α, hα, t0, ht0T, rfl,
            Or.inr (Or.inr ⟨h0, h1, Or.inr ⟨hEx, rfl⟩⟩)⟩, fun t' ht' => ?_⟩
          obtain ⟨_, _, _, _, ht'T, hp, ⟨h0', _⟩ | ⟨h1', _⟩ | ⟨_, _, ht'α | ⟨_,
            rfl⟩⟩⟩ := ZFSet.mem_sep.mp ht'
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h0 h0').elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h1 h1').elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hEx ⟨t', ht'T, ht'α⟩).elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl⟩
  have heApp0 : apply e ∅ = t0 := apply_eq_of_mem (isFunction_of_isFunc heFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, ht0T⟩, ∅, h01, t0, ht0T, rfl, Or.inl ⟨rfl,
      rfl⟩⟩)
  refine ⟨e, heM, ⟨heFunc, fun t ht => ?_⟩, heApp0⟩
  by_cases ht0 : t = t0
  · exact ⟨∅, h01, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, ht⟩, ∅, h01, t, ht, rfl,
      Or.inl ⟨rfl, ht0⟩⟩⟩
  · obtain ⟨α, htα, _⟩ := hjInj.1.2 t ht
    have hα1 := (ZFSet.pair_mem_prod.mp (hjInj.1.1 htα)).2
    have hαNeξ : α ≠ ξ₀ := fun h => ht0 (hjInj.2 t ht t0 ht0T ξ₀ hξ₀1 (h ▸ htα) ht0ξ₀)
    by_cases hα0 : α = ∅
    · have hty0 : t = y₀ := hy₀Spec t ht (hα0 ▸ htα)
      have hξNe0 : ξ₀ ≠ ∅ := fun h => hαNeξ (hα0.trans h.symm)
      exact ⟨ξ₀, hξ₀1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₀1, ht⟩, ξ₀, hξ₀1, t, ht, rfl,
        Or.inr (Or.inl ⟨rfl, hξNe0, hty0⟩)⟩⟩
    · exact ⟨α, hα1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, ht⟩, α, hα1, t, ht, rfl,
        Or.inr (Or.inr ⟨hα0, hαNeξ, Or.inl htα⟩)⟩⟩

/-- The 7 properties satisfied by a stage-`α` preorder `R ⊆ O1 × O1` in a transitive model `N`,
relative to `O1`, `FinW`, and the stem-decoding surjection `eStems : O1 → (FinW × finSeqs ω) × O1`.
-/
private def b3Stage7bProps (N : Set ZFSet.{u}) (O1 FinW eStems R : ZFSet.{u}) : Prop :=
  let W := ZFSet.omega.{u}
  let FSW := finSeqs W
  let S := ZFSet.prod FinW FSW
  R ⊆ ZFSet.prod O1 O1 ∧
  (∀ ξ ∈ O1, ZFSet.pair ξ ξ ∈ R) ∧
  (∀ ξ₁ ∈ O1, ∀ ξ₂ ∈ O1, ∀ ξ₃ ∈ O1,
    ZFSet.pair ξ₁ ξ₂ ∈ R → ZFSet.pair ξ₂ ξ₃ ∈ R → ZFSet.pair ξ₁ ξ₃ ∈ R) ∧
  (∀ ξ ∈ O1, ZFSet.pair ξ ∅ ∈ R) ∧
  (∀ st ∈ S, ∀ ξ₁ ∈ O1, ∀ ξ₂ ∈ O1,
    (∃ η₁ ∈ O1, ZFSet.pair ξ₁ (ZFSet.pair st η₁) ∈ eStems) →
    (∃ η₂ ∈ O1, ZFSet.pair ξ₂ (ZFSet.pair st η₂) ∈ eStems) →
    ∃ ξ₃ ∈ O1, (∃ η₃ ∈ O1, ZFSet.pair ξ₃ (ZFSet.pair st η₃) ∈ eStems) ∧
      ZFSet.pair ξ₃ ξ₁ ∈ R ∧ ZFSet.pair ξ₃ ξ₂ ∈ R) ∧
  (∀ ξ' ∈ O1, ∀ ξ ∈ O1, ZFSet.pair ξ' ξ ∈ R →
    ∀ s ∈ FinW, ∀ t ∈ FSW, ∀ η ∈ O1,
      ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems →
      ∀ s' ∈ FinW, ∀ t' ∈ FSW, ∀ η' ∈ O1,
        ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems →
        s ⊆ s' ∧ t ⊆ t') ∧
  (∀ n ∈ W, ∀ ξ ∈ O1, ∃ ξ' ∈ O1, ZFSet.pair ξ' ξ ∈ R ∧
    ∃ s' ∈ FinW, ∃ t' ∈ FSW, ∃ η' ∈ O1,
      ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧ ∃ m ∈ s', n ∈ m) ∧
  (∀ A ∈ N, A ⊆ W → ∀ ξ ∈ O1, ∃ ξ' ∈ O1, ZFSet.pair ξ' ξ ∈ R ∧ ∃ N₀ ∈ W,
    (∀ ξ'' ∈ O1, ZFSet.pair ξ'' ξ' ∈ R →
      ∀ s'' ∈ FinW, ∀ t'' ∈ FSW, ∀ η'' ∈ O1,
        ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
        ∀ m ∈ s'', m ∉ N₀ → m ∈ A) ∨
    (∀ ξ'' ∈ O1, ZFSet.pair ξ'' ξ' ∈ R →
      ∀ s'' ∈ FinW, ∀ t'' ∈ FSW, ∀ η'' ∈ O1,
        ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
        ∀ m ∈ s'', m ∉ N₀ → m ∉ A)) ∧
  (∀ n ∈ W, ∀ ξ ∈ O1, ∃ ξ' ∈ O1, ZFSet.pair ξ' ξ ∈ R ∧
    ∃ s' ∈ FinW, ∃ t' ∈ FSW, ∃ η' ∈ O1,
      ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧ n ∈ dom t') ∧
  (∀ g ∈ N, ZFSet.IsFunc W W g → ∀ ξ ∈ O1, ∃ ξ' ∈ O1, ZFSet.pair ξ' ξ ∈ R ∧ ∃ N₀ ∈ W,
    ∀ ξ'' ∈ O1, ZFSet.pair ξ'' ξ' ∈ R →
      ∀ s'' ∈ FinW, ∀ t'' ∈ FSW, ∀ η'' ∈ O1,
        ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
        ∀ n ∈ W, n ∉ N₀ → ∀ y₁ ∈ W, ∀ y₂ ∈ W,
          ZFSet.pair n y₁ ∈ g → ZFSet.pair n y₂ ∈ t'' → y₁ ⊆ y₂)

/-- Under `CHIn N`, any `U ∈ N` with `U ⊆ 𝒫^N(ω)` and `ω ∈ U` admits a surjection
`ψ : ω₁^N → U × omegaFunsIn N` with `apply ψ ∅ = (ω, ω × {∅})`. -/
private theorem b3_exists_surj_aleph1_uf_funs {N : Set ZFSet.{u}} [TransitiveModel N]
    (hCH : CHIn N) {U : ZFSet.{u}} (hUM : U ∈ N)
    (hUPW : U ⊆ TransitiveModel.powersetIn N ZFSet.omega) (hWU : ZFSet.omega ∈ U) :
    ∃ ψ ∈ N, IsSurjection (aleph1In N) (ZFSet.prod U (omegaFunsIn N)) ψ ∧
      apply ψ ∅ = ZFSet.pair ZFSet.omega (ZFSet.prod ZFSet.omega {∅}) := by
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have h1M : aleph1In N ∈ N := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  let F := omegaFunsIn N
  have hFM : F ∈ N := TransitiveModel.funsIn_mem hW hW
  let T := ZFSet.prod U F
  have hTM : T ∈ N := TransitiveModel.prod_mem hUM hFM
  let f0 := ZFSet.prod ZFSet.omega ({∅} : ZFSet.{u})
  have hf0F : f0 ∈ F := (TransitiveModel.mem_funsIn hW hW).mpr
    ⟨TransitiveModel.prod_mem hW (TransitiveModel.singleton_mem (TransitiveModel.empty_mem N)),
     fun z hz => by
      obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hy ▸ ZFSet.omega_zero⟩,
     fun n hn => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
      fun y hy => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
  let t0 := ZFSet.pair ZFSet.omega f0
  have ht0T : t0 ∈ T := ZFSet.pair_mem_prod.mpr ⟨hWU, hf0F⟩
  have hUInj : HasInjectionIn N U (aleph1In N) :=
    hasInjectionIn_trans hUM (TransitiveModel.powersetIn_mem hW) h1M
      (hasInjectionIn_of_subset hUM hUPW) hCH
  have hFInj : HasInjectionIn N F (aleph1In N) :=
    hasInjectionIn_trans hFM (TransitiveModel.funsIn_mem hW h1M) h1M
      (hasInjectionIn_of_subset hFM fun f hf => by
        obtain ⟨hfM, hfFn⟩ := (TransitiveModel.mem_funsIn hW hW).mp hf
        exact (TransitiveModel.mem_funsIn hW h1M).mpr ⟨hfM, fun z hz => by
          obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFn.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hn, omega_subset_aleph1In hy⟩, hfFn.2⟩)
      (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hCH)
  obtain ⟨j, hjM, hjInj⟩ := hasInjectionIn_trans hTM (TransitiveModel.prod_mem h1M h1M) h1M
    (hasInjectionIn_prod_map hUM hFM h1M h1M hUInj hFInj)
    (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In)
  obtain ⟨ξ₀, ht0ξ₀, _⟩ := hjInj.1.2 t0 ht0T
  have hξ₀1 := (ZFSet.pair_mem_prod.mp (hjInj.1.1 ht0ξ₀)).2
  classical
  let y₀ := if h : ∃ t ∈ T, ZFSet.pair t ∅ ∈ j then h.choose else t0
  have hy₀T : y₀ ∈ T := by
    dsimp only [y₀]; split_ifs with h
    · exact h.choose_spec.1
    · exact ht0T
  have hy₀Spec : ∀ t ∈ T, ZFSet.pair t ∅ ∈ j → t = y₀ := fun t ht ht0 => by
    dsimp only [y₀]; split_ifs with h
    · exact hjInj.2 t ht h.choose h.choose_spec.1 ∅ h01 ht0 h.choose_spec.2
    · exact (h ⟨t, ht, ht0⟩).elim
  let ψ := ZFSet.sep (fun z => ∃ α ∈ aleph1In N, ∃ t ∈ T, z = ZFSet.pair α t ∧
      ((α = ∅ ∧ t = t0) ∨ (α = ξ₀ ∧ ξ₀ ≠ ∅ ∧ t = y₀) ∨
       (α ≠ ∅ ∧ α ≠ ξ₀ ∧ (ZFSet.pair t α ∈ j ∨ (¬ (∃ t' ∈ T, ZFSet.pair t' α ∈ j) ∧ t = t0)))))
    (ZFSet.prod (aleph1In N) T)
  have hψM : ψ ∈ N := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair α t ∧
          ((α = ρ 3 ∧ t = ρ 4) ∨ (α = ρ 5 ∧ ρ 5 ≠ ρ 3 ∧ t = ρ 6) ∨
           (α ≠ ρ 3 ∧ α ≠ ρ 5 ∧ (ZFSet.pair t α ∈ ρ 7 ∨
            (¬ (∃ t' ∈ ρ 2, ZFSet.pair t' α ∈ ρ 7) ∧ t = ρ 4))))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.eq 1 5).and (PureDelta0.eq 0 6)).or
         (((PureDelta0.eq 1 7).and ((PureDelta0.eq 7 5).not.and (PureDelta0.eq 0 8))).or
          ((PureDelta0.eq 1 5).not.and ((PureDelta0.eq 1 7).not.and
            ((PureDelta0.pair_mem 0 1 9).or
             ((PureDelta0.bex 4 (PureDelta0.pair_mem 0 2 10)).not.and (PureDelta0.eq 0 6)))))))))
    have hD1 := hRaw.toDefinable1 (M := N) [aleph1In N, T, ∅, t0, ξ₀, y₀, j] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact h1M
      · exact hTM
      · exact TransitiveModel.empty_mem N
      · exact TransitiveModel.trans hTM ht0T
      · exact TransitiveModel.trans h1M hξ₀1
      · exact TransitiveModel.trans hTM hy₀T
      · exact hjM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M hTM)
  have hψFunc : ZFSet.IsFunc (aleph1In N) T ψ := ⟨ZFSet.sep_subset, fun α hα => by
    by_cases h0 : α = ∅
    · refine ⟨t0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, ht0T⟩, α, hα, t0, ht0T, rfl,
        Or.inl ⟨h0, rfl⟩⟩, fun t' ht' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, ⟨_, rfl⟩ | ⟨h1, h2, _⟩ | ⟨h1, _⟩⟩ := ZFSet.mem_sep.mp ht'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h2 (h1.symm.trans h0)).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h1 h0).elim
    · by_cases h1 : α = ξ₀
      · refine ⟨y₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hy₀T⟩, α, hα, y₀, hy₀T, rfl,
          Or.inr (Or.inl ⟨h1, h1 ▸ h0, rfl⟩)⟩, fun t' ht' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, ⟨h0', _⟩ | ⟨_, _, rfl⟩ | ⟨_, hne, _⟩⟩ := ZFSet.mem_sep.mp ht'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h0 h0').elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hne h1).elim
      · by_cases hEx : ∃ t ∈ T, ZFSet.pair t α ∈ j
        · obtain ⟨t, htT, htα⟩ := hEx
          refine ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, htT⟩, α, hα, t, htT, rfl,
            Or.inr (Or.inr ⟨h0, h1, Or.inl htα⟩)⟩, fun t' ht' => ?_⟩
          obtain ⟨_, _, _, _, ht'T, hp, ⟨h0', _⟩ | ⟨h1', _⟩ | ⟨_, _, ht'α | ⟨hNo,
            _⟩⟩⟩ := ZFSet.mem_sep.mp ht'
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h0 h0').elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h1 h1').elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hjInj.2 t' ht'T t htT α hα ht'α htα
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo ⟨t, htT, htα⟩).elim
        · refine ⟨t0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, ht0T⟩, α, hα, t0, ht0T, rfl,
            Or.inr (Or.inr ⟨h0, h1, Or.inr ⟨hEx, rfl⟩⟩)⟩, fun t' ht' => ?_⟩
          obtain ⟨_, _, _, _, ht'T, hp, ⟨h0', _⟩ | ⟨h1', _⟩ | ⟨_, _, ht'α | ⟨_,
            rfl⟩⟩⟩ := ZFSet.mem_sep.mp ht'
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h0 h0').elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h1 h1').elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hEx ⟨t', ht'T, ht'α⟩).elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl⟩
  have hApp0 : apply ψ ∅ = t0 := apply_eq_of_mem (isFunction_of_isFunc hψFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, ht0T⟩, ∅, h01, t0, ht0T, rfl, Or.inl ⟨rfl,
      rfl⟩⟩)
  refine ⟨ψ, hψM, ⟨hψFunc, fun t ht => ?_⟩, hApp0⟩
  by_cases ht0 : t = t0
  · exact ⟨∅, h01, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, ht⟩, ∅, h01, t, ht, rfl,
      Or.inl ⟨rfl, ht0⟩⟩⟩
  · obtain ⟨α, htα, _⟩ := hjInj.1.2 t ht
    have hα1 := (ZFSet.pair_mem_prod.mp (hjInj.1.1 htα)).2
    have hαNeξ : α ≠ ξ₀ := fun h => ht0 (hjInj.2 t ht t0 ht0T ξ₀ hξ₀1 (h ▸ htα) ht0ξ₀)
    by_cases hα0 : α = ∅
    · have hty0 : t = y₀ := hy₀Spec t ht (hα0 ▸ htα)
      have hξNe0 : ξ₀ ≠ ∅ := fun h => hαNeξ (hα0.trans h.symm)
      exact ⟨ξ₀, hξ₀1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₀1, ht⟩, ξ₀, hξ₀1, t, ht, rfl,
        Or.inr (Or.inl ⟨rfl, hξNe0, hty0⟩)⟩⟩
    · exact ⟨α, hα1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, ht⟩, α, hα1, t, ht, rfl,
        Or.inr (Or.inr ⟨hα0, hαNeξ, Or.inl htα⟩)⟩⟩

/-- Pointwise max (`f₁(n) ∪ f₂(n)`) of two functions in `omegaFunsIn N`. -/
private theorem b3_omegaFunsIn_max {N : Set ZFSet.{u}} [TransitiveModel N]
    {f₁ f₂ : ZFSet.{u}} (hf₁ : f₁ ∈ omegaFunsIn N) (hf₂ : f₂ ∈ omegaFunsIn N) :
    ∃ f₃ ∈ omegaFunsIn N, ∀ n ∈ ZFSet.omega,
      ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega, ∀ y₃ ∈ ZFSet.omega,
        ZFSet.pair n y₁ ∈ f₁ → ZFSet.pair n y₂ ∈ f₂ → ZFSet.pair n y₃ ∈ f₃ →
        y₁ ⊆ y₃ ∧ y₂ ⊆ y₃ := by
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  obtain ⟨hf₁M, hf₁F⟩ := (TransitiveModel.mem_funsIn hW hW).mp hf₁
  obtain ⟨hf₂M, hf₂F⟩ := (TransitiveModel.mem_funsIn hW hW).mp hf₂
  let f₃ := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ y ∈ ZFSet.omega, z = ZFSet.pair n y ∧
      ∃ y₁ ∈ ZFSet.omega, ∃ y₂ ∈ ZFSet.omega, ZFSet.pair n y₁ ∈ f₁ ∧ ZFSet.pair n y₂ ∈ f₂ ∧
        y = y₁ ∪ y₂) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hf₃M : f₃ ∈ N := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ y ∈ ρ 1, ρ 0 = ZFSet.pair n y ∧
          ∃ y₁ ∈ ρ 1, ∃ y₂ ∈ ρ 1, ZFSet.pair n y₁ ∈ ρ 2 ∧ ZFSet.pair n y₂ ∈ ρ 3 ∧
            (∀ t ∈ y, t ∈ y₁ ∨ t ∈ y₂) ∧ (∀ t ∈ y₁, t ∈ y) ∧ ∀ t ∈ y₂, t ∈ y) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.pair_mem 3 1 6).and
          ((PureDelta0.pair_mem 3 0 7).and
            ((PureDelta0.ball 2 ((PureDelta0.mem 0 2).or (PureDelta0.mem 0 1))).and
             ((PureDelta0.ball 1 (PureDelta0.mem 0 3)).and (PureDelta0.ball 0
               (PureDelta0.mem 0 3))))))))))
    have hD1 := hRaw.toDefinable1 (M := N) [ZFSet.omega, f₁, f₂] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => and_congr_right fun _ => exists_congr fun y =>
        and_congr_right fun _ => and_congr_right fun _ => exists_congr fun y₁ =>
        and_congr_right fun _ => exists_congr fun y₂ => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun t => ⟨fun ht => ZFSet.mem_union.mpr (h1 t ht),
          fun ht => (ZFSet.mem_union.mp ht).elim (h2 t) (h3 t)⟩,
         fun h => h ▸ ⟨fun t ht => ZFSet.mem_union.mp ht, fun t ht =>
           ZFSet.mem_union.mpr (Or.inl ht),
          fun t ht => ZFSet.mem_union.mpr (Or.inr ht)⟩⟩) (TransitiveModel.prod_mem hW hW)
  have hUnionW : ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
    y₁ ∪ y₂ ∈ ZFSet.omega := fun y₁ hy₁ y₂ hy₂ => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hy₁)
      (isOrdinal_omega.mem hy₂) with hlt | heq | hgt
    · have hEq : y₁ ∪ y₂ = y₂ := ZFSet.ext fun t => ⟨fun ht => (ZFSet.mem_union.mp ht).elim
        (fun h => (isOrdinal_omega.mem hy₂).isTransitive y₁ hlt h) id, fun ht =>
          ZFSet.mem_union.mpr (Or.inr ht)⟩
      exact hEq.symm ▸ hy₂
    · have hEq : y₁ ∪ y₂ = y₁ := ZFSet.ext fun t => ⟨fun ht =>
        (ZFSet.mem_union.mp ht).elim id (heq ▸ id),
        fun ht => ZFSet.mem_union.mpr (Or.inl ht)⟩
      exact hEq.symm ▸ hy₁
    · have hEq : y₁ ∪ y₂ = y₁ := ZFSet.ext fun t => ⟨fun ht => (ZFSet.mem_union.mp ht).elim id
        (fun h => (isOrdinal_omega.mem hy₁).isTransitive y₂ hgt h), fun ht =>
          ZFSet.mem_union.mpr (Or.inl ht)⟩
      exact hEq.symm ▸ hy₁
  have hf₃F : ZFSet.IsFunc ZFSet.omega ZFSet.omega f₃ := ⟨ZFSet.sep_subset, fun n hn => by
    obtain ⟨y₁, hny₁, _⟩ := hf₁F.2 n hn; have hy₁ := (ZFSet.pair_mem_prod.mp (hf₁F.1 hny₁)).2
    obtain ⟨y₂, hny₂, _⟩ := hf₂F.2 n hn; have hy₂ := (ZFSet.pair_mem_prod.mp (hf₂F.1 hny₂)).2
    have huW := hUnionW y₁ hy₁ y₂ hy₂
    refine ⟨y₁ ∪ y₂, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, huW⟩, n, hn, y₁ ∪ y₂, huW, rfl,
      y₁, hy₁, y₂, hy₂, hny₁, hny₂, rfl⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, y₁', _, y₂', _, hny₁', hny₂', rfl⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rw [(isFunction_of_isFunc hf₁F).2 n y₁' y₁ hny₁' hny₁,
      (isFunction_of_isFunc hf₂F).2 n y₂' y₂ hny₂' hny₂]⟩
  refine ⟨f₃, (TransitiveModel.mem_funsIn hW hW).mpr ⟨hf₃M, hf₃F⟩,
    fun n _ y₁ _ y₂ _ y₃ _ h1 h2 h3 => ?_⟩
  obtain ⟨_, _, _, _, _, hp, y₁', _, y₂', _, h1', h2', rfl⟩ := ZFSet.mem_sep.mp h3
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  rw [(isFunction_of_isFunc hf₁F).2 n y₁ y₁' h1 h1', (isFunction_of_isFunc hf₂F).2 n y₂ y₂' h2 h2']
  exact ⟨fun _ h => ZFSet.mem_union.mpr (Or.inl h), fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩

/-- Every finite subset `s` of `ω` is bounded below some `N₀ ∈ ω`. -/
private theorem b3_finSubset_omega_bounded {N : Set ZFSet.{u}} [TransitiveModel N]
    {s : ZFSet.{u}} (hs : s ∈ b3FinSubsetsIn N ZFSet.omega) :
    ∃ N₀ ∈ ZFSet.omega, ∀ m ∈ s, m ∈ N₀ := by
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  obtain ⟨hsM, hsSub, k, e, heM, heBij⟩ := (mem_b3FinSubsetsIn hW).mp hs
  have hAux : ∀ (n : ℕ) (S g : ZFSet.{u}), S ∈ N → S ⊆ ZFSet.omega → g ∈ N →
      IsBijection (zfNat n) S g → ∃ N₀ ∈ ZFSet.omega, ∀ m ∈ S, m ∈ N₀ := by
    intro n
    induction n with
    | zero =>
      intro S g _ _ _ hgBij
      refine ⟨∅, ZFSet.omega_zero, fun m hm => ?_⟩
      obtain ⟨i, hi, _⟩ := hgBij.2.2 m hm; exact (ZFSet.notMem_empty _ hi).elim
    | succ r ihr =>
      intro S g hSM hSSub hgM hgBij
      obtain ⟨m₀, hm₀S, hS'M, hg'M, hg'Bij⟩ := b3_isBijection_sdiff_singleton hSM hgM hgBij
      obtain ⟨N₁, hN₁W, hN₁B⟩ := ihr (S \ {m₀}) (restrict g (zfNat r)) hS'M
        (fun x hx => hSSub (ZFSet.mem_sdiff.mp hx).1) hg'M hg'Bij
      have hm₀W := hSSub hm₀S
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hm₀W)
        (isOrdinal_omega.mem hN₁W) with hlt | heq | hgt
      · refine ⟨N₁, hN₁W, fun m hm => ?_⟩
        by_cases hEq : m = m₀
        · exact hEq ▸ hlt
        · exact hN₁B m (ZFSet.mem_sdiff.mpr ⟨hm, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
      · obtain ⟨a, ha⟩ := mem_omega_iff.mp hm₀W
        refine ⟨insert m₀ m₀, ha ▸ zfNat_mem_omega (a + 1), fun m hm => ?_⟩
        by_cases hEq : m = m₀
        · exact hEq ▸ ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_of_mem _ (heq ▸ hN₁B m (ZFSet.mem_sdiff.mpr ⟨hm, fun h =>
            hEq (ZFSet.mem_singleton.mp h)⟩))
      · obtain ⟨a, ha⟩ := mem_omega_iff.mp hm₀W
        refine ⟨insert m₀ m₀, ha ▸ zfNat_mem_omega (a + 1), fun m hm => ?_⟩
        by_cases hEq : m = m₀
        · exact hEq ▸ ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_of_mem _ ((isOrdinal_omega.mem hm₀W).isTransitive _ hgt
            (hN₁B m (ZFSet.mem_sdiff.mpr ⟨hm, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)))
  exact hAux k s e hsM hsSub heM heBij

/-- Extend `t ∈ finSeqs ω` using `f ∈ omegaFunsIn N` so that `n ∈ dom t'`. -/
private theorem b3_extend_finSeq_by_fun {N : Set ZFSet.{u}} [TransitiveModel N]
    {t f n : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega) (hf : f ∈ omegaFunsIn N)
    (hn : n ∈ ZFSet.omega) :
    ∃ t' ∈ finSeqs ZFSet.omega, t ⊆ t' ∧ n ∈ dom t' ∧
      ∀ i ∈ dom t', i ∉ dom t → ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
        ZFSet.pair i y₁ ∈ f → ZFSet.pair i y₂ ∈ t' → y₁ ⊆ y₂ := by
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  obtain ⟨k, hkW, htFunc⟩ := mem_finSeqs.mp ht
  have hDomT : dom t = k := dom_eq_of_isFunc htFunc
  by_cases hnk : n ∈ k
  · exact ⟨t, ht, fun _ h => h, hDomT.symm ▸ hnk, fun _ hi hni => (hni hi).elim⟩
  · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hf
    have htM : t ∈ N := TransitiveModel.trans (finSeqs_mem_of_mem hW) ht
    obtain ⟨nNat, rfl⟩ := mem_omega_iff.mp hn
    let k' := zfNat (nNat + 1)
    have hk'W : k' ∈ ZFSet.omega := zfNat_mem_omega _
    have hk'M : k' ∈ N := TransitiveModel.trans hW hk'W
    have hkM : k ∈ N := TransitiveModel.trans hW hkW
    have hkSub : k ⊆ k' := fun i hi => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hkW)
        (isOrdinal_omega.mem hn) with hlt | rfl | hgt
      · exact ZFSet.mem_insert_of_mem _ ((isOrdinal_omega.mem hn).isTransitive _ hlt hi)
      · exact ZFSet.mem_insert_of_mem _ hi
      · exact (hnk hgt).elim
    let t' := ZFSet.sep (fun z => ∃ i ∈ k', ∃ y ∈ ZFSet.omega, z = ZFSet.pair i y ∧
        ((i ∈ k ∧ ZFSet.pair i y ∈ t) ∨ (i ∉ k ∧ ZFSet.pair i y ∈ f))) (ZFSet.prod k' ZFSet.omega)
    have ht'Func : ZFSet.IsFunc k' ZFSet.omega t' := ⟨ZFSet.sep_subset, fun i hi => by
      by_cases hik : i ∈ k
      · obtain ⟨y, hiy, _⟩ := htFunc.2 i hik
        have hyW := (ZFSet.pair_mem_prod.mp (htFunc.1 hiy)).2
        refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hyW⟩, i, hi, y, hyW, rfl,
          Or.inl ⟨hik, hiy⟩⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, ⟨_, hiy'⟩ | ⟨hni, _⟩⟩ := ZFSet.mem_sep.mp hy'
        · obtain ⟨rfl,
            rfl⟩ := ZFSet.pair_inj.mp hp; exact (isFunction_of_isFunc htFunc).2 i y' y hiy' hiy
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hni hik).elim
      · have hiW := isOrdinal_omega.isTransitive _ hk'W hi
        obtain ⟨y, hiy, _⟩ := hfFunc.2 i hiW
        have hyW := (ZFSet.pair_mem_prod.mp (hfFunc.1 hiy)).2
        refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hyW⟩, i, hi, y, hyW, rfl,
          Or.inr ⟨hik, hiy⟩⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, ⟨hik', _⟩ | ⟨_, hiy'⟩⟩ := ZFSet.mem_sep.mp hy'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hik hik').elim
        · obtain ⟨rfl,
            rfl⟩ := ZFSet.pair_inj.mp hp; exact (isFunction_of_isFunc hfFunc).2 i y' y hiy' hiy⟩
    refine ⟨t', mem_finSeqs.mpr ⟨k', hk'W, ht'Func⟩, fun z hz => ?_,
      (dom_eq_of_isFunc ht'Func).symm ▸ ZFSet.mem_insert _ _, fun i _ hni y₁ _ y₂ _ h1 h2 => ?_⟩
    · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (htFunc.1 hz)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hkSub hi, hy⟩, i, hkSub hi, y, hy, rfl,
        Or.inl ⟨hi, hz⟩⟩
    · obtain ⟨_, _, _, _, _, hp, ⟨hik, _⟩ | ⟨_, hiy₂⟩⟩ := ZFSet.mem_sep.mp h2
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hni (hDomT.symm ▸ hik)).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rw [(isFunction_of_isFunc hfFunc).2 i y₁ y₂ h1 hiy₂]

/-- Order condition for the Model 7b stage forcing `M(U) × 𝔻` pulled back along `(eStems, ψ)`. -/
private def b3Stage7bOrderCond (N : Set ZFSet.{u}) [TransitiveModel N]
    (eStems U ψ ξ' ξ : ZFSet.{u}) : Prop :=
  let FinW := b3FinSubsetsIn N ZFSet.omega
  let FSW := finSeqs ZFSet.omega
  let F := omegaFunsIn N
  ∃ s ∈ FinW, ∃ t ∈ FSW, ∃ η ∈ aleph1In N,
    ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems ∧
    ∃ B ∈ U, ∃ f ∈ F, ZFSet.pair η (ZFSet.pair B f) ∈ ψ ∧
    ∃ s' ∈ FinW, ∃ t' ∈ FSW, ∃ η' ∈ aleph1In N,
      ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧
      ∃ B' ∈ U, ∃ f' ∈ F, ZFSet.pair η' (ZFSet.pair B' f') ∈ ψ ∧
      s ⊆ s' ∧ B' ⊆ B ∧ (∀ m ∈ s', m ∉ s → m ∈ B) ∧ t ⊆ t' ∧
      (∀ n ∈ ZFSet.omega, ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
        ZFSet.pair n y₁ ∈ f → ZFSet.pair n y₂ ∈ f' → y₁ ⊆ y₂) ∧
      (∀ n ∈ ZFSet.omega, n ∈ dom t' → n ∉ dom t →
        ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
        ZFSet.pair n y₁ ∈ f → ZFSet.pair n y₂ ∈ t' → y₁ ⊆ y₂)

/-- Helper for `b3_exists_stage7b_preorder_of_ch`: the pulled-back order `R` belongs to `N`. -/
private theorem b3_stage7b_preorder_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    {eStems U ψ : ZFSet.{u}} (heM : eStems ∈ N) (hUM : U ∈ N) (hψM : ψ ∈ N) :
    ZFSet.sep (fun pr => ∃ ξ' ∈ aleph1In N, ∃ ξ ∈ aleph1In N, pr = ZFSet.pair ξ' ξ ∧
      b3Stage7bOrderCond N eStems U ψ ξ' ξ) (ZFSet.prod (aleph1In N) (aleph1In N)) ∈ N := by
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have h1M : aleph1In N ∈ N := aleph1In_mem
  let FinW := b3FinSubsetsIn N ZFSet.omega
  let FSW := finSeqs ZFSet.omega
  let S := ZFSet.prod FinW FSW
  have hFinWM : FinW ∈ N := b3FinSubsetsIn_mem hW
  have hFSWM : FSW ∈ N := finSeqs_mem_of_mem hW
  have hSM : S ∈ N := TransitiveModel.prod_mem hFinWM hFSWM
  let F := omegaFunsIn N
  have hFM : F ∈ N := TransitiveModel.funsIn_mem hW hW
  have hInner : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- 0=f',1=B',2=Bf',3=t',4=s',5=η',6=st',7=stη',8=f,9=B,10=Bf,11=t,12=s,
      -- 13=η,14=st,15=stη,16=ξ,17=ξ',18=pr,19=ω₁,...,26=ω
      (∀ m ∈ ρ 12, m ∈ ρ 4) ∧ (∀ m ∈ ρ 1, m ∈ ρ 9) ∧ (∀ m ∈ ρ 4, m ∉ ρ 12 → m ∈ ρ 9) ∧ (∀ z ∈ ρ 11,
        z ∈ ρ 3) ∧
      (∀ n ∈ ρ 26, ∀ y₁ ∈ ρ 26, ∀ y₂ ∈ ρ 26,
        ZFSet.pair n y₁ ∈ ρ 8 → ZFSet.pair n y₂ ∈ ρ 0 → ∀ k ∈ y₁, k ∈ y₂) ∧
      (∀ n ∈ ρ 26, n ∈ dom (ρ 3) → n ∉ dom (ρ 11) → ∀ y₁ ∈ ρ 26, ∀ y₂ ∈ ρ 26,
        ZFSet.pair n y₁ ∈ ρ 8 → ZFSet.pair n y₂ ∈ ρ 3 → ∀ k ∈ y₁, k ∈ y₂)) :=
    (PureDelta0.ball 12 (PureDelta0.mem 0 5)).and
    ((PureDelta0.ball 1 (PureDelta0.mem 0 10)).and
    ((PureDelta0.ball 4 ((PureDelta0.mem 0 13).not.imp (PureDelta0.mem 0 10))).and
    ((PureDelta0.ball 11 (PureDelta0.mem 0 4)).and
    ((PureDelta0.ball 26 (PureDelta0.ball 27 (PureDelta0.ball 28
        ((PureDelta0.pair_mem 2 1 11).imp
          ((PureDelta0.pair_mem 2 0 3).imp
            (PureDelta0.ball 1 (PureDelta0.mem 0 1))))))).and
     (PureDelta0.ball 26 ((PureDelta0.mem_dom 0 4).imp
        ((PureDelta0.mem_dom 0 12).not.imp
          (PureDelta0.ball 27 (PureDelta0.ball 28
            ((PureDelta0.pair_mem 2 1 11).imp
              ((PureDelta0.pair_mem 2 0 6).imp
                (PureDelta0.ball 1 (PureDelta0.mem 0 1)))))))))))))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- 0=pr, 1=ω₁, 2=FinW, 3=FSW, 4=eStems, 5=U, 6=F, 7=ψ, 8=ω, 9=S×ω₁, 10=S, 11=U×F
      ∃ ξ' ∈ ρ 1, ∃ ξ ∈ ρ 1, ρ 0 = ZFSet.pair ξ' ξ ∧
      ∃ stη ∈ ρ 9, ZFSet.pair ξ stη ∈ ρ 4 ∧ ∃ st ∈ ρ 10, ∃ η ∈ ρ 1, stη = ZFSet.pair st η ∧
      ∃ s ∈ ρ 2, ∃ t ∈ ρ 3, st = ZFSet.pair s t ∧
      ∃ Bf ∈ ρ 11, ZFSet.pair η Bf ∈ ρ 7 ∧ ∃ B ∈ ρ 5, ∃ f ∈ ρ 6, Bf = ZFSet.pair B f ∧
      ∃ stη' ∈ ρ 9, ZFSet.pair ξ' stη' ∈ ρ 4 ∧ ∃ st' ∈ ρ 10, ∃ η' ∈ ρ 1, stη' = ZFSet.pair st' η' ∧
      ∃ s' ∈ ρ 2, ∃ t' ∈ ρ 3, st' = ZFSet.pair s' t' ∧
      ∃ Bf' ∈ ρ 11, ZFSet.pair η' Bf' ∈ ρ 7 ∧ ∃ B' ∈ ρ 5, ∃ f' ∈ ρ 6, Bf' = ZFSet.pair B' f' ∧
      (∀ m ∈ s, m ∈ s') ∧ (∀ m ∈ B', m ∈ B) ∧ (∀ m ∈ s', m ∉ s → m ∈ B) ∧ (∀ z ∈ t, z ∈ t') ∧
      (∀ n ∈ ρ 8, ∀ y₁ ∈ ρ 8, ∀ y₂ ∈ ρ 8, ZFSet.pair n y₁ ∈ f → ZFSet.pair n y₂ ∈ f' → ∀ k ∈ y₁,
        k ∈ y₂) ∧
      (∀ n ∈ ρ 8, n ∈ dom t' → n ∉ dom t → ∀ y₁ ∈ ρ 8, ∀ y₂ ∈ ρ 8,
        ZFSet.pair n y₁ ∈ f → ZFSet.pair n y₂ ∈ t' → ∀ k ∈ y₁, k ∈ y₂)) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 11 ((PureDelta0.pair_mem 1 0 7).and
        (PureDelta0.bex 13 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 1 0 3).and
            (PureDelta0.bex 18 ((PureDelta0.pair_mem 3 0 15).and
              (PureDelta0.bex 13 (PureDelta0.bex 15 ((PureDelta0.isPair 1 0 2).and
                (PureDelta0.bex 19 ((PureDelta0.pair_mem 10 0 15).and
                  (PureDelta0.bex 21 (PureDelta0.bex 13 ((PureDelta0.isPair 1 0 2).and
                    (PureDelta0.bex 15 (PureDelta0.bex 17 ((PureDelta0.isPair 1 0 3).and
                      (PureDelta0.bex 26 ((PureDelta0.pair_mem 3 0 23).and
                        (PureDelta0.bex 21 (PureDelta0.bex 23
                          ((PureDelta0.isPair 1 0 2).and hInner))))))))))))))))))))))))))))
  have hD1 := hRaw.toDefinable1 (M := N)
    [aleph1In N, FinW, FSW, eStems, U, F, ψ, ZFSet.omega,
     ZFSet.prod S (aleph1In N), S, ZFSet.prod U F] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact h1M
      · exact hFinWM
      · exact hFSWM
      · exact heM
      · exact hUM
      · exact hFM
      · exact hψM
      · exact hW
      · exact TransitiveModel.prod_mem hSM h1M
      · exact hSM
      · exact TransitiveModel.prod_mem hUM hFM)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · rintro ⟨ξ', hξ', ξ, hξ, hp, stη, hstη, hξstη, st, _, η, hη, rfl, s, hs, t, ht, rfl,
        Bf, _, hηBf, B, hB, f, hf, rfl, stη', _, hξ'stη', st', _, η', hη', rfl, s', hs', t', ht',
          rfl,
        Bf', _, hη'Bf', B', hB', f', hf', rfl, h⟩
      exact ⟨ξ', hξ', ξ, hξ, hp, s, hs, t, ht, η, hη, hξstη, B, hB, f, hf, hηBf,
        s', hs', t', ht', η', hη', hξ'stη', B', hB', f', hf', hη'Bf', h⟩
    · rintro ⟨ξ', hξ', ξ, hξ, hp, s, hs, t, ht, η, hη, hξstη, B, hB, f, hf, hηBf,
        s', hs', t', ht', η', hη', hξ'stη', B', hB', f', hf', hη'Bf', h⟩
      exact ⟨ξ', hξ', ξ, hξ, hp, ZFSet.pair (ZFSet.pair s t) η,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, hη⟩, hξstη,
        ZFSet.pair s t, ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, η, hη, rfl, s, hs, t, ht, rfl,
        ZFSet.pair B f, ZFSet.pair_mem_prod.mpr ⟨hB, hf⟩, hηBf, B, hB, f, hf, rfl,
        ZFSet.pair (ZFSet.pair s' t') η', ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs',
          ht'⟩, hη'⟩,
        hξ'stη', ZFSet.pair s' t', ZFSet.pair_mem_prod.mpr ⟨hs', ht'⟩, η', hη', rfl, s', hs', t',
          ht', rfl,
        ZFSet.pair B' f', ZFSet.pair_mem_prod.mpr ⟨hB', hf'⟩, hη'Bf', B', hB', f', hf', rfl, h⟩)
    (TransitiveModel.prod_mem h1M h1M)

/-- Helper for `b3_exists_stage7b_preorder_of_ch`: verify clauses (1)–(4) for the pulled-back order
`R`. -/
private theorem b3_stage7b_preorder_clauses14 {N : Set ZFSet.{u}} [TransitiveModel N]
    {eStems U ψ R : ZFSet.{u}}
    (hUPW : U ⊆ TransitiveModel.powersetIn N ZFSet.omega)
    (hWU : ZFSet.omega ∈ U)
    (hUInf : ∀ A ∈ U, ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ m ∈ A)
    (hUInter : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U)
    (heStemsSurj : IsSurjection (aleph1In N)
      (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn N ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In N)) eStems)
    (heStems0 : apply eStems ∅ = ZFSet.pair (ZFSet.pair ∅ ∅) ∅)
    (hψSurj : IsSurjection (aleph1In N) (ZFSet.prod U (omegaFunsIn N)) ψ)
    (hψ0 : apply ψ ∅ = ZFSet.pair ZFSet.omega (ZFSet.prod ZFSet.omega ({∅} : ZFSet.{u})))
    (hMemR : ∀ {ξ' ξ}, ξ' ∈ aleph1In N → ξ ∈ aleph1In N →
      (ZFSet.pair ξ' ξ ∈ R ↔ b3Stage7bOrderCond N eStems U ψ ξ' ξ)) :
    let FinW := b3FinSubsetsIn N ZFSet.omega
    let FSW := finSeqs ZFSet.omega
    (∀ ξ ∈ aleph1In N, ZFSet.pair ξ ξ ∈ R) ∧
    (∀ ξ₁ ∈ aleph1In N, ∀ ξ₂ ∈ aleph1In N, ∀ ξ₃ ∈ aleph1In N,
      ZFSet.pair ξ₁ ξ₂ ∈ R → ZFSet.pair ξ₂ ξ₃ ∈ R → ZFSet.pair ξ₁ ξ₃ ∈ R) ∧
    (∀ ξ ∈ aleph1In N, ZFSet.pair ξ ∅ ∈ R) ∧
    (∀ st ∈ ZFSet.prod FinW FSW, ∀ ξ₁ ∈ aleph1In N, ∀ ξ₂ ∈ aleph1In N,
      (∃ η₁ ∈ aleph1In N, ZFSet.pair ξ₁ (ZFSet.pair st η₁) ∈ eStems) →
      (∃ η₂ ∈ aleph1In N, ZFSet.pair ξ₂ (ZFSet.pair st η₂) ∈ eStems) →
      ∃ ξ₃ ∈ aleph1In N, (∃ η₃ ∈ aleph1In N, ZFSet.pair ξ₃ (ZFSet.pair st η₃) ∈ eStems) ∧
        ZFSet.pair ξ₃ ξ₁ ∈ R ∧ ZFSet.pair ξ₃ ξ₂ ∈ R) ∧
    (∀ ξ' ∈ aleph1In N, ∀ ξ ∈ aleph1In N, ZFSet.pair ξ' ξ ∈ R →
      ∀ s ∈ FinW, ∀ t ∈ FSW, ∀ η ∈ aleph1In N,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems →
      ∀ s' ∈ FinW, ∀ t' ∈ FSW, ∀ η' ∈ aleph1In N,
        ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems →
      s ⊆ s' ∧ t ⊆ t') ∧
    (∀ n ∈ ZFSet.omega, ∀ ξ ∈ aleph1In N, ∃ ξ' ∈ aleph1In N, ZFSet.pair ξ' ξ ∈ R ∧
      ∃ s' ∈ FinW, ∃ t' ∈ FSW, ∃ η' ∈ aleph1In N,
        ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧ ∃ m ∈ s', n ∈ m) := by
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have h1M : aleph1In N ∈ N := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  let FinW := b3FinSubsetsIn N ZFSet.omega
  let FSW := finSeqs ZFSet.omega
  let F := omegaFunsIn N
  have hDec : ∀ ξ ∈ aleph1In N,
      ∃ s ∈ FinW, ∃ t ∈ FSW, ∃ η ∈ aleph1In N,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems ∧
        ∃ B ∈ U, ∃ f ∈ F, ZFSet.pair η (ZFSet.pair B f) ∈ ψ := fun ξ hξ => by
    obtain ⟨stη, hξe, _⟩ := heStemsSurj.1.2 ξ hξ
    obtain ⟨st, hst, η, hη,
      hEq1⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (heStemsSurj.1.1 hξe)).2
    obtain ⟨s, hs, t, ht, hEq2⟩ := ZFSet.mem_prod.mp hst; subst hEq1; subst hEq2
    obtain ⟨Bf, hηψ, _⟩ := hψSurj.1.2 η hη
    obtain ⟨B, hBU, f, hfF, hEq3⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hψSurj.1.1 hηψ)).2
    subst hEq3; exact ⟨s, hs, t, ht, η, hη, hξe, B, hBU, f, hfF, hηψ⟩
  have hEnc : ∀ {s t B f}, s ∈ FinW → t ∈ FSW → B ∈ U → f ∈ F →
      ∃ ξ ∈ aleph1In N, ∃ η ∈ aleph1In N,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems ∧
          ZFSet.pair η (ZFSet.pair B f) ∈ ψ := by
    intro s t B f hs ht hBU hfF
    obtain ⟨η, hη, hηψ⟩ := hψSurj.2 (ZFSet.pair B f) (ZFSet.pair_mem_prod.mpr ⟨hBU, hfF⟩)
    obtain ⟨ξ, hξ, hξe⟩ := heStemsSurj.2 (ZFSet.pair (ZFSet.pair s t) η)
      (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, hη⟩)
    exact ⟨ξ, hξ, η, hη, hξe, hηψ⟩
  have hUniqE := (isFunction_of_isFunc heStemsSurj.1).2
  have hUniqΨ := (isFunction_of_isFunc hψSurj.1).2
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- Reflexive
    intro ξ hξ
    obtain ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ⟩ := hDec ξ hξ
    exact (hMemR hξ hξ).mpr ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ,
      s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ, fun _ h => h, fun _ h => h,
      fun _ h1 h2 => (h2 h1).elim, fun _ h => h, fun n _ y₁ _ y₂ _ h1 h2 => by
        rw [(isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp hf).2).2 n y₁ y₂ h1 h2],
      fun _ _ h1 h2 => (h2 h1).elim⟩
  · -- Transitive
    intro ξ₁ hξ₁ ξ₂ hξ₂ ξ₃ hξ₃ h12 h23
    obtain ⟨s₂, hs₂, t₂, ht₂, η₂, hη₂, h2e, B₂, hB₂, f₂, hf₂, h2ψ,
      s₁, hs₁, t₁, ht₁, η₁, hη₁, h1e, B₁, hB₁, f₁, hf₁, h1ψ,
      hs21, hB12, hm12, ht21, hf21, hdt12⟩ := (hMemR hξ₁ hξ₂).mp h12
    obtain ⟨s₃, hs₃, t₃, ht₃, η₃, hη₃, h3e, B₃, hB₃, f₃, hf₃, h3ψ,
      s₂', _, t₂', _, η₂', _, h2e', B₂', _, f₂', _, h2ψ',
      hs32, hB23, hm23, ht32, hf32, hdt23⟩ := (hMemR hξ₂ hξ₃).mp h23
    have hE2 := ZFSet.pair_inj.mp (hUniqE ξ₂ _ _ h2e h2e')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2.1; rcases hE2.2 with rfl
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hUniqΨ η₂ _ _ h2ψ h2ψ')
    have ht₁Fn := (mem_finSeqs.mp ht₁).choose_spec.2
    refine (hMemR hξ₁ hξ₃).mpr ⟨s₃, hs₃, t₃, ht₃, η₃, hη₃, h3e, B₃, hB₃, f₃, hf₃, h3ψ,
      s₁, hs₁, t₁, ht₁, η₁, hη₁, h1e, B₁, hB₁, f₁, hf₁, h1ψ,
      fun x hx => hs21 (hs32 hx), fun x hx => hB23 (hB12 hx), fun m hm1 hm3 => ?_,
      fun x hx => ht21 (ht32 hx), fun n hn y₃ hy₃ y₁ hy₁ hny₃ hny₁ => ?_,
      fun n hn hnd1 hnd3 y₃ hy₃ y₁ hy₁ hny₃ hny₁ => ?_⟩
    · by_cases hm2 : m ∈ s₂
      · exact hm23 m hm2 hm3
      · exact hB23 (hm12 m hm1 hm2)
    · have hf₂F := ((TransitiveModel.mem_funsIn hW hW).mp hf₂).2
      obtain ⟨y₂, hny₂, _⟩ := hf₂F.2 n hn; have hy₂ := (ZFSet.pair_mem_prod.mp (hf₂F.1 hny₂)).2
      exact fun k hk => hf21 n hn y₂ hy₂ y₁ hy₁ hny₂ hny₁ (hf32 n hn y₃ hy₃ y₂ hy₂ hny₃ hny₂ hk)
    · by_cases hnd2 : n ∈ dom t₂
      · obtain ⟨y₂, hny₂⟩ := mem_dom.mp hnd2
        have hEq : y₁ = y₂ := (isFunction_of_isFunc ht₁Fn).2 n y₁ y₂ hny₁ (ht21 hny₂)
        exact hEq ▸ hdt23 n hn hnd2 hnd3 y₃ hy₃ y₂ ((ZFSet.pair_mem_prod.mp (ht₁Fn.1
          (ht21 hny₂))).2) hny₃ hny₂
      · have hf₂F := ((TransitiveModel.mem_funsIn hW hW).mp hf₂).2
        obtain ⟨y₂, hny₂, _⟩ := hf₂F.2 n hn; have hy₂ := (ZFSet.pair_mem_prod.mp (hf₂F.1 hny₂)).2
        exact fun k hk =>
          hdt12 n hn hnd1 hnd2 y₂ hy₂ y₁ hy₁ hny₂ hny₁ (hf32 n hn y₃ hy₃ y₂ hy₂ hny₃ hny₂ hk)
  · -- Top `∅`
    intro ξ hξ
    obtain ⟨s', hs', t', ht', η', hη', hξ'e, B', hB', f', hf', hη'ψ⟩ := hDec ξ hξ
    have h0e : ZFSet.pair ∅ (ZFSet.pair (ZFSet.pair ∅ ∅) ∅) ∈ eStems :=
      heStems0 ▸ pair_apply_mem (isFunction_of_isFunc heStemsSurj.1)
        ((dom_eq_of_isFunc heStemsSurj.1).symm ▸ h01)
    have h0ψ : ZFSet.pair ∅ (ZFSet.pair ZFSet.omega (ZFSet.prod ZFSet.omega {∅})) ∈ ψ :=
      hψ0 ▸ pair_apply_mem (isFunction_of_isFunc hψSurj.1) ((dom_eq_of_isFunc hψSurj.1).symm ▸ h01)
    have h0FinW : (∅ : ZFSet.{u}) ∈ FinW := (mem_b3FinSubsetsIn hW).mpr
      ⟨TransitiveModel.empty_mem N, fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩
    have h0FSW : (∅ : ZFSet.{u}) ∈ FSW := mem_finSeqs.mpr
      ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h =>
        (ZFSet.notMem_empty _ h).elim⟩
    have hf0F : ZFSet.prod ZFSet.omega ({∅} : ZFSet.{u}) ∈ F :=
      (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hψSurj.1.1 h0ψ)).2).2
    refine (hMemR hξ h01).mpr ⟨∅, h0FinW, ∅, h0FSW, ∅, h01, h0e, ZFSet.omega, hWU,
      ZFSet.prod ZFSet.omega {∅}, hf0F, h0ψ, s', hs', t', ht', η', hη', hξ'e, B', hB', f', hf',
        hη'ψ,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
        ((TransitiveModel.mem_powersetIn hW).mp (hUPW hB')).2,
      fun m hm _ => ((mem_b3FinSubsetsIn hW).mp hs').2.1 hm, fun _ h =>
        (ZFSet.notMem_empty _ h).elim,
      fun _ _ y₁ _ _ _ h1 _ => by
        rw [ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h1).2]; exact fun _ h =>
          (ZFSet.notMem_empty _ h).elim,
      fun _ _ _ _ y₁ _ _ _ h1 _ => by
        rw [ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h1).2]; exact fun _ h =>
          (ZFSet.notMem_empty _ h).elim⟩
  · -- (2) Pairwise directed on each stem fibre `C_{s,t}`
    intro st hst ξ₁ hξ₁ ξ₂ hξ₂ ⟨η₁, hη₁, h1e⟩ ⟨η₂, hη₂, h2e⟩
    obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp hst
    obtain ⟨Bf₁, h1ψ, _⟩ := hψSurj.1.2 η₁ hη₁
    obtain ⟨B₁, hB₁, f₁, hf₁,
      hE1⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hψSurj.1.1 h1ψ)).2; subst hE1
    obtain ⟨Bf₂, h2ψ, _⟩ := hψSurj.1.2 η₂ hη₂
    obtain ⟨B₂, hB₂, f₂, hf₂,
      hE2⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hψSurj.1.1 h2ψ)).2; subst hE2
    obtain ⟨f₃, hf₃, hf₃Max⟩ := b3_omegaFunsIn_max hf₁ hf₂
    obtain ⟨ξ₃, hξ₃, η₃, hη₃, h3e, h3ψ⟩ := hEnc hs ht (hUInter B₁ hB₁ B₂ hB₂) hf₃
    have hF1F := ((TransitiveModel.mem_funsIn hW hW).mp hf₁).2
    have hF2F := ((TransitiveModel.mem_funsIn hW hW).mp hf₂).2
    refine ⟨ξ₃, hξ₃, ⟨η₃, hη₃, h3e⟩,
      (hMemR hξ₃ hξ₁).mpr ⟨s, hs, t, ht, η₁, hη₁, h1e, B₁, hB₁, f₁, hf₁, h1ψ,
        s, hs, t, ht, η₃, hη₃, h3e, B₁ ∩ B₂, hUInter B₁ hB₁ B₂ hB₂, f₃, hf₃, h3ψ,
        fun _ h => h, fun _ h => (ZFSet.mem_inter.mp h).1, fun _ h1 h2 => (h2 h1).elim, fun _ h =>
          h,
        fun n hn y₁ hy₁ y₃ hy₃ hny₁ hny₃ => by
          obtain ⟨y₂, hny₂, _⟩ := hF2F.2 n hn
          exact (hf₃Max n hn y₁ hy₁ y₂ (ZFSet.pair_mem_prod.mp
            (hF2F.1 hny₂)).2 y₃ hy₃ hny₁ hny₂ hny₃).1,
        fun _ _ h1 h2 => (h2 h1).elim⟩,
      (hMemR hξ₃ hξ₂).mpr ⟨s, hs, t, ht, η₂, hη₂, h2e, B₂, hB₂, f₂, hf₂, h2ψ,
        s, hs, t, ht, η₃, hη₃, h3e, B₁ ∩ B₂, hUInter B₁ hB₁ B₂ hB₂, f₃, hf₃, h3ψ,
        fun _ h => h, fun _ h => (ZFSet.mem_inter.mp h).2, fun _ h1 h2 => (h2 h1).elim, fun _ h =>
          h,
        fun n hn y₂ hy₂ y₃ hy₃ hny₂ hny₃ => by
          obtain ⟨y₁, hny₁, _⟩ := hF1F.2 n hn
          exact (hf₃Max n hn y₁ (ZFSet.pair_mem_prod.mp
            (hF1F.1 hny₁)).2 y₂ hy₂ y₃ hy₃ hny₁ hny₂ hny₃).2,
        fun _ _ h1 h2 => (h2 h1).elim⟩⟩
  · -- (3) Stem monotonicity
    intro ξ' hξ' ξ hξ hR s _ t _ η _ hξe s' _ t' _ η' _ hξ'e
    obtain ⟨s₀, _, t₀, _, η₀, _, h0e, _, _, _, _, _, s₀', _, t₀', _, η₀', _, h0e',
      _, _, _, _, _, hsSub, _, _, htSub, _, _⟩ := (hMemR hξ' hξ).mp hR
    obtain ⟨h1, _⟩ := ZFSet.pair_inj.mp (hUniqE ξ _ _ hξe h0e)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨h2, _⟩ := ZFSet.pair_inj.mp (hUniqE ξ' _ _ hξ'e h0e')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hsSub, htSub⟩
  · -- (4) Mathias-Prikry real `x` is infinite
    intro n hn ξ hξ
    obtain ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ⟩ := hDec ξ hξ
    obtain ⟨m, hmW, hnm, hmB⟩ := hUInf B hB n hn
    obtain ⟨hsM, hsW, hsFin⟩ := (mem_b3FinSubsetsIn hW).mp hs
    have hs'In : insert m s ∈ FinW := (mem_b3FinSubsetsIn hW).mpr
      ⟨TransitiveModel.insert_mem (TransitiveModel.trans hW hmW) hsM,
       fun x hx => (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hmW) (fun h => hsW h),
       isFiniteIn_insert (TransitiveModel.trans hW hmW) hsM hsFin⟩
    obtain ⟨ξ', hξ', η', hη', hξ'e, hη'ψ⟩ := hEnc hs'In ht hB hf
    refine ⟨ξ', hξ', (hMemR hξ' hξ).mpr ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ,
      insert m s, hs'In, t, ht, η', hη', hξ'e, B, hB, f, hf, hη'ψ,
      fun _ h => ZFSet.mem_insert_of_mem _ h, fun _ h => h,
      fun x hx hns => (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hmB) (fun h => (hns h).elim),
      fun _ h => h, fun k _ y₁ _ y₂ _ h1 h2 => by
        rw [(isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp hf).2).2 k y₁ y₂ h1 h2],
      fun _ _ h1 h2 => (h2 h1).elim⟩,
      insert m s, hs'In, t, ht, η', hη', hξ'e, m, ZFSet.mem_insert _ _, hnm⟩

/-- Under `CHIn N`, given a surjection `eStems : ω₁^N → (FinSub(ω) × finSeqs ω) × ω₁^N` with
`apply eStems ∅ = ((∅, ∅), ∅)`, there exists a preorder `R ∈ N` on `ω₁^N` satisfying
`b3Stage7bProps N (aleph1In N) (b3FinSubsetsIn N ZFSet.omega) eStems R`. -/
private theorem b3_exists_stage7b_preorder_of_ch {N : Set ZFSet.{u}} [TransitiveModel N]
    (hCH : CHIn N) {eStems : ZFSet.{u}} (heStemsM : eStems ∈ N)
    (heStemsSurj : IsSurjection (aleph1In N)
      (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn N ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In N)) eStems)
    (heStems0 : apply eStems ∅ = ZFSet.pair (ZFSet.pair ∅ ∅) ∅) :
    ∃ R ∈ N, b3Stage7bProps N (aleph1In N) (b3FinSubsetsIn N ZFSet.omega) eStems R := by
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have h1M : aleph1In N ∈ N := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  let FinW := b3FinSubsetsIn N ZFSet.omega
  let FSW := finSeqs ZFSet.omega
  let S := ZFSet.prod FinW FSW
  have hFinWM : FinW ∈ N := b3FinSubsetsIn_mem hW
  have hFSWM : FSW ∈ N := finSeqs_mem_of_mem hW
  have hSM : S ∈ N := TransitiveModel.prod_mem hFinWM hFSWM
  obtain ⟨U, hUM, hUPW, hWU, hUInf, hUInter, hUDich⟩ := b3_exists_nonprincipal_ultrafilter_of_ch hCH
  obtain ⟨ψ, hψM, hψSurj, hψ0⟩ := b3_exists_surj_aleph1_uf_funs hCH hUM hUPW hWU
  let F := omegaFunsIn N
  have hFM : F ∈ N := TransitiveModel.funsIn_mem hW hW
  -- Define `R ⊆ ω₁ × ω₁` by pulling back the `M(U) × 𝔻` order along `(eStems, ψ)`!
  let Cond (ξ' ξ : ZFSet.{u}) : Prop := b3Stage7bOrderCond N eStems U ψ ξ' ξ
  let R := ZFSet.sep (fun pr => ∃ ξ' ∈ aleph1In N, ∃ ξ ∈ aleph1In N, pr = ZFSet.pair ξ' ξ ∧
    Cond ξ' ξ)
    (ZFSet.prod (aleph1In N) (aleph1In N))
  have hRM : R ∈ N := b3_stage7b_preorder_mem heStemsM hUM hψM
  -- Helper: decode any `ξ ∈ ω₁^N` uniquely into `(s, t, η, B, f)`!
  have hDec : ∀ ξ ∈ aleph1In N,
      ∃ s ∈ FinW, ∃ t ∈ FSW, ∃ η ∈ aleph1In N,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems ∧
      ∃ B ∈ U, ∃ f ∈ F, ZFSet.pair η (ZFSet.pair B f) ∈ ψ := fun ξ hξ => by
    obtain ⟨stη, hξstη, _⟩ := heStemsSurj.1.2 ξ hξ
    obtain ⟨st, hst, η, hη,
      hE1⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (heStemsSurj.1.1 hξstη)).2
    obtain ⟨s, hs, t, ht, hE2⟩ := ZFSet.mem_prod.mp hst
    subst hE1; subst hE2
    obtain ⟨Bf, hηBf, _⟩ := hψSurj.1.2 η hη
    obtain ⟨B, hB, f, hf, hE3⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hψSurj.1.1 hηBf)).2
    subst hE3
    exact ⟨s, hs, t, ht, η, hη, hξstη, B, hB, f, hf, hηBf⟩
  have hMemR : ∀ {ξ' ξ}, ξ' ∈ aleph1In N → ξ ∈ aleph1In N → (ZFSet.pair ξ' ξ ∈ R ↔ Cond ξ' ξ) :=
    fun {ξ' ξ} hξ' hξ => ⟨fun h => by
      obtain ⟨_, _, _, _, _, hp, hC⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hC,
     fun hC => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ', hξ⟩, ξ', hξ', ξ, hξ, rfl, hC⟩⟩
  have hEnc : ∀ {s t B f}, s ∈ FinW → t ∈ FSW → B ∈ U → f ∈ F →
      ∃ ξ ∈ aleph1In N, ∃ η ∈ aleph1In N,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems ∧ ZFSet.pair η (ZFSet.pair B f) ∈ ψ :=
    fun {s t B f} hs ht hB hf => by
      obtain ⟨η, hη1, hηBf⟩ := hψSurj.2 (ZFSet.pair B f) (ZFSet.pair_mem_prod.mpr ⟨hB, hf⟩)
      obtain ⟨ξ, hξ1, hξstη⟩ := heStemsSurj.2 (ZFSet.pair (ZFSet.pair s t) η)
        (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, hη1⟩)
      exact ⟨ξ, hξ1, η, hη1, hξstη, hηBf⟩
  have hUniqE := (isFunction_of_isFunc heStemsSurj.1).2
  have hUniqΨ := (isFunction_of_isFunc hψSurj.1).2
  obtain ⟨hc1a, hc1b, hc1c, hc2, hc3, hc4⟩ :=
    b3_stage7b_preorder_clauses14 hUPW hWU hUInf hUInter heStemsSurj heStems0 hψSurj hψ0 hMemR
  refine ⟨R, hRM, ZFSet.sep_subset, hc1a, hc1b, hc1c, hc2, hc3, hc4, ?_, ?_, ?_⟩
  · -- (5) Mathias-Prikry real `x` is not split by any `A ∈ 𝒫^N(ω)`
    intro A hAM hASub ξ hξ
    obtain ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ⟩ := hDec ξ hξ
    obtain ⟨N₀, hN₀W, hsBound⟩ := b3_finSubset_omega_bounded hs
    have hAPW : A ∈ TransitiveModel.powersetIn N ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr ⟨hAM, hASub⟩
    rcases hUDich A hAPW with hAU | hCompU
    · obtain ⟨ξ', hξ', η', hη', hξ'e, hη'ψ⟩ := hEnc hs ht (hUInter B hB A hAU) hf
      refine ⟨ξ', hξ', (hMemR hξ' hξ).mpr ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ,
        s, hs, t, ht, η', hη', hξ'e, B ∩ A, hUInter B hB A hAU, f, hf, hη'ψ,
        fun _ h => h, fun _ h => (ZFSet.mem_inter.mp h).1, fun _ h1 h2 => (h2 h1).elim, fun _ h =>
          h,
        fun k _ y₁ _ y₂ _ h1 h2 => by
          rw [(isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp hf).2).2 k y₁ y₂ h1 h2],
        fun _ _ h1 h2 => (h2 h1).elim⟩, N₀, hN₀W, Or.inl ?_⟩
      intro ξ'' hξ'' hR'' s'' _ t'' _ η'' _ hξ''e m hm'' hmNotN₀
      obtain ⟨s₀, _, t₀, _, η₀, _, h0e, B₀, _, _, _, h0ψ, s₀'', _, t₀'', _, _, _, h0e'',
        _, _, _, _, _, _, _, hmB₀, _, _, _⟩ := (hMemR hξ'' hξ').mp hR''
      obtain ⟨h1, hηEq⟩ := ZFSet.pair_inj.mp (hUniqE ξ' _ _ hξ'e h0e)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; subst hηEq
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hUniqΨ η' _ _ hη'ψ h0ψ)
      obtain ⟨h2, _⟩ := ZFSet.pair_inj.mp (hUniqE ξ'' _ _ hξ''e h0e'')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact (ZFSet.mem_inter.mp (hmB₀ m hm'' fun hms => hmNotN₀ (hsBound m hms))).2
    · obtain ⟨ξ', hξ', η', hη', hξ'e, hη'ψ⟩ := hEnc hs ht (hUInter B hB (ZFSet.omega \ A) hCompU) hf
      refine ⟨ξ', hξ', (hMemR hξ' hξ).mpr ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ,
        s, hs, t, ht, η', hη', hξ'e, B ∩ (ZFSet.omega \ A), hUInter B hB _ hCompU, f, hf, hη'ψ,
        fun _ h => h, fun _ h => (ZFSet.mem_inter.mp h).1, fun _ h1 h2 => (h2 h1).elim, fun _ h =>
          h,
        fun k _ y₁ _ y₂ _ h1 h2 => by
          rw [(isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp hf).2).2 k y₁ y₂ h1 h2],
        fun _ _ h1 h2 => (h2 h1).elim⟩, N₀, hN₀W, Or.inr ?_⟩
      intro ξ'' hξ'' hR'' s'' _ t'' _ η'' _ hξ''e m hm'' hmNotN₀
      obtain ⟨s₀, _, t₀, _, η₀, _, h0e, B₀, _, _, _, h0ψ, s₀'', _, t₀'', _, _, _, h0e'',
        _, _, _, _, _, _, _, hmB₀, _, _, _⟩ := (hMemR hξ'' hξ').mp hR''
      obtain ⟨h1, hηEq⟩ := ZFSet.pair_inj.mp (hUniqE ξ' _ _ hξ'e h0e)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; subst hηEq
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hUniqΨ η' _ _ hη'ψ h0ψ)
      obtain ⟨h2, _⟩ := ZFSet.pair_inj.mp (hUniqE ξ'' _ _ hξ''e h0e'')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp (hmB₀ m hm'' fun hms =>
        hmNotN₀ (hsBound m hms))).2).2
  · -- (6) Hechler real `d` is total
    intro n hn ξ hξ
    obtain ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ⟩ := hDec ξ hξ
    obtain ⟨t', ht', htt', hnt', hDomExt⟩ := b3_extend_finSeq_by_fun ht hf hn
    obtain ⟨ξ', hξ', η', hη', hξ'e, hη'ψ⟩ := hEnc hs ht' hB hf
    refine ⟨ξ', hξ', (hMemR hξ' hξ).mpr ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ,
      s, hs, t', ht', η', hη', hξ'e, B, hB, f, hf, hη'ψ,
      fun _ h => h, fun _ h => h, fun _ h1 h2 => (h2 h1).elim, htt',
      fun k _ y₁ _ y₂ _ h1 h2 => by
        rw [(isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp hf).2).2 k y₁ y₂ h1 h2],
      fun i _ hi1 hi2 => hDomExt i hi1 hi2⟩,
      s, hs, t', ht', η', hη', hξ'e, hnt'⟩
  · -- (7) Hechler real `d` dominates every `g ∈ omegaFunsIn N`
    intro g hgM hgFunc ξ hξ
    have hgIn : g ∈ F := (TransitiveModel.mem_funsIn hW hW).mpr ⟨hgM, hgFunc⟩
    obtain ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ⟩ := hDec ξ hξ
    obtain ⟨f', hf', hf'Max⟩ := b3_omegaFunsIn_max hf hgIn
    obtain ⟨N₀, hN₀W, htFn⟩ := mem_finSeqs.mp ht
    have hDomT : dom t = N₀ := dom_eq_of_isFunc htFn
    obtain ⟨ξ', hξ', η', hη', hξ'e, hη'ψ⟩ := hEnc hs ht hB hf'
    have hfFn := ((TransitiveModel.mem_funsIn hW hW).mp hf).2
    have hf'Fn := ((TransitiveModel.mem_funsIn hW hW).mp hf').2
    refine ⟨ξ', hξ', (hMemR hξ' hξ).mpr ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ,
      s, hs, t, ht, η', hη', hξ'e, B, hB, f', hf', hη'ψ,
      fun _ h => h, fun _ h => h, fun _ h1 h2 => (h2 h1).elim, fun _ h => h,
      fun n hn y₁ hy₁ y₃ hy₃ hny₁ hny₃ => by
        obtain ⟨y₂, hny₂, _⟩ := hgFunc.2 n hn
        exact (hf'Max n hn y₁ hy₁ y₂ (ZFSet.pair_mem_prod.mp
          (hgFunc.1 hny₂)).2 y₃ hy₃ hny₁ hny₂ hny₃).1,
      fun _ _ h1 h2 => (h2 h1).elim⟩, N₀, hN₀W, ?_⟩
    intro ξ'' hξ'' hR'' s'' _ t'' _ η'' _ hξ''e n hn hnNotN₀ y₁ hy₁ y₂ hy₂ hng hnt''
    obtain ⟨s₀, _, t₀, _, η₀, _, h0e, _, _, f₀, _, h0ψ, s₀'', _, t₀'', _, _, _, h0e'',
      _, _, _, _, _, _, _, _, _, _, hdt⟩ := (hMemR hξ'' hξ').mp hR''
    obtain ⟨h1, hηEq⟩ := ZFSet.pair_inj.mp (hUniqE ξ' _ _ hξ'e h0e)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; subst hηEq
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hUniqΨ η' _ _ hη'ψ h0ψ)
    obtain ⟨h2, _⟩ := ZFSet.pair_inj.mp (hUniqE ξ'' _ _ hξ''e h0e'')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨yf, hnyf, _⟩ := hfFn.2 n hn; have hyf := (ZFSet.pair_mem_prod.mp (hfFn.1 hnyf)).2
    obtain ⟨yf', hnyf', _⟩ := hf'Fn.2 n hn; have hyf' := (ZFSet.pair_mem_prod.mp (hf'Fn.1 hnyf')).2
    have hSub1 := (hf'Max n hn yf hyf y₁ hy₁ yf' hyf' hnyf hng hnyf').2
    have hSub2 := hdt n hn (mem_dom.mpr ⟨y₂,
      hnt''⟩) (hDomT.symm ▸ hnNotN₀) yf' hyf' y₂ hy₂ hnyf' hnt''
    exact fun k hk => hSub2 (hSub1 hk)

/-- Helper for `b3_exists_stage7b_formula`: `PureDelta0` building blocks `φEq, φA, φ5, φ7`. -/
private theorem b3_stage7b_formula_parts :
    ∃ φEq φA φ5 φ7 : ZFFormula,
      (∀ (N : Set ZFSet.{u}) (_ : IsTransitiveClass N) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ N) →
        (Realize N φEq ρ ↔
          (∀ z ∈ ρ 0, ∃ ξ' ∈ ρ 4, ∃ ξ ∈ ρ 4, z = ZFSet.pair ξ' ξ ∧
            ∃ A ∈ ran (ρ 1), ZFSet.pair z A ∈ ρ 1 ∧ ∃ t ∈ A, t ∈ ρ 2) ∧
          (∀ z ∈ dom (ρ 1), (∃ ξ' ∈ ρ 4, ∃ ξ ∈ ρ 4, z = ZFSet.pair ξ' ξ) →
            (∃ A ∈ ran (ρ 1), ZFSet.pair z A ∈ ρ 1 ∧ ∃ t ∈ A, t ∈ ρ 2) → z ∈ ρ 0))) ∧
      (∀ (N : Set ZFSet.{u}) (_ : IsTransitiveClass N) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ N) →
        (Realize N φA ρ ↔
          ((∀ z ∈ ρ 0, ∃ ξ' ∈ ρ 4, ∃ ξ ∈ ρ 4, z = ZFSet.pair ξ' ξ) ∧
           (∀ ξ ∈ ρ 4, ZFSet.pair ξ ξ ∈ ρ 0) ∧
           (∀ ξ₁ ∈ ρ 4, ∀ ξ₂ ∈ ρ 4, ∀ ξ₃ ∈ ρ 4, ZFSet.pair ξ₁ ξ₂ ∈ ρ 0 → ZFSet.pair ξ₂ ξ₃ ∈ ρ 0 →
             ZFSet.pair ξ₁ ξ₃ ∈ ρ 0) ∧
           (∀ ξ ∈ ρ 4, ZFSet.pair ξ (ρ 9) ∈ ρ 0)) ∧
          (∀ st ∈ ρ 7, ∀ ξ₁ ∈ ρ 4, ∀ ξ₂ ∈ ρ 4,
            (∃ η₁ ∈ ρ 4, ∃ stη₁ ∈ ρ 10, stη₁ = ZFSet.pair st η₁ ∧ ZFSet.pair ξ₁ stη₁ ∈ ρ 3) →
            (∃ η₂ ∈ ρ 4, ∃ stη₂ ∈ ρ 10, stη₂ = ZFSet.pair st η₂ ∧ ZFSet.pair ξ₂ stη₂ ∈ ρ 3) →
            ∃ ξ₃ ∈ ρ 4, (∃ η₃ ∈ ρ 4, ∃ stη₃ ∈ ρ 10, stη₃ = ZFSet.pair st η₃ ∧
              ZFSet.pair ξ₃ stη₃ ∈ ρ 3) ∧
              ZFSet.pair ξ₃ ξ₁ ∈ ρ 0 ∧ ZFSet.pair ξ₃ ξ₂ ∈ ρ 0) ∧
          (∀ ξ' ∈ ρ 4, ∀ ξ ∈ ρ 4, ZFSet.pair ξ' ξ ∈ ρ 0 →
            ∀ s ∈ ρ 5, ∀ t ∈ ρ 6, ∀ η ∈ ρ 4, ∀ st ∈ ρ 7, st = ZFSet.pair s t →
              ∀ stη ∈ ρ 10, stη = ZFSet.pair st η → ZFSet.pair ξ stη ∈ ρ 3 →
            ∀ s' ∈ ρ 5, ∀ t' ∈ ρ 6, ∀ η' ∈ ρ 4, ∀ st' ∈ ρ 7, st' = ZFSet.pair s' t' →
              ∀ stη' ∈ ρ 10, stη' = ZFSet.pair st' η' → ZFSet.pair ξ' stη' ∈ ρ 3 →
              (∀ m ∈ s, m ∈ s') ∧ (∀ z ∈ t, z ∈ t')) ∧
          (∀ n ∈ ρ 8, ∀ ξ ∈ ρ 4, ∃ ξ' ∈ ρ 4, ZFSet.pair ξ' ξ ∈ ρ 0 ∧
            ∃ s' ∈ ρ 5, ∃ t' ∈ ρ 6, ∃ η' ∈ ρ 4, ∃ st' ∈ ρ 7, st' = ZFSet.pair s' t' ∧
              ∃ stη' ∈ ρ 10, stη' = ZFSet.pair st' η' ∧ ZFSet.pair ξ' stη' ∈ ρ 3 ∧ ∃ m ∈ s',
                n ∈ m) ∧
          (∀ n ∈ ρ 8, ∀ ξ ∈ ρ 4, ∃ ξ' ∈ ρ 4, ZFSet.pair ξ' ξ ∈ ρ 0 ∧
            ∃ s' ∈ ρ 5, ∃ t' ∈ ρ 6, ∃ η' ∈ ρ 4, ∃ st' ∈ ρ 7, st' = ZFSet.pair s' t' ∧
              ∃ stη' ∈ ρ 10, stη' = ZFSet.pair st' η' ∧ ZFSet.pair ξ' stη' ∈ ρ 3 ∧ n ∈ dom t'))) ∧
      (∀ (N : Set ZFSet.{u}) (_ : IsTransitiveClass N) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ N) →
        (Realize N φ5 ρ ↔
          ((∀ x ∈ ρ 0, x ∈ ρ 9) →
            ∀ ξ ∈ ρ 5, ∃ ξ' ∈ ρ 5, ZFSet.pair ξ' ξ ∈ ρ 1 ∧ ∃ N₀ ∈ ρ 9,
              (∀ ξ'' ∈ ρ 5, ZFSet.pair ξ'' ξ' ∈ ρ 1 →
                ∀ s'' ∈ ρ 6, ∀ t'' ∈ ρ 7, ∀ η'' ∈ ρ 5, ∀ st'' ∈ ρ 8, st'' = ZFSet.pair s'' t'' →
                  ∀ stη'' ∈ ρ 11, stη'' = ZFSet.pair st'' η'' → ZFSet.pair ξ'' stη'' ∈ ρ 4 →
                  ∀ m ∈ s'', m ∉ N₀ → m ∈ ρ 0) ∨
              (∀ ξ'' ∈ ρ 5, ZFSet.pair ξ'' ξ' ∈ ρ 1 →
                ∀ s'' ∈ ρ 6, ∀ t'' ∈ ρ 7, ∀ η'' ∈ ρ 5, ∀ st'' ∈ ρ 8, st'' = ZFSet.pair s'' t'' →
                  ∀ stη'' ∈ ρ 11, stη'' = ZFSet.pair st'' η'' → ZFSet.pair ξ'' stη'' ∈ ρ 4 →
                  ∀ m ∈ s'', m ∉ N₀ → m ∉ ρ 0)))) ∧
      (∀ (N : Set ZFSet.{u}) (_ : IsTransitiveClass N) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ N) →
        (Realize N φ7 ρ ↔
          (((∀ z ∈ ρ 0, ∃ n ∈ ρ 9, ∃ y ∈ ρ 9, z = ZFSet.pair n y) ∧
            (∀ n ∈ ρ 9, ∃ y ∈ ρ 9, ZFSet.pair n y ∈ ρ 0 ∧
              ∀ y' ∈ ρ 9, ZFSet.pair n y' ∈ ρ 0 → y' = y)) →
            ∀ ξ ∈ ρ 5, ∃ ξ' ∈ ρ 5, ZFSet.pair ξ' ξ ∈ ρ 1 ∧ ∃ N₀ ∈ ρ 9,
              ∀ ξ'' ∈ ρ 5, ZFSet.pair ξ'' ξ' ∈ ρ 1 →
                ∀ s'' ∈ ρ 6, ∀ t'' ∈ ρ 7, ∀ η'' ∈ ρ 5, ∀ st'' ∈ ρ 8, st'' = ZFSet.pair s'' t'' →
                  ∀ stη'' ∈ ρ 11, stη'' = ZFSet.pair st'' η'' → ZFSet.pair ξ'' stη'' ∈ ρ 4 →
                  ∀ n ∈ ρ 9, n ∉ N₀ → ∀ y₁ ∈ ρ 9, ∀ y₂ ∈ ρ 9,
                    ZFSet.pair n y₁ ∈ ρ 0 → ZFSet.pair n y₂ ∈ t'' → ∀ k ∈ y₁, k ∈ y₂))) := by
  have hEqR' : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, ∃ ξ' ∈ ρ 4, ∃ ξ ∈ ρ 4, z = ZFSet.pair ξ' ξ ∧
        ∃ A ∈ ran (ρ 1), ZFSet.pair z A ∈ ρ 1 ∧ ∃ t ∈ A, t ∈ ρ 2) ∧
      ∀ z ∈ dom (ρ 1), (∃ ξ' ∈ ρ 4, ∃ ξ ∈ ρ 4, z = ZFSet.pair ξ' ξ) →
        (∃ A ∈ ran (ρ 1), ZFSet.pair z A ∈ ρ 1 ∧ ∃ t ∈ A, t ∈ ρ 2) → z ∈ ρ 0) :=
    (PureDelta0.ball 0 (PureDelta0.bex 5 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 3 0 5).and (PureDelta0.bex 0
        (PureDelta0.mem 0 7)))))))).and
    (PureDelta0.ball_dom 1 ((PureDelta0.bex 5 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))).imp
      ((PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.bex 0
        (PureDelta0.mem 0 5)))).imp
       (PureDelta0.mem 0 1))))
  -- Helper: `(ξ, ((s, t), η)) ∈ eStems` as PureDelta0 with indices `(ξ, s, t, η, eStems, S, S×O1)`!
  -- Wait: inside `bex` for `(stη, st, s, t, η)` we can just use `PureDelta0.pair_pair_mem`!
  -- Check: `ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems` ↔
  -- `∃ stη ∈ S×O1, ZFSet.pair ξ stη ∈ eStems ∧ ∃ st ∈ S, stη = ZFSet.pair st η ∧ st = ZFSet.pair s
  -- t`!
  -- Clauses (1), (2), (3), (4), (6) on `0=R, 1=F, 2=GSet, 3=eStems, 4=O1, 5=FinW, 6=FSW, 7=S, 8=ω,
  -- 9=∅, 10=S×O1`:
  have hP1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, ∃ ξ' ∈ ρ 4, ∃ ξ ∈ ρ 4, z = ZFSet.pair ξ' ξ) ∧
      (∀ ξ ∈ ρ 4, ZFSet.pair ξ ξ ∈ ρ 0) ∧
      (∀ ξ₁ ∈ ρ 4, ∀ ξ₂ ∈ ρ 4, ∀ ξ₃ ∈ ρ 4,
        ZFSet.pair ξ₁ ξ₂ ∈ ρ 0 → ZFSet.pair ξ₂ ξ₃ ∈ ρ 0 → ZFSet.pair ξ₁ ξ₃ ∈ ρ 0) ∧
      (∀ ξ ∈ ρ 4, ZFSet.pair ξ (ρ 9) ∈ ρ 0)) :=
    (PureDelta0.ball 0 (PureDelta0.bex 5 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2)))).and
    ((PureDelta0.ball 4 (PureDelta0.pair_mem 0 0 1)).and
     ((PureDelta0.ball 4 (PureDelta0.ball 5 (PureDelta0.ball 6
        ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.pair_mem 2 0 3)))))).and
      (PureDelta0.ball 4 (PureDelta0.pair_mem 0 10 1))))
  have hP2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ st ∈ ρ 7, ∀ ξ₁ ∈ ρ 4, ∀ ξ₂ ∈ ρ 4,
        (∃ η₁ ∈ ρ 4, ∃ stη₁ ∈ ρ 10, stη₁ = ZFSet.pair st η₁ ∧ ZFSet.pair ξ₁ stη₁ ∈ ρ 3) →
        (∃ η₂ ∈ ρ 4, ∃ stη₂ ∈ ρ 10, stη₂ = ZFSet.pair st η₂ ∧ ZFSet.pair ξ₂ stη₂ ∈ ρ 3) →
        ∃ ξ₃ ∈ ρ 4, (∃ η₃ ∈ ρ 4, ∃ stη₃ ∈ ρ 10, stη₃ = ZFSet.pair st η₃ ∧
          ZFSet.pair ξ₃ stη₃ ∈ ρ 3) ∧
          ZFSet.pair ξ₃ ξ₁ ∈ ρ 0 ∧ ZFSet.pair ξ₃ ξ₂ ∈ ρ 0) :=
    PureDelta0.ball 7 (PureDelta0.ball 5 (PureDelta0.ball 6
      ((PureDelta0.bex 7 (PureDelta0.bex 14 ((PureDelta0.isPair 4 1 0).and
        (PureDelta0.pair_mem 3 0 8)))).imp
       ((PureDelta0.bex 7 (PureDelta0.bex 14 ((PureDelta0.isPair 4 1 0).and
         (PureDelta0.pair_mem 2 0 8)))).imp
        (PureDelta0.bex 7 ((PureDelta0.bex 8 (PureDelta0.bex 15 ((PureDelta0.isPair 5 1 0).and
          (PureDelta0.pair_mem 2 0 9)))).and
          ((PureDelta0.pair_mem 0 2 4).and (PureDelta0.pair_mem 0 1 4))))))))
  have hP3 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ ξ' ∈ ρ 4, ∀ ξ ∈ ρ 4, ZFSet.pair ξ' ξ ∈ ρ 0 →
        ∀ s ∈ ρ 5, ∀ t ∈ ρ 6, ∀ η ∈ ρ 4, ∀ st ∈ ρ 7, st = ZFSet.pair s t →
          ∀ stη ∈ ρ 10, stη = ZFSet.pair st η → ZFSet.pair ξ stη ∈ ρ 3 →
          ∀ s' ∈ ρ 5, ∀ t' ∈ ρ 6, ∀ η' ∈ ρ 4, ∀ st' ∈ ρ 7, st' = ZFSet.pair s' t' →
            ∀ stη' ∈ ρ 10, stη' = ZFSet.pair st' η' → ZFSet.pair ξ' stη' ∈ ρ 3 →
            (∀ m ∈ s, m ∈ s') ∧ (∀ z ∈ t, z ∈ t')) :=
    PureDelta0.ball 4 (PureDelta0.ball 5 ((PureDelta0.pair_mem 1 0 2).imp
      (PureDelta0.ball 7 (PureDelta0.ball 9 (PureDelta0.ball 8 (PureDelta0.ball 12
        ((PureDelta0.isPair 3 2 0).imp
        (PureDelta0.ball 16 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 5 0 10).imp
          (PureDelta0.ball 12 (PureDelta0.ball 14 (PureDelta0.ball 13 (PureDelta0.ball 17
            ((PureDelta0.isPair 3 2 0).imp
            (PureDelta0.ball 21 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 11 0 15).imp
              ((PureDelta0.ball 9 (PureDelta0.mem 0 5)).and (PureDelta0.ball 8
                (PureDelta0.mem 0 4)))))))))))))))))))))
  have hP46 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ n ∈ ρ 8, ∀ ξ ∈ ρ 4, ∃ ξ' ∈ ρ 4, ZFSet.pair ξ' ξ ∈ ρ 0 ∧
        ∃ s' ∈ ρ 5, ∃ t' ∈ ρ 6, ∃ η' ∈ ρ 4, ∃ st' ∈ ρ 7, st' = ZFSet.pair s' t' ∧
          ∃ stη' ∈ ρ 10, stη' = ZFSet.pair st' η' ∧ ZFSet.pair ξ' stη' ∈ ρ 3 ∧ ∃ m ∈ s', n ∈ m) ∧
      (∀ n ∈ ρ 8, ∀ ξ ∈ ρ 4, ∃ ξ' ∈ ρ 4, ZFSet.pair ξ' ξ ∈ ρ 0 ∧
        ∃ s' ∈ ρ 5, ∃ t' ∈ ρ 6, ∃ η' ∈ ρ 4, ∃ st' ∈ ρ 7, st' = ZFSet.pair s' t' ∧
          ∃ stη' ∈ ρ 10, stη' = ZFSet.pair st' η' ∧ ZFSet.pair ξ' stη' ∈ ρ 3 ∧ n ∈ dom t')) :=
    (PureDelta0.ball 8 (PureDelta0.ball 5 (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 3).and
      (PureDelta0.bex 8 (PureDelta0.bex 10 (PureDelta0.bex 9 (PureDelta0.bex 13
        ((PureDelta0.isPair 3 2 0).and
        (PureDelta0.bex 17 ((PureDelta0.isPair 1 2 0).and ((PureDelta0.pair_mem 5 0 11).and
          (PureDelta0.bex 4 (PureDelta0.mem 8 0)))))))))))))).and
    (PureDelta0.ball 8 (PureDelta0.ball 5 (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 3).and
      (PureDelta0.bex 8 (PureDelta0.bex 10 (PureDelta0.bex 9 (PureDelta0.bex 13
        ((PureDelta0.isPair 3 2 0).and
        (PureDelta0.bex 17 ((PureDelta0.isPair 1 2 0).and ((PureDelta0.pair_mem 5 0 11).and
          (PureDelta0.mem_dom 7 3)))))))))))))
  -- Clause (5) body under `∀ A`: `0=A, 1=R, 2=F, 3=GSet, 4=eStems, 5=O1, 6=FinW, 7=FSW, 8=S, 9=ω,
  -- 10=∅, 11=S×O1`
  have hP5 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, z ∈ ρ 9) → ∀ ξ ∈ ρ 5, ∃ ξ' ∈ ρ 5, ZFSet.pair ξ' ξ ∈ ρ 1 ∧ ∃ N₀ ∈ ρ 9,
        (∀ ξ'' ∈ ρ 5, ZFSet.pair ξ'' ξ' ∈ ρ 1 →
          ∀ s'' ∈ ρ 6, ∀ t'' ∈ ρ 7, ∀ η'' ∈ ρ 5, ∀ st'' ∈ ρ 8, st'' = ZFSet.pair s'' t'' →
            ∀ stη'' ∈ ρ 11, stη'' = ZFSet.pair st'' η'' → ZFSet.pair ξ'' stη'' ∈ ρ 4 →
            ∀ m ∈ s'', m ∉ N₀ → m ∈ ρ 0) ∨
        (∀ ξ'' ∈ ρ 5, ZFSet.pair ξ'' ξ' ∈ ρ 1 →
          ∀ s'' ∈ ρ 6, ∀ t'' ∈ ρ 7, ∀ η'' ∈ ρ 5, ∀ st'' ∈ ρ 8, st'' = ZFSet.pair s'' t'' →
            ∀ stη'' ∈ ρ 11, stη'' = ZFSet.pair st'' η'' → ZFSet.pair ξ'' stη'' ∈ ρ 4 →
            ∀ m ∈ s'', m ∉ N₀ → m ∉ ρ 0)) := by
    have hb1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ ξ'' ∈ ρ 8, ZFSet.pair ξ'' (ρ 1) ∈ ρ 4 →
          ∀ s'' ∈ ρ 9, ∀ t'' ∈ ρ 10, ∀ η'' ∈ ρ 8, ∀ st'' ∈ ρ 11, st'' = ZFSet.pair s'' t'' →
            ∀ stη'' ∈ ρ 14, stη'' = ZFSet.pair st'' η'' → ZFSet.pair ξ'' stη'' ∈ ρ 7 →
            ∀ m ∈ s'', m ∉ ρ 0 → m ∈ ρ 3) :=
      PureDelta0.ball 8 ((PureDelta0.pair_mem 0 2 5).imp
        (PureDelta0.ball 10 (PureDelta0.ball 12 (PureDelta0.ball 11 (PureDelta0.ball 15
          ((PureDelta0.isPair 3 2 0).imp
          (PureDelta0.ball 19 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 5 0 13).imp
            (PureDelta0.ball 4 ((PureDelta0.mem 0 7).not.imp (PureDelta0.mem 0 10))))))))))))
    have hb2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ ξ'' ∈ ρ 8, ZFSet.pair ξ'' (ρ 1) ∈ ρ 4 →
          ∀ s'' ∈ ρ 9, ∀ t'' ∈ ρ 10, ∀ η'' ∈ ρ 8, ∀ st'' ∈ ρ 11, st'' = ZFSet.pair s'' t'' →
            ∀ stη'' ∈ ρ 14, stη'' = ZFSet.pair st'' η'' → ZFSet.pair ξ'' stη'' ∈ ρ 7 →
            ∀ m ∈ s'', m ∉ ρ 0 → m ∉ ρ 3) :=
      PureDelta0.ball 8 ((PureDelta0.pair_mem 0 2 5).imp
        (PureDelta0.ball 10 (PureDelta0.ball 12 (PureDelta0.ball 11 (PureDelta0.ball 15
          ((PureDelta0.isPair 3 2 0).imp
          (PureDelta0.ball 19 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 5 0 13).imp
            (PureDelta0.ball 4 ((PureDelta0.mem 0 7).not.imp ((PureDelta0.mem 0 10).not))))))))))))
    exact (PureDelta0.ball 0 (PureDelta0.mem 0 10)).imp
      (PureDelta0.ball 5 (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.bex 11
        (hb1.or hb2)))))
  -- Clause (7) body under `∀ g`: `0=g, 1=R, 2=F, 3=GSet, 4=eStems, 5=O1, 6=FinW, 7=FSW, 8=S, 9=ω,
  -- 10=∅, 11=S×O1`
  have hP7 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ((∀ z ∈ ρ 0, ∃ n ∈ ρ 9, ∃ y ∈ ρ 9, z = ZFSet.pair n y) ∧
       ∀ n ∈ ρ 9, ∃ y ∈ ρ 9, ZFSet.pair n y ∈ ρ 0 ∧ ∀ y' ∈ ρ 9, ZFSet.pair n y' ∈ ρ 0 → y' = y) →
      ∀ ξ ∈ ρ 5, ∃ ξ' ∈ ρ 5, ZFSet.pair ξ' ξ ∈ ρ 1 ∧ ∃ N₀ ∈ ρ 9,
        ∀ ξ'' ∈ ρ 5, ZFSet.pair ξ'' ξ' ∈ ρ 1 →
          ∀ s'' ∈ ρ 6, ∀ t'' ∈ ρ 7, ∀ η'' ∈ ρ 5, ∀ st'' ∈ ρ 8, st'' = ZFSet.pair s'' t'' →
            ∀ stη'' ∈ ρ 11, stη'' = ZFSet.pair st'' η'' → ZFSet.pair ξ'' stη'' ∈ ρ 4 →
            ∀ n ∈ ρ 9, n ∉ N₀ → ∀ y₁ ∈ ρ 9, ∀ y₂ ∈ ρ 9,
              ZFSet.pair n y₁ ∈ ρ 0 → ZFSet.pair n y₂ ∈ t'' → ∀ k ∈ y₁, k ∈ y₂) :=
    ((PureDelta0.ball 0 (PureDelta0.bex 10 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2)))).and
     (PureDelta0.ball 9 (PureDelta0.bex 10 ((PureDelta0.pair_mem 1 0 2).and
        (PureDelta0.ball 11 ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 0 1))))))).imp
      (PureDelta0.ball 5 (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.bex 11
        (PureDelta0.ball 8 ((PureDelta0.pair_mem 0 2 5).imp
          (PureDelta0.ball 10 (PureDelta0.ball 12 (PureDelta0.ball 11 (PureDelta0.ball 15
            ((PureDelta0.isPair 3 2 0).imp
            (PureDelta0.ball 19 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 5 0 13).imp
              (PureDelta0.ball 18 ((PureDelta0.mem 0 7).not.imp
                (PureDelta0.ball 19 (PureDelta0.ball 20 ((PureDelta0.pair_mem 2 1 12).imp
                  ((PureDelta0.pair_mem 2 0 6).imp (PureDelta0.ball 1
                    (PureDelta0.mem 0 1))))))))))))))))))))))
  obtain ⟨φEq, _, hREq⟩ := hEqR'.exists_formula
  obtain ⟨φA, _, hRA⟩ := (hP1.and (hP2.and (hP3.and hP46))).exists_formula
  obtain ⟨φ5, _, hR5⟩ := hP5.exists_formula
  obtain ⟨φ7, _, hR7⟩ := hP7.exists_formula
  exact ⟨φEq, φA, φ5, φ7, hREq, hRA, hR5, hR7⟩

/-- There exists a single `ZFFormula` `φ` such that in any transitive model `N`, for any
parameters `[F, GSet, eStems, O1, FinW, FSW, S, ω, ∅, S×O1]` (with `R_eval` being the subset of
`O1 × O1` defined by `∃ S ∈ ran F, ((ξ', ξ), S) ∈ F ∧ ∃ t ∈ S, t ∈ GSet`), `Realize N φ env`
is equivalent to `b3Stage7bProps N O1 FinW eStems R_eval`. -/
private theorem b3_exists_stage7b_formula :
    ∃ φ : ZFFormula,
      ∀ (N : Set ZFSet.{u}) [TransitiveModel N]
        {F GSet eStems O1 FinW FSW S : ZFSet.{u}},
        F ∈ N → GSet ∈ N → eStems ∈ N → O1 ∈ N → FinW ∈ N → FSW ∈ N → S ∈ N →
        FSW = finSeqs ZFSet.omega → S = ZFSet.prod FinW FSW →
        ∀ (R : ZFSet.{u}), R ∈ N →
          (∀ z, z ∈ R ↔ ∃ ξ' ∈ O1, ∃ ξ ∈ O1, z = ZFSet.pair ξ' ξ ∧
            ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ GSet) →
        (Realize N φ (fun | 0 => F | 1 => GSet | 2 => eStems | 3 => O1 | 4 => FinW
                            | 5 => FSW | 6 => S | 7 => ZFSet.omega | 8 => ∅
                            | _ => ZFSet.prod S O1) ↔
          b3Stage7bProps N O1 FinW eStems R) := by
  obtain ⟨φEq, φA, φ5, φ7, hREq, hRA, hR5, hR7⟩ := b3_stage7b_formula_parts.{u}
  let all5 : ZFFormula := .not (.ex (.not φ5))
  let all7 : ZFFormula := .not (.ex (.not φ7))
  let body : ZFFormula := .not (.and φEq (.not (.and φA (.and all5 all7))))
  refine ⟨.not (.ex (.not body)),
    fun N _ F GSet eStems O1 FinW FSW S hFM hGM heM hO1M hFinM hFSWM hSM
      hFSWEq hSEq R hRM hRSpec => ?_⟩
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  let env : ℕ → ZFSet.{u} := fun
    | 0 => F | 1 => GSet | 2 => eStems | 3 => O1 | 4 => FinW
    | 5 => FSW | 6 => S | 7 => ZFSet.omega | 8 => ∅ | _ => ZFSet.prod S O1
  have hEnvM : ∀ i, env i ∈ N := fun
    | 0 => hFM | 1 => hGM | 2 => heM | 3 => hO1M | 4 => hFinM | 5 => hFSWM | 6 => hSM
    | 7 => hW | 8 => TransitiveModel.empty_mem N | _ + 9 => TransitiveModel.prod_mem hSM hO1M
  have hAllBody : Realize N (.not (.ex (.not body))) env ↔
      ∀ R' ∈ N, Realize N φEq (envCons R' env) →
        Realize N φA (envCons R' env) ∧
        (∀ A ∈ N, Realize N φ5 (envCons A (envCons R' env))) ∧
        (∀ g ∈ N, Realize N φ7 (envCons g (envCons R' env))) := by
    simp only [body, all5, all7, realize_not, realize_ex, realize_and]
    constructor
    · intro h R' hR' hEq
      by_contra hNot
      refine h ⟨R', hR', fun h' => h' ⟨hEq, fun ⟨hA, hN5, hN7⟩ => hNot ⟨hA, ?_, ?_⟩⟩⟩
      · intro A hAM; by_contra h5; exact hN5 ⟨A, hAM, h5⟩
      · intro g hgM; by_contra h7; exact hN7 ⟨g, hgM, h7⟩
    · rintro h ⟨R', hR', hNot⟩
      refine hNot fun ⟨hEq, hNotBody⟩ => hNotBody ?_
      obtain ⟨hA, h5, h7⟩ := h R' hR' hEq
      exact ⟨hA, fun ⟨A, hAM, hN5⟩ => hN5 (h5 A hAM), fun ⟨g, hgM, hN7⟩ => hN7 (h7 g hgM)⟩
  rw [hAllBody]
  have hEqIff : ∀ R' ∈ N, Realize N φEq (envCons R' env) ↔ R' = R := fun R' hR'M => by
    rw [hREq N TransitiveModel.trans _ (fun i => by cases i with | zero => exact hR'M | succ j =>
      exact hEnvM j)]
    simp only [envCons_zero, envCons_succ, env]
    constructor
    · rintro ⟨h1, h2⟩
      exact ZFSet.ext fun z => ⟨fun hz => (hRSpec z).mpr (h1 z hz), fun hz => by
        obtain ⟨ξ', hξ', ξ, hξ, rfl, A, hAR, hAF, ht⟩ := (hRSpec z).mp hz
        exact h2 _ (mem_dom.mpr ⟨A, hAF⟩) ⟨ξ', hξ', ξ, hξ, rfl⟩ ⟨A, hAR, hAF, ht⟩⟩
    · rintro rfl
      exact ⟨fun z hz => (hRSpec z).mp hz, fun z _ ⟨ξ', hξ', ξ, hξ, hE⟩ hEx =>
        (hRSpec z).mpr ⟨ξ', hξ', ξ, hξ, hE, hEx⟩⟩
  have hRed : (∀ R' ∈ N, Realize N φEq (envCons R' env) →
      Realize N φA (envCons R' env) ∧ (∀ A ∈ N, Realize N φ5 (envCons A (envCons R' env))) ∧
      (∀ g ∈ N, Realize N φ7 (envCons g (envCons R' env)))) ↔
      (Realize N φA (envCons R env) ∧ (∀ A ∈ N, Realize N φ5 (envCons A (envCons R env))) ∧
      (∀ g ∈ N, Realize N φ7 (envCons g (envCons R env)))) :=
    ⟨fun h => h R hRM ((hEqIff R hRM).mpr rfl),
     fun h R' hR'M hEq => ((hEqIff R' hR'M).mp hEq) ▸ h⟩
  rw [hRed, hRA N TransitiveModel.trans _ (fun i => by cases i with | zero => exact hRM | succ j =>
    exact hEnvM j)]
  have h5Iff : (∀ A ∈ N, Realize N φ5 (envCons A (envCons R env))) ↔
      ∀ A ∈ N, A ⊆ ZFSet.omega → ∀ ξ ∈ O1, ∃ ξ' ∈ O1, ZFSet.pair ξ' ξ ∈ R ∧ ∃ N₀ ∈ ZFSet.omega,
        (∀ ξ'' ∈ O1, ZFSet.pair ξ'' ξ' ∈ R → ∀ s'' ∈ FinW, ∀ t'' ∈ FSW, ∀ η'' ∈ O1,
          ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems → ∀ m ∈ s'', m ∉ N₀ →
            m ∈ A) ∨
        (∀ ξ'' ∈ O1, ZFSet.pair ξ'' ξ' ∈ R → ∀ s'' ∈ FinW, ∀ t'' ∈ FSW, ∀ η'' ∈ O1,
          ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems → ∀ m ∈ s'', m ∉ N₀ →
            m ∉ A) := by
    refine forall_congr' fun A => imp_congr_right fun hAM => ?_
    rw [hR5 N TransitiveModel.trans _ (fun i => by
      cases i with | zero => exact hAM | succ j => cases j with | zero => exact hRM | succ k =>
        exact hEnvM k)]
    simp only [envCons_zero, envCons_succ, env]
    refine imp_congr_right fun _ => forall_congr' fun ξ => imp_congr_right fun _ =>
      exists_congr fun ξ' => and_congr_right fun _ => and_congr_right fun _ =>
      exists_congr fun N₀ => and_congr_right fun _ => or_congr ?_ ?_
    · refine forall_congr' fun ξ'' => imp_congr_right fun _ => imp_congr_right fun _ =>
        forall_congr' fun s'' => imp_congr_right fun hs'' => forall_congr' fun t'' =>
          imp_congr_right fun ht'' =>
        forall_congr' fun η'' => imp_congr_right fun hη'' => ⟨fun h he =>
          h (ZFSet.pair s'' t'') (hSEq ▸ ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩) rfl
            (ZFSet.pair (ZFSet.pair s'' t'') η'')
            (ZFSet.pair_mem_prod.mpr ⟨hSEq ▸ ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩, hη''⟩) rfl he,
         fun h st'' _ hst'' stη'' _ hstη'' he => h (hst'' ▸ hstη'' ▸ he)⟩
    · refine forall_congr' fun ξ'' => imp_congr_right fun _ => imp_congr_right fun _ =>
        forall_congr' fun s'' => imp_congr_right fun hs'' => forall_congr' fun t'' =>
          imp_congr_right fun ht'' =>
        forall_congr' fun η'' => imp_congr_right fun hη'' => ⟨fun h he =>
          h (ZFSet.pair s'' t'') (hSEq ▸ ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩) rfl
            (ZFSet.pair (ZFSet.pair s'' t'') η'')
            (ZFSet.pair_mem_prod.mpr ⟨hSEq ▸ ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩, hη''⟩) rfl he,
         fun h st'' _ hst'' stη'' _ hstη'' he => h (hst'' ▸ hstη'' ▸ he)⟩
  have h7Iff : (∀ g ∈ N, Realize N φ7 (envCons g (envCons R env))) ↔
      ∀ g ∈ N, ZFSet.IsFunc ZFSet.omega ZFSet.omega g →
        ∀ ξ ∈ O1, ∃ ξ' ∈ O1, ZFSet.pair ξ' ξ ∈ R ∧ ∃ N₀ ∈ ZFSet.omega,
          ∀ ξ'' ∈ O1, ZFSet.pair ξ'' ξ' ∈ R → ∀ s'' ∈ FinW, ∀ t'' ∈ FSW, ∀ η'' ∈ O1,
            ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
            ∀ n ∈ ZFSet.omega, n ∉ N₀ → ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
              ZFSet.pair n y₁ ∈ g → ZFSet.pair n y₂ ∈ t'' → y₁ ⊆ y₂ := by
    refine forall_congr' fun g => imp_congr_right fun hgM => ?_
    rw [hR7 N TransitiveModel.trans _ (fun i => by
      cases i with | zero => exact hgM | succ j => cases j with | zero => exact hRM | succ k =>
        exact hEnvM k)]
    simp only [envCons_zero, envCons_succ, env]
    have hFnIff : ((∀ z ∈ g, ∃ n ∈ ZFSet.omega, ∃ y ∈ ZFSet.omega, z = ZFSet.pair n y) ∧
        ∀ n ∈ ZFSet.omega, ∃ y ∈ ZFSet.omega, ZFSet.pair n y ∈ g ∧
          ∀ y' ∈ ZFSet.omega, ZFSet.pair n y' ∈ g → y' = y) ↔
            ZFSet.IsFunc ZFSet.omega ZFSet.omega g :=
      ⟨fun ⟨h1, h2⟩ => ⟨fun z hz =>
          let ⟨n, hn, y, hy, hE⟩ := h1 z hz; hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩,
        fun n hn => let ⟨y, _, hny, hu⟩ := h2 n hn
          ⟨y, hny, fun y' hny' => hu y'
            (let ⟨_, _, _, hy', hE⟩ := h1 _ hny'; (ZFSet.pair_inj.mp hE).2 ▸ hy') hny'⟩⟩,
       fun ⟨hSub, hTot⟩ => ⟨fun z hz => ZFSet.mem_prod.mp (hSub hz),
        fun n hn => let ⟨y, hny, hu⟩ := hTot n hn
          ⟨y, (ZFSet.pair_mem_prod.mp (hSub hny)).2, hny, fun y' _ hny' => hu y' hny'⟩⟩⟩
    refine imp_congr hFnIff (forall_congr' fun ξ => imp_congr_right fun _ =>
      exists_congr fun ξ' => and_congr_right fun _ => and_congr_right fun _ =>
      exists_congr fun N₀ => and_congr_right fun _ =>
      forall_congr' fun ξ'' => imp_congr_right fun _ => imp_congr_right fun _ =>
      forall_congr' fun s'' => imp_congr_right fun hs'' => forall_congr' fun t'' =>
        imp_congr_right fun ht'' =>
      forall_congr' fun η'' => imp_congr_right fun hη'' => ⟨fun h he =>
        h (ZFSet.pair s'' t'') (hSEq ▸ ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩) rfl
          (ZFSet.pair (ZFSet.pair s'' t'') η'')
          (ZFSet.pair_mem_prod.mpr ⟨hSEq ▸ ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩, hη''⟩) rfl he,
       fun h st'' _ hst'' stη'' _ hstη'' he => h (hst'' ▸ hstη'' ▸ he)⟩)
  rw [h5Iff, h7Iff]
  simp only [b3Stage7bProps, envCons_zero, envCons_succ, env, hFSWEq, hSEq]
  constructor
  · rintro ⟨⟨⟨h1a, h1b, h1c, h1d⟩, h2, h3, h4, h6⟩, h5, h7⟩
    refine ⟨fun z hz => let ⟨ξ', hξ', ξ, hξ, hE⟩ := h1a z hz; hE ▸ ZFSet.pair_mem_prod.mpr ⟨hξ',
      hξ⟩,
      h1b, h1c, h1d, fun st hst ξ₁ hξ₁ ξ₂ hξ₂ ⟨η₁, hη₁, h1e⟩ ⟨η₂, hη₂, h2e⟩ => ?_,
      fun ξ' hξ' ξ hξ hR s hs t ht η hη hξe s' hs' t' ht' η' hη' hξ'e =>
        h3 ξ' hξ' ξ hξ hR s hs t ht η hη (ZFSet.pair s t) (ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩) rfl
          (ZFSet.pair (ZFSet.pair s t) η) (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs,
            ht⟩, hη⟩) rfl hξe
          s' hs' t' ht' η' hη' (ZFSet.pair s' t') (ZFSet.pair_mem_prod.mpr ⟨hs', ht'⟩) rfl
          (ZFSet.pair (ZFSet.pair s' t') η') (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs',
            ht'⟩, hη'⟩) rfl hξ'e,
      fun n hn ξ hξ => by
        obtain ⟨ξ', hξ', hR, s', hs', t', ht', η', hη', _, _, rfl, _, _, rfl, hξ'e, hm⟩ :=
          h4 n hn ξ hξ
        exact ⟨ξ', hξ', hR, s', hs', t', ht', η', hη', hξ'e, hm⟩,
      h5, fun n hn ξ hξ => by
        obtain ⟨ξ', hξ', hR, s', hs', t', ht', η', hη', _, _, rfl, _, _, rfl, hξ'e, hnd⟩ :=
          h6 n hn ξ hξ
        exact ⟨ξ', hξ', hR, s', hs', t', ht', η', hη', hξ'e, hnd⟩, h7⟩
    obtain ⟨ξ₃, hξ₃, ⟨η₃, hη₃, _, _, rfl, h3e⟩, h31, h32⟩ := h2 st hst ξ₁ hξ₁ ξ₂ hξ₂
      ⟨η₁, hη₁, ZFSet.pair st η₁, ZFSet.pair_mem_prod.mpr ⟨hst, hη₁⟩, rfl, h1e⟩
      ⟨η₂, hη₂, ZFSet.pair st η₂, ZFSet.pair_mem_prod.mpr ⟨hst, hη₂⟩, rfl, h2e⟩
    exact ⟨ξ₃, hξ₃, ⟨η₃, hη₃, h3e⟩, h31, h32⟩
  · rintro ⟨h1a, h1b, h1c, h1d, h2, h3, h4, h5, h6, h7⟩
    refine ⟨⟨⟨fun z hz => ZFSet.mem_prod.mp (h1a hz), h1b, h1c, h1d⟩,
      fun st hst ξ₁ hξ₁ ξ₂ hξ₂ ⟨η₁, hη₁, _, _, hE1, h1e⟩ ⟨η₂, hη₂, _, _, hE2, h2e⟩ => ?_,
      fun ξ' hξ' ξ hξ hR s hs t ht η hη _ _ hE1 _ _ hE2 hξe s' hs' t' ht' η' hη' _ _ hE3 _ _ hE4
        hξ'e =>
        h3 ξ' hξ' ξ hξ hR s hs t ht η hη (hE1 ▸ hE2 ▸ hξe) s' hs' t' ht' η' hη' (hE3 ▸ hE4 ▸ hξ'e),
      fun n hn ξ hξ => let ⟨ξ', hξ', hR, s', hs', t', ht', η', hη', hξ'e, hm⟩ := h4 n hn ξ hξ
        ⟨ξ', hξ', hR, s', hs', t', ht', η', hη', ZFSet.pair s' t', ZFSet.pair_mem_prod.mpr ⟨hs',
          ht'⟩, rfl,
          ZFSet.pair (ZFSet.pair s' t') η', ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs',
            ht'⟩, hη'⟩,
          rfl, hξ'e, hm⟩,
      fun n hn ξ hξ => let ⟨ξ', hξ', hR, s', hs', t', ht', η', hη', hξ'e, hnd⟩ := h6 n hn ξ hξ
        ⟨ξ', hξ', hR, s', hs', t', ht', η', hη', ZFSet.pair s' t', ZFSet.pair_mem_prod.mpr ⟨hs',
          ht'⟩, rfl,
          ZFSet.pair (ZFSet.pair s' t') η', ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs',
            ht'⟩, hη'⟩,
          rfl, hξ'e, hnd⟩⟩, h5, h7⟩
    obtain ⟨ξ₃, hξ₃, ⟨η₃, hη₃, h3e⟩, h31, h32⟩ := h2 st hst ξ₁ hξ₁ ξ₂ hξ₂ ⟨η₁, hη₁, hE1 ▸ h1e⟩ ⟨η₂,
      hη₂, hE2 ▸ h2e⟩
    exact ⟨ξ₃, hξ₃, ⟨η₃, hη₃, ZFSet.pair st η₃, ZFSet.pair_mem_prod.mpr ⟨hst, hη₃⟩, rfl, h3e⟩, h31,
      h32⟩

/-- Any subset `R ∈ M[G]` of `ω₁^M × ω₁^M` is represented by some `F ∈ fsNicePreorders M`
whose antichains lie in `P_α`. -/
private theorem b3_exists_fsNicePreorder_of_subset (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) G)
    {R : ZFSet.{u}} (hRMG : R ∈ (M.extend
      (fsIterPoset M.carrier book hBookM hBookFunc α hα) hG).carrier)
    (hRSub : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ F ∈ fsNicePreorders M.carrier,
      (∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
        apply F z ⊆ fsDomain M.carrier α) ∧
      fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α hα) G) =
        R := by
  have : TransitiveModel M.carrier := M.model
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  have hαM : α ∈ M.carrier :=
    (ZFSet.mem_insert_iff.mp hα).elim (· ▸ h2M) (TransitiveModel.trans h2M)
  have hαSub : α ⊆ aleph2In M.carrier := (ZFSet.mem_insert_iff.mp hα).elim (· ▸ fun _ h => h)
    (isOrdinal_aleph2In.isTransitive _)
  have hCCC := fsIter_hasCCC M hBookM hBookFunc α hα
  obtain ⟨τ, hτM, hτName, hREq⟩ := hRMG
  obtain ⟨F, hFFuns, _,
    hFIff⟩ := ccc_nice_antichain_map M Pα (TransitiveModel.prod_mem h1M h1M) hτM hτName
  obtain ⟨hFM, hFFn⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (antichainsIn_mem Pα)).mp hFFuns
  have hFN : F ∈ fsNicePreorders M.carrier :=
    (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mpr ⟨hFM, fun pr hpr => by
      obtain ⟨z, hz, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hFFn.1 hpr)
      obtain ⟨hAM, hAAnti⟩ := (mem_antichainsIn Pα).mp hA
      exact ZFSet.pair_mem_prod.mpr ⟨hz, (mem_cntSubsetsIn hP2M).mpr ⟨hAM,
        fun t ht => fsDomain_mono hαM h2M hαSub (hAAnti.1 ht), hCCC A hAM hAAnti⟩⟩, hFFn.2⟩
  refine ⟨F, hFN, fun z hz => ((mem_antichainsIn Pα).mp (apply_mem_codomain hFFn hz)).2.1,
    ZFSet.ext fun z => ?_⟩
  constructor
  · intro hz
    obtain ⟨ξ', hξ', ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    obtain ⟨_, _, t, htF, htG⟩ := mem_fsEvalRel.mp hz
    rw [← hREq]
    exact (hFIff _ (ZFSet.pair_mem_prod.mpr ⟨hξ', hξ⟩) G hG).mpr ⟨t, htF,
      (mem_genericSet hG.subset).mp htG⟩
  · intro hz
    obtain ⟨ξ', hξ', ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hRSub hz)
    obtain ⟨t, htF, htG⟩ := (hFIff _ (ZFSet.pair_mem_prod.mpr ⟨hξ', hξ⟩) G hG).mp (hREq.symm ▸ hz)
    exact mem_fsEvalRel.mpr ⟨hξ', hξ, t, htF, (mem_genericSet hG.subset).mpr htG⟩

/-- Any subset `A ∈ M[G]` of `ω₁^M` is represented by some `g ∈ fsCntFuns M`. -/
private theorem b3_exists_fsCntFun_of_subset (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) G)
    {A : ZFSet.{u}} (hAMG : A ∈ (M.extend
      (fsIterPoset M.carrier book hBookM hBookFunc α hα) hG).carrier) :
    ∃ g ∈ fsCntFuns M.carrier,
      ∀ ξ ∈ aleph1In M.carrier, ξ ∈ A ↔ ∃ t ∈ apply g ξ,
        t ∈ genericSet (fsIterPoset M.carrier book hBookM hBookFunc α hα) G := by
  have : TransitiveModel M.carrier := M.model
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  have hαM : α ∈ M.carrier :=
    (ZFSet.mem_insert_iff.mp hα).elim (· ▸ h2M) (TransitiveModel.trans h2M)
  have hαSub : α ⊆ aleph2In M.carrier := (ZFSet.mem_insert_iff.mp hα).elim (· ▸ fun _ h => h)
    (isOrdinal_aleph2In.isTransitive _)
  have hCCC := fsIter_hasCCC M hBookM hBookFunc α hα
  obtain ⟨τ, hτM, hτName, hAEq⟩ := hAMG
  obtain ⟨g, hgFuns, _, hgIff⟩ := ccc_nice_antichain_map M Pα h1M hτM hτName
  obtain ⟨hgM, hgFn⟩ := (TransitiveModel.mem_funsIn h1M (antichainsIn_mem Pα)).mp hgFuns
  have hgC : g ∈ fsCntFuns M.carrier := (TransitiveModel.mem_funsIn h1M (cntSubsetsIn_mem hP2M)).mpr
    ⟨hgM, fun pr hpr => by
      obtain ⟨ξ, hξ, S, hS, rfl⟩ := ZFSet.mem_prod.mp (hgFn.1 hpr)
      obtain ⟨hSM, hSAnti⟩ := (mem_antichainsIn Pα).mp hS
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_cntSubsetsIn hP2M).mpr ⟨hSM,
        fun t ht => fsDomain_mono hαM h2M hαSub (hSAnti.1 ht), hCCC S hSM hSAnti⟩⟩, hgFn.2⟩
  refine ⟨g, hgC, fun ξ hξ => ?_⟩
  rw [← hAEq, hgIff ξ hξ G hG]
  exact exists_congr fun t => and_congr_right fun _ => (mem_genericSet hG.subset).symm

/-- `q`-localized forcing condition in `M` for `F ∈ fsNicePreorders M` to force `b3Stage7bProps`
below `q` over `(fsDomain M α, leα)`. -/
private def b3Local7bGood (M : Set ZFSet.{u}) [TransitiveModel M]
    (eStems α leα q F : ZFSet.{u}) : Prop :=
  let Pα := fsDomain M α
  let O1 := aleph1In M
  let W := ZFSet.omega.{u}
  let FinW := b3FinSubsetsIn M W
  let FSW := finSeqs W
  let S := ZFSet.prod FinW FSW
  -- (1) Preorder with top `∅` below `q`
  (∀ ξ ∈ O1, FSNameMem Pα leα F q ξ ξ) ∧
  (∀ ξ ∈ O1, FSNameMem Pα leα F q ξ ∅) ∧
  (∀ p ∈ Pα, ZFSet.pair p q ∈ leα → ∀ ξ₁ ∈ O1, ∀ ξ₂ ∈ O1, ∀ ξ₃ ∈ O1,
    FSNameMem Pα leα F p ξ₁ ξ₂ → FSNameMem Pα leα F p ξ₂ ξ₃ → FSNameMem Pα leα F p ξ₁ ξ₃) ∧
  -- (2) Pairwise directed on each stem fibre `C_{s,t}` below `q`
  (∀ st ∈ S, ∀ ξ₁ ∈ O1, ∀ ξ₂ ∈ O1,
    (∃ η₁ ∈ O1, ZFSet.pair ξ₁ (ZFSet.pair st η₁) ∈ eStems) →
    (∃ η₂ ∈ O1, ZFSet.pair ξ₂ (ZFSet.pair st η₂) ∈ eStems) →
    ∀ p ∈ Pα, ZFSet.pair p q ∈ leα →
      ∃ r ∈ Pα, ZFSet.pair r p ∈ leα ∧ ∃ ξ₃ ∈ O1,
        (∃ η₃ ∈ O1, ZFSet.pair ξ₃ (ZFSet.pair st η₃) ∈ eStems) ∧
        FSNameMem Pα leα F r ξ₃ ξ₁ ∧ FSNameMem Pα leα F r ξ₃ ξ₂) ∧
  -- (3) Stem monotonicity below `q`
  (∀ p ∈ Pα, ZFSet.pair p q ∈ leα → ∀ ξ' ∈ O1, ∀ ξ ∈ O1, FSNameMem Pα leα F p ξ' ξ →
    ∀ s ∈ FinW, ∀ t ∈ FSW, ∀ η ∈ O1, ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems →
    ∀ s' ∈ FinW, ∀ t' ∈ FSW, ∀ η' ∈ O1, ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems →
      s ⊆ s' ∧ t ⊆ t') ∧
  -- (4) `x` infinite below `q`
  (∀ n ∈ W, ∀ ξ ∈ O1, ∀ p ∈ Pα, ZFSet.pair p q ∈ leα →
    ∃ r ∈ Pα, ZFSet.pair r p ∈ leα ∧ ∃ ξ' ∈ O1, FSNameMem Pα leα F r ξ' ξ ∧
      ∃ s' ∈ FinW, ∃ t' ∈ FSW, ∃ η' ∈ O1,
        ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧ ∃ m ∈ s', n ∈ m) ∧
  -- (5) `x` unsplit by every `g ∈ fsCntFuns M` below `q`
  (∀ g ∈ fsCntFuns M, ∀ ξ ∈ O1, ∀ p ∈ Pα, ZFSet.pair p q ∈ leα →
    ∃ r ∈ Pα, ZFSet.pair r p ∈ leα ∧ ∃ ξ' ∈ O1, ∃ N₀ ∈ W, FSNameMem Pα leα F r ξ' ξ ∧
      ((∀ r' ∈ Pα, ZFSet.pair r' r ∈ leα → ∀ ξ'' ∈ O1, FSNameMem Pα leα F r' ξ'' ξ' →
          ∀ s'' ∈ FinW, ∀ t'' ∈ FSW, ∀ η'' ∈ O1,
            ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
            ∀ m ∈ s'', m ∉ N₀ → FSInA Pα leα g r' m) ∨
       (∀ r' ∈ Pα, ZFSet.pair r' r ∈ leα → ∀ ξ'' ∈ O1, FSNameMem Pα leα F r' ξ'' ξ' →
          ∀ s'' ∈ FinW, ∀ t'' ∈ FSW, ∀ η'' ∈ O1,
            ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
            ∀ m ∈ s'', m ∉ N₀ → ¬ FSInA Pα leα g r' m))) ∧
  -- (6) `d` total below `q`
  (∀ n ∈ W, ∀ ξ ∈ O1, ∀ p ∈ Pα, ZFSet.pair p q ∈ leα →
    ∃ r ∈ Pα, ZFSet.pair r p ∈ leα ∧ ∃ ξ' ∈ O1, FSNameMem Pα leα F r ξ' ξ ∧
      ∃ s' ∈ FinW, ∃ t' ∈ FSW, ∃ η' ∈ O1,
        ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧ n ∈ dom t') ∧
  -- (7) `d` dominates every `K ∈ fsNicePreorders M` below `q`
  (∀ K ∈ fsNicePreorders M, ∀ ξ ∈ O1, ∀ p ∈ Pα, ZFSet.pair p q ∈ leα →
    (∃ r ∈ Pα, ZFSet.pair r p ∈ leα ∧
      ((∃ n ∈ W, ∀ y ∈ W, ∀ r' ∈ Pα, ZFSet.pair r' r ∈ leα → ¬ FSNameMem Pα leα K r' n y) ∨
       (∃ n ∈ W, ∃ y₁ ∈ W, ∃ y₂ ∈ W, y₁ ≠ y₂ ∧
         FSNameMem Pα leα K r n y₁ ∧ FSNameMem Pα leα K r n y₂))) ∨
    (∃ r ∈ Pα, ZFSet.pair r p ∈ leα ∧ ∃ ξ' ∈ O1, ∃ N₀ ∈ W, FSNameMem Pα leα F r ξ' ξ ∧
      ∀ r' ∈ Pα, ZFSet.pair r' r ∈ leα → ∀ ξ'' ∈ O1, FSNameMem Pα leα F r' ξ'' ξ' →
        ∀ s'' ∈ FinW, ∀ t'' ∈ FSW, ∀ η'' ∈ O1,
          ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
          ∀ n ∈ W, n ∉ N₀ → ∀ y₁ ∈ W, ∀ y₂ ∈ W,
            ZFSet.pair n y₂ ∈ t'' → ¬ (y₁ ⊆ y₂) → ¬ FSNameMem Pα leα K r' n y₁))

/-- Global forcing condition at stage `α` for Model 7b: `b3Local7bGood` at top `∅`. -/
private def b3FSStage7bGood (M : Set ZFSet.{u}) [TransitiveModel M]
    (eStems α leα F : ZFSet.{u}) : Prop :=
  b3Local7bGood M eStems α leα ∅ F

/-- If `E ∈ M` is disjoint from a generic filter `G ∋ p`, then some `r ∈ G` with `r ≤ p`
has no extension in `E`. -/
private theorem b3_exists_cond_avoiding_of_generic {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {p E : ZFSet.{u}} (hpG : p ∈ G) (hEM : E ∈ M) (hDisj : ∀ r ∈ E, r ∉ G) :
    ∃ r ∈ G, poset.Le r p ∧ ∀ r' ∈ poset.P, poset.Le r' r → r' ∉ E := by
  let D := ZFSet.sep (fun r => r ∈ E ∨ ∀ r' ∈ poset.P, ZFSet.pair r' r ∈ poset.le → r' ∉ E) poset.P
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ∈ ρ 1 ∨ ∀ r' ∈ ρ 2, ZFSet.pair r' (ρ 0) ∈ ρ 3 → r' ∉ ρ 1) :=
      (PureDelta0.mem 0 1).or (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp
        (PureDelta0.mem 0 2).not))
    have hD1 := hRaw.toDefinable1 (M := M) [E, poset.P, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hEM
      · exact poset.P_mem
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) poset.P_mem
  have hDense : poset.IsDenseBelow p D := fun u huP hup => by
    by_cases hEx : ∃ r' ∈ poset.P, poset.Le r' u ∧ r' ∈ E
    · obtain ⟨r', hr'P, hr'u, hr'E⟩ := hEx
      exact ⟨r', ZFSet.mem_sep.mpr ⟨hr'P, Or.inl hr'E⟩, hr'u⟩
    · exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr fun r' hr'P hr'u hr'E =>
        hEx ⟨r', hr'P, hr'u, hr'E⟩⟩, poset.le_refl u huP⟩
  obtain ⟨r, hrG, hrD, hrp⟩ := hG.meets_denseBelow hpG hDM hDense
  rcases (ZFSet.mem_sep.mp hrD).2 with hrE | hAvoid
  · exact (hDisj r hrE hrG).elim
  · exact ⟨r, hrG, hrp, hAvoid⟩

/-- Raw `PureDelta0` form of `b3Local7bGood` clauses (1)–(2) with env
`0=α, 1=leα, 2=q, 3=F, 4=eStems, 5=ω₁, 6=P₂, 7=FinW,`
`8=FSW, 9=S, 10=ω, 11=∅, 12=S×ω₁, 13=Cnt, 14=Nice`.
-/
private theorem b3_pureDelta0_local7b_12 :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ ξ ∈ ρ 5,
        ∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ (ρ 2) ∈ ρ 1 →
          ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ ξ) S ∈ ρ 3 ∧
              ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) ∧
      (∀ ξ ∈ ρ 5,
        ∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ (ρ 2) ∈ ρ 1 →
          ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ (ρ 11)) S ∈ ρ 3 ∧
              ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) ∧
      (∀ p ∈ ρ 6, dom p ⊆ ρ 0 → ZFSet.pair p (ρ 2) ∈ ρ 1 →
        ∀ ξ₁ ∈ ρ 5, ∀ ξ₂ ∈ ρ 5, ∀ ξ₃ ∈ ρ 5,
          (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ p ∈ ρ 1 →
            ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ₁ ξ₂) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) →
          (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ p ∈ ρ 1 →
            ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ₂ ξ₃) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) →
          (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ p ∈ ρ 1 →
            ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ₁ ξ₃) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1)) ∧
      (∀ st ∈ ρ 9, ∀ ξ₁ ∈ ρ 5, ∀ ξ₂ ∈ ρ 5,
        (∃ η₁ ∈ ρ 5, ∃ stη₁ ∈ ρ 12, stη₁ = ZFSet.pair st η₁ ∧ ZFSet.pair ξ₁ stη₁ ∈ ρ 4) →
        (∃ η₂ ∈ ρ 5, ∃ stη₂ ∈ ρ 12, stη₂ = ZFSet.pair st η₂ ∧ ZFSet.pair ξ₂ stη₂ ∈ ρ 4) →
        ∀ p ∈ ρ 6, dom p ⊆ ρ 0 → ZFSet.pair p (ρ 2) ∈ ρ 1 →
          ∃ r ∈ ρ 6, dom r ⊆ ρ 0 ∧ ZFSet.pair r p ∈ ρ 1 ∧
            ∃ ξ₃ ∈ ρ 5, (∃ η₃ ∈ ρ 5, ∃ stη₃ ∈ ρ 12, stη₃ = ZFSet.pair st η₃ ∧
              ZFSet.pair ξ₃ stη₃ ∈ ρ 4) ∧
              (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r ∈ ρ 1 →
                ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
                  ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ₃ ξ₁) S ∈ ρ 3 ∧
                    ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) ∧
              (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r ∈ ρ 1 →
                ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
                  ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ₃ ξ₂) S ∈ ρ 3 ∧
                    ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1))) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let mRefl : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 4 | 3 => 3 | 4 => 0 | 5 => 0 | _ => 7
  let mTop : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 4 | 3 => 3 | 4 => 0 | 5 => 12 | _ => 7
  let m12 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 7 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 10
  let m23 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 7 | 3 => 3 | 4 => 1 | 5 => 0 | _ => 10
  let m13 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 7 | 3 => 3 | 4 => 2 | 5 => 0 | _ => 10
  let m31 : ℕ → ℕ | 0 => 6 | 1 => 7 | 2 => 9 | 3 => 1 | 4 => 0 | 5 => 4 | _ => 12
  let m32 : ℕ → ℕ | 0 => 6 | 1 => 7 | 2 => 9 | 3 => 1 | 4 => 0 | 5 => 3 | _ => 12
  exact (PureDelta0.ball 5 (pureDelta0_fsNameMem.reindex mRefl)).and
    ((PureDelta0.ball 5 (pureDelta0_fsNameMem.reindex mTop)).and
     ((PureDelta0.ball 6 ((hDomSub 0 1).imp ((PureDelta0.pair_mem 0 3 2).imp
        (PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 8
          ((pureDelta0_fsNameMem.reindex m12).imp
            ((pureDelta0_fsNameMem.reindex m23).imp (pureDelta0_fsNameMem.reindex m13))))))))).and
      (PureDelta0.ball 9 (PureDelta0.ball 6 (PureDelta0.ball 7
        ((PureDelta0.bex 8 (PureDelta0.bex 16 ((PureDelta0.isPair 4 1 0).and
          (PureDelta0.pair_mem 3 0 9)))).imp
         ((PureDelta0.bex 8 (PureDelta0.bex 16 ((PureDelta0.isPair 4 1 0).and
           (PureDelta0.pair_mem 2 0 9)))).imp
          (PureDelta0.ball 9 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 6 5).imp
            (PureDelta0.bex 10 ((hDomSub 0 5).and ((PureDelta0.pair_mem 0 1 6).and
              (PureDelta0.bex 10 ((PureDelta0.bex 11 (PureDelta0.bex 19
                ((PureDelta0.isPair 7 1 0).and
                (PureDelta0.pair_mem 2 0 12)))).and
                ((pureDelta0_fsNameMem.reindex m31).and
                  (pureDelta0_fsNameMem.reindex m32)))))))))))))))))

/-- Raw `PureDelta0` form of `b3Local7bGood` clauses (3), (4), (6) with the same env. -/
private theorem b3_pureDelta0_local7b_346 :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ p ∈ ρ 6, dom p ⊆ ρ 0 → ZFSet.pair p (ρ 2) ∈ ρ 1 → ∀ ξ' ∈ ρ 5, ∀ ξ ∈ ρ 5,
        (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ p ∈ ρ 1 →
          ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ' ξ) S ∈ ρ 3 ∧
              ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) →
        ∀ s ∈ ρ 7, ∀ t ∈ ρ 8, ∀ η ∈ ρ 5, ∀ st ∈ ρ 9, st = ZFSet.pair s t →
          ∀ stη ∈ ρ 12, stη = ZFSet.pair st η → ZFSet.pair ξ stη ∈ ρ 4 →
          ∀ s' ∈ ρ 7, ∀ t' ∈ ρ 8, ∀ η' ∈ ρ 5, ∀ st' ∈ ρ 9, st' = ZFSet.pair s' t' →
            ∀ stη' ∈ ρ 12, stη' = ZFSet.pair st' η' → ZFSet.pair ξ' stη' ∈ ρ 4 →
            (∀ m ∈ s, m ∈ s') ∧ (∀ z ∈ t, z ∈ t')) ∧
      (∀ n ∈ ρ 10, ∀ ξ ∈ ρ 5, ∀ p ∈ ρ 6, dom p ⊆ ρ 0 → ZFSet.pair p (ρ 2) ∈ ρ 1 →
        ∃ r ∈ ρ 6, dom r ⊆ ρ 0 ∧ ZFSet.pair r p ∈ ρ 1 ∧ ∃ ξ' ∈ ρ 5,
          (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r ∈ ρ 1 →
            ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ' ξ) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) ∧
          ∃ s' ∈ ρ 7, ∃ t' ∈ ρ 8, ∃ η' ∈ ρ 5, ∃ st' ∈ ρ 9, st' = ZFSet.pair s' t' ∧
            ∃ stη' ∈ ρ 12, stη' = ZFSet.pair st' η' ∧ ZFSet.pair ξ' stη' ∈ ρ 4 ∧ ∃ m ∈ s', n ∈ m) ∧
      (∀ n ∈ ρ 10, ∀ ξ ∈ ρ 5, ∀ p ∈ ρ 6, dom p ⊆ ρ 0 → ZFSet.pair p (ρ 2) ∈ ρ 1 →
        ∃ r ∈ ρ 6, dom r ⊆ ρ 0 ∧ ZFSet.pair r p ∈ ρ 1 ∧ ∃ ξ' ∈ ρ 5,
          (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r ∈ ρ 1 →
            ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ' ξ) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) ∧
          ∃ s' ∈ ρ 7, ∃ t' ∈ ρ 8, ∃ η' ∈ ρ 5, ∃ st' ∈ ρ 9, st' = ZFSet.pair s' t' ∧
            ∃ stη' ∈ ρ 12, stη' = ZFSet.pair st' η' ∧ ZFSet.pair ξ' stη' ∈ ρ 4 ∧ n ∈ dom t')) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let m3 : ℕ → ℕ | 0 => 3 | 1 => 4 | 2 => 6 | 3 => 2 | 4 => 1 | 5 => 0 | _ => 9
  let m46 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 8 | 3 => 1 | 4 => 0 | 5 => 3 | _ => 11
  have hC3 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ 6, dom p ⊆ ρ 0 → ZFSet.pair p (ρ 2) ∈ ρ 1 → ∀ ξ' ∈ ρ 5, ∀ ξ ∈ ρ 5,
        (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ p ∈ ρ 1 →
          ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ' ξ) S ∈ ρ 3 ∧
              ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) →
        ∀ s ∈ ρ 7, ∀ t ∈ ρ 8, ∀ η ∈ ρ 5, ∀ st ∈ ρ 9, st = ZFSet.pair s t →
          ∀ stη ∈ ρ 12, stη = ZFSet.pair st η → ZFSet.pair ξ stη ∈ ρ 4 →
          ∀ s' ∈ ρ 7, ∀ t' ∈ ρ 8, ∀ η' ∈ ρ 5, ∀ st' ∈ ρ 9, st' = ZFSet.pair s' t' →
            ∀ stη' ∈ ρ 12, stη' = ZFSet.pair st' η' → ZFSet.pair ξ' stη' ∈ ρ 4 →
            (∀ m ∈ s, m ∈ s') ∧ (∀ z ∈ t, z ∈ t')) :=
    PureDelta0.ball 6 ((hDomSub 0 1).imp ((PureDelta0.pair_mem 0 3 2).imp
      (PureDelta0.ball 6 (PureDelta0.ball 7 ((pureDelta0_fsNameMem.reindex m3).imp
        (PureDelta0.ball 10 (PureDelta0.ball 12 (PureDelta0.ball 10 (PureDelta0.ball 15
          ((PureDelta0.isPair 3 2 0).imp
          (PureDelta0.ball 19 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 5 0 12).imp
            (PureDelta0.ball 15 (PureDelta0.ball 17 (PureDelta0.ball 15 (PureDelta0.ball 20
              ((PureDelta0.isPair 3 2 0).imp
              (PureDelta0.ball 24 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 11 0 17).imp
                ((PureDelta0.ball 9 (PureDelta0.mem 0 5)).and (PureDelta0.ball 8
                  (PureDelta0.mem 0 4))))))))))))))))))))))))
  have hC4 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ n ∈ ρ 10, ∀ ξ ∈ ρ 5, ∀ p ∈ ρ 6, dom p ⊆ ρ 0 → ZFSet.pair p (ρ 2) ∈ ρ 1 →
        ∃ r ∈ ρ 6, dom r ⊆ ρ 0 ∧ ZFSet.pair r p ∈ ρ 1 ∧ ∃ ξ' ∈ ρ 5,
          (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r ∈ ρ 1 →
            ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ' ξ) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) ∧
          ∃ s' ∈ ρ 7, ∃ t' ∈ ρ 8, ∃ η' ∈ ρ 5, ∃ st' ∈ ρ 9, st' = ZFSet.pair s' t' ∧
            ∃ stη' ∈ ρ 12, stη' = ZFSet.pair st' η' ∧ ZFSet.pair ξ' stη' ∈ ρ 4 ∧ ∃ m ∈ s', n ∈ m) :=
    PureDelta0.ball 10 (PureDelta0.ball 6 (PureDelta0.ball 8 ((hDomSub 0 3).imp
      ((PureDelta0.pair_mem 0 5 4).imp
      (PureDelta0.bex 9 ((hDomSub 0 4).and ((PureDelta0.pair_mem 0 1 5).and
        (PureDelta0.bex 9 ((pureDelta0_fsNameMem.reindex m46).and
          (PureDelta0.bex 12 (PureDelta0.bex 14 (PureDelta0.bex 12 (PureDelta0.bex 17
            ((PureDelta0.isPair 3 2 0).and
            (PureDelta0.bex 21 ((PureDelta0.isPair 1 2 0).and ((PureDelta0.pair_mem 5 0 14).and
              (PureDelta0.bex 4 (PureDelta0.mem 10 0)))))))))))))))))))
  have hC6 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ n ∈ ρ 10, ∀ ξ ∈ ρ 5, ∀ p ∈ ρ 6, dom p ⊆ ρ 0 → ZFSet.pair p (ρ 2) ∈ ρ 1 →
        ∃ r ∈ ρ 6, dom r ⊆ ρ 0 ∧ ZFSet.pair r p ∈ ρ 1 ∧ ∃ ξ' ∈ ρ 5,
          (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r ∈ ρ 1 →
            ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ' ξ) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) ∧
          ∃ s' ∈ ρ 7, ∃ t' ∈ ρ 8, ∃ η' ∈ ρ 5, ∃ st' ∈ ρ 9, st' = ZFSet.pair s' t' ∧
            ∃ stη' ∈ ρ 12, stη' = ZFSet.pair st' η' ∧ ZFSet.pair ξ' stη' ∈ ρ 4 ∧ n ∈ dom t') :=
    PureDelta0.ball 10 (PureDelta0.ball 6 (PureDelta0.ball 8 ((hDomSub 0 3).imp
      ((PureDelta0.pair_mem 0 5 4).imp
      (PureDelta0.bex 9 ((hDomSub 0 4).and ((PureDelta0.pair_mem 0 1 5).and
        (PureDelta0.bex 9 ((pureDelta0_fsNameMem.reindex m46).and
          (PureDelta0.bex 12 (PureDelta0.bex 14 (PureDelta0.bex 12 (PureDelta0.bex 17
            ((PureDelta0.isPair 3 2 0).and
            (PureDelta0.bex 21 ((PureDelta0.isPair 1 2 0).and ((PureDelta0.pair_mem 5 0 14).and
              (PureDelta0.mem_dom 9 3))))))))))))))))))
  exact hC3.and (hC4.and hC6)

/-- Raw `PureDelta0` form of `b3Local7bGood` clause (5) with the same env. -/
private theorem b3_pureDelta0_local7b_5 :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ g ∈ ρ 13, ∀ ξ ∈ ρ 5, ∀ p ∈ ρ 6, dom p ⊆ ρ 0 → ZFSet.pair p (ρ 2) ∈ ρ 1 →
        ∃ r ∈ ρ 6, dom r ⊆ ρ 0 ∧ ZFSet.pair r p ∈ ρ 1 ∧ ∃ ξ' ∈ ρ 5, ∃ N₀ ∈ ρ 10,
          (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r ∈ ρ 1 →
            ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ' ξ) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) ∧
          ((∀ r' ∈ ρ 6, dom r' ⊆ ρ 0 → ZFSet.pair r' r ∈ ρ 1 → ∀ ξ'' ∈ ρ 5,
              (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r' ∈ ρ 1 →
                ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
                  ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ'' ξ') S ∈ ρ 3 ∧
                    ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) →
              ∀ s'' ∈ ρ 7, ∀ t'' ∈ ρ 8, ∀ η'' ∈ ρ 5, ∀ st'' ∈ ρ 9, st'' = ZFSet.pair s'' t'' →
                ∀ stη'' ∈ ρ 12, stη'' = ZFSet.pair st'' η'' → ZFSet.pair ξ'' stη'' ∈ ρ 4 →
                ∀ m ∈ s'', m ∉ N₀ →
                  ∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r' ∈ ρ 1 →
                    ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
                      ∃ S ∈ ran g, ZFSet.pair m S ∈ g ∧
                        ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) ∨
           (∀ r' ∈ ρ 6, dom r' ⊆ ρ 0 → ZFSet.pair r' r ∈ ρ 1 → ∀ ξ'' ∈ ρ 5,
              (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r' ∈ ρ 1 →
                ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
                  ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ'' ξ') S ∈ ρ 3 ∧
                    ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) →
              ∀ s'' ∈ ρ 7, ∀ t'' ∈ ρ 8, ∀ η'' ∈ ρ 5, ∀ st'' ∈ ρ 9, st'' = ZFSet.pair s'' t'' →
                ∀ stη'' ∈ ρ 12, stη'' = ZFSet.pair st'' η'' → ZFSet.pair ξ'' stη'' ∈ ρ 4 →
                ∀ m ∈ s'', m ∉ N₀ →
                  ¬ (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r' ∈ ρ 1 →
                      ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
                        ∃ S ∈ ran g, ZFSet.pair m S ∈ g ∧
                          ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1)))) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  -- Under `g, ξ, p, r, ξ', N₀` (depth 6): `0=N₀, 1=ξ', 2=r, 3=p, 4=ξ, 5=g, 6=α, 7=leα, 8=q, 9=F,
  -- 10=eStems, 11=ω₁, 12=P₂`
  let mF1 : ℕ → ℕ | 0 => 6 | 1 => 7 | 2 => 9 | 3 => 2 | 4 => 1 | 5 => 4 | _ => 12
  -- Under `r', ξ''` (depth 8): `0=ξ'', 1=r', 2=N₀, 3=ξ', 4=r, 5=p, 6=ξ, 7=g, 8=α, 9=leα, 10=q,
  -- 11=F, 12=eStems, 13=ω₁, 14=P₂`
  let mF2 : ℕ → ℕ | 0 => 8 | 1 => 9 | 2 => 11 | 3 => 1 | 4 => 0 | 5 => 3 | _ => 14
  -- Under `s'', t'', η'', st'', stη'', m` (depth 14):
  -- `0=m, 1=stη'', 2=st'', 3=η'', 4=t'', 5=s'', 6=ξ'', 7=r', 8=N₀, 9=ξ', 10=r, 11=p, 12=ξ, 13=g,
  -- 14=α, 15=leα, ..., 20=P₂`
  let mInA : ℕ → ℕ | 0 => 14 | 1 => 15 | 2 => 13 | 3 => 7 | 4 => 0 | _ => 20
  have hPos :=
    PureDelta0.ball 12 ((hDomSub 0 7).imp ((PureDelta0.pair_mem 0 3 8).imp
      (PureDelta0.ball 12 ((pureDelta0_fsNameMem.reindex mF2).imp
        (PureDelta0.ball 15 (PureDelta0.ball 17 (PureDelta0.ball 15 (PureDelta0.ball 20
          ((PureDelta0.isPair 3 2 0).imp
          (PureDelta0.ball 24 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 5 0 17).imp
            (PureDelta0.ball 4 ((PureDelta0.mem 0 8).not.imp
              (pureDelta0_fsInA.reindex mInA)))))))))))))))
  have hNeg :=
    PureDelta0.ball 12 ((hDomSub 0 7).imp ((PureDelta0.pair_mem 0 3 8).imp
      (PureDelta0.ball 12 ((pureDelta0_fsNameMem.reindex mF2).imp
        (PureDelta0.ball 15 (PureDelta0.ball 17 (PureDelta0.ball 15 (PureDelta0.ball 20
          ((PureDelta0.isPair 3 2 0).imp
          (PureDelta0.ball 24 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 5 0 17).imp
            (PureDelta0.ball 4 ((PureDelta0.mem 0 8).not.imp
              ((pureDelta0_fsInA.reindex mInA).not)))))))))))))))
  exact PureDelta0.ball 13 (PureDelta0.ball 6 (PureDelta0.ball 8 ((hDomSub 0 3).imp
    ((PureDelta0.pair_mem 0 5 4).imp
    (PureDelta0.bex 9 ((hDomSub 0 4).and ((PureDelta0.pair_mem 0 1 5).and
      (PureDelta0.bex 9 (PureDelta0.bex 15 ((pureDelta0_fsNameMem.reindex mF1).and
        (hPos.or hNeg)))))))))))

/-- Raw `PureDelta0` form of `b3Local7bGood` clause (7) with the same env. -/
private theorem b3_pureDelta0_local7b_7 :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ K ∈ ρ 14, ∀ ξ ∈ ρ 5, ∀ p ∈ ρ 6, dom p ⊆ ρ 0 → ZFSet.pair p (ρ 2) ∈ ρ 1 →
        (∃ r ∈ ρ 6, dom r ⊆ ρ 0 ∧ ZFSet.pair r p ∈ ρ 1 ∧
          ((∃ n ∈ ρ 10, ∀ y ∈ ρ 10, ∀ r' ∈ ρ 6, dom r' ⊆ ρ 0 → ZFSet.pair r' r ∈ ρ 1 →
              ¬ (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r' ∈ ρ 1 →
                  ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
                    ∃ S ∈ ran K, ZFSet.pair (ZFSet.pair n y) S ∈ K ∧
                      ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1)) ∨
           (∃ n ∈ ρ 10, ∃ y₁ ∈ ρ 10, ∃ y₂ ∈ ρ 10, y₁ ≠ y₂ ∧
              (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r ∈ ρ 1 →
                ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
                  ∃ S ∈ ran K, ZFSet.pair (ZFSet.pair n y₁) S ∈ K ∧
                    ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) ∧
              (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r ∈ ρ 1 →
                ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
                  ∃ S ∈ ran K, ZFSet.pair (ZFSet.pair n y₂) S ∈ K ∧
                    ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1)))) ∨
        (∃ r ∈ ρ 6, dom r ⊆ ρ 0 ∧ ZFSet.pair r p ∈ ρ 1 ∧ ∃ ξ' ∈ ρ 5, ∃ N₀ ∈ ρ 10,
          (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r ∈ ρ 1 →
            ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ' ξ) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) ∧
          ∀ r' ∈ ρ 6, dom r' ⊆ ρ 0 → ZFSet.pair r' r ∈ ρ 1 → ∀ ξ'' ∈ ρ 5,
            (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r' ∈ ρ 1 →
              ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
                ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ'' ξ') S ∈ ρ 3 ∧
                  ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1) →
            ∀ s'' ∈ ρ 7, ∀ t'' ∈ ρ 8, ∀ η'' ∈ ρ 5, ∀ st'' ∈ ρ 9, st'' = ZFSet.pair s'' t'' →
              ∀ stη'' ∈ ρ 12, stη'' = ZFSet.pair st'' η'' → ZFSet.pair ξ'' stη'' ∈ ρ 4 →
              ∀ n ∈ ρ 10, n ∉ N₀ → ∀ y₁ ∈ ρ 10, ∀ y₂ ∈ ρ 10,
                ZFSet.pair n y₂ ∈ t'' → ¬ (∀ k ∈ y₁, k ∈ y₂) →
                ¬ (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 0 → ZFSet.pair q₀ r' ∈ ρ 1 →
                    ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 0 ∧ ZFSet.pair r₀ q₀ ∈ ρ 1 ∧
                      ∃ S ∈ ran K, ZFSet.pair (ZFSet.pair n y₁) S ∈ K ∧
                        ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r₀ t ∈ ρ 1))) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  -- Branch 1 under `K, ξ, p, r` (depth 4): `0=r, 1=p, 2=ξ, 3=K, 4=α, 5=leα, ..., 10=P₂, ..., 14=ω`
  -- Subbranch 1a under `n, y, r'` (depth 7): `0=r', 1=y, 2=n, 3=r, 4=p, 5=ξ, 6=K, 7=α, 8=leα, ...,
  -- 13=P₂`
  let mK1a : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 6 | 3 => 0 | 4 => 2 | 5 => 1 | _ => 13
  -- Subbranch 1b under `n, y₁, y₂` (depth 7): `0=y₂, 1=y₁, 2=n, 3=r, 4=p, 5=ξ, 6=K, 7=α, 8=leα,
  -- ..., 13=P₂`
  let mK1b1 : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 13
  let mK1b2 : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 0 | _ => 13
  -- Branch 2 under `K, ξ, p, r, ξ', N₀` (depth 6): same as clause (5)!
  let mF1 : ℕ → ℕ | 0 => 6 | 1 => 7 | 2 => 9 | 3 => 2 | 4 => 1 | 5 => 4 | _ => 12
  let mF2 : ℕ → ℕ | 0 => 8 | 1 => 9 | 2 => 11 | 3 => 1 | 4 => 0 | 5 => 3 | _ => 14
  -- Under `s'', t'', η'', st'', stη'', n, y₁, y₂` (depth 16):
  -- `0=y₂, 1=y₁, 2=n, 3=stη'', 4=st'', 5=η'', 6=t'', 7=s'', 8=ξ'', 9=r', 10=N₀, 11=ξ', 12=r, 13=p,
  -- 14=ξ, 15=K, 16=α, 17=leα, ..., 22=P₂`
  let mK2 : ℕ → ℕ | 0 => 16 | 1 => 17 | 2 => 15 | 3 => 9 | 4 => 2 | 5 => 1 | _ => 22
  have hB1 := PureDelta0.bex 9 ((hDomSub 0 4).and ((PureDelta0.pair_mem 0 1 5).and
    ((PureDelta0.bex 14 (PureDelta0.ball 15 (PureDelta0.ball 12 ((hDomSub 0 7).imp
        ((PureDelta0.pair_mem 0 3 8).imp ((pureDelta0_fsNameMem.reindex mK1a).not)))))).or
     (PureDelta0.bex 14 (PureDelta0.bex 15 (PureDelta0.bex 16 (((PureDelta0.eq 1 0).not).and
        ((pureDelta0_fsNameMem.reindex mK1b1).and (pureDelta0_fsNameMem.reindex mK1b2)))))))))
  have hB2Inner :=
    PureDelta0.ball 12 ((hDomSub 0 7).imp ((PureDelta0.pair_mem 0 3 8).imp
      (PureDelta0.ball 12 ((pureDelta0_fsNameMem.reindex mF2).imp
        (PureDelta0.ball 15 (PureDelta0.ball 17 (PureDelta0.ball 15 (PureDelta0.ball 20
          ((PureDelta0.isPair 3 2 0).imp
          (PureDelta0.ball 24 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 5 0 17).imp
            (PureDelta0.ball 23 ((PureDelta0.mem 0 8).not.imp
              (PureDelta0.ball 24 (PureDelta0.ball 25 ((PureDelta0.pair_mem 2 0 6).imp
                (((PureDelta0.ball 1 (PureDelta0.mem 0 1)).not).imp
                  ((pureDelta0_fsNameMem.reindex mK2).not)))))))))))))))))))
  have hB2 := PureDelta0.bex 9 ((hDomSub 0 4).and ((PureDelta0.pair_mem 0 1 5).and
    (PureDelta0.bex 9 (PureDelta0.bex 15 ((pureDelta0_fsNameMem.reindex mF1).and hB2Inner)))))
  exact PureDelta0.ball 14 (PureDelta0.ball 6 (PureDelta0.ball 8 ((hDomSub 0 3).imp
    ((PureDelta0.pair_mem 0 5 4).imp (hB1.or hB2)))))

/-- Helper: equivalence between the raw `PureDelta0` form of `FSNameMem` and `FSNameMem`. -/
private theorem b3_fsNameMem_iff_raw {M : Set ZFSet.{u}} [TransitiveModel M]
    {α leα K u ξ η : ZFSet.{u}} (hα2 : α ∈ aleph2In M) (hKN : K ∈ fsNicePreorders M)
    (hξ : ξ ∈ aleph1In M) (hη : η ∈ aleph1In M) :
    (∀ q₀ ∈ fsDomain M (aleph2In M), dom q₀ ⊆ α → ZFSet.pair q₀ u ∈ leα →
      ∃ r₀ ∈ fsDomain M (aleph2In M), dom r₀ ⊆ α ∧ ZFSet.pair r₀ q₀ ∈ leα ∧
        ∃ S ∈ ran K, ZFSet.pair (ZFSet.pair ξ η) S ∈ K ∧
          ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧ ZFSet.pair r₀ t ∈ leα) ↔
      FSNameMem (fsDomain M α) leα K u ξ η := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem h2M
  have hαM : α ∈ M := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
  have hDom : ∀ x, x ∈ fsDomain M α ↔ x ∈ fsDomain M (aleph2In M) ∧ dom x ⊆ α :=
    fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub
  have hKFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hKN).2
  have hApp := pair_apply_mem (isFunction_of_isFunc hKFn)
    ((dom_eq_of_isFunc hKFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
  simp only [FSNameMem, hDom, and_imp]
  refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
    imp_congr_right fun _ => exists_congr fun r₀ =>
    ⟨fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
      ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hKFn).2 _ S _ hS hApp) ▸ ht, ⟨htP, htD⟩, hrt⟩,
     fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
      ⟨hrP, hrD, hrq, apply K (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, htP, htD,
        hrt⟩⟩

/-- Helper: equivalence between the raw `PureDelta0` form of `FSInA` and `FSInA`. -/
private theorem b3_fsInA_iff_raw {M : Set ZFSet.{u}} [TransitiveModel M]
    {α leα g u ξ : ZFSet.{u}} (hα2 : α ∈ aleph2In M) (hgC : g ∈ fsCntFuns M)
    (hξ : ξ ∈ aleph1In M) :
    (∀ q₀ ∈ fsDomain M (aleph2In M), dom q₀ ⊆ α → ZFSet.pair q₀ u ∈ leα →
      ∃ r₀ ∈ fsDomain M (aleph2In M), dom r₀ ⊆ α ∧ ZFSet.pair r₀ q₀ ∈ leα ∧
        ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
          ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧ ZFSet.pair r₀ t ∈ leα) ↔
      FSInA (fsDomain M α) leα g u ξ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem h2M
  have hαM : α ∈ M := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
  have hDom : ∀ x, x ∈ fsDomain M α ↔ x ∈ fsDomain M (aleph2In M) ∧ dom x ⊆ α :=
    fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub
  have hgFn := ((TransitiveModel.mem_funsIn h1M (cntSubsetsIn_mem hP2M)).mp hgC).2
  have hApp := pair_apply_mem (isFunction_of_isFunc hgFn) ((dom_eq_of_isFunc hgFn).symm ▸ hξ)
  simp only [FSInA, hDom, and_imp]
  refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
    imp_congr_right fun _ => exists_congr fun r₀ =>
    ⟨fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
      ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFn).2 _ S _ hS hApp) ▸ ht, ⟨htP, htD⟩, hrt⟩,
     fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
      ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, htP, htD, hrt⟩⟩

/-- Helper: unpack nested pair binders for `eStems` in universal/existential formulas. -/
private theorem b3_st_binders_iff {M : Set ZFSet.{u}} [TransitiveModel M] (eStems : ZFSet.{u}) :
    (∀ st ∈ ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega), ∀ ξ,
      (∃ η ∈ aleph1In M,
        ∃ stη ∈ ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega))
          (aleph1In M),
        stη = ZFSet.pair st η ∧ ZFSet.pair ξ stη ∈ eStems) ↔
      (∃ η ∈ aleph1In M, ZFSet.pair ξ (ZFSet.pair st η) ∈ eStems)) ∧
    (∀ (P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (ξ : ZFSet.{u}),
      (∀ s ∈ b3FinSubsetsIn M ZFSet.omega, ∀ t ∈ finSeqs ZFSet.omega, ∀ η ∈ aleph1In M,
        ∀ st ∈ ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega),
          st = ZFSet.pair s t →
        ∀ stη ∈ ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega))
          (aleph1In M),
          stη = ZFSet.pair st η → ZFSet.pair ξ stη ∈ eStems → P s t η) ↔
      (∀ s ∈ b3FinSubsetsIn M ZFSet.omega, ∀ t ∈ finSeqs ZFSet.omega, ∀ η ∈ aleph1In M,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems → P s t η)) ∧
    (∀ (P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (ξ : ZFSet.{u}),
      (∃ s ∈ b3FinSubsetsIn M ZFSet.omega, ∃ t ∈ finSeqs ZFSet.omega, ∃ η ∈ aleph1In M,
        ∃ st ∈ ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega),
          st = ZFSet.pair s t ∧
        ∃ stη ∈ ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega))
          (aleph1In M),
          stη = ZFSet.pair st η ∧ ZFSet.pair ξ stη ∈ eStems ∧ P s t η) ↔
      (∃ s ∈ b3FinSubsetsIn M ZFSet.omega, ∃ t ∈ finSeqs ZFSet.omega, ∃ η ∈ aleph1In M,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems ∧ P s t η)) :=
  ⟨fun st hst _ =>
    ⟨fun ⟨η, hη, _, _, hE, he⟩ => ⟨η, hη, hE ▸ he⟩,
     fun ⟨η, hη, he⟩ => ⟨η, hη, ZFSet.pair st η, ZFSet.pair_mem_prod.mpr ⟨hst, hη⟩, rfl, he⟩⟩,
   fun _ _ =>
    forall_congr' fun s => imp_congr_right fun hs => forall_congr' fun t =>
      imp_congr_right fun ht => forall_congr' fun η => imp_congr_right fun hη =>
    ⟨fun h he => h (ZFSet.pair s t) (ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩) rfl
        (ZFSet.pair (ZFSet.pair s t) η) (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩,
          hη⟩) rfl he,
     fun h _ _ h1 _ _ h2 he => h (h1 ▸ h2 ▸ he)⟩,
   fun _ _ =>
    exists_congr fun s => and_congr_right fun hs => exists_congr fun t =>
      and_congr_right fun ht => exists_congr fun η => and_congr_right fun hη =>
    ⟨fun ⟨_, _, h1, _, _, h2, he, hP⟩ => ⟨h1 ▸ h2 ▸ he, hP⟩,
     fun ⟨he, hP⟩ => ⟨ZFSet.pair s t, ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, rfl,
       ZFSet.pair (ZFSet.pair s t) η, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩,
         hη⟩, rfl, he, hP⟩⟩⟩

/-- Combined `Definable` bridge for `b3Local7bGood`: there exists a `Δ₀` formula `φ` realizing
`b3Local7bGood M eStems α leα q F` whenever `α ∈ ω₂^M` and `F ∈ fsNicePreorders M`. -/
private theorem b3_exists_local7bGood_formula :
    ∃ φ : ZFFormula, IsDelta0Formula φ ∧
      ∀ (M : Set ZFSet.{u}) [TransitiveModel M] {eStems α leα q F : ZFSet.{u}},
        eStems ∈ M → α ∈ aleph2In M → leα ∈ M → q ∈ M → F ∈ fsNicePreorders M →
        (Realize M φ (fun i => match i with
            | 0 => α | 1 => leα | 2 => q | 3 => F | 4 => eStems
            | 5 => aleph1In M | 6 => fsDomain M (aleph2In M)
            | 7 => b3FinSubsetsIn M ZFSet.omega | 8 => finSeqs ZFSet.omega
            | 9 => ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega)
            | 10 => ZFSet.omega | 11 => ∅
            | 12 => ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega))
                (aleph1In M)
            | 13 => fsCntFuns M | _ => fsNicePreorders M) ↔
          b3Local7bGood M eStems α leα q F) := by
  have hComb := b3_pureDelta0_local7b_12.and
    (b3_pureDelta0_local7b_346.and (b3_pureDelta0_local7b_5.and b3_pureDelta0_local7b_7))
  obtain ⟨φ, hΔ0, hReal⟩ := hComb.exists_formula
  refine ⟨φ, hΔ0, fun M _ eStems α leα q F heM hα2 hleM hqM hFN => ?_⟩
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem h2M
  have hFinWM : b3FinSubsetsIn M ZFSet.omega ∈ M := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M := finSeqs_mem_of_mem hW
  have hSM : ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega) ∈ M :=
    TransitiveModel.prod_mem hFinWM hFSWM
  have hαM : α ∈ M := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
  have hFM : F ∈ M := TransitiveModel.trans fsNicePreorders_mem hFN
  rw [hReal M TransitiveModel.trans _ (fun
    | 0 => hαM | 1 => hleM | 2 => hqM | 3 => hFM | 4 => heM | 5 => h1M | 6 => hP2M
    | 7 => hFinWM | 8 => hFSWM | 9 => hSM | 10 => hW | 11 => TransitiveModel.empty_mem M
    | 12 => TransitiveModel.prod_mem hSM h1M | 13 => fsCntFuns_mem | _ + 14 => fsNicePreorders_mem)]
  have hDom : ∀ x, x ∈ fsDomain M α ↔ x ∈ fsDomain M (aleph2In M) ∧ dom x ⊆ α :=
    fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub
  have hMem := fun (K : ZFSet.{u}) (hKN : K ∈ fsNicePreorders M) u ξ η
      (hξ : ξ ∈ aleph1In M) (hη : η ∈ aleph1In M) =>
    b3_fsNameMem_iff_raw (M := M) (leα := leα) (u := u) hα2 hKN hξ hη
  have hInA := fun (g : ZFSet.{u}) (hgC : g ∈ fsCntFuns M) u ξ (hξ : ξ ∈ aleph1In M) =>
    b3_fsInA_iff_raw (M := M) (leα := leα) (u := u) hα2 hgC hξ
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  dsimp only [b3Local7bGood]
  obtain ⟨hSt, hStAll, hStEx⟩ := b3_st_binders_iff (M := M) eStems
  refine ⟨fun ⟨⟨c1a, c1b, c1c, c2⟩, ⟨c3, c4, c6⟩, c5, c7⟩ => ?_,
    fun ⟨c1a, c1b, c1c, c2, c3, c4, c5, c6, c7⟩ => ?_⟩
  · refine ⟨fun ξ hξ => (hMem F hFN q ξ ξ hξ hξ).mp (c1a ξ hξ),
      fun ξ hξ => (hMem F hFN q ξ ∅ hξ h01).mp (c1b ξ hξ),
      fun p hp hpq ξ₁ hξ₁ ξ₂ hξ₂ ξ₃ hξ₃ h12 h23 =>
        (hMem F hFN p ξ₁ ξ₃ hξ₁ hξ₃).mp (c1c p ((hDom p).mp hp).1
          ((hDom p).mp hp).2 hpq ξ₁ hξ₁ ξ₂ hξ₂ ξ₃ hξ₃
          ((hMem F hFN p ξ₁ ξ₂ hξ₁ hξ₂).mpr h12) ((hMem F hFN p ξ₂ ξ₃ hξ₂ hξ₃).mpr h23)),
      fun st hst ξ₁ hξ₁ ξ₂ hξ₂ h1 h2 p hp hpq => ?_,
      fun p hp hpq ξ' hξ' ξ hξ hM => ?_,
      fun n hn ξ hξ p hp hpq => ?_,
      fun g hgC ξ hξ p hp hpq => ?_,
      fun n hn ξ hξ p hp hpq => ?_,
      fun K hKN ξ hξ p hp hpq => ?_⟩
    · obtain ⟨r, hrP, hrD, hrp, ξ₃, hξ₃, h3, h31, h32⟩ := c2 st hst ξ₁ hξ₁ ξ₂ hξ₂
        ((hSt st hst ξ₁).mpr h1) ((hSt st hst ξ₂).mpr h2) p ((hDom p).mp hp).1
          ((hDom p).mp hp).2 hpq
      exact ⟨r, (hDom r).mpr ⟨hrP, hrD⟩, hrp, ξ₃, hξ₃, (hSt st hst ξ₃).mp h3,
        (hMem F hFN r ξ₃ ξ₁ hξ₃ hξ₁).mp h31, (hMem F hFN r ξ₃ ξ₂ hξ₃ hξ₂).mp h32⟩
    · exact (hStAll _ ξ).mp (fun s hs t ht η hη st hst h1 stη hstη h2 he =>
        (hStAll _ ξ').mp (c3 p ((hDom p).mp hp).1 ((hDom p).mp hp).2 hpq ξ' hξ' ξ hξ
          ((hMem F hFN p ξ' ξ hξ' hξ).mpr hM) s hs t ht η hη st hst h1 stη hstη h2 he))
    · obtain ⟨r, hrP, hrD, hrp, ξ', hξ', hM,
        hEx⟩ := c4 n hn ξ hξ p ((hDom p).mp hp).1 ((hDom p).mp hp).2 hpq
      exact ⟨r, (hDom r).mpr ⟨hrP, hrD⟩, hrp, ξ', hξ', (hMem F hFN r ξ' ξ hξ' hξ).mp hM,
        (hStEx _ ξ').mp hEx⟩
    · obtain ⟨r, hrP, hrD, hrp, ξ', hξ', N₀, hN₀, hM,
        hBr⟩ := c5 g hgC ξ hξ p ((hDom p).mp hp).1 ((hDom p).mp hp).2 hpq
      refine ⟨r, (hDom r).mpr ⟨hrP, hrD⟩, hrp, ξ', hξ', N₀, hN₀, (hMem F hFN r ξ' ξ hξ' hξ).mp hM,
        hBr.imp (fun h r' hr' hr'r ξ'' hξ'' hM'' => ?_) (fun h r' hr' hr'r ξ'' hξ'' hM'' => ?_)⟩
      · exact (hStAll _ ξ'').mp
          fun s'' hs'' t'' ht'' η'' hη'' st'' hst'' h1 stη'' hstη'' h2 he m hm hmn =>
          (hInA g hgC r' m (omega_subset_aleph1In (((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm))).mp
            (h r' ((hDom r').mp hr').1 ((hDom r').mp hr').2 hr'r ξ'' hξ''
              ((hMem F hFN r' ξ'' ξ' hξ'' hξ').mpr hM'')
              s'' hs'' t'' ht'' η'' hη'' st'' hst'' h1 stη'' hstη'' h2 he m hm hmn)
      · exact (hStAll _ ξ'').mp
          fun s'' hs'' t'' ht'' η'' hη'' st'' hst'' h1 stη'' hstη'' h2 he m hm hmn hA =>
          h r' ((hDom r').mp hr').1 ((hDom r').mp hr').2 hr'r ξ'' hξ''
            ((hMem F hFN r' ξ'' ξ' hξ'' hξ').mpr hM'')
            s'' hs'' t'' ht'' η'' hη'' st'' hst'' h1 stη'' hstη'' h2 he m hm hmn
            ((hInA g hgC r' m (omega_subset_aleph1In
              (((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm))).mpr hA)
    · obtain ⟨r, hrP, hrD, hrp, ξ', hξ', hM,
        hEx⟩ := c6 n hn ξ hξ p ((hDom p).mp hp).1 ((hDom p).mp hp).2 hpq
      exact ⟨r, (hDom r).mpr ⟨hrP, hrD⟩, hrp, ξ', hξ', (hMem F hFN r ξ' ξ hξ' hξ).mp hM,
        (hStEx _ ξ').mp hEx⟩
    · rcases c7 K hKN ξ hξ p ((hDom p).mp hp).1 ((hDom p).mp hp).2 hpq with
        ⟨r, hrP, hrD, hrp, hFail⟩ | ⟨r, hrP, hrD, hrp, ξ', hξ', N₀, hN₀, hM, hDomK⟩
      · refine Or.inl ⟨r, (hDom r).mpr ⟨hrP, hrD⟩, hrp, hFail.imp (fun ⟨n, hn, hNo⟩ => ⟨n, hn,
          fun y hy r' hr' hr'r hMK => hNo y hy r' ((hDom r').mp hr').1 ((hDom r').mp hr').2 hr'r
            ((hMem K hKN r' n y (omega_subset_aleph1In hn) (omega_subset_aleph1In hy)).mpr hMK)⟩)
          (fun ⟨n, hn, y₁, hy₁, y₂, hy₂, hne, h1, h2⟩ => ⟨n, hn, y₁, hy₁, y₂, hy₂, hne,
            (hMem K hKN r n y₁ (omega_subset_aleph1In hn) (omega_subset_aleph1In hy₁)).mp h1,
            (hMem K hKN r n y₂ (omega_subset_aleph1In hn) (omega_subset_aleph1In hy₂)).mp h2⟩)⟩
      · refine Or.inr ⟨r, (hDom r).mpr ⟨hrP, hrD⟩, hrp, ξ', hξ', N₀, hN₀,
          (hMem F hFN r ξ' ξ hξ' hξ).mp hM,
          fun r' hr' hr'r ξ'' hξ'' hM'' =>
            (hStAll _ ξ'').mp fun s'' hs'' t'' ht'' η'' hη'' st'' hst'' h1 stη'' hstη'' h2 he
            n hn hnn y₁ hy₁ y₂ hy₂ hny₂ hnsub hMK =>
            hDomK r' ((hDom r').mp hr').1 ((hDom r').mp hr').2 hr'r ξ'' hξ''
              ((hMem F hFN r' ξ'' ξ' hξ'' hξ').mpr hM'')
              s'' hs'' t'' ht'' η'' hη'' st'' hst'' h1 stη'' hstη'' h2 he n hn hnn y₁ hy₁ y₂ hy₂
                hny₂ hnsub
              ((hMem K hKN r' n y₁ (omega_subset_aleph1In hn) (omega_subset_aleph1In hy₁)).mpr hMK)⟩
  · refine ⟨⟨fun ξ hξ => (hMem F hFN q ξ ξ hξ hξ).mpr (c1a ξ hξ),
      fun ξ hξ => (hMem F hFN q ξ ∅ hξ h01).mpr (c1b ξ hξ),
      fun p hpP hpD hpq ξ₁ hξ₁ ξ₂ hξ₂ ξ₃ hξ₃ h12 h23 =>
        (hMem F hFN p ξ₁ ξ₃ hξ₁ hξ₃).mpr (c1c p ((hDom p).mpr ⟨hpP, hpD⟩) hpq ξ₁ hξ₁ ξ₂ hξ₂ ξ₃ hξ₃
          ((hMem F hFN p ξ₁ ξ₂ hξ₁ hξ₂).mp h12) ((hMem F hFN p ξ₂ ξ₃ hξ₂ hξ₃).mp h23)),
      fun st hst ξ₁ hξ₁ ξ₂ hξ₂ h1 h2 p hpP hpD hpq => ?_⟩,
      ⟨fun p hpP hpD hpq ξ' hξ' ξ hξ hM => ?_,
       fun n hn ξ hξ p hpP hpD hpq => ?_,
       fun n hn ξ hξ p hpP hpD hpq => ?_⟩,
      fun g hgC ξ hξ p hpP hpD hpq => ?_,
      fun K hKN ξ hξ p hpP hpD hpq => ?_⟩
    · obtain ⟨r, hr, hrp, ξ₃, hξ₃, h3, h31, h32⟩ := c2 st hst ξ₁ hξ₁ ξ₂ hξ₂
        ((hSt st hst ξ₁).mp h1) ((hSt st hst ξ₂).mp h2) p ((hDom p).mpr ⟨hpP, hpD⟩) hpq
      exact ⟨r, ((hDom r).mp hr).1, ((hDom r).mp hr).2, hrp, ξ₃, hξ₃, (hSt st hst ξ₃).mpr h3,
        (hMem F hFN r ξ₃ ξ₁ hξ₃ hξ₁).mpr h31, (hMem F hFN r ξ₃ ξ₂ hξ₃ hξ₂).mpr h32⟩
    · exact (hStAll _ ξ).mpr fun s hs t ht η hη he =>
        (hStAll _ ξ').mpr fun s' hs' t' ht' η' hη' he' =>
        c3 p ((hDom p).mpr ⟨hpP, hpD⟩) hpq ξ' hξ' ξ hξ ((hMem F hFN p ξ' ξ hξ' hξ).mp hM)
          s hs t ht η hη he s' hs' t' ht' η' hη' he'
    · obtain ⟨r, hr, hrp, ξ', hξ', hM, hEx⟩ := c4 n hn ξ hξ p ((hDom p).mpr ⟨hpP, hpD⟩) hpq
      exact ⟨r, ((hDom r).mp hr).1, ((hDom r).mp hr).2, hrp, ξ', hξ',
        (hMem F hFN r ξ' ξ hξ' hξ).mpr hM,
        (hStEx _ ξ').mpr hEx⟩
    · obtain ⟨r, hr, hrp, ξ', hξ', hM, hEx⟩ := c6 n hn ξ hξ p ((hDom p).mpr ⟨hpP, hpD⟩) hpq
      exact ⟨r, ((hDom r).mp hr).1, ((hDom r).mp hr).2, hrp, ξ', hξ',
        (hMem F hFN r ξ' ξ hξ' hξ).mpr hM,
        (hStEx _ ξ').mpr hEx⟩
    · obtain ⟨r, hr, hrp, ξ', hξ', N₀, hN₀, hM, hBr⟩ := c5 g hgC ξ hξ p ((hDom p).mpr ⟨hpP,
        hpD⟩) hpq
      refine ⟨r, ((hDom r).mp hr).1, ((hDom r).mp hr).2, hrp, ξ', hξ', N₀, hN₀,
        (hMem F hFN r ξ' ξ hξ' hξ).mpr hM,
        hBr.imp (fun h r' hr'P hr'D hr'r ξ'' hξ'' hM'' =>
          (hStAll _ ξ'').mpr fun s'' hs'' t'' ht'' η'' hη'' he m hm hmn =>
          (hInA g hgC r' m (omega_subset_aleph1In (((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm))).mpr
            (h r' ((hDom r').mpr ⟨hr'P,
              hr'D⟩) hr'r ξ'' hξ'' ((hMem F hFN r' ξ'' ξ' hξ'' hξ').mp hM'')
              s'' hs'' t'' ht'' η'' hη'' he m hm hmn))
        (fun h r' hr'P hr'D hr'r ξ'' hξ'' hM'' =>
          (hStAll _ ξ'').mpr fun s'' hs'' t'' ht'' η'' hη'' he m hm hmn hA =>
          h r' ((hDom r').mpr ⟨hr'P, hr'D⟩) hr'r ξ'' hξ'' ((hMem F hFN r' ξ'' ξ' hξ'' hξ').mp hM'')
            s'' hs'' t'' ht'' η'' hη'' he m hm hmn
            ((hInA g hgC r' m (omega_subset_aleph1In
              (((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm))).mp hA))⟩
    · rcases c7 K hKN ξ hξ p ((hDom p).mpr ⟨hpP, hpD⟩) hpq with
        ⟨r, hr, hrp, hFail⟩ | ⟨r, hr, hrp, ξ', hξ', N₀, hN₀, hM, hDomK⟩
      · refine Or.inl ⟨r, ((hDom r).mp hr).1, ((hDom r).mp hr).2, hrp, hFail.imp (fun ⟨n, hn,
          hNo⟩ => ⟨n, hn,
          fun y hy r' hr'P hr'D hr'r hMK => hNo y hy r' ((hDom r').mpr ⟨hr'P, hr'D⟩) hr'r
            ((hMem K hKN r' n y (omega_subset_aleph1In hn) (omega_subset_aleph1In hy)).mp hMK)⟩)
          (fun ⟨n, hn, y₁, hy₁, y₂, hy₂, hne, h1, h2⟩ => ⟨n, hn, y₁, hy₁, y₂, hy₂, hne,
            (hMem K hKN r n y₁ (omega_subset_aleph1In hn) (omega_subset_aleph1In hy₁)).mpr h1,
            (hMem K hKN r n y₂ (omega_subset_aleph1In hn) (omega_subset_aleph1In hy₂)).mpr h2⟩)⟩
      · refine Or.inr ⟨r, ((hDom r).mp hr).1, ((hDom r).mp hr).2, hrp, ξ', hξ', N₀, hN₀,
          (hMem F hFN r ξ' ξ hξ' hξ).mpr hM, fun r' hr'P hr'D hr'r ξ'' hξ'' hM'' =>
          (hStAll _ ξ'').mpr
            fun s'' hs'' t'' ht'' η'' hη'' he n hn hnn y₁ hy₁ y₂ hy₂ hny₂ hnsub hMK =>
            hDomK r' ((hDom r').mpr ⟨hr'P,
              hr'D⟩) hr'r ξ'' hξ'' ((hMem F hFN r' ξ'' ξ' hξ'' hξ').mp hM'')
              s'' hs'' t'' ht'' η'' hη'' he n hn hnn y₁ hy₁ y₂ hy₂ hny₂ hnsub
              ((hMem K hKN r' n y₁ (omega_subset_aleph1In hn) (omega_subset_aleph1In hy₁)).mp hMK)⟩

/-- `Definable1 M` for `∃ F ∈ fsNicePreorders M, b3Local7bGood M eStems α leα q F` at fixed
`α ∈ ω₂^M`. -/
private theorem b3_local7bGood_definable_exists {M : Set ZFSet.{u}} [TransitiveModel M]
    {eStems α leα : ZFSet.{u}} (heM : eStems ∈ M) (hα2 : α ∈ aleph2In M) (hleM : leα ∈ M) :
    Definable1 M (fun q => ∃ F ∈ fsNicePreorders M, b3Local7bGood M eStems α leα q F) := by
  obtain ⟨φ, _, hReal⟩ := b3_exists_local7bGood_formula
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem h2M
  have hFinWM : b3FinSubsetsIn M ZFSet.omega ∈ M := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M := finSeqs_mem_of_mem hW
  have hSM : ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega) ∈ M :=
    TransitiveModel.prod_mem hFinWM hFSWM
  have hαM : α ∈ M := TransitiveModel.trans h2M hα2
  -- Parameters `σ`: `0=α, 1=leα, 2=eStems, 3=ω₁, 4=P₂, 5=FinW, 6=FSW, 7=S, 8=ω, 9=∅, 10=S×ω₁,
  -- 11=Cnt, 12=Nice`
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => α | 1 => leα | 2 => eStems | 3 => aleph1In M | 4 => fsDomain M (aleph2In M)
    | 5 => b3FinSubsetsIn M ZFSet.omega | 6 => finSeqs ZFSet.omega
    | 7 => ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega)
    | 8 => ZFSet.omega | 9 => ∅
    | 10 => ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In M)
    | 11 => fsCntFuns M | _ => fsNicePreorders M
  have hσ : ∀ i, σ i ∈ M := fun
    | 0 => hαM | 1 => hleM | 2 => heM | 3 => h1M | 4 => hP2M | 5 => hFinWM | 6 => hFSWM
    | 7 => hSM | 8 => hW | 9 => TransitiveModel.empty_mem M | 10 => TransitiveModel.prod_mem hSM h1M
    | 11 => fsCntFuns_mem | _ + 12 => fsNicePreorders_mem
  -- Under `.ex` (`0=F`), outer `interleave ρ σ` is shifted by `+1`:
  -- `envCons F (interleave ρ σ)`: `0=F, 1=ρ 0 (=q), 2=σ 0 (=α), 4=σ 1 (=leα), 6=σ 2 (=eStems), ...,
  -- 26=σ 12 (=Nice)`!
  let mp : ℕ → ℕ
    | 0 => 2 | 1 => 4 | 2 => 1 | 3 => 0 | 4 => 6 | 5 => 8 | 6 => 10
    | 7 => 12 | 8 => 14 | 9 => 16 | 10 => 18 | 11 => 20 | 12 => 22 | 13 => 24 | _ => 26
  refine ⟨ZFFormula.ex ((ZFFormula.mem 0 26).and (φ.reindex mp)), σ, hσ, fun ρ hρ => ?_⟩
  simp only [realize_ex, realize_and, realize_mem, realize_reindex, envCons_zero, envCons_succ]
  have hNice : interleave ρ σ 25 = fsNicePreorders M := interleave_odd ρ σ 12
  rw [hNice]
  have hExIff : (∃ F ∈ M, F ∈ fsNicePreorders M ∧
      Realize M φ (envCons F (interleave ρ σ) ∘ mp)) ↔
      (∃ F ∈ fsNicePreorders M, Realize M φ (envCons F (interleave ρ σ) ∘ mp)) :=
    ⟨fun ⟨F, _, hFN, h⟩ => ⟨F, hFN, h⟩,
     fun ⟨F, hFN, h⟩ => ⟨F, TransitiveModel.trans fsNicePreorders_mem hFN, hFN, h⟩⟩
  rw [hExIff]
  refine exists_congr fun F => and_congr_right fun hFN => ?_
  have hEq : (envCons F (interleave ρ σ) ∘ mp) = (fun i => match i with
      | 0 => α | 1 => leα | 2 => ρ 0 | 3 => F | 4 => eStems
      | 5 => aleph1In M | 6 => fsDomain M (aleph2In M)
      | 7 => b3FinSubsetsIn M ZFSet.omega | 8 => finSeqs ZFSet.omega
      | 9 => ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega)
      | 10 => ZFSet.omega | 11 => ∅
      | 12 => ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega))
          (aleph1In M)
      | 13 => fsCntFuns M | _ => fsNicePreorders M) := by
    funext i
    match i with
    | 0 => exact interleave_odd ρ σ 0
    | 1 => exact interleave_odd ρ σ 1
    | 2 => exact interleave_even ρ σ 0
    | 3 => rfl
    | 4 => exact interleave_odd ρ σ 2
    | 5 => exact interleave_odd ρ σ 3
    | 6 => exact interleave_odd ρ σ 4
    | 7 => exact interleave_odd ρ σ 5
    | 8 => exact interleave_odd ρ σ 6
    | 9 => exact interleave_odd ρ σ 7
    | 10 => exact interleave_odd ρ σ 8
    | 11 => exact interleave_odd ρ σ 9
    | 12 => exact interleave_odd ρ σ 10
    | 13 => exact interleave_odd ρ σ 11
    | _ + 14 => exact interleave_odd ρ σ 12
  rw [hEq, hReal M heM hα2 hleM (hρ 0) hFN]

/-- `Definable3 M` for `α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ b3FSStage7bGood M eStems α leα F`.
-/
private theorem b3_fsStage7bGood_definable3 {M : Set ZFSet.{u}} [TransitiveModel M]
    {eStems : ZFSet.{u}} (heM : eStems ∈ M) :
    Definable3 M (fun α leα F => α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧
      b3FSStage7bGood M eStems α leα F) := by
  obtain ⟨φ, _, hReal⟩ := b3_exists_local7bGood_formula
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem h2M
  have hFinWM : b3FinSubsetsIn M ZFSet.omega ∈ M := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M := finSeqs_mem_of_mem hW
  have hSM : ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega) ∈ M :=
    TransitiveModel.prod_mem hFinWM hFSWM
  -- Parameters `σ`: `0=ω₂, 1=eStems, 2=ω₁, 3=P₂, 4=FinW, 5=FSW, 6=S, 7=ω, 8=∅, 9=S×ω₁, 10=Cnt,
  -- 11=Nice`
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => aleph2In M | 1 => eStems | 2 => aleph1In M | 3 => fsDomain M (aleph2In M)
    | 4 => b3FinSubsetsIn M ZFSet.omega | 5 => finSeqs ZFSet.omega
    | 6 => ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega)
    | 7 => ZFSet.omega | 8 => ∅
    | 9 => ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega)) (aleph1In M)
    | 10 => fsCntFuns M | _ => fsNicePreorders M
  have hσ : ∀ i, σ i ∈ M := fun
    | 0 => h2M | 1 => heM | 2 => h1M | 3 => hP2M | 4 => hFinWM | 5 => hFSWM | 6 => hSM
    | 7 => hW | 8 => TransitiveModel.empty_mem M | 9 => TransitiveModel.prod_mem hSM h1M
    | 10 => fsCntFuns_mem | _ + 11 => fsNicePreorders_mem
  -- `interleave ρ σ`: `0=ρ 0 (=α), 2=ρ 1 (=leα), 4=ρ 2 (=F), 1=σ 0 (=ω₂), 3=σ 1 (=eStems), ...,
  -- 23=σ 11 (=Nice)`!
  let mp : ℕ → ℕ
    | 0 => 0 | 1 => 2 | 2 => 17 | 3 => 4 | 4 => 3 | 5 => 5 | 6 => 7
    | 7 => 9 | 8 => 11 | 9 => 13 | 10 => 15 | 11 => 17 | 12 => 19 | 13 => 21 | _ => 23
  refine ⟨(ZFFormula.mem 0 1).and ((ZFFormula.mem 4 23).and (φ.reindex mp)), σ, hσ, fun ρ hρ => ?_⟩
  simp only [realize_and, realize_mem, realize_reindex]
  have h0 : interleave ρ σ 0 = ρ 0 := interleave_even ρ σ 0
  have h1 : interleave ρ σ 1 = aleph2In M := interleave_odd ρ σ 0
  have h4 : interleave ρ σ 4 = ρ 2 := interleave_even ρ σ 2
  have h23 : interleave ρ σ 23 = fsNicePreorders M := interleave_odd ρ σ 11
  rw [h0, h1, h4, h23]
  refine and_congr_right fun hα2 => and_congr_right fun hFN => ?_
  have hEq : (interleave ρ σ ∘ mp) = (fun i => match i with
      | 0 => ρ 0 | 1 => ρ 1 | 2 => ∅ | 3 => ρ 2 | 4 => eStems
      | 5 => aleph1In M | 6 => fsDomain M (aleph2In M)
      | 7 => b3FinSubsetsIn M ZFSet.omega | 8 => finSeqs ZFSet.omega
      | 9 => ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega)
      | 10 => ZFSet.omega | 11 => ∅
      | 12 => ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega))
          (aleph1In M)
      | 13 => fsCntFuns M | _ => fsNicePreorders M) := by
    funext i
    dsimp only [Function.comp_apply]
    match i with
    | 0 => exact interleave_even ρ σ 0
    | 1 => exact interleave_even ρ σ 1
    | 2 => exact interleave_odd ρ σ 8
    | 3 => exact interleave_even ρ σ 2
    | 4 => exact interleave_odd ρ σ 1
    | 5 => exact interleave_odd ρ σ 2
    | 6 => exact interleave_odd ρ σ 3
    | 7 => exact interleave_odd ρ σ 4
    | 8 => exact interleave_odd ρ σ 5
    | 9 => exact interleave_odd ρ σ 6
    | 10 => exact interleave_odd ρ σ 7
    | 11 => exact interleave_odd ρ σ 8
    | 12 => exact interleave_odd ρ σ 9
    | 13 => exact interleave_odd ρ σ 10
    | _ + 14 => exact interleave_odd ρ σ 11
  rw [hEq, hReal M heM hα2 (hρ 1) (TransitiveModel.empty_mem M) hFN]; rfl

/-- Helper for `b3_local7bGood_of_all_generics`: positive branch of clause (5). -/
private theorem b3_local7b_clause5_pos (M : CTM.{u}) {book α F eStems g ξ p ξ' N₀ p₁ A : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : eStems ∈ M.carrier)
    (hFN : F ∈ fsNicePreorders M.carrier) (hgC : g ∈ fsCntFuns M.carrier)
    (hξ : ξ ∈ aleph1In M.carrier) (hξ' : ξ' ∈ aleph1In M.carrier) (hN₀ : N₀ ∈ ZFSet.omega)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) G)
    (hp₁G : p₁ ∈ G) (hp₁p : (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)).Le p₁ p)
    {t₀ : ZFSet.{u}} (ht₀F : t₀ ∈ apply F (ZFSet.pair ξ' ξ)) (ht₀G : t₀ ∈ G)
    (hp₁t₀ : (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)).Le p₁ t₀)
    (hAIff : ∀ m ∈ ZFSet.omega, m ∈ A ↔ ∃ t ∈ apply g m, t ∈ genericSet
      (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) G)
    (hInA : ∀ ξ'' ∈ aleph1In M.carrier,
      ZFSet.pair ξ'' ξ' ∈ fsEvalRel M.carrier F (genericSet
        (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) G) →
      ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
      ∀ η'' ∈ aleph1In M.carrier,
        ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
        ∀ m ∈ s'', m ∉ N₀ → m ∈ A) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    ∃ r ∈ Pα.P, Pα.Le r p ∧ ∃ ξ' ∈ aleph1In M.carrier, ∃ N₀ ∈ ZFSet.omega,
      FSNameMem Pα.P Pα.le F r ξ' ξ ∧
      ((∀ r' ∈ Pα.P, Pα.Le r' r → ∀ ξ'' ∈ aleph1In M.carrier, FSNameMem Pα.P Pα.le F r' ξ'' ξ' →
        ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
        ∀ η'' ∈ aleph1In M.carrier, ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
        ∀ m ∈ s'', m ∉ N₀ → FSInA Pα.P Pα.le g r' m) ∨
       (∀ r' ∈ Pα.P, Pα.Le r' r → ∀ ξ'' ∈ aleph1In M.carrier, FSNameMem Pα.P Pα.le F r' ξ'' ξ' →
        ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
        ∀ η'' ∈ aleph1In M.carrier, ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
        ∀ m ∈ s'', m ∉ N₀ → ¬ FSInA Pα.P Pα.le g r' m)) := by
  have : TransitiveModel M.carrier := M.model
  let hα := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M.carrier := finSeqs_mem_of_mem hW
  have hSM : ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega) ∈ M.carrier :=
    TransitiveModel.prod_mem hFinWM hFSWM
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  have hFM : F ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFn :=
    ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hgM : g ∈ M.carrier := TransitiveModel.trans fsCntFuns_mem hgC
  have hgFn := ((TransitiveModel.mem_funsIn h1M (cntSubsetsIn_mem hP2M)).mp hgC).2
  have hMemIff := fun {K : ZFSet.{u}} (hKN : K ∈ fsNicePreorders M.carrier) {u ξ η} (huP : u ∈ Pα.P)
      (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) =>
    fsNameMem_iff_forall_generic M hBookM hBookFunc hα hKN huP hξ hη
  -- Bad set `E_in`: extensions `r'` forcing `ξ'' ≤ ξ'` and `m ∉ A` for some `m ∈ s(ξ'') \ N₀`!
  let E := ZFSet.sep (fun r' => ∃ ξ'' ∈ aleph1In M.carrier, FSNameMem Pα.P Pα.le F r' ξ'' ξ' ∧
      ∃ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∃ t'' ∈ finSeqs ZFSet.omega,
        ∃ η'' ∈ aleph1In M.carrier,
        ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems ∧
        ∃ m ∈ s'', m ∉ N₀ ∧ ∀ u ∈ Pα.P, ZFSet.pair u r' ∈ Pα.le → ¬ FSInA Pα.P Pα.le g u m) Pα.P
  have hEM : E ∈ M.carrier := by
    have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
      PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
    -- env: `0=r', 1=α, 2=leα, 3=F, 4=ξ', 5=eStems, 6=ω₁, 7=P₂, 8=FinW, 9=FSW, 10=S, 11=S×ω₁, 12=N₀,
    -- 13=g`
    let mF : ℕ → ℕ | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | 4 => 0 | 5 => 5 | _ => 8
    let mIn : ℕ → ℕ | 0 => 9 | 1 => 10 | 2 => 21 | 3 => 0 | 4 => 1 | _ => 15
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ'' ∈ ρ 6,
          (∀ q₀ ∈ ρ 7, dom q₀ ⊆ ρ 1 → ZFSet.pair q₀ (ρ 0) ∈ ρ 2 →
            ∃ r₀ ∈ ρ 7, dom r₀ ⊆ ρ 1 ∧ ZFSet.pair r₀ q₀ ∈ ρ 2 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ'' (ρ 4)) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 7 ∧ dom t ⊆ ρ 1 ∧ ZFSet.pair r₀ t ∈ ρ 2) ∧
          ∃ s'' ∈ ρ 8, ∃ t'' ∈ ρ 9, ∃ η'' ∈ ρ 6, ∃ st'' ∈ ρ 10, st'' = ZFSet.pair s'' t'' ∧
            ∃ stη'' ∈ ρ 11, stη'' = ZFSet.pair st'' η'' ∧ ZFSet.pair ξ'' stη'' ∈ ρ 5 ∧
            ∃ m ∈ s'', m ∉ ρ 12 ∧ ∀ u ∈ ρ 7, dom u ⊆ ρ 1 → ZFSet.pair u (ρ 0) ∈ ρ 2 →
              ¬ (∀ q₀ ∈ ρ 7, dom q₀ ⊆ ρ 1 → ZFSet.pair q₀ u ∈ ρ 2 →
                  ∃ r₀ ∈ ρ 7, dom r₀ ⊆ ρ 1 ∧ ZFSet.pair r₀ q₀ ∈ ρ 2 ∧
                    ∃ S ∈ ran (ρ 13), ZFSet.pair m S ∈ ρ 13 ∧
                      ∃ t ∈ S, t ∈ ρ 7 ∧ dom t ⊆ ρ 1 ∧ ZFSet.pair r₀ t ∈ ρ 2)) :=
      PureDelta0.bex 6 ((pureDelta0_fsNameMem.reindex mF).and
        (PureDelta0.bex 9 (PureDelta0.bex 11 (PureDelta0.bex 9 (PureDelta0.bex 14
          ((PureDelta0.isPair 3 2 0).and
          (PureDelta0.bex 16 ((PureDelta0.isPair 1 2 0).and ((PureDelta0.pair_mem 5 0 11).and
            (PureDelta0.bex 4 ((PureDelta0.mem 0 19).not.and
              (PureDelta0.ball 14 ((hDomSub 0 9).imp ((PureDelta0.pair_mem 0 8 10).imp
                ((pureDelta0_fsInA.reindex mIn).not)))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [α, Pα.le, F, ξ', eStems, aleph1In M.carrier, fsDomain M.carrier (aleph2In M.carrier),
       b3FinSubsetsIn M.carrier ZFSet.omega, finSeqs ZFSet.omega,
       ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega),
       ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
         (aleph1In M.carrier),
       N₀, g] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hαM
        · exact Pα.le_mem
        · exact hFM
        · exact TransitiveModel.trans h1M hξ'
        · exact heM
        · exact h1M
        · exact hP2M
        · exact hFinWM
        · exact hFSWM
        · exact hSM
        · exact TransitiveModel.prod_mem hSM h1M
        · exact TransitiveModel.trans hW hN₀
        · exact hgM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ hr' => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      have hDom := fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub (p := x)
      refine exists_congr fun ξ'' => and_congr_right fun hξ'' => and_congr ?_ ?_
      · have hApp := pair_apply_mem (isFunction_of_isFunc hFFn)
          ((dom_eq_of_isFunc hFFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ'', hξ'⟩)
        simp only [FSNameMem, Pα, fsIterPoset, hDom, and_imp]
        refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr_right fun _ => exists_congr fun r₀ =>
          ⟨fun ⟨h1, h2, h3, S, _, hS, t, ht, h4, h5, h6⟩ =>
            ⟨⟨h1, h2⟩, h3, t, ((isFunction_of_isFunc hFFn).2 _ S _ hS hApp) ▸ ht, ⟨h4, h5⟩, h6⟩,
           fun ⟨⟨h1, h2⟩, h3, t, ht, ⟨h4, h5⟩, h6⟩ =>
            ⟨h1, h2, h3, apply F (ZFSet.pair ξ'' ξ'), mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, h4, h5,
              h6⟩⟩
      · refine exists_congr fun s'' => and_congr_right fun hs'' => exists_congr fun t'' =>
          and_congr_right fun ht'' => exists_congr fun η'' => and_congr_right fun hη'' =>
          ⟨fun ⟨_, _, h1, _, _, h2, he, m, hm, hmn, hNo⟩ => ⟨h1 ▸ h2 ▸ he, m, hm, hmn,
            fun u hu hur hIn => by
            have hm1 := omega_subset_aleph1In (M :=
              M.carrier) (((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm)
            have hApp :=
              pair_apply_mem (isFunction_of_isFunc hgFn) ((dom_eq_of_isFunc hgFn).symm ▸ hm1)
            refine hNo u ((hDom u).mp hu).1 ((hDom u).mp hu).2 hur fun q₀ hq₀P hq₀D hq₀u => ?_
            obtain ⟨r₀, hr₀, hr₀q, t, ht, htP, hr₀t⟩ := hIn q₀ ((hDom q₀).mpr ⟨hq₀P, hq₀D⟩) hq₀u
            exact ⟨r₀, ((hDom r₀).mp hr₀).1, ((hDom r₀).mp hr₀).2, hr₀q, apply g m,
              mem_ran.mpr ⟨m, hApp⟩, hApp, t, ht, ((hDom t).mp htP).1, ((hDom t).mp htP).2, hr₀t⟩⟩,
           fun ⟨he, m, hm, hmn, hNo⟩ => ⟨ZFSet.pair s'' t'', ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩,
             rfl,
            ZFSet.pair (ZFSet.pair s'' t'') η'',
              ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩, hη''⟩,
            rfl, he, m, hm, hmn, fun u huP huD hur hIn => by
            have hm1 := omega_subset_aleph1In (M :=
              M.carrier) (((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm)
            have hApp :=
              pair_apply_mem (isFunction_of_isFunc hgFn) ((dom_eq_of_isFunc hgFn).symm ▸ hm1)
            refine hNo u ((hDom u).mpr ⟨huP, huD⟩) hur fun q₀ hq₀ hq₀u => ?_
            obtain ⟨r₀, hr₀P, hr₀D, hr₀q, S, _, hS, t, ht, htP, htD, hr₀t⟩ :=
              hIn q₀ ((hDom q₀).mp hq₀).1 ((hDom q₀).mp hq₀).2 hq₀u
            exact ⟨r₀, (hDom r₀).mpr ⟨hr₀P, hr₀D⟩, hr₀q, t,
              ((isFunction_of_isFunc hgFn).2 m S _ hS hApp) ▸ ht, (hDom t).mpr ⟨htP, htD⟩,
                hr₀t⟩⟩⟩) Pα.P_mem
  have hDisj : ∀ r' ∈ E, r' ∉ G := fun r' hr'E hr'G => by
    obtain ⟨hr'P, ξ'', hξ'', hM'', s'', hs'', t'', ht'', η'', hη'', hξ''e, m, hm, hmn,
      hNo⟩ := ZFSet.mem_sep.mp hr'E
    have hmA :=
      hInA ξ'' hξ''
      ((hMemIff hFN hr'P hξ'' hξ').mp hM'' G hG hr'G) s'' hs'' t'' ht'' η'' hη'' hξ''e m hm hmn
    have hmW := ((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm
    obtain ⟨t, ht, htG⟩ := (hAIff m hmW).mp hmA
    obtain ⟨u, huG, hur', hut⟩ := hG.directed hr'G ((mem_genericSet hG.subset).mp htG)
    exact hNo u (hG.subset huG) hur' fun v hvP hvu =>
      ⟨v, hvP, Pα.le_refl v hvP, t, ht, hG.subset ((mem_genericSet hG.subset).mp htG),
        Pα.le_trans hvu hut⟩
  obtain ⟨r, hrG, hrp₁, hAvoid⟩ := b3_exists_cond_avoiding_of_generic Pα hG hp₁G hEM hDisj
  have hrP := hG.subset hrG
  refine ⟨r, hrP, Pα.le_trans hrp₁ hp₁p, ξ', hξ', N₀, hN₀,
    (hMemIff hFN hrP hξ' hξ).mpr fun K hK hrK => mem_fsEvalRel.mpr ⟨hξ', hξ, t₀, ht₀F,
      (mem_genericSet hK.subset).mpr (hK.upward hrK (hG.subset (ht₀G))
        (Pα.le_trans hrp₁ hp₁t₀))⟩,
    Or.inl fun r' hr'P hr'r ξ'' hξ'' hM'' s'' hs'' t'' ht'' η'' hη'' hξ''e m hm hmn => ?_⟩
  -- Show `FSInA Pα.P Pα.le g r' m`: every `v ≤ r'` has an extension `u ≤ v` with `FSInA g u m`,
  -- hence `r₀ ≤ u` with `r₀ ≤ t ∈ g(m)`!
  intro v hvP hvr'
  have hvr := Pα.le_trans hvr' hr'r
  have hMv : FSNameMem Pα.P Pα.le F v ξ'' ξ' := fun w hwP hwv => hM'' w hwP (Pα.le_trans hwv hvr')
  have hvNotE := hAvoid v hvP hvr
  by_contra hNo
  refine hvNotE (ZFSet.mem_sep.mpr ⟨hvP, ξ'', hξ'', hMv, s'', hs'', t'', ht'', η'', hη'', hξ''e, m,
    hm, hmn,
    fun u huP huv hIn => hNo ?_⟩)
  obtain ⟨r₀, hr₀P, hr₀u, t, ht, htP, hr₀t⟩ := hIn u huP (Pα.le_refl u huP)
  exact ⟨r₀, hr₀P, Pα.le_trans hr₀u huv, t, ht, htP, hr₀t⟩

/-- Helper for `b3_local7bGood_of_all_generics`: negative branch of clause (5). -/
private theorem b3_local7b_clause5_neg (M : CTM.{u}) {book α F eStems g ξ p ξ' N₀ p₁ A : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : eStems ∈ M.carrier)
    (hFN : F ∈ fsNicePreorders M.carrier) (hgC : g ∈ fsCntFuns M.carrier)
    (hξ : ξ ∈ aleph1In M.carrier) (hξ' : ξ' ∈ aleph1In M.carrier) (hN₀ : N₀ ∈ ZFSet.omega)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) G)
    (hp₁G : p₁ ∈ G) (hp₁p : (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)).Le p₁ p)
    {t₀ : ZFSet.{u}} (ht₀F : t₀ ∈ apply F (ZFSet.pair ξ' ξ)) (ht₀G : t₀ ∈ G)
    (hp₁t₀ : (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)).Le p₁ t₀)
    (hAIff : ∀ m ∈ ZFSet.omega, m ∈ A ↔ ∃ t ∈ apply g m, t ∈ genericSet
      (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) G)
    (hOutA : ∀ ξ'' ∈ aleph1In M.carrier,
      ZFSet.pair ξ'' ξ' ∈ fsEvalRel M.carrier F (genericSet
        (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) G) →
      ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
      ∀ η'' ∈ aleph1In M.carrier,
        ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
        ∀ m ∈ s'', m ∉ N₀ → m ∉ A) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    ∃ r ∈ Pα.P, Pα.Le r p ∧ ∃ ξ' ∈ aleph1In M.carrier, ∃ N₀ ∈ ZFSet.omega,
      FSNameMem Pα.P Pα.le F r ξ' ξ ∧
      ((∀ r' ∈ Pα.P, Pα.Le r' r → ∀ ξ'' ∈ aleph1In M.carrier, FSNameMem Pα.P Pα.le F r' ξ'' ξ' →
        ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
        ∀ η'' ∈ aleph1In M.carrier, ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
        ∀ m ∈ s'', m ∉ N₀ → FSInA Pα.P Pα.le g r' m) ∨
       (∀ r' ∈ Pα.P, Pα.Le r' r → ∀ ξ'' ∈ aleph1In M.carrier, FSNameMem Pα.P Pα.le F r' ξ'' ξ' →
        ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
        ∀ η'' ∈ aleph1In M.carrier, ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
        ∀ m ∈ s'', m ∉ N₀ → ¬ FSInA Pα.P Pα.le g r' m)) := by
  have : TransitiveModel M.carrier := M.model
  let hα := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M.carrier := finSeqs_mem_of_mem hW
  have hSM : ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega) ∈ M.carrier :=
    TransitiveModel.prod_mem hFinWM hFSWM
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  have hFM : F ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFn :=
    ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hgM : g ∈ M.carrier := TransitiveModel.trans fsCntFuns_mem hgC
  have hgFn := ((TransitiveModel.mem_funsIn h1M (cntSubsetsIn_mem hP2M)).mp hgC).2
  have hMemIff := fun {K : ZFSet.{u}} (hKN : K ∈ fsNicePreorders M.carrier) {u ξ η} (huP : u ∈ Pα.P)
      (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) =>
    fsNameMem_iff_forall_generic M hBookM hBookFunc hα hKN huP hξ hη
  have hInAIff : ∀ {g' : ZFSet.{u}}, g' ∈ fsCntFuns M.carrier →
      ∀ {u ξ}, u ∈ Pα.P → ξ ∈ aleph1In M.carrier →
      (FSInA Pα.P Pα.le g' u ξ ↔
        ∀ (H : Set ZFSet.{u}), IsGeneric Pα H → u ∈ H → ∃ t ∈ apply g' ξ, t ∈ genericSet Pα H) := by
    intro g' hg' u ξ huP hξ1
    constructor
    · intro hIn H hH huH
      let D := ZFSet.sep (fun s => ∃ t ∈ apply g' ξ, Pα.Le s t) Pα.P
      have hDM : D ∈ M.carrier := by
        have hD1 := (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).toDefinable1 (M := M.carrier)
          [apply g' ξ, Pα.le] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl
            · exact apply_mem (TransitiveModel.trans fsCntFuns_mem hg')
                (TransitiveModel.trans h1M hξ1)
            · exact Pα.le_mem)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ,
            ForcingPoset.Le]) Pα.P_mem
      obtain ⟨s, hsH, hsD, _⟩ := hH.meets_denseBelow huH hDM fun v hvP hvu => by
        obtain ⟨s, hsP, hsv, t, ht, _, hst⟩ := hIn v hvP hvu
        exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, t, ht, hst⟩, hsv⟩
      obtain ⟨_, t, ht, hst⟩ := ZFSet.mem_sep.mp hsD
      have htgP : t ∈ Pα.P := (ZFSet.pair_mem_prod.mp (Pα.le_subset hst)).2
      exact ⟨t, ht, (mem_genericSet hH.subset).mpr (hH.upward hsH htgP hst)⟩
    · intro hAll' v hvP hvu
      obtain ⟨H, hH, hvH⟩ := exists_generic M Pα hvP
      obtain ⟨t, ht, htH⟩ := hAll' H hH (hH.upward hvH huP hvu)
      obtain ⟨s, hsH, hsv, hst⟩ := hH.directed hvH ((mem_genericSet hH.subset).mp htH)
      exact ⟨s, hH.subset hsH, hsv, t, ht, hH.subset ((mem_genericSet hH.subset).mp htH), hst⟩
  let E := ZFSet.sep (fun r' => ∃ ξ'' ∈ aleph1In M.carrier, FSNameMem Pα.P Pα.le F r' ξ'' ξ' ∧
      ∃ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∃ t'' ∈ finSeqs ZFSet.omega,
        ∃ η'' ∈ aleph1In M.carrier,
        ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems ∧
        ∃ m ∈ s'', m ∉ N₀ ∧ FSInA Pα.P Pα.le g r' m) Pα.P
  have hEM : E ∈ M.carrier := by
    let mF : ℕ → ℕ | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | 4 => 0 | 5 => 5 | _ => 8
    let mIn : ℕ → ℕ | 0 => 8 | 1 => 9 | 2 => 20 | 3 => 7 | 4 => 0 | _ => 14
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ'' ∈ ρ 6,
          (∀ q₀ ∈ ρ 7, dom q₀ ⊆ ρ 1 → ZFSet.pair q₀ (ρ 0) ∈ ρ 2 →
            ∃ r₀ ∈ ρ 7, dom r₀ ⊆ ρ 1 ∧ ZFSet.pair r₀ q₀ ∈ ρ 2 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ'' (ρ 4)) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 7 ∧ dom t ⊆ ρ 1 ∧ ZFSet.pair r₀ t ∈ ρ 2) ∧
          ∃ s'' ∈ ρ 8, ∃ t'' ∈ ρ 9, ∃ η'' ∈ ρ 6, ∃ st'' ∈ ρ 10, st'' = ZFSet.pair s'' t'' ∧
            ∃ stη'' ∈ ρ 11, stη'' = ZFSet.pair st'' η'' ∧ ZFSet.pair ξ'' stη'' ∈ ρ 5 ∧
            ∃ m ∈ s'', m ∉ ρ 12 ∧
              ∀ q₀ ∈ ρ 7, dom q₀ ⊆ ρ 1 → ZFSet.pair q₀ (ρ 0) ∈ ρ 2 →
                ∃ r₀ ∈ ρ 7, dom r₀ ⊆ ρ 1 ∧ ZFSet.pair r₀ q₀ ∈ ρ 2 ∧
                  ∃ S ∈ ran (ρ 13), ZFSet.pair m S ∈ ρ 13 ∧
                    ∃ t ∈ S, t ∈ ρ 7 ∧ dom t ⊆ ρ 1 ∧ ZFSet.pair r₀ t ∈ ρ 2) :=
      PureDelta0.bex 6 ((pureDelta0_fsNameMem.reindex mF).and
        (PureDelta0.bex 9 (PureDelta0.bex 11 (PureDelta0.bex 9 (PureDelta0.bex 14
          ((PureDelta0.isPair 3 2 0).and
          (PureDelta0.bex 16 ((PureDelta0.isPair 1 2 0).and ((PureDelta0.pair_mem 5 0 11).and
            (PureDelta0.bex 4 ((PureDelta0.mem 0 19).not.and
              (pureDelta0_fsInA.reindex mIn))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [α, Pα.le, F, ξ', eStems, aleph1In M.carrier, fsDomain M.carrier (aleph2In M.carrier),
       b3FinSubsetsIn M.carrier ZFSet.omega, finSeqs ZFSet.omega,
       ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega),
       ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
         (aleph1In M.carrier),
       N₀, g] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hαM
        · exact Pα.le_mem
        · exact hFM
        · exact TransitiveModel.trans h1M hξ'
        · exact heM
        · exact h1M
        · exact hP2M
        · exact hFinWM
        · exact hFSWM
        · exact hSM
        · exact TransitiveModel.prod_mem hSM h1M
        · exact TransitiveModel.trans hW hN₀
        · exact hgM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      have hDom := fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub (p := x)
      refine exists_congr fun ξ'' => and_congr_right fun hξ'' => and_congr ?_ ?_
      · have hApp := pair_apply_mem (isFunction_of_isFunc hFFn)
          ((dom_eq_of_isFunc hFFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ'', hξ'⟩)
        simp only [FSNameMem, Pα, fsIterPoset, hDom, and_imp]
        refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr_right fun _ => exists_congr fun r₀ =>
          ⟨fun ⟨h1, h2, h3, S, _, hS, t, ht, h4, h5, h6⟩ =>
            ⟨⟨h1, h2⟩, h3, t, ((isFunction_of_isFunc hFFn).2 _ S _ hS hApp) ▸ ht, ⟨h4, h5⟩, h6⟩,
           fun ⟨⟨h1, h2⟩, h3, t, ht, ⟨h4, h5⟩, h6⟩ =>
            ⟨h1, h2, h3, apply F (ZFSet.pair ξ'' ξ'), mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, h4, h5,
              h6⟩⟩
      · refine exists_congr fun s'' => and_congr_right fun hs'' => exists_congr fun t'' =>
          and_congr_right fun ht'' => exists_congr fun η'' => and_congr_right fun hη'' =>
          ⟨fun ⟨_, _, h1, _, _, h2, he, m, hm, hmn, hIn⟩ => ⟨h1 ▸ h2 ▸ he, m, hm, hmn,
            fun q₀ hq₀ hq₀r => by
            have hm1 := omega_subset_aleph1In (M :=
              M.carrier) (((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm)
            have hApp :=
              pair_apply_mem (isFunction_of_isFunc hgFn) ((dom_eq_of_isFunc hgFn).symm ▸ hm1)
            obtain ⟨r₀, hr₀P, hr₀D, hr₀q, S, _, hS, t, ht, htP, htD, hr₀t⟩ :=
              hIn q₀ ((hDom q₀).mp hq₀).1 ((hDom q₀).mp hq₀).2 hq₀r
            exact ⟨r₀, (hDom r₀).mpr ⟨hr₀P, hr₀D⟩, hr₀q, t,
              ((isFunction_of_isFunc hgFn).2 m S _ hS hApp) ▸ ht, (hDom t).mpr ⟨htP, htD⟩, hr₀t⟩⟩,
           fun ⟨he, m, hm, hmn, hIn⟩ => ⟨ZFSet.pair s'' t'', ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩,
             rfl,
            ZFSet.pair (ZFSet.pair s'' t'') η'',
              ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩, hη''⟩,
            rfl, he, m, hm, hmn, fun q₀ hq₀P hq₀D hq₀r => by
            have hm1 := omega_subset_aleph1In (M :=
              M.carrier) (((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm)
            have hApp :=
              pair_apply_mem (isFunction_of_isFunc hgFn) ((dom_eq_of_isFunc hgFn).symm ▸ hm1)
            obtain ⟨r₀, hr₀, hr₀q, t, ht, htP, hr₀t⟩ := hIn q₀ ((hDom q₀).mpr ⟨hq₀P, hq₀D⟩) hq₀r
            exact ⟨r₀, ((hDom r₀).mp hr₀).1, ((hDom r₀).mp hr₀).2, hr₀q, apply g m,
              mem_ran.mpr ⟨m, hApp⟩, hApp, t, ht, ((hDom t).mp htP).1, ((hDom t).mp htP).2,
                hr₀t⟩⟩⟩) Pα.P_mem
  have hDisj : ∀ r' ∈ E, r' ∉ G := fun r' hr'E hr'G => by
    obtain ⟨hr'P, ξ'', hξ'', hM'', s'', hs'', t'', ht'', η'', hη'', hξ''e, m, hm, hmn,
      hIn⟩ := ZFSet.mem_sep.mp hr'E
    have hmW := ((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm
    exact hOutA ξ'' hξ''
      ((hMemIff hFN hr'P hξ'' hξ').mp hM'' G hG hr'G) s'' hs'' t'' ht'' η'' hη'' hξ''e m hm hmn
      ((hAIff m hmW).mpr ((hInAIff hgC hr'P (omega_subset_aleph1In hmW)).mp hIn G hG hr'G))
  obtain ⟨r, hrG, hrp₁, hAvoid⟩ := b3_exists_cond_avoiding_of_generic Pα hG hp₁G hEM hDisj
  have hrP := hG.subset hrG
  refine ⟨r, hrP, Pα.le_trans hrp₁ hp₁p, ξ', hξ', N₀, hN₀,
    (hMemIff hFN hrP hξ' hξ).mpr fun K hK hrK => mem_fsEvalRel.mpr ⟨hξ', hξ, t₀, ht₀F,
      (mem_genericSet hK.subset).mpr (hK.upward hrK (hG.subset (ht₀G))
        (Pα.le_trans hrp₁ hp₁t₀))⟩,
    Or.inr fun r' hr'P hr'r ξ'' hξ'' hM'' s'' hs'' t'' ht'' η'' hη'' hξ''e m hm hmn hIn =>
      hAvoid r' hr'P hr'r (ZFSet.mem_sep.mpr ⟨hr'P, ξ'', hξ'', hM'', s'', hs'', t'', ht'', η'',
        hη'', hξ''e, m, hm, hmn, hIn⟩)⟩

/-- Helper for `b3_local7bGood_of_all_generics`: function branch of clause (7). -/
private theorem b3_local7b_clause7_fn (M : CTM.{u}) {book α F eStems K ξ p ξ' N₀ p₁ gk : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : eStems ∈ M.carrier)
    (hFN : F ∈ fsNicePreorders M.carrier) (hKN : K ∈ fsNicePreorders M.carrier)
    (hξ : ξ ∈ aleph1In M.carrier) (hξ' : ξ' ∈ aleph1In M.carrier) (hN₀ : N₀ ∈ ZFSet.omega)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) G)
    (hp₁G : p₁ ∈ G) (hp₁p : (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)).Le p₁ p)
    {t₀ : ZFSet.{u}} (ht₀F : t₀ ∈ apply F (ZFSet.pair ξ' ξ)) (ht₀G : t₀ ∈ G)
    (hp₁t₀ : (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)).Le p₁ t₀)
    (hgkIff : ∀ n ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega,
      ZFSet.pair n y ∈ gk ↔ ZFSet.pair n y ∈ fsEvalRel M.carrier K (genericSet
        (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) G))
    (hDomG : ∀ ξ'' ∈ aleph1In M.carrier,
      ZFSet.pair ξ'' ξ' ∈ fsEvalRel M.carrier F (genericSet
        (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) G) →
      ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
      ∀ η'' ∈ aleph1In M.carrier,
        ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
        ∀ n ∈ ZFSet.omega, n ∉ N₀ → ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
          ZFSet.pair n y₁ ∈ gk → ZFSet.pair n y₂ ∈ t'' → y₁ ⊆ y₂) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    (∃ r ∈ Pα.P, Pα.Le r p ∧
      ((∃ n ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega, ∀ r' ∈ Pα.P, Pα.Le r' r →
        ¬ FSNameMem Pα.P Pα.le K r' n y) ∨
       (∃ n ∈ ZFSet.omega, ∃ y₁ ∈ ZFSet.omega, ∃ y₂ ∈ ZFSet.omega, y₁ ≠ y₂ ∧
         FSNameMem Pα.P Pα.le K r n y₁ ∧ FSNameMem Pα.P Pα.le K r n y₂))) ∨
    (∃ r ∈ Pα.P, Pα.Le r p ∧
      ∃ ξ' ∈ aleph1In M.carrier, ∃ N₀ ∈ ZFSet.omega, FSNameMem Pα.P Pα.le F r ξ' ξ ∧
        ∀ r' ∈ Pα.P, Pα.Le r' r → ∀ ξ'' ∈ aleph1In M.carrier, FSNameMem Pα.P Pα.le F r' ξ'' ξ' →
          ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
          ∀ η'' ∈ aleph1In M.carrier,
            ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
          ∀ n ∈ ZFSet.omega, n ∉ N₀ → ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
            ZFSet.pair n y₂ ∈ t'' → ¬ y₁ ⊆ y₂ → ¬ FSNameMem Pα.P Pα.le K r' n y₁) := by
  have : TransitiveModel M.carrier := M.model
  let hα := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M.carrier := finSeqs_mem_of_mem hW
  have hSM : ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega) ∈ M.carrier :=
    TransitiveModel.prod_mem hFinWM hFSWM
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  have hFM : F ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFn :=
    ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hKM : K ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hKN
  have hKFn :=
    ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hKN).2
  have hMemIff :=
    fun {K' : ZFSet.{u}} (hK'N : K' ∈ fsNicePreorders M.carrier) {u ξ η} (huP : u ∈ Pα.P)
      (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) =>
    fsNameMem_iff_forall_generic M hBookM hBookFunc hα hK'N huP hξ hη
  let E := ZFSet.sep (fun r' => ∃ ξ'' ∈ aleph1In M.carrier, FSNameMem Pα.P Pα.le F r' ξ'' ξ' ∧
      ∃ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∃ t'' ∈ finSeqs ZFSet.omega,
        ∃ η'' ∈ aleph1In M.carrier,
        ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems ∧
        ∃ n ∈ ZFSet.omega, n ∉ N₀ ∧ ∃ y₁ ∈ ZFSet.omega, ∃ y₂ ∈ ZFSet.omega,
          ZFSet.pair n y₂ ∈ t'' ∧ ¬ (y₁ ⊆ y₂) ∧ FSNameMem Pα.P Pα.le K r' n y₁) Pα.P
  have hEM : E ∈ M.carrier := by
    -- env: `0=r', 1=α, 2=leα, 3=F, 4=ξ', 5=eStems, 6=ω₁, 7=P₂, 8=FinW, 9=FSW, 10=S, 11=S×ω₁, 12=N₀,
    -- 13=ω, 14=K`
    let mF : ℕ → ℕ | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | 4 => 0 | 5 => 5 | _ => 8
    let mK : ℕ → ℕ | 0 => 10 | 1 => 11 | 2 => 23 | 3 => 9 | 4 => 2 | 5 => 1 | _ => 16
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ'' ∈ ρ 6,
          (∀ q₀ ∈ ρ 7, dom q₀ ⊆ ρ 1 → ZFSet.pair q₀ (ρ 0) ∈ ρ 2 →
            ∃ r₀ ∈ ρ 7, dom r₀ ⊆ ρ 1 ∧ ZFSet.pair r₀ q₀ ∈ ρ 2 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ'' (ρ 4)) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 7 ∧ dom t ⊆ ρ 1 ∧ ZFSet.pair r₀ t ∈ ρ 2) ∧
          ∃ s'' ∈ ρ 8, ∃ t'' ∈ ρ 9, ∃ η'' ∈ ρ 6, ∃ st'' ∈ ρ 10, st'' = ZFSet.pair s'' t'' ∧
            ∃ stη'' ∈ ρ 11, stη'' = ZFSet.pair st'' η'' ∧ ZFSet.pair ξ'' stη'' ∈ ρ 5 ∧
            ∃ n ∈ ρ 13, n ∉ ρ 12 ∧ ∃ y₁ ∈ ρ 13, ∃ y₂ ∈ ρ 13,
              ZFSet.pair n y₂ ∈ t'' ∧ ¬ (∀ k ∈ y₁, k ∈ y₂) ∧
              ∀ q₀ ∈ ρ 7, dom q₀ ⊆ ρ 1 → ZFSet.pair q₀ (ρ 0) ∈ ρ 2 →
                ∃ r₀ ∈ ρ 7, dom r₀ ⊆ ρ 1 ∧ ZFSet.pair r₀ q₀ ∈ ρ 2 ∧
                  ∃ S ∈ ran (ρ 14), ZFSet.pair (ZFSet.pair n y₁) S ∈ ρ 14 ∧
                    ∃ t ∈ S, t ∈ ρ 7 ∧ dom t ⊆ ρ 1 ∧ ZFSet.pair r₀ t ∈ ρ 2) :=
      PureDelta0.bex 6 ((pureDelta0_fsNameMem.reindex mF).and
        (PureDelta0.bex 9 (PureDelta0.bex 11 (PureDelta0.bex 9 (PureDelta0.bex 14
          ((PureDelta0.isPair 3 2 0).and
          (PureDelta0.bex 16 ((PureDelta0.isPair 1 2 0).and ((PureDelta0.pair_mem 5 0 11).and
            (PureDelta0.bex 19 ((PureDelta0.mem 0 19).not.and
              (PureDelta0.bex 20 (PureDelta0.bex 21 ((PureDelta0.pair_mem 2 0 6).and
                (((PureDelta0.ball 1 (PureDelta0.mem 0 1)).not).and
                  (pureDelta0_fsNameMem.reindex mK))))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [α, Pα.le, F, ξ', eStems, aleph1In M.carrier, fsDomain M.carrier (aleph2In M.carrier),
       b3FinSubsetsIn M.carrier ZFSet.omega, finSeqs ZFSet.omega,
       ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega),
       ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
         (aleph1In M.carrier),
       N₀, ZFSet.omega, K] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
          rfl
        · exact hαM
        · exact Pα.le_mem
        · exact hFM
        · exact TransitiveModel.trans h1M hξ'
        · exact heM
        · exact h1M
        · exact hP2M
        · exact hFinWM
        · exact hFSWM
        · exact hSM
        · exact TransitiveModel.prod_mem hSM h1M
        · exact TransitiveModel.trans hW hN₀
        · exact hW
        · exact hKM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      have hDom := fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub (p := x)
      refine exists_congr fun ξ'' => and_congr_right fun hξ'' => and_congr ?_ ?_
      · have hApp := pair_apply_mem (isFunction_of_isFunc hFFn)
          ((dom_eq_of_isFunc hFFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ'', hξ'⟩)
        simp only [FSNameMem, Pα, fsIterPoset, hDom, and_imp]
        refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr_right fun _ => exists_congr fun r₀ =>
          ⟨fun ⟨h1, h2, h3, S, _, hS, t, ht, h4, h5, h6⟩ =>
            ⟨⟨h1, h2⟩, h3, t, ((isFunction_of_isFunc hFFn).2 _ S _ hS hApp) ▸ ht, ⟨h4, h5⟩, h6⟩,
           fun ⟨⟨h1, h2⟩, h3, t, ht, ⟨h4, h5⟩, h6⟩ =>
            ⟨h1, h2, h3, apply F (ZFSet.pair ξ'' ξ'), mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, h4, h5,
              h6⟩⟩
      · refine exists_congr fun s'' => and_congr_right fun hs'' => exists_congr fun t'' =>
          and_congr_right fun ht'' => exists_congr fun η'' => and_congr_right fun hη'' =>
          ⟨fun ⟨_, _, h1, _, _, h2, he, n, hn, hnn, y₁, hy₁, y₂, hy₂, hny₂, hns, hMK⟩ =>
            ⟨h1 ▸ h2 ▸ he, n, hn, hnn, y₁, hy₁, y₂, hy₂, hny₂, hns, fun q₀ hq₀ hq₀r => by
              have hApp :=
                pair_apply_mem (isFunction_of_isFunc hKFn) ((dom_eq_of_isFunc hKFn).symm ▸
                ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In hn, omega_subset_aleph1In hy₁⟩)
              obtain ⟨r₀, hr₀P, hr₀D, hr₀q, S, _, hS, t, ht, htP, htD, hr₀t⟩ :=
                hMK q₀ ((hDom q₀).mp hq₀).1 ((hDom q₀).mp hq₀).2 hq₀r
              exact ⟨r₀, (hDom r₀).mpr ⟨hr₀P, hr₀D⟩, hr₀q, t,
                ((isFunction_of_isFunc hKFn).2 _ S _ hS hApp) ▸ ht, (hDom t).mpr ⟨htP, htD⟩, hr₀t⟩⟩,
           fun ⟨he, n, hn, hnn, y₁, hy₁, y₂, hy₂, hny₂, hns, hMK⟩ =>
            ⟨ZFSet.pair s'' t'', ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩, rfl,
             ZFSet.pair (ZFSet.pair s'' t'') η'',
               ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩, hη''⟩,
             rfl, he, n, hn, hnn, y₁, hy₁, y₂, hy₂, hny₂, hns, fun q₀ hq₀P hq₀D hq₀r => by
              have hApp :=
                pair_apply_mem (isFunction_of_isFunc hKFn) ((dom_eq_of_isFunc hKFn).symm ▸
                ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In hn, omega_subset_aleph1In hy₁⟩)
              obtain ⟨r₀, hr₀, hr₀q, t, ht, htP, hr₀t⟩ := hMK q₀ ((hDom q₀).mpr ⟨hq₀P, hq₀D⟩) hq₀r
              exact ⟨r₀, ((hDom r₀).mp hr₀).1, ((hDom r₀).mp hr₀).2, hr₀q,
                apply K (ZFSet.pair n y₁),
                mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, ((hDom t).mp htP).1, ((hDom t).mp htP).2,
                  hr₀t⟩⟩⟩) Pα.P_mem
  have hDisj : ∀ r' ∈ E, r' ∉ G := fun r' hr'E hr'G => by
    obtain ⟨hr'P, ξ'', hξ'', hM'', s'', hs'', t'', ht'', η'', hη'', hξ''e,
      n, hn, hnn, y₁, hy₁, y₂, hy₂, hny₂, hns, hMK⟩ := ZFSet.mem_sep.mp hr'E
    exact hns (hDomG ξ'' hξ'' ((hMemIff hFN hr'P hξ'' hξ').mp hM'' G hG hr'G)
      s'' hs'' t'' ht'' η'' hη'' hξ''e n hn hnn y₁ hy₁ y₂ hy₂
      ((hgkIff n hn y₁ hy₁).mpr ((hMemIff hKN hr'P (omega_subset_aleph1In hn)
        (omega_subset_aleph1In hy₁)).mp hMK G hG hr'G)) hny₂)
  obtain ⟨r, hrG, hrp₁, hAvoid⟩ := b3_exists_cond_avoiding_of_generic Pα hG hp₁G hEM hDisj
  have hrP := hG.subset hrG
  refine Or.inr ⟨r, hrP, Pα.le_trans hrp₁ hp₁p, ξ', hξ', N₀, hN₀,
    (hMemIff hFN hrP hξ' hξ).mpr fun K₀ hK₀ hrK₀ => mem_fsEvalRel.mpr ⟨hξ', hξ, t₀, ht₀F,
      (mem_genericSet hK₀.subset).mpr (hK₀.upward hrK₀ (hG.subset (ht₀G))
        (Pα.le_trans hrp₁ hp₁t₀))⟩,
    fun r' hr'P hr'r ξ'' hξ'' hM'' s'' hs'' t'' ht'' η'' hη'' hξ''e n hn hnn y₁ hy₁ y₂ hy₂ hny₂ hns
      hMK =>
      hAvoid r' hr'P hr'r (ZFSet.mem_sep.mpr ⟨hr'P, ξ'', hξ'', hM'', s'', hs'', t'', ht'', η'',
        hη'', hξ''e,
        n, hn, hnn, y₁, hy₁, y₂, hy₂, hny₂, hns, hMK⟩)⟩

/-- Helper for `b3_local7bGood_of_all_generics`: non-function branch of clause (7). -/
private theorem b3_local7b_clause7_notfn (M : CTM.{u}) {book α F eStems K ξ p gk : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hKN : K ∈ fsNicePreorders M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) G)
    (hpG : p ∈ G)
    (hgkSub : gk ⊆ ZFSet.prod ZFSet.omega ZFSet.omega)
    (hgkIff : ∀ n ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega,
      ZFSet.pair n y ∈ gk ↔ ZFSet.pair n y ∈ fsEvalRel M.carrier K (genericSet
        (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) G))
    (hFn : ¬ ZFSet.IsFunc ZFSet.omega ZFSet.omega gk) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    (∃ r ∈ Pα.P, Pα.Le r p ∧
      ((∃ n ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega, ∀ r' ∈ Pα.P, Pα.Le r' r →
        ¬ FSNameMem Pα.P Pα.le K r' n y) ∨
       (∃ n ∈ ZFSet.omega, ∃ y₁ ∈ ZFSet.omega, ∃ y₂ ∈ ZFSet.omega, y₁ ≠ y₂ ∧
         FSNameMem Pα.P Pα.le K r n y₁ ∧ FSNameMem Pα.P Pα.le K r n y₂))) ∨
    (∃ r ∈ Pα.P, Pα.Le r p ∧
      ∃ ξ' ∈ aleph1In M.carrier, ∃ N₀ ∈ ZFSet.omega, FSNameMem Pα.P Pα.le F r ξ' ξ ∧
        ∀ r' ∈ Pα.P, Pα.Le r' r → ∀ ξ'' ∈ aleph1In M.carrier, FSNameMem Pα.P Pα.le F r' ξ'' ξ' →
          ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
          ∀ η'' ∈ aleph1In M.carrier,
            ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
          ∀ n ∈ ZFSet.omega, n ∉ N₀ → ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
            ZFSet.pair n y₂ ∈ t'' → ¬ y₁ ⊆ y₂ → ¬ FSNameMem Pα.P Pα.le K r' n y₁) := by
  have : TransitiveModel M.carrier := M.model
  let hα := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  have hKM : K ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hKN
  have hKFn :=
    ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hKN).2
  have hMemIff :=
    fun {K' : ZFSet.{u}} (hK'N : K' ∈ fsNicePreorders M.carrier) {u ξ η} (huP : u ∈ Pα.P)
      (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) =>
    fsNameMem_iff_forall_generic M hBookM hBookFunc hα hK'N huP hξ hη
  have hNotTot : ¬ (∀ n ∈ ZFSet.omega, ∃! y, ZFSet.pair n y ∈ gk) := fun hTot => hFn ⟨hgkSub, hTot⟩
  push Not at hNotTot
  obtain ⟨n, hnW, hFailN⟩ := hNotTot
  by_cases hExY : ∃ y ∈ ZFSet.omega, ZFSet.pair n y ∈ gk
  · obtain ⟨y₁, hy₁, hny₁⟩ := hExY
    have hExY₂ : ∃ y₂ ∈ ZFSet.omega, y₂ ≠ y₁ ∧ ZFSet.pair n y₂ ∈ gk := by
      by_contra hAllEq
      push Not at hAllEq
      refine hFailN ⟨y₁, hny₁, fun y₂ hny₂ => ?_⟩
      by_contra hne
      exact hAllEq y₂ (ZFSet.pair_mem_prod.mp (hgkSub hny₂)).2 hne hny₂
    obtain ⟨y₂, hy₂, hne, hny₂⟩ := hExY₂
    obtain ⟨_, _, t₁, ht₁K, ht₁G⟩ := mem_fsEvalRel.mp ((hgkIff n hnW y₁ hy₁).mp hny₁)
    obtain ⟨_, _, t₂, ht₂K, ht₂G⟩ := mem_fsEvalRel.mp ((hgkIff n hnW y₂ hy₂).mp hny₂)
    obtain ⟨r₁, hr₁G, hr₁p, hr₁t₁⟩ := hG.directed hpG ((mem_genericSet hG.subset).mp ht₁G)
    obtain ⟨r, hrG, hrr₁, hrt₂⟩ := hG.directed hr₁G ((mem_genericSet hG.subset).mp ht₂G)
    have hrP := hG.subset hrG
    refine Or.inl ⟨r, hrP, Pα.le_trans hrr₁ hr₁p,
      Or.inr ⟨n, hnW, y₁, hy₁, y₂, hy₂, fun h => hne h.symm,
        (hMemIff hKN hrP (omega_subset_aleph1In hnW) (omega_subset_aleph1In hy₁)).mpr
          fun K₀ hK₀ hrK₀ =>
          mem_fsEvalRel.mpr ⟨omega_subset_aleph1In hnW, omega_subset_aleph1In hy₁, t₁, ht₁K,
            (mem_genericSet hK₀.subset).mpr (hK₀.upward hrK₀ (hG.subset
              ((mem_genericSet hG.subset).mp ht₁G))
              (Pα.le_trans hrr₁ hr₁t₁))⟩,
        (hMemIff hKN hrP (omega_subset_aleph1In hnW) (omega_subset_aleph1In hy₂)).mpr
          fun K₀ hK₀ hrK₀ =>
          mem_fsEvalRel.mpr ⟨omega_subset_aleph1In hnW, omega_subset_aleph1In hy₂, t₂, ht₂K,
            (mem_genericSet hK₀.subset).mpr (hK₀.upward hrK₀ (hG.subset
              ((mem_genericSet hG.subset).mp ht₂G)) hrt₂)⟩⟩⟩
  · -- `n ∉ dom gk`: avoid `E = { r' ∈ Pα | ∃ y ∈ ω, FSNameMem K r' n y }`!
    let E := ZFSet.sep (fun r' => ∃ y ∈ ZFSet.omega, FSNameMem Pα.P Pα.le K r' n y) Pα.P
    have hEM : E ∈ M.carrier := by
      let mK : ℕ → ℕ | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | 4 => 5 | 5 => 0 | _ => 6
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ y ∈ ρ 6, ∀ q₀ ∈ ρ 5, dom q₀ ⊆ ρ 1 → ZFSet.pair q₀ (ρ 0) ∈ ρ 2 →
            ∃ r₀ ∈ ρ 5, dom r₀ ⊆ ρ 1 ∧ ZFSet.pair r₀ q₀ ∈ ρ 2 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair (ρ 4) y) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 5 ∧ dom t ⊆ ρ 1 ∧ ZFSet.pair r₀ t ∈ ρ 2) :=
        PureDelta0.bex 6 (pureDelta0_fsNameMem.reindex mK)
      have hD1 := hRaw.toDefinable1 (M := M.carrier)
        [α, Pα.le, K, n, fsDomain M.carrier (aleph2In M.carrier), ZFSet.omega] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact hαM
          · exact Pα.le_mem
          · exact hKM
          · exact TransitiveModel.trans hW hnW
          · exact hP2M
          · exact hW)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        have hDom := fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub (p := x)
        refine exists_congr fun y => and_congr_right fun hy => ?_
        have hApp := pair_apply_mem (isFunction_of_isFunc hKFn) ((dom_eq_of_isFunc hKFn).symm ▸
          ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In hnW, omega_subset_aleph1In hy⟩)
        simp only [FSNameMem, Pα, fsIterPoset, hDom, and_imp]
        refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr_right fun _ => exists_congr fun r₀ =>
          ⟨fun ⟨h1, h2, h3, S, _, hS, t, ht, h4, h5, h6⟩ =>
            ⟨⟨h1, h2⟩, h3, t, ((isFunction_of_isFunc hKFn).2 _ S _ hS hApp) ▸ ht, ⟨h4, h5⟩, h6⟩,
           fun ⟨⟨h1, h2⟩, h3, t, ht, ⟨h4, h5⟩, h6⟩ =>
            ⟨h1, h2, h3, apply K (ZFSet.pair n y), mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, h4, h5,
              h6⟩⟩) Pα.P_mem
    have hDisj : ∀ r' ∈ E, r' ∉ G := fun r' hr'E hr'G => by
      obtain ⟨hr'P, y, hy, hMK⟩ := ZFSet.mem_sep.mp hr'E
      exact hExY ⟨y, hy, (hgkIff n hnW y hy).mpr ((hMemIff hKN hr'P (omega_subset_aleph1In hnW)
        (omega_subset_aleph1In hy)).mp hMK G hG hr'G)⟩
    obtain ⟨r, hrG, hrp, hAvoid⟩ := b3_exists_cond_avoiding_of_generic Pα hG hpG hEM hDisj
    exact Or.inl ⟨r, hG.subset hrG, hrp, Or.inl ⟨n, hnW, fun y hy r' hr'P hr'r hMK =>
      hAvoid r' hr'P hr'r (ZFSet.mem_sep.mpr ⟨hr'P, y, hy, hMK⟩)⟩⟩

/-- Semantic → Syntactic: if every generic `G ∋ q` on `P_α` satisfies `b3Stage7bProps` for
`fsEvalRel F G`, then `b3Local7bGood M eStems α (fsIterLe book α) q F`. -/
private theorem b3_local7bGood_of_all_generics (M : CTM.{u}) {book α q F eStems : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : eStems ∈ M.carrier)
    (hqP : q ∈ fsDomain M.carrier α) (hFN : F ∈ fsNicePreorders M.carrier)
    (hAll : ∀ (G : Set ZFSet.{u})
      (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) G),
      q ∈ G → b3Stage7bProps
        (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α
          (ZFSet.mem_insert_of_mem _ hα2)) hG).carrier
        (aleph1In M.carrier) (b3FinSubsetsIn M.carrier ZFSet.omega) eStems
        (fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
          (ZFSet.mem_insert_of_mem _ hα2)) G))) :
    b3Local7bGood M.carrier eStems α (fsIterLe M.carrier book α) q F := by
  have : TransitiveModel M.carrier := M.model
  let hα := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M.carrier := finSeqs_mem_of_mem hW
  have hSM : ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega) ∈ M.carrier :=
    TransitiveModel.prod_mem hFinWM hFSWM
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  have hMemIff := fun {K : ZFSet.{u}} (hKN : K ∈ fsNicePreorders M.carrier)
      {u ξ η : ZFSet.{u}} (huP : u ∈ Pα.P) (hξ : ξ ∈ aleph1In M.carrier)
      (hη : η ∈ aleph1In M.carrier) =>
    fsNameMem_iff_forall_generic M hBookM hBookFunc hα hKN huP hξ hη
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  -- Check each of the 9 clauses of `b3Local7bGood`:
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- (1a) Reflexive
    intro ξ hξ
    exact (hMemIff hFN hqP hξ hξ).mpr fun G hG hqG => (hAll G hG hqG).2.1 ξ hξ
  · -- (1b) Top `∅`
    intro ξ hξ
    exact (hMemIff hFN hqP hξ h01).mpr fun G hG hqG => (hAll G hG hqG).2.2.2.1 ξ hξ
  · -- (1c) Transitive
    intro p hpP hpq ξ₁ hξ₁ ξ₂ hξ₂ ξ₃ hξ₃ h12 h23
    exact (hMemIff hFN hpP hξ₁ hξ₃).mpr fun G hG hpG =>
      (hAll G hG (hG.upward hpG hqP hpq)).2.2.1 ξ₁ hξ₁ ξ₂ hξ₂ ξ₃ hξ₃
        ((hMemIff hFN hpP hξ₁ hξ₂).mp h12 G hG hpG) ((hMemIff hFN hpP hξ₂ hξ₃).mp h23 G hG hpG)
  · -- (2) Pairwise directed on each stem fibre
    intro st hst ξ₁ hξ₁ ξ₂ hξ₂ h1 h2 p hpP hpq
    obtain ⟨G, hG, hpG⟩ := exists_generic M Pα hpP
    obtain ⟨ξ₃, hξ₃, h3, h31,
      h32⟩ := (hAll G hG (hG.upward hpG hqP hpq)).2.2.2.2.1 st hst ξ₁ hξ₁ ξ₂ hξ₂ h1 h2
    obtain ⟨_, _, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp h31
    obtain ⟨_, _, t₂, ht₂F, ht₂G⟩ := mem_fsEvalRel.mp h32
    obtain ⟨r₁, hr₁G, hr₁p, hr₁t₁⟩ := hG.directed hpG ((mem_genericSet hG.subset).mp ht₁G)
    obtain ⟨r, hrG, hrr₁, hrt₂⟩ := hG.directed hr₁G ((mem_genericSet hG.subset).mp ht₂G)
    have hrP := hG.subset hrG
    refine ⟨r, hrP, Pα.le_trans hrr₁ hr₁p, ξ₃, hξ₃, h3,
      (hMemIff hFN hrP hξ₃ hξ₁).mpr fun K hK hrK => mem_fsEvalRel.mpr ⟨hξ₃, hξ₁, t₁, ht₁F,
        (mem_genericSet hK.subset).mpr (hK.upward hrK (hG.subset
          ((mem_genericSet hG.subset).mp ht₁G))
          (Pα.le_trans hrr₁ hr₁t₁))⟩,
      (hMemIff hFN hrP hξ₃ hξ₂).mpr fun K hK hrK => mem_fsEvalRel.mpr ⟨hξ₃, hξ₂, t₂, ht₂F,
        (mem_genericSet hK.subset).mpr (hK.upward hrK (hG.subset
          ((mem_genericSet hG.subset).mp ht₂G)) hrt₂)⟩⟩
  · -- (3) Stem monotonicity
    intro p hpP hpq ξ' hξ' ξ hξ hM s hs t ht η hη hξe s' hs' t' ht' η' hη' hξ'e
    obtain ⟨G, hG, hpG⟩ := exists_generic M Pα hpP
    exact (hAll G hG (hG.upward hpG hqP hpq)).2.2.2.2.2.1 ξ' hξ' ξ hξ
      ((hMemIff hFN hpP hξ' hξ).mp hM G hG hpG) s hs t ht η hη hξe s' hs' t' ht' η' hη' hξ'e
  · -- (4) `x` infinite
    intro n hn ξ hξ p hpP hpq
    obtain ⟨G, hG, hpG⟩ := exists_generic M Pα hpP
    obtain ⟨ξ', hξ', hR, hEx⟩ := (hAll G hG (hG.upward hpG hqP hpq)).2.2.2.2.2.2.1 n hn ξ hξ
    obtain ⟨_, _, t₀, ht₀F, ht₀G⟩ := mem_fsEvalRel.mp hR
    obtain ⟨r, hrG, hrp, hrt₀⟩ := hG.directed hpG ((mem_genericSet hG.subset).mp ht₀G)
    refine ⟨r, hG.subset hrG, hrp, ξ', hξ', (hMemIff hFN (hG.subset hrG) hξ' hξ).mpr fun K hK hrK =>
      mem_fsEvalRel.mpr ⟨hξ', hξ, t₀, ht₀F, (mem_genericSet hK.subset).mpr
        (hK.upward hrK (hG.subset ((mem_genericSet hG.subset).mp ht₀G)) hrt₀)⟩, hEx⟩
  · -- (5) `x` unsplit by `g ∈ fsCntFuns M`
    intro g hgC ξ hξ p hpP hpq
    obtain ⟨G, hG, hpG⟩ := exists_generic M Pα hpP
    let MG := (M.extend Pα hG).carrier
    have : TransitiveModel MG := (M.extend Pα hG).model
    have hSub := subset_genericExtension Pα hG.one_mem
    have hgM : g ∈ M.carrier := TransitiveModel.trans fsCntFuns_mem hgC
    have hgFn := ((TransitiveModel.mem_funsIn h1M (cntSubsetsIn_mem hP2M)).mp hgC).2
    let A := ZFSet.sep (fun m => ∃ S ∈ ran g, ZFSet.pair m S ∈ g ∧ ∃ t ∈ S,
      t ∈ genericSet Pα G) ZFSet.omega
    have hAMG : A ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ S ∈ ran (ρ 1), ZFSet.pair (ρ 0) S ∈ ρ 1 ∧ ∃ t ∈ S, t ∈ ρ 2) :=
        PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and (PureDelta0.bex 0
          (PureDelta0.mem 0 4)))
      have hD1 := hRaw.toDefinable1 (M := MG) [g, genericSet Pα G] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hSub hgM
        · exact genericSet_mem_genericExtension Pα hG.toIsFilter)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (hSub hW)
    have hAIff : ∀ m ∈ ZFSet.omega, m ∈ A ↔ ∃ t ∈ apply g m, t ∈ genericSet Pα G := fun m hm => by
      have hApp :=
        pair_apply_mem (isFunction_of_isFunc hgFn) ((dom_eq_of_isFunc hgFn).symm ▸
        omega_subset_aleph1In hm)
      exact ⟨fun h => let ⟨_, S, _, hmS, t, htS, htG⟩ := ZFSet.mem_sep.mp h
          ⟨t, ((isFunction_of_isFunc hgFn).2 m S _ hmS hApp) ▸ htS, htG⟩,
        fun ⟨t, ht, htG⟩ => ZFSet.mem_sep.mpr ⟨hm, apply g m, mem_ran.mpr ⟨m, hApp⟩, hApp, t, ht,
          htG⟩⟩
    obtain ⟨ξ', hξ', hR, N₀, hN₀,
      hBr⟩ := (hAll G hG (hG.upward hpG hqP hpq)).2.2.2.2.2.2.2.1 A hAMG ZFSet.sep_subset ξ hξ
    obtain ⟨_, _, t₀, ht₀F, ht₀G⟩ := mem_fsEvalRel.mp hR
    obtain ⟨p₁, hp₁G, hp₁p, hp₁t₀⟩ := hG.directed hpG ((mem_genericSet hG.subset).mp ht₀G)
    have hFM : F ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
    have hFFn :=
      ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp hFN).2
    rcases hBr with hInA | hOutA
    · exact b3_local7b_clause5_pos M hBookM hBookFunc hα2 heM hFN hgC hξ hξ' hN₀ hG hp₁G hp₁p
        ht₀F ((mem_genericSet hG.subset).mp ht₀G) hp₁t₀ hAIff hInA
    · exact b3_local7b_clause5_neg M hBookM hBookFunc hα2 heM hFN hgC hξ hξ' hN₀ hG hp₁G hp₁p
        ht₀F ((mem_genericSet hG.subset).mp ht₀G) hp₁t₀ hAIff hOutA
  · -- (6) `d` total
    intro n hn ξ hξ p hpP hpq
    obtain ⟨G, hG, hpG⟩ := exists_generic M Pα hpP
    obtain ⟨ξ', hξ', hR, hEx⟩ := (hAll G hG (hG.upward hpG hqP hpq)).2.2.2.2.2.2.2.2.1 n hn ξ hξ
    obtain ⟨_, _, t₀, ht₀F, ht₀G⟩ := mem_fsEvalRel.mp hR
    obtain ⟨r, hrG, hrp, hrt₀⟩ := hG.directed hpG ((mem_genericSet hG.subset).mp ht₀G)
    refine ⟨r, hG.subset hrG, hrp, ξ', hξ', (hMemIff hFN (hG.subset hrG) hξ' hξ).mpr fun K hK hrK =>
      mem_fsEvalRel.mpr ⟨hξ', hξ, t₀, ht₀F, (mem_genericSet hK.subset).mpr
        (hK.upward hrK (hG.subset ((mem_genericSet hG.subset).mp ht₀G)) hrt₀)⟩, hEx⟩
  · -- (7) `d` dominates `K ∈ fsNicePreorders M`
    intro K hKN ξ hξ p hpP hpq
    obtain ⟨G, hG, hpG⟩ := exists_generic M Pα hpP
    let MG := (M.extend Pα hG).carrier
    have : TransitiveModel MG := (M.extend Pα hG).model
    have hSub := subset_genericExtension Pα hG.one_mem
    have hKM : K ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hKN
    have hKFn :=
      ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp hKN).2
    let gk := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ y ∈ ZFSet.omega, pr = ZFSet.pair n y ∧
        ∃ S ∈ ran K, ZFSet.pair pr S ∈ K ∧ ∃ t ∈ S,
          t ∈ genericSet Pα G) (ZFSet.prod ZFSet.omega ZFSet.omega)
    have hgkMG : gk ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ y ∈ ρ 1, ρ 0 = ZFSet.pair n y ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ρ 0) S ∈ ρ 2 ∧ ∃ t ∈ S, t ∈ ρ 3) :=
        PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 3 0 5).and (PureDelta0.bex 0
            (PureDelta0.mem 0 7))))))
      have hD1 := hRaw.toDefinable1 (M := MG) [ZFSet.omega, K, genericSet Pα G] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hSub hW
        · exact hSub hKM
        · exact genericSet_mem_genericExtension Pα hG.toIsFilter)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem (hSub hW) (hSub hW))
    have hgkIff : ∀ n ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega,
        ZFSet.pair n y ∈ gk ↔
          ZFSet.pair n y ∈ fsEvalRel M.carrier K (genericSet Pα G) := fun n hn y hy => by
      have hApp := pair_apply_mem (isFunction_of_isFunc hKFn) ((dom_eq_of_isFunc hKFn).symm ▸
        ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In hn, omega_subset_aleph1In hy⟩)
      rw [mem_fsEvalRel]
      exact ⟨fun h => let ⟨_, _, _, _, _, _, S, _, hS, t, htS, htG⟩ := ZFSet.mem_sep.mp h
          ⟨omega_subset_aleph1In hn, omega_subset_aleph1In hy, t,
            ((isFunction_of_isFunc hKFn).2 _ S _ hS hApp) ▸ htS, htG⟩,
        fun ⟨_, _, t, htK, htG⟩ => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩, n, hn, y,
          hy, rfl,
          apply K (ZFSet.pair n y), mem_ran.mpr ⟨_, hApp⟩, hApp, t, htK, htG⟩⟩
    by_cases hFn : ZFSet.IsFunc ZFSet.omega ZFSet.omega gk
    -- `gk` IS a function `ω → ω` in `MG` → use clause (7) of `b3Stage7bProps` +
    -- `b3_exists_cond_avoiding_of_generic`!
    · obtain ⟨ξ', hξ', hR, N₀, hN₀, hDomG⟩ :=
        (hAll G hG (hG.upward hpG hqP hpq)).2.2.2.2.2.2.2.2.2 gk hgkMG hFn ξ hξ
      obtain ⟨_, _, t₀, ht₀F, ht₀G⟩ := mem_fsEvalRel.mp hR
      obtain ⟨p₁, hp₁G, hp₁p, hp₁t₀⟩ := hG.directed hpG ((mem_genericSet hG.subset).mp ht₀G)
      have hFM : F ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
      have hFFn :=
        ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
        (cntSubsetsIn_mem hP2M)).mp hFN).2
      exact b3_local7b_clause7_fn M hBookM hBookFunc hα2 heM hFN hKN hξ hξ' hN₀ hG hp₁G hp₁p
        ht₀F ((mem_genericSet hG.subset).mp ht₀G) hp₁t₀ hgkIff hDomG
    · exact b3_local7b_clause7_notfn M hBookM hBookFunc hα2 hKN hG hpG ZFSet.sep_subset hgkIff hFn

/-- Helper for `b3_all_generics_of_local7bGood`: verify clause (2) (pairwise directed on stem
fibres). -/
private theorem b3_all_generics_clause2 (M : CTM.{u}) {book α q F eStems : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : eStems ∈ M.carrier)
    (hFN : F ∈ fsNicePreorders M.carrier)
    (hLoc : b3Local7bGood M.carrier eStems α (fsIterLe M.carrier book α) q F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) G) (hqG : q ∈ G) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let R := fsEvalRel M.carrier F (genericSet Pα G)
    ∀ st ∈ ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega),
      ∀ ξ₁ ∈ aleph1In M.carrier, ∀ ξ₂ ∈ aleph1In M.carrier,
      (∃ η₁ ∈ aleph1In M.carrier, ZFSet.pair ξ₁ (ZFSet.pair st η₁) ∈ eStems) →
      (∃ η₂ ∈ aleph1In M.carrier, ZFSet.pair ξ₂ (ZFSet.pair st η₂) ∈ eStems) →
      ∃ ξ₃ ∈ aleph1In M.carrier,
        (∃ η₃ ∈ aleph1In M.carrier, ZFSet.pair ξ₃ (ZFSet.pair st η₃) ∈ eStems) ∧
        ZFSet.pair ξ₃ ξ₁ ∈ R ∧ ZFSet.pair ξ₃ ξ₂ ∈ R := by
  dsimp only
  have : TransitiveModel M.carrier := M.model
  let hα := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M.carrier := finSeqs_mem_of_mem hW
  have hSM : ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega) ∈ M.carrier :=
    TransitiveModel.prod_mem hFinWM hFSWM
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  have hFM : F ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFn :=
    ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hMemG := fun {K : ZFSet.{u}} (hKN : K ∈ fsNicePreorders M.carrier) {u ξ η} (huG : u ∈ G)
      (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier)
        (hM : FSNameMem Pα.P Pα.le K u ξ η) =>
    (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hKN (hG.subset huG) hξ hη).mp hM G hG huG
  have c2 := hLoc.2.2.2.1
  have hDom := fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub (p := x)
  intro st hst ξ₁ hξ₁ ξ₂ hξ₂ h1 h2
  let D := ZFSet.sep (fun r => ∃ ξ₃ ∈ aleph1In M.carrier,
      (∃ η₃ ∈ aleph1In M.carrier, ZFSet.pair ξ₃ (ZFSet.pair st η₃) ∈ eStems) ∧
      FSNameMem Pα.P Pα.le F r ξ₃ ξ₁ ∧ FSNameMem Pα.P Pα.le F r ξ₃ ξ₂) Pα.P
  have hDM : D ∈ M.carrier := by
    -- env: `0=r, 1=α, 2=leα, 3=F, 4=eStems, 5=ω₁, 6=P₂, 7=S×ω₁, 8=st, 9=ξ₁, 10=ξ₂`
    let m1 : ℕ → ℕ | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | 4 => 0 | 5 => 10 | _ => 7
    let m2 : ℕ → ℕ | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | 4 => 0 | 5 => 11 | _ => 7
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ₃ ∈ ρ 5, (∃ η₃ ∈ ρ 5, ∃ stη₃ ∈ ρ 7, stη₃ = ZFSet.pair (ρ 8) η₃ ∧
          ZFSet.pair ξ₃ stη₃ ∈ ρ 4) ∧
          (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 1 → ZFSet.pair q₀ (ρ 0) ∈ ρ 2 →
            ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 1 ∧ ZFSet.pair r₀ q₀ ∈ ρ 2 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ₃ (ρ 9)) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 1 ∧ ZFSet.pair r₀ t ∈ ρ 2) ∧
          (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 1 → ZFSet.pair q₀ (ρ 0) ∈ ρ 2 →
            ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 1 ∧ ZFSet.pair r₀ q₀ ∈ ρ 2 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ₃ (ρ 10)) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 1 ∧ ZFSet.pair r₀ t ∈ ρ 2)) :=
      PureDelta0.bex 5 ((PureDelta0.bex 6 (PureDelta0.bex 9 ((PureDelta0.isPair 11 1 0).and
        (PureDelta0.pair_mem 2 0 7)))).and
        ((pureDelta0_fsNameMem.reindex m1).and (pureDelta0_fsNameMem.reindex m2)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [α, Pα.le, F, eStems, aleph1In M.carrier, fsDomain M.carrier (aleph2In M.carrier),
       ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
         (aleph1In M.carrier),
       st, ξ₁, ξ₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hαM
        · exact Pα.le_mem
        · exact hFM
        · exact heM
        · exact h1M
        · exact hP2M
        · exact TransitiveModel.prod_mem hSM h1M
        · exact TransitiveModel.trans hSM hst
        · exact TransitiveModel.trans h1M hξ₁
        · exact TransitiveModel.trans h1M hξ₂)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ₃ => and_congr_right fun hξ₃ => and_congr
        ⟨fun ⟨η₃, hη₃, _, _, hE, he⟩ => ⟨η₃, hη₃, hE ▸ he⟩,
         fun ⟨η₃, hη₃, he⟩ => ⟨η₃, hη₃, ZFSet.pair st η₃, ZFSet.pair_mem_prod.mpr ⟨hst, hη₃⟩, rfl,
           he⟩⟩
        (and_congr ?_ ?_)
      · have hApp := pair_apply_mem (isFunction_of_isFunc hFFn)
          ((dom_eq_of_isFunc hFFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ₃, hξ₁⟩)
        simp only [FSNameMem, Pα, fsIterPoset, hDom, and_imp]
        refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr_right fun _ => exists_congr fun r₀ =>
          ⟨fun ⟨a, b, c, S, _, hS, t, ht, d, e, f⟩ =>
            ⟨⟨a, b⟩, c, t, ((isFunction_of_isFunc hFFn).2 _ S _ hS hApp) ▸ ht, ⟨d, e⟩, f⟩,
           fun ⟨⟨a, b⟩, c, t, ht, ⟨d, e⟩, f⟩ =>
            ⟨a, b, c, apply F (ZFSet.pair ξ₃ ξ₁), mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, d, e, f⟩⟩
      · have hApp := pair_apply_mem (isFunction_of_isFunc hFFn)
          ((dom_eq_of_isFunc hFFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ₃, hξ₂⟩)
        simp only [FSNameMem, Pα, fsIterPoset, hDom, and_imp]
        refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr_right fun _ => exists_congr fun r₀ =>
          ⟨fun ⟨a, b, c, S, _, hS, t, ht, d, e, f⟩ =>
            ⟨⟨a, b⟩, c, t, ((isFunction_of_isFunc hFFn).2 _ S _ hS hApp) ▸ ht, ⟨d, e⟩, f⟩,
           fun ⟨⟨a, b⟩, c, t, ht, ⟨d, e⟩, f⟩ =>
            ⟨a, b, c, apply F (ZFSet.pair ξ₃ ξ₂), mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, d, e,
              f⟩⟩) Pα.P_mem
  have hDense : Pα.IsDenseBelow q D := fun p hpP hpq => by
    obtain ⟨r, hrP, hrp, ξ₃, hξ₃, h3, h31, h32⟩ := c2 st hst ξ₁ hξ₁ ξ₂ hξ₂ h1 h2 p hpP hpq
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, ξ₃, hξ₃, h3, h31, h32⟩, hrp⟩
  obtain ⟨r, hrG, hrD, _⟩ := hG.meets_denseBelow hqG hDM hDense
  obtain ⟨_, ξ₃, hξ₃, h3, h31, h32⟩ := ZFSet.mem_sep.mp hrD
  exact ⟨ξ₃, hξ₃, h3, hMemG hFN hrG hξ₃ hξ₁ h31, hMemG hFN hrG hξ₃ hξ₂ h32⟩

/-- Helper for `b3_all_generics_of_local7bGood`: verify clause (4) (`x` infinite). -/
private theorem b3_all_generics_clause4 (M : CTM.{u}) {book α q F eStems : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : eStems ∈ M.carrier)
    (hFN : F ∈ fsNicePreorders M.carrier)
    (hLoc : b3Local7bGood M.carrier eStems α (fsIterLe M.carrier book α) q F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) G) (hqG : q ∈ G) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let R := fsEvalRel M.carrier F (genericSet Pα G)
    ∀ n ∈ ZFSet.omega, ∀ ξ ∈ aleph1In M.carrier, ∃ ξ' ∈ aleph1In M.carrier, ZFSet.pair ξ' ξ ∈ R ∧
      ∃ s' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∃ t' ∈ finSeqs ZFSet.omega,
      ∃ η' ∈ aleph1In M.carrier,
        ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧ ∃ m ∈ s', n ∈ m := by
  have : TransitiveModel M.carrier := M.model
  let hα := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M.carrier := finSeqs_mem_of_mem hW
  have hSM : ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega) ∈ M.carrier :=
    TransitiveModel.prod_mem hFinWM hFSWM
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  have hFM : F ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFn :=
    ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hMemG := fun {K : ZFSet.{u}} (hKN : K ∈ fsNicePreorders M.carrier) {u ξ η} (huG : u ∈ G)
      (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier)
        (hM : FSNameMem Pα.P Pα.le K u ξ η) =>
    (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hKN (hG.subset huG) hξ hη).mp hM G hG huG
  have c4 := hLoc.2.2.2.2.2.1
  have hDom := fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub (p := x)
  dsimp only
  intro n hn ξ hξ
  let D := ZFSet.sep (fun r => ∃ ξ' ∈ aleph1In M.carrier, FSNameMem Pα.P Pα.le F r ξ' ξ ∧
      ∃ s' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∃ t' ∈ finSeqs ZFSet.omega,
        ∃ η' ∈ aleph1In M.carrier,
        ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧ ∃ m ∈ s', n ∈ m) Pα.P
  have hDM : D ∈ M.carrier := by
    -- env: `0=r, 1=α, 2=leα, 3=F, 4=eStems, 5=ω₁, 6=P₂, 7=FinW, 8=FSW, 9=S, 10=S×ω₁, 11=ξ, 12=n`
    let mF : ℕ → ℕ | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | 4 => 0 | 5 => 12 | _ => 7
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ' ∈ ρ 5,
          (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 1 → ZFSet.pair q₀ (ρ 0) ∈ ρ 2 →
            ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 1 ∧ ZFSet.pair r₀ q₀ ∈ ρ 2 ∧
              ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ' (ρ 11)) S ∈ ρ 3 ∧
                ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 1 ∧ ZFSet.pair r₀ t ∈ ρ 2) ∧
          ∃ s' ∈ ρ 7, ∃ t' ∈ ρ 8, ∃ η' ∈ ρ 5, ∃ st' ∈ ρ 9, st' = ZFSet.pair s' t' ∧
            ∃ stη' ∈ ρ 10, stη' = ZFSet.pair st' η' ∧ ZFSet.pair ξ' stη' ∈ ρ 4 ∧ ∃ m ∈ s',
              ρ 12 ∈ m) :=
      PureDelta0.bex 5 ((pureDelta0_fsNameMem.reindex mF).and
        (PureDelta0.bex 8 (PureDelta0.bex 10 (PureDelta0.bex 8 (PureDelta0.bex 13
          ((PureDelta0.isPair 3 2 0).and
          (PureDelta0.bex 15 ((PureDelta0.isPair 1 2 0).and ((PureDelta0.pair_mem 5 0 10).and
            (PureDelta0.bex 4 (PureDelta0.mem 19 0)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [α, Pα.le, F, eStems, aleph1In M.carrier, fsDomain M.carrier (aleph2In M.carrier),
       b3FinSubsetsIn M.carrier ZFSet.omega, finSeqs ZFSet.omega,
       ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega),
       ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
         (aleph1In M.carrier),
       ξ, n] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hαM
        · exact Pα.le_mem
        · exact hFM
        · exact heM
        · exact h1M
        · exact hP2M
        · exact hFinWM
        · exact hFSWM
        · exact hSM
        · exact TransitiveModel.prod_mem hSM h1M
        · exact TransitiveModel.trans h1M hξ
        · exact TransitiveModel.trans hW hn)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ' => and_congr_right fun hξ' => and_congr ?_ ?_
      · have hApp := pair_apply_mem (isFunction_of_isFunc hFFn)
          ((dom_eq_of_isFunc hFFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ', hξ⟩)
        simp only [FSNameMem, Pα, fsIterPoset, hDom, and_imp]
        refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr_right fun _ => exists_congr fun r₀ =>
          ⟨fun ⟨a, b, c, S, _, hS, t, ht, d, e, f⟩ =>
            ⟨⟨a, b⟩, c, t, ((isFunction_of_isFunc hFFn).2 _ S _ hS hApp) ▸ ht, ⟨d, e⟩, f⟩,
           fun ⟨⟨a, b⟩, c, t, ht, ⟨d, e⟩, f⟩ =>
            ⟨a, b, c, apply F (ZFSet.pair ξ' ξ), mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, d, e, f⟩⟩
      · refine exists_congr fun s' => and_congr_right fun hs' => exists_congr fun t' =>
          and_congr_right fun ht' => exists_congr fun η' => and_congr_right fun hη' =>
          ⟨fun ⟨_, _, h1, _, _, h2, he, hm⟩ => ⟨h1 ▸ h2 ▸ he, hm⟩,
           fun ⟨he, hm⟩ => ⟨ZFSet.pair s' t', ZFSet.pair_mem_prod.mpr ⟨hs', ht'⟩, rfl,
            ZFSet.pair (ZFSet.pair s' t') η', ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs',
              ht'⟩, hη'⟩,
            rfl, he, hm⟩⟩) Pα.P_mem
  have hDense : Pα.IsDenseBelow q D := fun p hpP hpq => by
    obtain ⟨r, hrP, hrp, ξ', hξ', hM, hEx⟩ := c4 n hn ξ hξ p hpP hpq
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, ξ', hξ', hM, hEx⟩, hrp⟩
  obtain ⟨r, hrG, hrD, _⟩ := hG.meets_denseBelow hqG hDM hDense
  obtain ⟨_, ξ', hξ', hM, hEx⟩ := ZFSet.mem_sep.mp hrD
  exact ⟨ξ', hξ', hMemG hFN hrG hξ' hξ hM, hEx⟩

/-- Helper for `b3_all_generics_clause5`: the dense set `D` belongs to `M`. -/
private theorem b3_all_generics_clause5_dense_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {book α F eStems g ξ : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα2 : α ∈ aleph2In M) (heM : eStems ∈ M) (hFN : F ∈ fsNicePreorders M)
    (hgC : g ∈ fsCntFuns M) (hξ : ξ ∈ aleph1In M) :
    let Pα := fsIterPoset M book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    ZFSet.sep (fun r => ∃ ξ' ∈ aleph1In M, ∃ N₀ ∈ ZFSet.omega, FSNameMem Pα.P Pα.le F r ξ' ξ ∧
      ((∀ r' ∈ Pα.P, ZFSet.pair r' r ∈ Pα.le → ∀ ξ'' ∈ aleph1In M,
          FSNameMem Pα.P Pα.le F r' ξ'' ξ' →
            ∀ s'' ∈ b3FinSubsetsIn M ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
              ∀ η'' ∈ aleph1In M,
              ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
              ∀ m ∈ s'', m ∉ N₀ → FSInA Pα.P Pα.le g r' m) ∨
       (∀ r' ∈ Pα.P, ZFSet.pair r' r ∈ Pα.le → ∀ ξ'' ∈ aleph1In M,
          FSNameMem Pα.P Pα.le F r' ξ'' ξ' →
            ∀ s'' ∈ b3FinSubsetsIn M ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
              ∀ η'' ∈ aleph1In M,
              ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
              ∀ m ∈ s'', m ∉ N₀ → ¬ FSInA Pα.P Pα.le g r' m))) Pα.P ∈ M := by
  let hα := ZFSet.mem_insert_of_mem (aleph2In M) hα2
  let Pα := fsIterPoset M book hBookM hBookFunc α hα
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M ZFSet.omega ∈ M := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M := finSeqs_mem_of_mem hW
  have hSM : ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega) ∈ M :=
    TransitiveModel.prod_mem hFinWM hFSWM
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem h2M
  have hαM : α ∈ M := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
  have hFM : F ∈ M := TransitiveModel.trans fsNicePreorders_mem hFN
  have hgM : g ∈ M := TransitiveModel.trans fsCntFuns_mem hgC
  have hDom := fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub (p := x)
  have hMemF := fun {u ξ₁ ξ₂} (hξ₁ : ξ₁ ∈ aleph1In M) (hξ₂ : ξ₂ ∈ aleph1In M) =>
    b3_fsNameMem_iff_raw (M := M) (leα := Pα.le) (u := u) hα2 hFN hξ₁ hξ₂
  have hInAG := fun {u m} (hm : m ∈ aleph1In M) =>
    b3_fsInA_iff_raw (M := M) (leα := Pα.le) (u := u) hα2 hgC hm
  obtain ⟨_, hStAll, _⟩ := b3_st_binders_iff (M := M) eStems
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let mF1 : ℕ → ℕ | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 2 | 4 => 1 | 5 => 14 | _ => 8
  let mF2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 7 | 3 => 1 | 4 => 0 | 5 => 3 | _ => 10
  let mIn : ℕ → ℕ | 0 => 11 | 1 => 12 | 2 => 23 | 3 => 7 | 4 => 0 | _ => 16
  have hPos := PureDelta0.ball 8 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 3 5).imp
    (PureDelta0.ball 8 ((pureDelta0_fsNameMem.reindex mF2).imp
      (PureDelta0.ball 11 (PureDelta0.ball 13 (PureDelta0.ball 11 (PureDelta0.ball 16
        ((PureDelta0.isPair 3 2 0).imp
        (PureDelta0.ball 19 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 5 0 13).imp
          (PureDelta0.ball 4 ((PureDelta0.mem 0 8).not.imp
            (pureDelta0_fsInA.reindex mIn)))))))))))))))
  have hNeg := PureDelta0.ball 8 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 3 5).imp
    (PureDelta0.ball 8 ((pureDelta0_fsNameMem.reindex mF2).imp
      (PureDelta0.ball 11 (PureDelta0.ball 13 (PureDelta0.ball 11 (PureDelta0.ball 16
        ((PureDelta0.isPair 3 2 0).imp
        (PureDelta0.ball 19 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 5 0 13).imp
          (PureDelta0.ball 4 ((PureDelta0.mem 0 8).not.imp
            ((pureDelta0_fsInA.reindex mIn).not)))))))))))))))
  have hRaw :=
    PureDelta0.bex 5 (PureDelta0.bex 11 ((pureDelta0_fsNameMem.reindex mF1).and (hPos.or hNeg)))
  have hD1 := hRaw.toDefinable1 (M := M)
    [α, Pα.le, F, eStems, aleph1In M, fsDomain M (aleph2In M),
     b3FinSubsetsIn M ZFSet.omega, finSeqs ZFSet.omega,
     ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega), ZFSet.omega,
     ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega)) (aleph1In M),
     ξ, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hαM
      · exact Pα.le_mem
      · exact hFM
      · exact heM
      · exact h1M
      · exact hP2M
      · exact hFinWM
      · exact hFSWM
      · exact hSM
      · exact hW
      · exact TransitiveModel.prod_mem hSM h1M
      · exact TransitiveModel.trans h1M hξ
      · exact hgM)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun ξ' => and_congr_right fun hξ' => exists_congr fun N₀ =>
      and_congr_right fun _ => and_congr (hMemF hξ' hξ) (or_congr ?_ ?_)
    · constructor
      · intro h r' hr' hr'r ξ'' hξ'' hM''
        exact (hStAll _ ξ'').mp fun s'' hs'' t'' ht'' η'' hη'' st'' hst'' h1 stη'' hstη'' h2 he
            m hm hmn =>
          (hInAG (omega_subset_aleph1In (((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm))).mp
            (h r' ((hDom r').mp hr').1 ((hDom r').mp hr').2 hr'r ξ'' hξ''
              ((hMemF hξ'' hξ').mpr hM'')
              s'' hs'' t'' ht'' η'' hη'' st'' hst'' h1 stη'' hstη'' h2 he m hm hmn)
      · intro h r' hr'P hr'D hr'r ξ'' hξ'' hM''
        exact (hStAll _ ξ'').mpr fun s'' hs'' t'' ht'' η'' hη'' he m hm hmn =>
          (hInAG (omega_subset_aleph1In (((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm))).mpr
            (h r' ((hDom r').mpr ⟨hr'P, hr'D⟩) hr'r ξ'' hξ'' ((hMemF hξ'' hξ').mp hM'')
              s'' hs'' t'' ht'' η'' hη'' he m hm hmn)
    · constructor
      · intro h r' hr' hr'r ξ'' hξ'' hM''
        exact (hStAll _ ξ'').mp fun s'' hs'' t'' ht'' η'' hη'' st'' hst'' h1 stη'' hstη'' h2 he
            m hm hmn hIn =>
          h r' ((hDom r').mp hr').1 ((hDom r').mp hr').2 hr'r ξ'' hξ''
            ((hMemF hξ'' hξ').mpr hM'')
            s'' hs'' t'' ht'' η'' hη'' st'' hst'' h1 stη'' hstη'' h2 he m hm hmn
            ((hInAG (omega_subset_aleph1In (((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm))).mpr hIn)
      · intro h r' hr'P hr'D hr'r ξ'' hξ'' hM''
        exact (hStAll _ ξ'').mpr fun s'' hs'' t'' ht'' η'' hη'' he m hm hmn hIn =>
          h r' ((hDom r').mpr ⟨hr'P, hr'D⟩) hr'r ξ'' hξ'' ((hMemF hξ'' hξ').mp hM'')
            s'' hs'' t'' ht'' η'' hη'' he m hm hmn
            ((hInAG (omega_subset_aleph1In
              (((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm))).mp hIn)) Pα.P_mem

/-- Helper for `b3_all_generics_of_local7bGood`: verify clause (5) (`x` unsplit by `A ∈ MG`). -/
private theorem b3_all_generics_clause5 (M : CTM.{u}) {book α q F eStems : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : eStems ∈ M.carrier)
    (hFN : F ∈ fsNicePreorders M.carrier)
    (hLoc : b3Local7bGood M.carrier eStems α (fsIterLe M.carrier book α) q F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) G) (hqG : q ∈ G) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let R := fsEvalRel M.carrier F (genericSet Pα G)
    ∀ A ∈ (M.extend Pα hG).carrier, A ⊆ ZFSet.omega → ∀ ξ ∈ aleph1In M.carrier,
      ∃ ξ' ∈ aleph1In M.carrier, ZFSet.pair ξ' ξ ∈ R ∧ ∃ N₀ ∈ ZFSet.omega,
        (∀ ξ'' ∈ aleph1In M.carrier, ZFSet.pair ξ'' ξ' ∈ R →
          ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
          ∀ η'' ∈ aleph1In M.carrier,
            ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
          ∀ m ∈ s'', m ∉ N₀ → m ∈ A) ∨
        (∀ ξ'' ∈ aleph1In M.carrier, ZFSet.pair ξ'' ξ' ∈ R →
          ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
          ∀ η'' ∈ aleph1In M.carrier,
            ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
          ∀ m ∈ s'', m ∉ N₀ → m ∉ A) := by
  have : TransitiveModel M.carrier := M.model
  let hα := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  let MG := (M.extend Pα hG).carrier
  have : TransitiveModel MG := (M.extend Pα hG).model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hMemG := fun {K : ZFSet.{u}} (hKN : K ∈ fsNicePreorders M.carrier) {u ξ η} (huG : u ∈ G)
      (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier)
        (hM : FSNameMem Pα.P Pα.le K u ξ η) =>
    (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hKN (hG.subset huG) hξ hη).mp hM G hG huG
  have hInAG : ∀ {g : ZFSet.{u}}, g ∈ fsCntFuns M.carrier → ∀ {u ξ}, u ∈ G →
    ξ ∈ aleph1In M.carrier →
      FSInA Pα.P Pα.le g u ξ → ∃ t ∈ apply g ξ, t ∈ genericSet Pα G := by
    intro g hgC u ξ huG hξ1 hIn
    let D := ZFSet.sep (fun s => ∃ t ∈ apply g ξ, Pα.Le s t) Pα.P
    have hDM : D ∈ M.carrier := by
      have hD1 := (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).toDefinable1 (M := M.carrier)
        [apply g ξ, Pα.le] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact apply_mem (TransitiveModel.trans fsCntFuns_mem hgC)
              (TransitiveModel.trans h1M hξ1)
          · exact Pα.le_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          ForcingPoset.Le]) Pα.P_mem
    obtain ⟨s, hsG, hsD, _⟩ := hG.meets_denseBelow huG hDM fun v hvP hvu => by
      obtain ⟨s, hsP, hsv, t, ht, _, hst⟩ := hIn v hvP hvu
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, t, ht, hst⟩, hsv⟩
    obtain ⟨_, t, ht, hst⟩ := ZFSet.mem_sep.mp hsD
    have htgP : t ∈ Pα.P := (ZFSet.pair_mem_prod.mp (Pα.le_subset hst)).2
    exact ⟨t, ht, (mem_genericSet hG.subset).mpr (hG.upward hsG htgP hst)⟩
  have hMemOfWit : ∀ {K : ZFSet.{u}} {u t ξ η : ZFSet.{u}}, u ∈ Pα.P → t ∈ Pα.P →
      Pα.Le u t → t ∈ apply K (ZFSet.pair ξ η) → FSNameMem Pα.P Pα.le K u ξ η :=
    fun {_ _ _ _ _} _ htP hut ht v hv hvu =>
      ⟨v, hv, Pα.le_refl v hv, _, ht, htP, Pα.le_trans hvu hut⟩
  have hInAOfWit : ∀ {g : ZFSet.{u}} {u t ξ : ZFSet.{u}}, u ∈ Pα.P → t ∈ Pα.P →
      Pα.Le u t → t ∈ apply g ξ → FSInA Pα.P Pα.le g u ξ :=
    fun {_ _ _ _} _ htP hut ht v hv hvu =>
      ⟨v, hv, Pα.le_refl v hv, _, ht, htP, Pα.le_trans hvu hut⟩
  have c5 := hLoc.2.2.2.2.2.2.1
  dsimp only
  intro A hAMG hASub ξ hξ
  obtain ⟨g, hgC, hgIff⟩ := b3_exists_fsCntFun_of_subset M hBookM hBookFunc hα hG hAMG
  let D := ZFSet.sep (fun r => ∃ ξ' ∈ aleph1In M.carrier, ∃ N₀ ∈ ZFSet.omega,
    FSNameMem Pα.P Pα.le F r ξ' ξ ∧
      ((∀ r' ∈ Pα.P, ZFSet.pair r' r ∈ Pα.le → ∀ ξ'' ∈ aleph1In M.carrier,
        FSNameMem Pα.P Pα.le F r' ξ'' ξ' →
          ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
            ∀ η'' ∈ aleph1In M.carrier,
            ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
            ∀ m ∈ s'', m ∉ N₀ → FSInA Pα.P Pα.le g r' m) ∨
       (∀ r' ∈ Pα.P, ZFSet.pair r' r ∈ Pα.le → ∀ ξ'' ∈ aleph1In M.carrier,
         FSNameMem Pα.P Pα.le F r' ξ'' ξ' →
          ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
            ∀ η'' ∈ aleph1In M.carrier,
            ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
            ∀ m ∈ s'', m ∉ N₀ → ¬ FSInA Pα.P Pα.le g r' m))) Pα.P
  have hDM : D ∈ M.carrier :=
    b3_all_generics_clause5_dense_mem hBookM hBookFunc hα2 heM hFN hgC hξ
  have hDense : Pα.IsDenseBelow q D := fun p hpP hpq => by
    obtain ⟨r, hrP, hrp, ξ', hξ', N₀, hN₀, hM, hBr⟩ := c5 g hgC ξ hξ p hpP hpq
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, ξ', hξ', N₀, hN₀, hM, hBr⟩, hrp⟩
  obtain ⟨r, hrG, hrD, _⟩ := hG.meets_denseBelow hqG hDM hDense
  obtain ⟨_, ξ', hξ', N₀, hN₀, hM, hPos | hNeg⟩ := ZFSet.mem_sep.mp hrD
  · refine ⟨ξ', hξ', hMemG hFN hrG hξ' hξ hM, N₀, hN₀,
      Or.inl fun ξ'' hξ'' hR'' s'' hs'' t'' ht'' η'' hη'' he m hm hmn => ?_⟩
    obtain ⟨_, _, t₀, ht₀F, ht₀G⟩ := mem_fsEvalRel.mp hR''
    obtain ⟨r', hr'G, hr'r, hr't₀⟩ := hG.directed hrG ((mem_genericSet hG.subset).mp ht₀G)
    have hm1 := omega_subset_aleph1In (M := M.carrier) (((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm)
    exact (hgIff m hm1).mpr (hInAG hgC hr'G hm1 (hPos r' (hG.subset hr'G) hr'r ξ'' hξ''
      (hMemOfWit (hG.subset hr'G) (hG.subset ((mem_genericSet hG.subset).mp ht₀G)) hr't₀ ht₀F)
      s'' hs'' t'' ht'' η'' hη'' he m hm hmn))
  · refine ⟨ξ', hξ', hMemG hFN hrG hξ' hξ hM, N₀, hN₀,
      Or.inr fun ξ'' hξ'' hR'' s'' hs'' t'' ht'' η'' hη'' he m hm hmn hmA => ?_⟩
    obtain ⟨_, _, t₀, ht₀F, ht₀G⟩ := mem_fsEvalRel.mp hR''
    have hm1 := omega_subset_aleph1In (M := M.carrier) (((mem_b3FinSubsetsIn hW).mp hs'').2.1 hm)
    obtain ⟨t₁, ht₁g, ht₁G⟩ := (hgIff m hm1).mp hmA
    obtain ⟨r₁, hr₁G, hr₁r, hr₁t₀⟩ := hG.directed hrG ((mem_genericSet hG.subset).mp ht₀G)
    obtain ⟨r', hr'G, hr'r₁, hr't₁⟩ := hG.directed hr₁G ((mem_genericSet hG.subset).mp ht₁G)
    exact hNeg r' (hG.subset hr'G) (Pα.le_trans hr'r₁ hr₁r) ξ'' hξ''
      (hMemOfWit (hG.subset hr'G) (hG.subset ((mem_genericSet hG.subset).mp ht₀G))
        (Pα.le_trans hr'r₁ hr₁t₀) ht₀F)
      s'' hs'' t'' ht'' η'' hη'' he m hm hmn
      (hInAOfWit (hG.subset hr'G) (hG.subset ((mem_genericSet hG.subset).mp ht₁G)) hr't₁ ht₁g)

/-- Helper for `b3_all_generics_of_local7bGood`: verify clause (7) (`d` dominates
`g ∈ omegaFunsIn MG`). -/
private theorem b3_all_generics_clause7 (M : CTM.{u}) {book α q F eStems : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : eStems ∈ M.carrier)
    (hFN : F ∈ fsNicePreorders M.carrier)
    (hLoc : b3Local7bGood M.carrier eStems α (fsIterLe M.carrier book α) q F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) G) (hqG : q ∈ G) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let R := fsEvalRel M.carrier F (genericSet Pα G)
    ∀ g ∈ (M.extend Pα hG).carrier, ZFSet.IsFunc ZFSet.omega ZFSet.omega g →
      ∀ ξ ∈ aleph1In M.carrier, ∃ ξ' ∈ aleph1In M.carrier, ZFSet.pair ξ' ξ ∈ R ∧ ∃ N₀ ∈ ZFSet.omega,
        ∀ ξ'' ∈ aleph1In M.carrier, ZFSet.pair ξ'' ξ' ∈ R →
          ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
          ∀ η'' ∈ aleph1In M.carrier,
            ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
          ∀ n ∈ ZFSet.omega, n ∉ N₀ → ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
            ZFSet.pair n y₁ ∈ g → ZFSet.pair n y₂ ∈ t'' → y₁ ⊆ y₂ := by
  have : TransitiveModel M.carrier := M.model
  let hα := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  let MG := (M.extend Pα hG).carrier
  have : TransitiveModel MG := (M.extend Pα hG).model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M.carrier := finSeqs_mem_of_mem hW
  have hSM : ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega) ∈ M.carrier :=
    TransitiveModel.prod_mem hFinWM hFSWM
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  have hFM : F ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFn :=
    ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hMemG := fun {K : ZFSet.{u}} (hKN : K ∈ fsNicePreorders M.carrier) {u ξ η} (huG : u ∈ G)
      (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier)
        (hM : FSNameMem Pα.P Pα.le K u ξ η) =>
    (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hKN (hG.subset huG) hξ hη).mp hM G hG huG
  have hMemOfWit : ∀ {K : ZFSet.{u}} {u t ξ η : ZFSet.{u}}, u ∈ Pα.P → t ∈ Pα.P →
      Pα.Le u t → t ∈ apply K (ZFSet.pair ξ η) → FSNameMem Pα.P Pα.le K u ξ η :=
    fun {_ _ _ _ _} _ htP hut ht v hv hvu =>
      ⟨v, hv, Pα.le_refl v hv, _, ht, htP, Pα.le_trans hvu hut⟩
  have c7 := hLoc.2.2.2.2.2.2.2.2
  have hDom := fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub (p := x)
  dsimp only
  intro g hgMG hgFn ξ hξ
  obtain ⟨K, hKN, _, hKEq⟩ := b3_exists_fsNicePreorder_of_subset M hBookM hBookFunc hα hG hgMG
    (fun z hz => let ⟨n, hn, y, hy, hE⟩ := ZFSet.mem_prod.mp (hgFn.1 hz)
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In (M := M.carrier) hn,
        omega_subset_aleph1In (M := M.carrier) hy⟩)
  have hKM : K ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hKN
  have hKFn :=
    ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hKN).2
  let D := ZFSet.sep (fun r =>
      ((∃ n ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega, ∀ r' ∈ Pα.P, ZFSet.pair r' r ∈ Pα.le →
        ¬ FSNameMem Pα.P Pα.le K r' n y) ∨
       (∃ n ∈ ZFSet.omega, ∃ y₁ ∈ ZFSet.omega, ∃ y₂ ∈ ZFSet.omega, y₁ ≠ y₂ ∧
         FSNameMem Pα.P Pα.le K r n y₁ ∧ FSNameMem Pα.P Pα.le K r n y₂)) ∨
      (∃ ξ' ∈ aleph1In M.carrier, ∃ N₀ ∈ ZFSet.omega, FSNameMem Pα.P Pα.le F r ξ' ξ ∧
        ∀ r' ∈ Pα.P, ZFSet.pair r' r ∈ Pα.le → ∀ ξ'' ∈ aleph1In M.carrier,
          FSNameMem Pα.P Pα.le F r' ξ'' ξ' →
          ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
            ∀ η'' ∈ aleph1In M.carrier,
            ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
            ∀ n ∈ ZFSet.omega, n ∉ N₀ → ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
              ZFSet.pair n y₂ ∈ t'' → ¬ (y₁ ⊆ y₂) → ¬ FSNameMem Pα.P Pα.le K r' n y₁)) Pα.P
  have hDM : D ∈ M.carrier := by
    have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
      PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
    -- env: `0=r, 1=α, 2=leα, 3=F, 4=eStems, 5=ω₁, 6=P₂, 7=FinW, 8=FSW, 9=S, 10=ω, 11=S×ω₁, 12=ξ,
    -- 13=K`
    let mK1a : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 16 | 3 => 0 | 4 => 2 | 5 => 1 | _ => 9
    let mK1b1 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 16 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 9
    let mK1b2 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 16 | 3 => 3 | 4 => 2 | 5 => 0 | _ => 9
    let mF1 : ℕ → ℕ | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 2 | 4 => 1 | 5 => 14 | _ => 8
    let mF2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 7 | 3 => 1 | 4 => 0 | 5 => 3 | _ => 10
    let mK2 : ℕ → ℕ | 0 => 13 | 1 => 14 | 2 => 25 | 3 => 9 | 4 => 2 | 5 => 1 | _ => 18
    have hB1 := (PureDelta0.bex 10 (PureDelta0.ball 11 (PureDelta0.ball 8 ((hDomSub 0 4).imp
        ((PureDelta0.pair_mem 0 3 5).imp ((pureDelta0_fsNameMem.reindex mK1a).not)))))).or
      (PureDelta0.bex 10 (PureDelta0.bex 11 (PureDelta0.bex 12 (((PureDelta0.eq 1 0).not).and
        ((pureDelta0_fsNameMem.reindex mK1b1).and (pureDelta0_fsNameMem.reindex mK1b2))))))
    have hB2In := PureDelta0.ball 8 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 3 5).imp
      (PureDelta0.ball 8 ((pureDelta0_fsNameMem.reindex mF2).imp
        (PureDelta0.ball 11 (PureDelta0.ball 13 (PureDelta0.ball 11 (PureDelta0.ball 16
          ((PureDelta0.isPair 3 2 0).imp
          (PureDelta0.ball 19 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 5 0 13).imp
            (PureDelta0.ball 19 ((PureDelta0.mem 0 8).not.imp
              (PureDelta0.ball 20 (PureDelta0.ball 21 ((PureDelta0.pair_mem 2 0 6).imp
                (((PureDelta0.ball 1 (PureDelta0.mem 0 1)).not).imp
                  ((pureDelta0_fsNameMem.reindex mK2).not)))))))))))))))))))
    have hRaw :=
      hB1.or (PureDelta0.bex 5 (PureDelta0.bex 11 ((pureDelta0_fsNameMem.reindex mF1).and hB2In)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [α, Pα.le, F, eStems, aleph1In M.carrier, fsDomain M.carrier (aleph2In M.carrier),
       b3FinSubsetsIn M.carrier ZFSet.omega, finSeqs ZFSet.omega,
       ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega),
       ZFSet.omega,
       ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
         (aleph1In M.carrier),
       ξ, K] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hαM
        · exact Pα.le_mem
        · exact hFM
        · exact heM
        · exact h1M
        · exact hP2M
        · exact hFinWM
        · exact hFSWM
        · exact hSM
        · exact hW
        · exact TransitiveModel.prod_mem hSM h1M
        · exact TransitiveModel.trans h1M hξ
        · exact hKM)
    have hMemIffK := fun {u n y} (hn : n ∈ ZFSet.omega) (hy : y ∈ ZFSet.omega) =>
      b3_fsNameMem_iff_raw (M := M.carrier) (leα := Pα.le) (u := u) hα2 hKN
        (omega_subset_aleph1In hn) (omega_subset_aleph1In hy)
    have hMemIffF := fun {u ξ₁ ξ₂}
        (hξ₁ : ξ₁ ∈ aleph1In M.carrier) (hξ₂ : ξ₂ ∈ aleph1In M.carrier) =>
      b3_fsNameMem_iff_raw (M := M.carrier) (leα := Pα.le) (u := u) hα2 hFN hξ₁ hξ₂
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine or_congr (or_congr ?_ ?_) (exists_congr fun ξ' => and_congr_right fun hξ' =>
        exists_congr fun N₀ => and_congr_right fun _ => and_congr (hMemIffF hξ' hξ) ?_)
      · exact exists_congr fun n => and_congr_right fun hn => forall_congr' fun y =>
          imp_congr_right fun hy => ⟨fun h r' hr' hr'r hM =>
            h r' ((hDom r').mp hr').1 ((hDom r').mp hr').2 hr'r
            ((hMemIffK hn hy).mpr hM), fun h r' hr'P hr'D hr'r hM => h r' ((hDom r').mpr ⟨hr'P,
              hr'D⟩) hr'r
            ((hMemIffK hn hy).mp hM)⟩
      · exact exists_congr fun n => and_congr_right fun hn => exists_congr fun y₁ =>
          and_congr_right fun hy₁ => exists_congr fun y₂ => and_congr_right fun hy₂ =>
          and_congr_right fun _ => and_congr (hMemIffK hn hy₁) (hMemIffK hn hy₂)
      · constructor
        · intro h r' hr' hr'r ξ'' hξ'' hM'' s'' hs'' t'' ht'' η'' hη'' he n hn hnn y₁ hy₁ y₂ hy₂
            hny₂ hns hMK
          exact h r' ((hDom r').mp hr').1 ((hDom r').mp hr').2 hr'r ξ'' hξ''
            ((hMemIffF hξ'' hξ').mpr hM'')
            s'' hs'' t'' ht'' η'' hη'' (ZFSet.pair s'' t'') (ZFSet.pair_mem_prod.mpr ⟨hs'',
              ht''⟩) rfl
            (ZFSet.pair (ZFSet.pair s'' t'') η'')
            (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩, hη''⟩) rfl he
            n hn hnn y₁ hy₁ y₂ hy₂ hny₂ hns ((hMemIffK hn hy₁).mpr hMK)
        · intro h r' hr'P hr'D hr'r ξ'' hξ'' hM'' s'' hs'' t'' ht'' η'' hη'' _ _ h1 _ _ h2 he
            n hn hnn y₁ hy₁ y₂ hy₂ hny₂ hns hMK
          exact h r' ((hDom r').mpr ⟨hr'P, hr'D⟩) hr'r ξ'' hξ'' ((hMemIffF hξ'' hξ').mp hM'')
            s'' hs'' t'' ht'' η'' hη'' (h1 ▸ h2 ▸ he) n hn hnn y₁ hy₁ y₂ hy₂ hny₂ hns
              ((hMemIffK hn hy₁).mp hMK))
      Pα.P_mem
  have hDense : Pα.IsDenseBelow q D := fun p hpP hpq => by
    rcases c7 K hKN ξ hξ p hpP hpq with ⟨r, hrP, hrp, hFail⟩ | ⟨r, hrP, hrp, hDom⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl hFail⟩, hrp⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr hDom⟩, hrp⟩
  obtain ⟨r, hrG, hrD, _⟩ := hG.meets_denseBelow hqG hDM hDense
  rcases (ZFSet.mem_sep.mp hrD).2 with (⟨n, hn, hNoY⟩ | ⟨n, hn, y₁, hy₁, y₂, hy₂, hne, h1,
    h2⟩) | ⟨ξ', hξ', N₀, hN₀, hM, hDomR⟩
  · -- Contradiction: `g` IS total on `ω`!
    obtain ⟨y, hny, _⟩ := hgFn.2 n hn; have hyW := (ZFSet.pair_mem_prod.mp (hgFn.1 hny)).2
    obtain ⟨_, _, t, htK, htG⟩ := mem_fsEvalRel.mp (hKEq.symm ▸ hny)
    obtain ⟨r', hr'G, hr'r, hr't⟩ := hG.directed hrG ((mem_genericSet hG.subset).mp htG)
    exact (hNoY y hyW r' (hG.subset hr'G) hr'r
      (hMemOfWit (hG.subset hr'G) (hG.subset ((mem_genericSet hG.subset).mp htG)) hr't htK)).elim
  · -- Contradiction: `g` IS single-valued!
    have hny₁ : ZFSet.pair n y₁ ∈ g := hKEq ▸ hMemG hKN hrG (omega_subset_aleph1In (M :=
      M.carrier) hn)
      (omega_subset_aleph1In (M := M.carrier) hy₁) h1
    have hny₂ : ZFSet.pair n y₂ ∈ g := hKEq ▸ hMemG hKN hrG (omega_subset_aleph1In (M :=
      M.carrier) hn)
      (omega_subset_aleph1In (M := M.carrier) hy₂) h2
    exact (hne ((isFunction_of_isFunc hgFn).2 n y₁ y₂ hny₁ hny₂)).elim
  · refine ⟨ξ', hξ', hMemG hFN hrG hξ' hξ hM, N₀, hN₀,
      fun ξ'' hξ'' hR'' s'' hs'' t'' ht'' η'' hη'' he n hn hnn y₁ hy₁ y₂ hy₂ hny₁ hny₂ => ?_⟩
    by_contra hns
    obtain ⟨_, _, t₀, ht₀F, ht₀G⟩ := mem_fsEvalRel.mp hR''
    obtain ⟨_, _, t₁, ht₁K, ht₁G⟩ := mem_fsEvalRel.mp (hKEq.symm ▸ hny₁)
    obtain ⟨r₁, hr₁G, hr₁r, hr₁t₀⟩ := hG.directed hrG ((mem_genericSet hG.subset).mp ht₀G)
    obtain ⟨r', hr'G, hr'r₁, hr't₁⟩ := hG.directed hr₁G ((mem_genericSet hG.subset).mp ht₁G)
    exact hDomR r' (hG.subset hr'G) (Pα.le_trans hr'r₁ hr₁r) ξ'' hξ''
      (hMemOfWit (hG.subset hr'G) (hG.subset ((mem_genericSet hG.subset).mp ht₀G))
        (Pα.le_trans hr'r₁ hr₁t₀) ht₀F)
      s'' hs'' t'' ht'' η'' hη'' he n hn hnn y₁ hy₁ y₂ hy₂ hny₂ hns
      (hMemOfWit (hG.subset hr'G) (hG.subset ((mem_genericSet hG.subset).mp ht₁G)) hr't₁ ht₁K)

/-- Syntactic → Semantic: if `b3Local7bGood M eStems α (fsIterLe book α) q F` holds, then every
generic `G ∋ q` on `P_α` satisfies `b3Stage7bProps` for `fsEvalRel F G`. -/
private theorem b3_all_generics_of_local7bGood (M : CTM.{u}) {book α q F eStems : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : eStems ∈ M.carrier) (hFN : F ∈ fsNicePreorders M.carrier)
    (hLoc : b3Local7bGood M.carrier eStems α (fsIterLe M.carrier book α) q F)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) G)
    (hqG : q ∈ G) :
    b3Stage7bProps
      (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) hG).carrier
      (aleph1In M.carrier) (b3FinSubsetsIn M.carrier ZFSet.omega) eStems
      (fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) G)) := by
  have : TransitiveModel M.carrier := M.model
  let hα := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  let MG := (M.extend Pα hG).carrier
  have : TransitiveModel MG := (M.extend Pα hG).model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M.carrier := finSeqs_mem_of_mem hW
  have hSM : ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega) ∈ M.carrier :=
    TransitiveModel.prod_mem hFinWM hFSWM
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  have hFM : F ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In (M :=
    M.carrier) ZFSet.omega_zero
  -- Helper: `FSNameMem Pα leα K u ξ η` and `u ∈ G` implies `(ξ, η) ∈ fsEvalRel K G`!
  have hMemG : ∀ {K : ZFSet.{u}}, K ∈ fsNicePreorders M.carrier →
      ∀ {u ξ η : ZFSet.{u}}, u ∈ G → ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      FSNameMem Pα.P Pα.le K u ξ η → ZFSet.pair ξ η ∈ fsEvalRel M.carrier K (genericSet Pα G) := by
    intro K hKN u ξ η huG hξ hη hM
    have hKFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp hKN).2
    let D := ZFSet.sep (fun r => ∃ t ∈ apply K (ZFSet.pair ξ η), t ∈ Pα.P ∧
      ZFSet.pair r t ∈ Pα.le) Pα.P
    have hDM : D ∈ M.carrier := by
      have hAppM := TransitiveModel.trans (cntSubsetsIn_mem hP2M)
        (apply_mem_codomain hKFn (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ t ∈ ρ 1, t ∈ ρ 2 ∧
        ZFSet.pair (ρ 0) t ∈ ρ 3) :=
        PureDelta0.bex 1 ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 1 0 4))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [apply K (ZFSet.pair ξ η), Pα.P,
        Pα.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hAppM
        · exact Pα.P_mem
        · exact Pα.le_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) Pα.P_mem
    have hDense : Pα.IsDenseBelow u D := fun v hvP hvu => by
      obtain ⟨r, hrP, hrv, t, htK, htP, hrt⟩ := hM v hvP hvu
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, t, htK, htP, hrt⟩, hrv⟩
    obtain ⟨r, hrG, hrD, _⟩ := hG.meets_denseBelow huG hDM hDense
    obtain ⟨_, t, htK, htP, hrt⟩ := ZFSet.mem_sep.mp hrD
    exact mem_fsEvalRel.mpr ⟨hξ, hη, t, htK, (mem_genericSet hG.subset).mpr (hG.upward hrG htP hrt)⟩
  have hInAG : ∀ {g : ZFSet.{u}}, g ∈ fsCntFuns M.carrier →
      ∀ {u ξ : ZFSet.{u}}, u ∈ G → ξ ∈ aleph1In M.carrier →
      FSInA Pα.P Pα.le g u ξ → ∃ t ∈ apply g ξ, t ∈ genericSet Pα G := by
    intro g hgC u ξ huG hξ hA
    have hgFn := ((TransitiveModel.mem_funsIn h1M (cntSubsetsIn_mem hP2M)).mp hgC).2
    let D := ZFSet.sep (fun r => ∃ t ∈ apply g ξ, t ∈ Pα.P ∧ ZFSet.pair r t ∈ Pα.le) Pα.P
    have hDM : D ∈ M.carrier := by
      have hAppM := TransitiveModel.trans (cntSubsetsIn_mem hP2M) (apply_mem_codomain hgFn hξ)
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ t ∈ ρ 1, t ∈ ρ 2 ∧
        ZFSet.pair (ρ 0) t ∈ ρ 3) :=
        PureDelta0.bex 1 ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 1 0 4))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [apply g ξ, Pα.P, Pα.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hAppM
        · exact Pα.P_mem
        · exact Pα.le_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) Pα.P_mem
    have hDense : Pα.IsDenseBelow u D := fun v hvP hvu => by
      obtain ⟨r, hrP, hrv, t, ht, htP, hrt⟩ := hA v hvP hvu
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, t, ht, htP, hrt⟩, hrv⟩
    obtain ⟨r, hrG, hrD, _⟩ := hG.meets_denseBelow huG hDM hDense
    obtain ⟨_, t, ht, htP, hrt⟩ := ZFSet.mem_sep.mp hrD
    exact ⟨t, ht, (mem_genericSet hG.subset).mpr (hG.upward hrG htP hrt)⟩
  have hMemOfWit : ∀ {K : ZFSet.{u}} {u t ξ η : ZFSet.{u}}, u ∈ Pα.P → t ∈ Pα.P →
      ZFSet.pair u t ∈ Pα.le → t ∈ apply K (ZFSet.pair ξ η) → FSNameMem Pα.P Pα.le K u ξ η :=
    fun {_ _ t _ _} _ htP hut ht v hvP hvu => ⟨v, hvP, Pα.le_refl v hvP, t, ht, htP,
      Pα.le_trans hvu hut⟩
  have hInAOfWit : ∀ {g : ZFSet.{u}} {u t ξ : ZFSet.{u}}, u ∈ Pα.P → t ∈ Pα.P →
      ZFSet.pair u t ∈ Pα.le → t ∈ apply g ξ → FSInA Pα.P Pα.le g u ξ :=
    fun {_ _ t _} _ htP hut ht v hvP hvu => ⟨v, hvP, Pα.le_refl v hvP, t, ht, htP,
      Pα.le_trans hvu hut⟩
  have ⟨c1a, c1b, c1c, _, c3, _, _, c6, _⟩ := hLoc
  have hDom := fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub (p := x)
  refine ⟨ZFSet.sep_subset, fun ξ hξ => hMemG hFN hqG hξ hξ (c1a ξ hξ), ?_,
    fun ξ hξ => hMemG hFN hqG hξ h01 (c1b ξ hξ), ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- Transitive
    intro ξ₁ hξ₁ ξ₂ hξ₂ ξ₃ hξ₃ h12 h23
    obtain ⟨_, _, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp h12
    obtain ⟨_, _, t₂, ht₂F, ht₂G⟩ := mem_fsEvalRel.mp h23
    obtain ⟨p₁, hp₁G, hp₁q, hp₁t₁⟩ := hG.directed hqG ((mem_genericSet hG.subset).mp ht₁G)
    obtain ⟨p, hpG, hpp₁, hpt₂⟩ := hG.directed hp₁G ((mem_genericSet hG.subset).mp ht₂G)
    have hpP := hG.subset hpG
    exact hMemG hFN hpG hξ₁ hξ₃ (c1c p hpP (Pα.le_trans hpp₁ hp₁q) ξ₁ hξ₁ ξ₂ hξ₂ ξ₃ hξ₃
      (hMemOfWit hpP (hG.subset ((mem_genericSet hG.subset).mp ht₁G)) (Pα.le_trans hpp₁ hp₁t₁) ht₁F)
      (hMemOfWit hpP (hG.subset ((mem_genericSet hG.subset).mp ht₂G)) hpt₂ ht₂F))
  · exact b3_all_generics_clause2 M hBookM hBookFunc hα2 heM hFN hLoc hG hqG
  · -- (3) Stem monotonicity
    intro ξ' hξ' ξ hξ hR s hs t ht η hη hξe s' hs' t' ht' η' hη' hξ'e
    obtain ⟨_, _, t₀, ht₀F, ht₀G⟩ := mem_fsEvalRel.mp hR
    obtain ⟨p, hpG, hpq, hpt₀⟩ := hG.directed hqG ((mem_genericSet hG.subset).mp ht₀G)
    exact c3 p (hG.subset hpG) hpq ξ' hξ' ξ hξ
      (hMemOfWit (hG.subset hpG) (hG.subset ((mem_genericSet hG.subset).mp ht₀G)) hpt₀ ht₀F)
      s hs t ht η hη hξe s' hs' t' ht' η' hη' hξ'e
  · exact b3_all_generics_clause4 M hBookM hBookFunc hα2 heM hFN hLoc hG hqG
  · exact b3_all_generics_clause5 M hBookM hBookFunc hα2 heM hFN hLoc hG hqG
  · -- (6) `d` total
    intro n hn ξ hξ
    let D := ZFSet.sep (fun r => ∃ ξ' ∈ aleph1In M.carrier, FSNameMem Pα.P Pα.le F r ξ' ξ ∧
        ∃ s' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∃ t' ∈ finSeqs ZFSet.omega,
          ∃ η' ∈ aleph1In M.carrier,
          ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧ n ∈ dom t') Pα.P
    have hDM : D ∈ M.carrier := by
      let mF : ℕ → ℕ | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | 4 => 0 | 5 => 12 | _ => 7
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ' ∈ ρ 5,
            (∀ q₀ ∈ ρ 6, dom q₀ ⊆ ρ 1 → ZFSet.pair q₀ (ρ 0) ∈ ρ 2 →
              ∃ r₀ ∈ ρ 6, dom r₀ ⊆ ρ 1 ∧ ZFSet.pair r₀ q₀ ∈ ρ 2 ∧
                ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ' (ρ 11)) S ∈ ρ 3 ∧
                  ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 1 ∧ ZFSet.pair r₀ t ∈ ρ 2) ∧
            ∃ s' ∈ ρ 7, ∃ t' ∈ ρ 8, ∃ η' ∈ ρ 5, ∃ st' ∈ ρ 9, st' = ZFSet.pair s' t' ∧
              ∃ stη' ∈ ρ 10, stη' = ZFSet.pair st' η' ∧ ZFSet.pair ξ' stη' ∈ ρ 4 ∧ ρ 12 ∈ dom t') :=
        PureDelta0.bex 5 ((pureDelta0_fsNameMem.reindex mF).and
          (PureDelta0.bex 8 (PureDelta0.bex 10 (PureDelta0.bex 8 (PureDelta0.bex 13
            ((PureDelta0.isPair 3 2 0).and
            (PureDelta0.bex 15 ((PureDelta0.isPair 1 2 0).and ((PureDelta0.pair_mem 5 0 10).and
              (PureDelta0.mem_dom 18 3))))))))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier)
        [α, Pα.le, F, eStems, aleph1In M.carrier, fsDomain M.carrier (aleph2In M.carrier),
         b3FinSubsetsIn M.carrier ZFSet.omega, finSeqs ZFSet.omega,
         ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega),
         ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
           (aleph1In M.carrier),
         ξ, n] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hαM
          · exact Pα.le_mem
          · exact hFM
          · exact heM
          · exact h1M
          · exact hP2M
          · exact hFinWM
          · exact hFSWM
          · exact hSM
          · exact TransitiveModel.prod_mem hSM h1M
          · exact TransitiveModel.trans h1M hξ
          · exact TransitiveModel.trans hW hn)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun ξ' => and_congr_right fun hξ' => and_congr ?_ ?_
        · have hApp := pair_apply_mem (isFunction_of_isFunc hFFn)
            ((dom_eq_of_isFunc hFFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ', hξ⟩)
          simp only [FSNameMem, Pα, fsIterPoset, hDom, and_imp]
          refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
            imp_congr_right fun _ => exists_congr fun r₀ =>
            ⟨fun ⟨a, b, c, S, _, hS, t, ht, d, e, f⟩ =>
              ⟨⟨a, b⟩, c, t, ((isFunction_of_isFunc hFFn).2 _ S _ hS hApp) ▸ ht, ⟨d, e⟩, f⟩,
             fun ⟨⟨a, b⟩, c, t, ht, ⟨d, e⟩, f⟩ =>
              ⟨a, b, c, apply F (ZFSet.pair ξ' ξ), mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, d, e, f⟩⟩
        · refine exists_congr fun s' => and_congr_right fun hs' => exists_congr fun t' =>
            and_congr_right fun ht' => exists_congr fun η' => and_congr_right fun hη' =>
            ⟨fun ⟨_, _, h1, _, _, h2, he, hnd⟩ => ⟨h1 ▸ h2 ▸ he, hnd⟩,
             fun ⟨he, hnd⟩ => ⟨ZFSet.pair s' t', ZFSet.pair_mem_prod.mpr ⟨hs', ht'⟩, rfl,
              ZFSet.pair (ZFSet.pair s' t') η',
                ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs', ht'⟩, hη'⟩,
              rfl, he, hnd⟩⟩) Pα.P_mem
    have hDense : Pα.IsDenseBelow q D := fun p hpP hpq => by
      obtain ⟨r, hrP, hrp, ξ', hξ', hM, hEx⟩ := c6 n hn ξ hξ p hpP hpq
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, ξ', hξ', hM, hEx⟩, hrp⟩
    obtain ⟨r, hrG, hrD, _⟩ := hG.meets_denseBelow hqG hDM hDense
    obtain ⟨_, ξ', hξ', hM, hEx⟩ := ZFSet.mem_sep.mp hrD
    exact ⟨ξ', hξ', hMemG hFN hrG hξ' hξ hM, hEx⟩
  · exact b3_all_generics_clause7 M hBookM hBookFunc hα2 heM hFN hLoc hG hqG

private theorem b3_fsStage7bGood_implies_sigmaCentred (M : CTM.{u}) {book α F eStems : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : eStems ∈ M.carrier)
    (heSurj : IsSurjection (aleph1In M.carrier)
      (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In M.carrier)) eStems)
    (hFN : F ∈ fsNicePreorders M.carrier)
    (hGood : b3FSStage7bGood M.carrier eStems α (fsIterLe M.carrier book α) F) :
    FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F ∧
    b3FSIsSigmaCentred M.carrier α (fsIterLe M.carrier book α) F ∧
    FSStageGood M.carrier α (fsIterLe M.carrier book α) F := by
  have : TransitiveModel M.carrier := M.model
  let hα := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M.carrier := finSeqs_mem_of_mem hW
  have hSM : ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega) ∈ M.carrier :=
    TransitiveModel.prod_mem hFinWM hFSWM
  have hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F :=
    ⟨hGood.1, hGood.2.1, fun p hp => hGood.2.2.1 p hp (Pα.le_one p hp)⟩
  -- Build the ground-model countable family `𝒞 = { C_{st} | st ∈ S }` witnessing `σ`-centredness in
  -- EVERY `M[G]`!
  let S := ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega)
  let CMap := ZFSet.sep (fun pr => ∃ st ∈ S,
    ∃ C ∈ TransitiveModel.powersetIn M.carrier (aleph1In M.carrier),
      pr = ZFSet.pair st C ∧ (∀ ξ ∈ C, ξ ∈ aleph1In M.carrier ∧ ∃ η ∈ aleph1In M.carrier,
        ZFSet.pair ξ (ZFSet.pair st η) ∈ eStems) ∧
      ∀ ξ ∈ aleph1In M.carrier, (∃ η ∈ aleph1In M.carrier,
        ZFSet.pair ξ (ZFSet.pair st η) ∈ eStems) → ξ ∈ C)
    (ZFSet.prod S (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)))
  have hCMapM : CMap ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ st ∈ ρ 1, ∃ C ∈ ρ 2, ρ 0 = ZFSet.pair st C ∧
          (∀ ξ ∈ C, ξ ∈ ρ 3 ∧ ∃ η ∈ ρ 3, ∃ stη ∈ ρ 4, stη = ZFSet.pair st η ∧
            ZFSet.pair ξ stη ∈ ρ 5) ∧
          ∀ ξ ∈ ρ 3, (∃ η ∈ ρ 3, ∃ stη ∈ ρ 4, stη = ZFSet.pair st η ∧ ZFSet.pair ξ stη ∈ ρ 5) →
            ξ ∈ C) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 4 1 0).and (PureDelta0.pair_mem 2 0 10)))))).and
         (PureDelta0.ball 5 ((PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 4 1 0).and (PureDelta0.pair_mem 2 0 10)))).imp
              (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [S, TransitiveModel.powersetIn M.carrier (aleph1In M.carrier), aleph1In M.carrier,
       ZFSet.prod S (aleph1In M.carrier), eStems] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hSM
        · exact TransitiveModel.powersetIn_mem h1M
        · exact h1M
        · exact TransitiveModel.prod_mem hSM h1M
        · exact heM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun st => and_congr_right fun hst => exists_congr fun C =>
        and_congr_right fun _ => and_congr_right fun _ => and_congr
          (forall_congr' fun ξ => imp_congr_right fun _ => and_congr_right fun _ =>
            exists_congr fun η => and_congr_right fun hη =>
              ⟨fun ⟨_, _, hE, he⟩ => hE ▸ he, fun he => ⟨ZFSet.pair st η,
                ZFSet.pair_mem_prod.mpr ⟨hst, hη⟩, rfl, he⟩⟩)
          (forall_congr' fun ξ => imp_congr_right fun _ => imp_congr
            (exists_congr fun η => and_congr_right fun hη =>
              ⟨fun ⟨_, _, hE, he⟩ => hE ▸ he, fun he => ⟨ZFSet.pair st η,
                ZFSet.pair_mem_prod.mpr ⟨hst, hη⟩, rfl, he⟩⟩)
            Iff.rfl))
      (TransitiveModel.prod_mem hSM (TransitiveModel.powersetIn_mem h1M))
  have hCMapFn : ZFSet.IsFunc S (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)) CMap :=
    ⟨ZFSet.sep_subset, fun st hst => by
      let C := ZFSet.sep (fun ξ => ∃ η ∈ aleph1In M.carrier,
        ZFSet.pair ξ (ZFSet.pair st η) ∈ eStems) (aleph1In M.carrier)
      have hCM : C ∈ M.carrier := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ η ∈ ρ 1, ∃ stη ∈ ρ 2, stη = ZFSet.pair (ρ 3) η ∧ ZFSet.pair (ρ 0) stη ∈ ρ 4) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 1 0).and
            (PureDelta0.pair_mem 2 0 6)))
        have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier,
          ZFSet.prod S (aleph1In M.carrier), st, eStems]
          (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl
            · exact h1M
            · exact TransitiveModel.prod_mem hSM h1M
            · exact TransitiveModel.trans hSM hst
            · exact heM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]
          exact exists_congr fun η => and_congr_right fun hη =>
            ⟨fun ⟨_, _, hE, he⟩ => hE ▸ he, fun he => ⟨ZFSet.pair st η,
              ZFSet.pair_mem_prod.mpr ⟨hst, hη⟩, rfl, he⟩⟩) h1M
      have hCIn : C ∈ TransitiveModel.powersetIn M.carrier (aleph1In M.carrier) :=
        (TransitiveModel.mem_powersetIn h1M).mpr ⟨hCM, ZFSet.sep_subset⟩
      refine ⟨C, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hst, hCIn⟩, st, hst, C, hCIn, rfl,
        fun ξ hξ => ZFSet.mem_sep.mp hξ, fun ξ hξ hEx => ZFSet.mem_sep.mpr ⟨hξ, hEx⟩⟩, fun C' hC' =>
          ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hC'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.ext fun ξ => ⟨fun hξ => ZFSet.mem_sep.mpr (h1 ξ hξ),
        fun hξ => let ⟨hξ1, hEx⟩ := ZFSet.mem_sep.mp hξ; h2 ξ hξ1 hEx⟩⟩
  let 𝒞 := ran CMap
  have h𝒞M : 𝒞 ∈ M.carrier := ran_mem hCMapM
  have hSInjW : HasInjectionIn M.carrier S ZFSet.omega :=
    hasInjectionIn_trans hSM (TransitiveModel.prod_mem hW hW) hW
      (hasInjectionIn_prod_map hFinWM hFSWM hW hW
        (b3_hasInjectionIn_finSubsetsIn hW hW (isCardinalIn_alephNatIn 0) (fun _ h =>
          h) (hasInjectionIn_refl hW))
        (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFSWM))
      (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) (fun _ h => h))
  have h𝒞Cnt : IsCountableIn M.carrier 𝒞 :=
    hasInjectionIn_trans h𝒞M hSM hW
      (hasInjectionIn_of_hasSurjectionIn h𝒞M hSM ⟨CMap, hCMapM,
        ⟨fun z hz => by
          obtain ⟨st, hst, _, _, rfl⟩ := ZFSet.mem_prod.mp (hCMapFn.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hst, mem_ran.mpr ⟨st, hz⟩⟩, hCMapFn.2⟩,
        fun C hC => let ⟨st, hstC⟩ := mem_ran.mp hC; ⟨st,
          (ZFSet.pair_mem_prod.mp (hCMapFn.1 hstC)).1, hstC⟩⟩)
      hSInjW
  have hAllSC : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric Pα G),
      IsSigmaCentredIn (M.extend Pα hG).carrier
        (fsStagePoset M hBookM hBookFunc hα hFN hPre hG) := by
    intro G hG
    let MG := (M.extend Pα hG).carrier
    have : TransitiveModel MG := (M.extend Pα hG).model
    have hSub := subset_genericExtension Pα hG.one_mem
    have hProps := b3_all_generics_of_local7bGood M hBookM hBookFunc hα2 heM hFN hGood hG hG.one_mem
    obtain ⟨e𝒞, he𝒞M, he𝒞Inj⟩ := h𝒞Cnt
    refine ⟨𝒞, hSub h𝒞M, ⟨e𝒞, hSub he𝒞M, he𝒞Inj⟩, fun C hC𝒞 => ?_, fun ξ hξ => ?_⟩
    · -- Prove by induction on finite size `n` that `A ⊆ C` has a lower bound in `C`!
      obtain ⟨st, hstC⟩ := mem_ran.mp hC𝒞
      obtain ⟨_, _, hst, _, _, hp, hC1, hC2⟩ := ZFSet.mem_sep.mp hstC
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      refine ⟨fun ξ hξ => (hC1 ξ hξ).1, fun A hAMG hAC hAFin => ?_⟩
      obtain ⟨n, e, heM', heBij⟩ := hAFin
      have hAux : ∀ (k : ℕ) (B g : ZFSet.{u}), B ∈ MG → B ⊆ C → g ∈ MG → IsBijection (zfNat k) B g →
          ∃ ξ₀ ∈ C, ∀ ξ ∈ B, ZFSet.pair ξ₀ ξ ∈ fsEvalRel M.carrier F (genericSet Pα G) := by
        intro k
        induction k with
        | zero =>
          intro B g _ _ _ hgBij
          obtain ⟨ξ₀, hξ₀1, hξ₀e⟩ := heSurj.2 (ZFSet.pair st ∅)
            (ZFSet.pair_mem_prod.mpr ⟨hst, omega_subset_aleph1In (M := M.carrier) ZFSet.omega_zero⟩)
          refine ⟨ξ₀, hC2 ξ₀ hξ₀1 ⟨∅, omega_subset_aleph1In (M := M.carrier) ZFSet.omega_zero,
            hξ₀e⟩, fun ξ hξB => ?_⟩
          obtain ⟨i, hi, _⟩ := hgBij.2.2 ξ hξB; exact (ZFSet.notMem_empty _ hi).elim
        | succ r ihr =>
          intro B g hBMG hBC hgMG hgBij
          obtain ⟨ξ₁, hξ₁B, hB'M, hg'M, hg'Bij⟩ := b3_isBijection_sdiff_singleton hBMG hgMG hgBij
          obtain ⟨ξ₂, hξ₂C, hξ₂LB⟩ := ihr (B \ {ξ₁}) (restrict g (zfNat r)) hB'M
            (fun x hx => hBC (ZFSet.mem_sdiff.mp hx).1) hg'M hg'Bij
          obtain ⟨hξ₁1, h1e⟩ := hC1 ξ₁ (hBC hξ₁B)
          obtain ⟨hξ₂1, h2e⟩ := hC1 ξ₂ hξ₂C
          obtain ⟨ξ₃, hξ₃1, h3e, h31, h32⟩ := hProps.2.2.2.2.1 st hst ξ₁ hξ₁1 ξ₂ hξ₂1 h1e h2e
          refine ⟨ξ₃, hC2 ξ₃ hξ₃1 h3e, fun ξ hξB => ?_⟩
          by_cases hEq : ξ = ξ₁
          · exact hEq ▸ h31
          · exact hProps.2.2.1 ξ₃ hξ₃1 ξ₂ hξ₂1 ξ (hC1 ξ (hBC hξB)).1 h32
              (hξ₂LB ξ (ZFSet.mem_sdiff.mpr ⟨hξB, fun h => hEq (ZFSet.mem_singleton.mp h)⟩))
      obtain ⟨ξ₀, hξ₀C, hLB⟩ := hAux n A e hAMG hAC heM' heBij
      exact ⟨ξ₀, (hC1 ξ₀ hξ₀C).1, hLB⟩
    · obtain ⟨stη, hξstη, _⟩ := heSurj.1.2 ξ hξ
      obtain ⟨st, hst, η, hη, hE⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (heSurj.1.1 hξstη)).2
      subst hE
      obtain ⟨C, hstC, _⟩ := hCMapFn.2 st hst
      obtain ⟨_, _, _, _, _, hp, _, hC2⟩ := ZFSet.mem_sep.mp hstC
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨C, mem_ran.mpr ⟨st, hstC⟩, hC2 ξ hξ ⟨η, hη, hξstη⟩⟩
  have hSC : b3FSIsSigmaCentred M.carrier α (fsIterLe M.carrier book α) F :=
    b3_fsIter_isSigmaCentred_mpr M hBookM hBookFunc hα hFN hPre hAllSC
  have hSG : FSStageGood M.carrier α (fsIterLe M.carrier book α) F :=
    ⟨hPre, (fsIter_isCCC_iff M hBookM hBookFunc hα hFN hPre
      (fsIter_hasCCC M hBookM hBookFunc α hα)).mpr
      fun G hG => by
        have : TransitiveModel (M.extend Pα hG).carrier := (M.extend Pα hG).model
        exact isSigmaCentredIn_implies_hasCCC _ (hAllSC G hG)⟩
  exact ⟨hPre, hSC, hSG⟩

/-- Helper for `b3_exists_stage7b_nicePreorder`: the set `D` of locally-good conditions is dense in
`Pα`. -/
private theorem b3_stage7b_dense_localGood (M : CTM.{u}) (hCH : CHIn M.carrier)
    {book α eStems : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : eStems ∈ M.carrier)
    (heSurj : IsSurjection (aleph1In M.carrier)
      (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In M.carrier)) eStems)
    (he0 : apply eStems ∅ = ZFSet.pair (ZFSet.pair ∅ ∅) ∅) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    Pα.IsDense (ZFSet.sep (fun q => ∃ F ∈ fsNicePreorders M.carrier,
      b3Local7bGood M.carrier eStems α Pα.le q F) Pα.P) := by
  have : TransitiveModel M.carrier := M.model
  let hα := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have hCCC := fsIter_hasCCC M hBookM hBookFunc α hα
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M.carrier := finSeqs_mem_of_mem hW
  let S := ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega)
  have hSM : S ∈ M.carrier := TransitiveModel.prod_mem hFinWM hFSWM
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  dsimp only
  intro p hpP
  obtain ⟨G, hG, hpG⟩ := exists_generic M Pα hpP
  let MG := (M.extend Pα hG).carrier
  have : TransitiveModel MG := (M.extend Pα hG).model
  have hSub := subset_genericExtension Pα hG.one_mem
  have hO1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M Pα hCCC hG
  have hFinWEq : b3FinSubsetsIn MG ZFSet.omega = b3FinSubsetsIn M.carrier ZFSet.omega :=
    ZFSet.ext fun s => ⟨fun hs => by
      obtain ⟨hsMG, hsW, hsFin⟩ := (mem_b3FinSubsetsIn (M := MG) (hSub hW)).mp hs
      exact b3_finSubset_mem_ground (M := M.carrier) (N := MG) hW hsMG hsW hsFin,
     fun hs => by
      obtain ⟨hsM, hsW, n, e, heM', heBij⟩ := (mem_b3FinSubsetsIn (M := M.carrier) hW).mp hs
      exact (mem_b3FinSubsetsIn (M := MG) (hSub hW)).mpr ⟨hSub hsM, hsW, n, e, hSub heM', heBij⟩⟩
  have hCHMG : CHIn MG := by
    have hB := b3_ch_ccc_powerset_omega_bound M Pα hCCC h1M
      omega_subset_aleph1In (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hCH)
      (b3_hasInjectionIn_fsDomain_aleph1 hα2) hG
    change HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega) (aleph1In MG)
    rw [hO1Eq]; exact hB
  have heSurjMG : IsSurjection (aleph1In MG)
      (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn MG ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In MG)) eStems :=
    hO1Eq.symm ▸ hFinWEq.symm ▸ heSurj
  obtain ⟨R, hRMG, hRProps⟩ := b3_exists_stage7b_preorder_of_ch hCHMG (hSub heM) heSurjMG he0
  obtain ⟨Fp, hFpN, _, hFpEq⟩ := b3_exists_fsNicePreorder_of_subset M hBookM hBookFunc hα hG hRMG
    (hO1Eq ▸ hRProps.1)
  have hFpM : Fp ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFpN
  have hFpFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hFpN).2
  -- Apply `truth_lemma` to `b3_exists_stage7b_formula`!
  obtain ⟨φ, hφSpec⟩ := b3_exists_stage7b_formula.{u}
  let ρNames : ℕ → ZFSet.{u} := fun
    | 0 => check Pα.one Fp | 1 => gDot Pα.P Pα.one | 2 => check Pα.one eStems
    | 3 => check Pα.one (aleph1In M.carrier) | 4 =>
        check Pα.one (b3FinSubsetsIn M.carrier ZFSet.omega)
    | 5 => check Pα.one (finSeqs ZFSet.omega) | 6 => check Pα.one S
    | 7 => check Pα.one ZFSet.omega | 8 => check Pα.one ∅
    | _ => check Pα.one (ZFSet.prod S (aleph1In M.carrier))
  have hρM : ∀ i, ρNames i ∈ M.carrier := fun
    | 0 => check_mem Pα.one_mem hFpM | 1 => gDot_mem Pα | 2 => check_mem Pα.one_mem heM
    | 3 => check_mem Pα.one_mem h1M | 4 => check_mem Pα.one_mem hFinWM
    | 5 => check_mem Pα.one_mem hFSWM | 6 => check_mem Pα.one_mem hSM
    | 7 => check_mem Pα.one_mem hW | 8 => check_mem Pα.one_mem (TransitiveModel.empty_mem M.carrier)
    | _ + 9 => check_mem Pα.one_mem (TransitiveModel.prod_mem hSM h1M)
  have hρName : ∀ i, IsName Pα.P (ρNames i) := fun i => by
    match i with
    | 0 => exact isName_check Pα.one_mem_P Fp
    | 1 => exact isName_gDot Pα.one_mem_P
    | 2 => exact isName_check Pα.one_mem_P eStems
    | 3 => exact isName_check Pα.one_mem_P (aleph1In M.carrier)
    | 4 => exact isName_check Pα.one_mem_P (b3FinSubsetsIn M.carrier ZFSet.omega)
    | 5 => exact isName_check Pα.one_mem_P (finSeqs ZFSet.omega)
    | 6 => exact isName_check Pα.one_mem_P S
    | 7 => exact isName_check Pα.one_mem_P ZFSet.omega
    | 8 => exact isName_check Pα.one_mem_P ∅
    | _ + 9 => exact isName_check Pα.one_mem_P (ZFSet.prod S (aleph1In M.carrier))
  have hEvalEnv : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric Pα K),
      (val K ∘ ρNames) = (fun
        | 0 => Fp | 1 => genericSet Pα K | 2 => eStems | 3 => aleph1In M.carrier
        | 4 => b3FinSubsetsIn M.carrier ZFSet.omega | 5 => finSeqs ZFSet.omega | 6 => S
        | 7 => ZFSet.omega | 8 => ∅ | _ => ZFSet.prod S (aleph1In M.carrier)) := fun K hK => by
    funext i; dsimp only [Function.comp_apply]
    match i with
    | 0 => exact val_check hK.one_mem Fp
    | 1 => exact val_gDot hK.toIsFilter
    | 2 => exact val_check hK.one_mem eStems
    | 3 => exact val_check hK.one_mem _
    | 4 => exact val_check hK.one_mem _
    | 5 => exact val_check hK.one_mem _
    | 6 => exact val_check hK.one_mem _
    | 7 => exact val_check hK.one_mem _
    | 8 => exact val_check hK.one_mem _
    | _ + 9 => exact val_check hK.one_mem _
  have hRChar : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric Pα K),
      fsEvalRel M.carrier Fp (genericSet Pα K) ∈ (M.extend Pα hK).carrier ∧
      ∀ z, z ∈ fsEvalRel M.carrier Fp (genericSet Pα K) ↔
        ∃ ξ' ∈ aleph1In M.carrier, ∃ ξ ∈ aleph1In M.carrier, z = ZFSet.pair ξ' ξ ∧
          ∃ A ∈ ran Fp, ZFSet.pair z A ∈ Fp ∧ ∃ t ∈ A, t ∈ genericSet Pα K := fun K hK => by
    let MK := (M.extend Pα hK).carrier
    have : TransitiveModel MK := (M.extend Pα hK).model
    have hSubK := subset_genericExtension Pα hK.one_mem
    refine ⟨fsEvalRel_mem_ext (M := M.carrier) (N := MK) hSubK hFpN
      (genericSet_mem_genericExtension Pα hK.toIsFilter), fun z => ?_⟩
    constructor
    · intro hz
      obtain ⟨ξ', hξ', ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      obtain ⟨_, _, t, htF, htK⟩ := mem_fsEvalRel.mp hz
      have hApp := pair_apply_mem (isFunction_of_isFunc hFpFn)
        ((dom_eq_of_isFunc hFpFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ', hξ⟩)
      exact ⟨ξ', hξ', ξ, hξ, rfl, apply Fp (ZFSet.pair ξ' ξ), mem_ran.mpr ⟨_, hApp⟩, hApp, t, htF,
        htK⟩
    · rintro ⟨ξ', hξ', ξ, hξ, rfl, A, _, hAF, t, htA, htK⟩
      have hApp := pair_apply_mem (isFunction_of_isFunc hFpFn)
        ((dom_eq_of_isFunc hFpFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ', hξ⟩)
      exact mem_fsEvalRel.mpr ⟨hξ', hξ, t, ((isFunction_of_isFunc hFpFn).2 _ A _ hAF hApp) ▸ htA,
        htK⟩
  have hRealG : Realize MG φ (val G ∘ ρNames) := by
    rw [hEvalEnv G hG]
    exact (hφSpec MG (hSub hFpM) (genericSet_mem_genericExtension Pα hG.toIsFilter) (hSub heM)
      (hSub h1M) (hSub hFinWM) (hSub hFSWM) (hSub hSM) rfl rfl _ (hRChar G hG).1
        (hRChar G hG).2).mpr
      (hFpEq.symm ▸ hO1Eq ▸ hFinWEq ▸ hRProps)
  obtain ⟨q₀, hq₀G, hForces⟩ := (truth_lemma hG φ hρM hρName).mp hRealG
  obtain ⟨q, hqG, hqp, hqq₀⟩ := hG.directed hpG hq₀G
  have hAllK : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric Pα K), q ∈ K →
      b3Stage7bProps (M.extend Pα hK).carrier (aleph1In M.carrier)
        (b3FinSubsetsIn M.carrier ZFSet.omega) eStems (fsEvalRel M.carrier Fp
          (genericSet Pα K)) := by
    intro K hK hqK
    let MK := (M.extend Pα hK).carrier
    have : TransitiveModel MK := (M.extend Pα hK).model
    have hSubK := subset_genericExtension Pα hK.one_mem
    have hRealK : Realize MK φ (val K ∘ ρNames) :=
      (truth_lemma hK φ hρM hρName).mpr ⟨q, hqK, hForces.mono hqq₀⟩
    rw [hEvalEnv K hK] at hRealK
    exact (hφSpec MK (hSubK hFpM) (genericSet_mem_genericExtension Pα hK.toIsFilter) (hSubK heM)
      (hSubK h1M) (hSubK hFinWM) (hSubK hFSWM) (hSubK hSM) rfl rfl _ (hRChar K hK).1
        (hRChar K hK).2).mp hRealK
  exact ⟨q, ZFSet.mem_sep.mpr ⟨hG.subset hqG, Fp, hFpN,
    b3_local7bGood_of_all_generics M hBookM hBookFunc hα2 heM (hG.subset hqG) hFpN hAllK⟩, hqp⟩

/-- Helper for `b3_exists_stage7b_nicePreorder`: the chosen map `pick : W → fsNicePreorders M`
belongs to `M`. -/
private theorem b3_stage7b_pick_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {book α eStems W θ enum : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα2 : α ∈ aleph2In M) (heM : eStems ∈ M) (hWM : W ∈ M) (hθM : θ ∈ M) (hEnumM : enum ∈ M) :
    let Pα := fsIterPoset M book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    ZFSet.sep (fun pr => ∃ q ∈ W, ∃ F ∈ fsNicePreorders M, pr = ZFSet.pair q F ∧
      ∃ γ ∈ θ, ZFSet.pair γ F ∈ enum ∧ b3Local7bGood M eStems α Pα.le q F ∧
      ∀ γ' ∈ γ, ∀ F' ∈ fsNicePreorders M, ZFSet.pair γ' F' ∈ enum →
        ¬ b3Local7bGood M eStems α Pα.le q F') (ZFSet.prod W (fsNicePreorders M)) ∈ M := by
  let hα := ZFSet.mem_insert_of_mem (aleph2In M) hα2
  let Pα := fsIterPoset M book hBookM hBookFunc α hα
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M ZFSet.omega ∈ M := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M := finSeqs_mem_of_mem hW
  let S := ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega)
  have hSM : S ∈ M := TransitiveModel.prod_mem hFinWM hFSWM
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem h2M
  have hαM : α ∈ M := TransitiveModel.trans h2M hα2
  obtain ⟨φLoc, _, hRealLoc⟩ := b3_exists_local7bGood_formula
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => W | 1 => fsNicePreorders M | 2 => θ | 3 => enum | 4 => α | 5 => Pα.le
    | 6 => eStems | 7 => aleph1In M | 8 => fsDomain M (aleph2In M)
    | 9 => b3FinSubsetsIn M ZFSet.omega | 10 => finSeqs ZFSet.omega | 11 => S
    | 12 => ZFSet.omega | 13 => ∅ | 14 => ZFSet.prod S (aleph1In M) | _ => fsCntFuns M
  have hσ : ∀ i, σ i ∈ M := fun
    | 0 => hWM | 1 => fsNicePreorders_mem | 2 => hθM | 3 => hEnumM | 4 => hαM | 5 => Pα.le_mem
    | 6 => heM | 7 => h1M | 8 => hP2M | 9 => hFinWM | 10 => hFSWM | 11 => hSM | 12 => hW
    | 13 => TransitiveModel.empty_mem M | 14 => TransitiveModel.prod_mem hSM h1M
    | _ + 15 => fsCntFuns_mem
  -- Under `q, F, γ` (depth 3): `0=γ, 1=F, 2=q, 3=ρ 0 (=pr), 4=σ 0 (=W), 6=σ 1 (=Nice), ..., 12=σ 4
  -- (=α), 14=σ 5 (=leα), ...`
  -- Wait: `interleave ρ σ` has `2k = ρ k`, `2k+1 = σ k`, shifted by `+3`:
  -- `3=pr, 4=σ 0 (W), 6=σ 1 (Nice), 8=σ 2 (θ), 10=σ 3 (enum), 12=σ 4 (α), 14=σ 5 (leα), 16=σ 6
  -- (eStems),`
  -- `18=σ 7 (ω₁), 20=σ 8 (P₂), 22=σ 9 (FinW), 24=σ 10 (FSW), 26=σ 11 (S), 28=σ 12 (ω), 30=σ 13 (∅),
  -- 32=σ 14 (S×ω₁), 34=σ 15 (Cnt)`!
  let mp1 : ℕ → ℕ
    | 0 => 12 | 1 => 14 | 2 => 2 | 3 => 1 | 4 => 16 | 5 => 18 | 6 => 20 | 7 => 22
    | 8 => 24 | 9 => 26 | 10 => 28 | 11 => 30 | 12 => 32 | 13 => 34 | _ => 6
  -- Under `γ', F'` (depth 5): shifted by `+2` from depth 3, with `0=F', 1=γ', 2=γ, 3=F, 4=q`!
  let mp2 : ℕ → ℕ
    | 0 => 14 | 1 => 16 | 2 => 4 | 3 => 0 | 4 => 18 | 5 => 20 | 6 => 22 | 7 => 24
    | 8 => 26 | 9 => 28 | 10 => 30 | 11 => 32 | 12 => 34 | 13 => 36 | _ => 8
  have hPairF : ∀ a b c : ℕ, ∃ ψ : ZFFormula, ∀ (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ M) →
      (Realize M ψ ρ ↔ ρ c = ZFSet.pair (ρ a) (ρ b)) := fun a b c => by
    obtain ⟨ψ, _, hR⟩ := (PureDelta0.isPair a b c).exists_formula
    exact ⟨ψ, fun ρ hρ => hR M TransitiveModel.trans ρ hρ⟩
  have hPairMemF : ∀ a b c : ℕ, ∃ ψ : ZFFormula, ∀ (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ M) →
      (Realize M ψ ρ ↔ ZFSet.pair (ρ a) (ρ b) ∈ ρ c) := fun a b c => by
    obtain ⟨ψ, _, hR⟩ := (PureDelta0.pair_mem a b c).exists_formula
    exact ⟨ψ, fun ρ hρ => hR M TransitiveModel.trans ρ hρ⟩
  obtain ⟨ψIsP, hIsP⟩ := hPairF 2 1 3
  obtain ⟨ψEn1, hEn1⟩ := hPairMemF 0 1 10
  obtain ⟨ψEn2, hEn2⟩ := hPairMemF 1 0 12
  let fAllNeg : ZFFormula :=
    .not (.ex (.and (.mem 0 1) (.ex (.and (.mem 0 8) (.and ψEn2 (φLoc.reindex mp2))))))
  have hDefPick : Definable1 M (fun pr => ∃ q ∈ W, ∃ F ∈ fsNicePreorders M, pr = ZFSet.pair q F ∧
      ∃ γ ∈ θ, ZFSet.pair γ F ∈ enum ∧ b3Local7bGood M eStems α Pα.le q F ∧
      ∀ γ' ∈ γ, ∀ F' ∈ fsNicePreorders M, ZFSet.pair γ' F' ∈ enum →
        ¬ b3Local7bGood M eStems α Pα.le q F') := by
    let fFull : ZFFormula := .ex (.and (.mem 0 2) (.ex (.and (.mem 0 5)
      (.ex (.and (.mem 0 8) (.and ψIsP (.and ψEn1 (.and (φLoc.reindex mp1) fAllNeg))))))))
    refine ⟨fFull, σ, hσ, fun ρ hρ => ?_⟩
    simp only [fFull, fAllNeg, realize_ex, realize_and, realize_mem, realize_not, realize_reindex,
      not_exists, not_and, envCons_zero, envCons_succ]
    have hW0 : interleave ρ σ 1 = W := interleave_odd ρ σ 0
    have hN0 : interleave ρ σ 3 = fsNicePreorders M := interleave_odd ρ σ 1
    have hT0 : interleave ρ σ 5 = θ := interleave_odd ρ σ 2
    rw [hW0, hN0, hT0]
    refine ⟨fun ⟨q, hqW, F, hFN, hP, γ, hγθ, hE1, hL1, hMin⟩ => ?_,
      fun ⟨q, _, hqW, F, _, hFN, γ, _, hγθ, hP, hE1, hL1, hMin⟩ => ?_⟩
    · have hqM := TransitiveModel.trans hWM hqW
      have hFM := TransitiveModel.trans fsNicePreorders_mem hFN
      have hγM := TransitiveModel.trans hθM hγθ
      have hEnv3 : ∀ i, envCons γ (envCons F (envCons q (interleave ρ σ))) i ∈ M := fun
        | 0 => hγM | 1 => hFM | 2 => hqM | n + 3 => interleave_mem hρ hσ n
      have hMp1 : (envCons γ (envCons F (envCons q (interleave ρ σ))) ∘ mp1) = (fun i =>
        match i with
          | 0 => α | 1 => Pα.le | 2 => q | 3 => F | 4 => eStems
          | 5 => aleph1In M | 6 => fsDomain M (aleph2In M)
          | 7 => b3FinSubsetsIn M ZFSet.omega | 8 => finSeqs ZFSet.omega
          | 9 => S | 10 => ZFSet.omega | 11 => ∅ | 12 => ZFSet.prod S (aleph1In M)
          | 13 => fsCntFuns M | _ => fsNicePreorders M) := by
        funext i; dsimp only [Function.comp_apply]
        match i with
        | 0 => exact interleave_odd ρ σ 4 | 1 => exact interleave_odd ρ σ 5
        | 2 => rfl | 3 => rfl
        | 4 => exact interleave_odd ρ σ 6 | 5 => exact interleave_odd ρ σ 7
        | 6 => exact interleave_odd ρ σ 8 | 7 => exact interleave_odd ρ σ 9
        | 8 => exact interleave_odd ρ σ 10 | 9 => exact interleave_odd ρ σ 11
        | 10 => exact interleave_odd ρ σ 12 | 11 => exact interleave_odd ρ σ 13
        | 12 => exact interleave_odd ρ σ 14 | 13 => exact interleave_odd ρ σ 15
        | _ + 14 => exact interleave_odd ρ σ 1
      have h0 : interleave ρ σ 0 = ρ 0 := interleave_even ρ σ 0
      have h10 : interleave ρ σ 7 = enum := interleave_odd ρ σ 3
      refine ⟨q, hqM, hqW, F, hFM, hFN, γ, hγM, hγθ,
        (hIsP _ hEnv3).mpr (by simpa only [envCons_zero, envCons_succ, h0] using hP),
        (hEn1 _ hEnv3).mpr (by simpa only [envCons_zero, envCons_succ, h10] using hE1),
        by rw [hMp1, hRealLoc M heM hα2 Pα.le_mem hqM hFN]; exact hL1,
        fun γ' hγ'M hγ'γ F' hF'M hF'N hE2 hL2 => ?_⟩
      have hEnv5 : ∀ i,
        envCons F' (envCons γ' (envCons γ (envCons F (envCons q (interleave ρ σ))))) i ∈ M := fun
        | 0 => hF'M | 1 => hγ'M | 2 => hγM | 3 => hFM | 4 => hqM | n + 5 => interleave_mem hρ hσ n
      have hMp2 : (envCons F' (envCons γ' (envCons γ (envCons F (envCons q
        (interleave ρ σ))))) ∘ mp2) =
          (fun i => match i with
          | 0 => α | 1 => Pα.le | 2 => q | 3 => F' | 4 => eStems
          | 5 => aleph1In M | 6 => fsDomain M (aleph2In M)
          | 7 => b3FinSubsetsIn M ZFSet.omega | 8 => finSeqs ZFSet.omega
          | 9 => S | 10 => ZFSet.omega | 11 => ∅ | 12 => ZFSet.prod S (aleph1In M)
          | 13 => fsCntFuns M | _ => fsNicePreorders M) := by
        funext i; dsimp only [Function.comp_apply]
        match i with
        | 0 => exact interleave_odd ρ σ 4 | 1 => exact interleave_odd ρ σ 5
        | 2 => rfl | 3 => rfl
        | 4 => exact interleave_odd ρ σ 6 | 5 => exact interleave_odd ρ σ 7
        | 6 => exact interleave_odd ρ σ 8 | 7 => exact interleave_odd ρ σ 9
        | 8 => exact interleave_odd ρ σ 10 | 9 => exact interleave_odd ρ σ 11
        | 10 => exact interleave_odd ρ σ 12 | 11 => exact interleave_odd ρ σ 13
        | 12 => exact interleave_odd ρ σ 14 | 13 => exact interleave_odd ρ σ 15
        | _ + 14 => exact interleave_odd ρ σ 1
      rw [hMp2, hRealLoc M heM hα2 Pα.le_mem hqM hF'N] at hL2
      exact hMin γ' hγ'γ F' hF'N
        (by simpa only [envCons_zero, envCons_succ, h10] using (hEn2 _ hEnv5).mp hE2) hL2
    · have hqM := TransitiveModel.trans hWM hqW
      have hFM := TransitiveModel.trans fsNicePreorders_mem hFN
      have hγM := TransitiveModel.trans hθM hγθ
      have hEnv3 : ∀ i, envCons γ (envCons F (envCons q (interleave ρ σ))) i ∈ M := fun
        | 0 => hγM | 1 => hFM | 2 => hqM | n + 3 => interleave_mem hρ hσ n
      have h0 : interleave ρ σ 0 = ρ 0 := interleave_even ρ σ 0
      have h10 : interleave ρ σ 7 = enum := interleave_odd ρ σ 3
      have hEqP : ρ 0 = ZFSet.pair q F := by
        have := (hIsP _ hEnv3).mp hP; simpa only [envCons_zero, envCons_succ, h0] using this
      have hEqE1 : ZFSet.pair γ F ∈ enum := by
        have := (hEn1 _ hEnv3).mp hE1; simpa only [envCons_zero, envCons_succ, h10] using this
      have hMp1 : (envCons γ (envCons F (envCons q (interleave ρ σ))) ∘ mp1) = (fun i =>
        match i with
          | 0 => α | 1 => Pα.le | 2 => q | 3 => F | 4 => eStems
          | 5 => aleph1In M | 6 => fsDomain M (aleph2In M)
          | 7 => b3FinSubsetsIn M ZFSet.omega | 8 => finSeqs ZFSet.omega
          | 9 => S | 10 => ZFSet.omega | 11 => ∅ | 12 => ZFSet.prod S (aleph1In M)
          | 13 => fsCntFuns M | _ => fsNicePreorders M) := by
        funext i; dsimp only [Function.comp_apply]
        match i with
        | 0 => exact interleave_odd ρ σ 4 | 1 => exact interleave_odd ρ σ 5
        | 2 => rfl | 3 => rfl
        | 4 => exact interleave_odd ρ σ 6 | 5 => exact interleave_odd ρ σ 7
        | 6 => exact interleave_odd ρ σ 8 | 7 => exact interleave_odd ρ σ 9
        | 8 => exact interleave_odd ρ σ 10 | 9 => exact interleave_odd ρ σ 11
        | 10 => exact interleave_odd ρ σ 12 | 11 => exact interleave_odd ρ σ 13
        | 12 => exact interleave_odd ρ σ 14 | 13 => exact interleave_odd ρ σ 15
        | _ + 14 => exact interleave_odd ρ σ 1
      rw [hMp1, hRealLoc M heM hα2 Pα.le_mem hqM hFN] at hL1
      refine ⟨q, hqW, F, hFN, hEqP, γ, hγθ, hEqE1, hL1, fun γ' hγ'γ F' hF'N hE2 hL2 => ?_⟩
      have hγ'M := TransitiveModel.trans hγM hγ'γ
      have hF'M := TransitiveModel.trans fsNicePreorders_mem hF'N
      have hEnv5 : ∀ i,
        envCons F' (envCons γ' (envCons γ (envCons F (envCons q (interleave ρ σ))))) i ∈ M := fun
        | 0 => hF'M | 1 => hγ'M | 2 => hγM | 3 => hFM | 4 => hqM | n + 5 => interleave_mem hρ hσ n
      have hMp2 : (envCons F' (envCons γ' (envCons γ (envCons F (envCons q
        (interleave ρ σ))))) ∘ mp2) =
          (fun i => match i with
          | 0 => α | 1 => Pα.le | 2 => q | 3 => F' | 4 => eStems
          | 5 => aleph1In M | 6 => fsDomain M (aleph2In M)
          | 7 => b3FinSubsetsIn M ZFSet.omega | 8 => finSeqs ZFSet.omega
          | 9 => S | 10 => ZFSet.omega | 11 => ∅ | 12 => ZFSet.prod S (aleph1In M)
          | 13 => fsCntFuns M | _ => fsNicePreorders M) := by
        funext i; dsimp only [Function.comp_apply]
        match i with
        | 0 => exact interleave_odd ρ σ 4 | 1 => exact interleave_odd ρ σ 5
        | 2 => rfl | 3 => rfl
        | 4 => exact interleave_odd ρ σ 6 | 5 => exact interleave_odd ρ σ 7
        | 6 => exact interleave_odd ρ σ 8 | 7 => exact interleave_odd ρ σ 9
        | 8 => exact interleave_odd ρ σ 10 | 9 => exact interleave_odd ρ σ 11
        | 10 => exact interleave_odd ρ σ 12 | 11 => exact interleave_odd ρ σ 13
        | 12 => exact interleave_odd ρ σ 14 | 13 => exact interleave_odd ρ σ 15
        | _ + 14 => exact interleave_odd ρ σ 1
      refine hMin γ' hγ'M hγ'γ F' hF'M hF'N ((hEn2 _ hEnv5).mpr ?_) ?_
      · simpa only [envCons_zero, envCons_succ, h10] using hE2
      · rw [hMp2, hRealLoc M heM hα2 Pα.le_mem hqM hF'N]; exact hL2
  exact TransitiveModel.sep_mem_of_definable hDefPick
    (TransitiveModel.prod_mem hWM fsNicePreorders_mem)

/-- Helper for `b3_exists_stage7b_nicePreorder`: glue `pick : W → fsNicePreorders M` over maximal
antichain `W`. -/
private theorem b3_stage7b_glue_antichain {M : Set ZFSet.{u}} [TransitiveModel M]
    {book α W pick : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα2 : α ∈ aleph2In M)
    (hCCC : HasCCC M (fsIterPoset M book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)))
    (hWM : W ∈ M) (hPickM : pick ∈ M) (hPickFn : ZFSet.IsFunc W (fsNicePreorders M) pick) :
    let Pα := fsIterPoset M book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    ∃ F ∈ fsNicePreorders M,
      ∀ z ∈ ZFSet.prod (aleph1In M) (aleph1In M),
        apply F z ∈ antichainsIn M Pα ∧
        (∀ r ∈ apply F z, ∃ q ∈ W, Pα.Le r q ∧ ∃ t ∈ apply (apply pick q) z, t ∈ Pα.P ∧ Pα.Le r t) ∧
        (∀ r ∈ Pα.P, (∃ q ∈ W, Pα.Le r q ∧ ∃ t ∈ apply (apply pick q) z, t ∈ Pα.P ∧ Pα.Le r t) →
          ∃ a ∈ apply F z, Pα.Compat r a) := by
  let hα := ZFSet.mem_insert_of_mem (aleph2In M) hα2
  let Pα := fsIterPoset M book hBookM hBookFunc α hα
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem h2M
  have hαM : α ∈ M := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
  obtain ⟨η₀, hη₀M, hη₀Ord, enumA, hEnumAM, hEnumAFn,
    hEnumASurj⟩ := TransitiveModel.choice (antichainsIn_mem Pα)
  let IsMaxInU (z A : ZFSet.{u}) : Prop :=
    A ∈ antichainsIn M Pα ∧
    (∀ r ∈ A, ∃ q ∈ W, ZFSet.pair r q ∈ Pα.le ∧ ∃ Fq ∈ ran pick, ZFSet.pair q Fq ∈ pick ∧
      ∃ B ∈ ran Fq, ZFSet.pair z B ∈ Fq ∧ ∃ t ∈ B, t ∈ Pα.P ∧ ZFSet.pair r t ∈ Pα.le) ∧
    ∀ u ∈ Pα.P, (∃ q ∈ W, ZFSet.pair u q ∈ Pα.le ∧ ∃ Fq ∈ ran pick, ZFSet.pair q Fq ∈ pick ∧
      ∃ B ∈ ran Fq, ZFSet.pair z B ∈ Fq ∧ ∃ t ∈ B, t ∈ Pα.P ∧ ZFSet.pair u t ∈ Pα.le) →
      ∃ a ∈ A, ∃ v ∈ Pα.P, ZFSet.pair v u ∈ Pα.le ∧ ZFSet.pair v a ∈ Pα.le
  let F := ZFSet.sep (fun pr => ∃ z ∈ ZFSet.prod (aleph1In M) (aleph1In M),
      ∃ A ∈ antichainsIn M Pα, pr = ZFSet.pair z A ∧
        ∃ γ ∈ η₀, ZFSet.pair γ A ∈ enumA ∧ IsMaxInU z A ∧
        ∀ γ' ∈ γ, ∀ A' ∈ antichainsIn M Pα, ZFSet.pair γ' A' ∈ enumA → ¬ IsMaxInU z A')
    (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) (antichainsIn M Pα))
  have hFM : F ∈ M := by
    -- `IsMaxInU z A` is `PureDelta0`!
    -- env for `hIsMax`: `0=z, 1=A, 2=Ant, 3=W, 4=leα, 5=pick, 6=Pα`
    have hInU : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- 0=r, 1=z, 2=A, 3=Ant, 4=W, 5=leα, 6=pick, 7=Pα
        ∃ q ∈ ρ 4, ZFSet.pair (ρ 0) q ∈ ρ 5 ∧ ∃ Fq ∈ ran (ρ 6), ZFSet.pair q Fq ∈ ρ 6 ∧
          ∃ B ∈ ran Fq, ZFSet.pair (ρ 1) B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 7 ∧ ZFSet.pair (ρ 0) t ∈ ρ 5) :=
      PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 6).and
        (PureDelta0.bex_ran 7 ((PureDelta0.pair_mem 1 0 8).and
          (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 4 0 1).and
            (PureDelta0.bex 0 ((PureDelta0.mem 0 11).and (PureDelta0.pair_mem 4 0 9))))))))
    have hMaxRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 1 ∈ ρ 2 ∧
        (∀ r ∈ ρ 1, ∃ q ∈ ρ 3, ZFSet.pair r q ∈ ρ 4 ∧ ∃ Fq ∈ ran (ρ 5), ZFSet.pair q Fq ∈ ρ 5 ∧
          ∃ B ∈ ran Fq, ZFSet.pair (ρ 0) B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 6 ∧ ZFSet.pair r t ∈ ρ 4) ∧
        ∀ u ∈ ρ 6, (∃ q ∈ ρ 3, ZFSet.pair u q ∈ ρ 4 ∧ ∃ Fq ∈ ran (ρ 5), ZFSet.pair q Fq ∈ ρ 5 ∧
          ∃ B ∈ ran Fq, ZFSet.pair (ρ 0) B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 6 ∧ ZFSet.pair u t ∈ ρ 4) →
          ∃ a ∈ ρ 1, ∃ v ∈ ρ 6, ZFSet.pair v u ∈ ρ 4 ∧ ZFSet.pair v a ∈ ρ 4) :=
      (PureDelta0.mem 1 2).and ((PureDelta0.ball 1 hInU).and
        (PureDelta0.ball 6 (hInU.imp (PureDelta0.bex 2 (PureDelta0.bex 8
          ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.pair_mem 0 1 7)))))))
    -- Now wrap `pr = pair z A ∧ ∃ γ ∈ η₀, (γ, A) ∈ enumA ∧ IsMaxInU z A ∧ ∀ γ' ∈ γ, ∀ A' ∈ Ant,
    -- ...`:
    -- env: `0=pr, 1=ω₁×ω₁, 2=Ant, 3=η₀, 4=enumA, 5=W, 6=leα, 7=pick, 8=Pα`
    let shM1 : ℕ → ℕ | 0 => 2 | 1 => 1 | 2 => 5 | 3 => 8 | 4 => 9 | 5 => 10 | _ => 11
    let shM2 : ℕ → ℕ | 0 => 4 | 1 => 0 | 2 => 7 | 3 => 10 | 4 => 11 | 5 => 12 | _ => 13
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair z A ∧ ∃ γ ∈ ρ 3, ZFSet.pair γ A ∈ ρ 4 ∧
          (A ∈ ρ 2 ∧ (∀ r ∈ A, ∃ q ∈ ρ 5, ZFSet.pair r q ∈ ρ 6 ∧ ∃ Fq ∈ ran (ρ 7),
            ZFSet.pair q Fq ∈ ρ 7 ∧
              ∃ B ∈ ran Fq, ZFSet.pair z B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 8 ∧ ZFSet.pair r t ∈ ρ 6) ∧
            ∀ u ∈ ρ 8, (∃ q ∈ ρ 5, ZFSet.pair u q ∈ ρ 6 ∧ ∃ Fq ∈ ran (ρ 7), ZFSet.pair q Fq ∈ ρ 7 ∧
              ∃ B ∈ ran Fq, ZFSet.pair z B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 8 ∧ ZFSet.pair u t ∈ ρ 6) →
              ∃ a ∈ A, ∃ v ∈ ρ 8, ZFSet.pair v u ∈ ρ 6 ∧ ZFSet.pair v a ∈ ρ 6) ∧
          ∀ γ' ∈ γ, ∀ A' ∈ ρ 2, ZFSet.pair γ' A' ∈ ρ 4 →
            ¬ (A' ∈ ρ 2 ∧ (∀ r ∈ A', ∃ q ∈ ρ 5, ZFSet.pair r q ∈ ρ 6 ∧ ∃ Fq ∈ ran (ρ 7),
              ZFSet.pair q Fq ∈ ρ 7 ∧
                ∃ B ∈ ran Fq, ZFSet.pair z B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 8 ∧ ZFSet.pair r t ∈ ρ 6) ∧
              ∀ u ∈ ρ 8, (∃ q ∈ ρ 5, ZFSet.pair u q ∈ ρ 6 ∧ ∃ Fq ∈ ran (ρ 7),
                ZFSet.pair q Fq ∈ ρ 7 ∧
                ∃ B ∈ ran Fq, ZFSet.pair z B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 8 ∧ ZFSet.pair u t ∈ ρ 6) →
                ∃ a ∈ A', ∃ v ∈ ρ 8, ZFSet.pair v u ∈ ρ 6 ∧ ZFSet.pair v a ∈ ρ 6)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and ((hMaxRaw.reindex shM1).and
          (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 9).imp
            ((hMaxRaw.reindex shM2).not)))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.prod (aleph1In M) (aleph1In M), antichainsIn M Pα,
       η₀, enumA, W, Pα.le, pick, Pα.P] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.prod_mem h1M h1M
        · exact antichainsIn_mem Pα
        · exact hη₀M
        · exact hEnumAM
        · exact hWM
        · exact Pα.le_mem
        · exact hPickM
        · exact Pα.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl)
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) (antichainsIn_mem Pα))
  have hFFn : ZFSet.IsFunc (ZFSet.prod (aleph1In M) (aleph1In M)) (antichainsIn M Pα) F :=
    ⟨ZFSet.sep_subset, fun z hz => by
      let U := ZFSet.sep (fun r => ∃ q ∈ W, ZFSet.pair r q ∈ Pα.le ∧ ∃ Fq ∈ ran pick,
        ZFSet.pair q Fq ∈ pick ∧
          ∃ B ∈ ran Fq, ZFSet.pair z B ∈ Fq ∧ ∃ t ∈ B, t ∈ Pα.P ∧ ZFSet.pair r t ∈ Pα.le) Pα.P
      have hUM : U ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ q ∈ ρ 1, ZFSet.pair (ρ 0) q ∈ ρ 2 ∧ ∃ Fq ∈ ran (ρ 3), ZFSet.pair q Fq ∈ ρ 3 ∧
              ∃ B ∈ ran Fq, ZFSet.pair (ρ 4) B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 5 ∧
                ZFSet.pair (ρ 0) t ∈ ρ 2) :=
          PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
            (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 1 0 5).and
              (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 7 0 1).and
                (PureDelta0.bex 0 ((PureDelta0.mem 0 9).and (PureDelta0.pair_mem 4 0 6))))))))
        have hD1 := hRaw.toDefinable1 (M := M) [W, Pα.le, pick, z, Pα.P] (fun x hx => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
          rcases hx with rfl | rfl | rfl | rfl | rfl
          · exact hWM
          · exact Pα.le_mem
          · exact hPickM
          · exact TransitiveModel.trans (TransitiveModel.prod_mem h1M h1M) hz
          · exact Pα.P_mem)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) Pα.P_mem
      obtain ⟨A₀, hA₀In, hA₀U, hA₀Max⟩ := exists_max_antichain_in_subset Pα hUM ZFSet.sep_subset
      have hMax0 : IsMaxInU z A₀ := ⟨hA₀In, fun r hr => (ZFSet.mem_sep.mp (hA₀U hr)).2,
        fun u huP huIn => hA₀Max u (ZFSet.mem_sep.mpr ⟨huP, huIn⟩)⟩
      obtain ⟨γ₀, hγ₀η, hγ₀A₀⟩ := hEnumASurj A₀ hA₀In
      let S_ord : Set Ordinal.{u} := { rk | ∃ γ ∈ η₀, rk = γ.rank ∧ ∃ A ∈ antichainsIn M Pα,
        ZFSet.pair γ A ∈ enumA ∧ IsMaxInU z A }
      obtain ⟨γ, hγη, hγrk, A, hAIn, hγA,
        hMax⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S_ord
        ⟨γ₀.rank, γ₀, hγ₀η, rfl, A₀, hA₀In, hγ₀A₀, hMax0⟩
      have hMin : ∀ γ' ∈ γ, ∀ A' ∈ antichainsIn M Pα, ZFSet.pair γ' A' ∈ enumA → ¬ IsMaxInU z A' :=
        fun γ' hγ'γ A' hA'In hγ'A' hMax' =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S_ord
          ⟨γ', hη₀Ord.isTransitive _ hγη hγ'γ, rfl, A', hA'In, hγ'A',
            hMax'⟩ (hγrk ▸ ZFSet.rank_lt_of_mem hγ'γ)
      refine ⟨A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hAIn⟩, z, hz, A, hAIn, rfl,
        γ, hγη, hγA, hMax, hMin⟩, fun A' hA' => ?_⟩
      obtain ⟨_, _, _, _, hA'In, hp, γ', hγ'η, hγ'A', hMax', hMin'⟩ := ZFSet.mem_sep.mp hA'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rcases ZFSet.IsOrdinal.mem_trichotomous (hη₀Ord.mem hγ'η) (hη₀Ord.mem hγη) with hlt | heq |
        hgt
      · exact (hMin γ' hlt A' hA'In hγ'A' hMax').elim
      · exact (isFunction_of_isFunc hEnumAFn).2 γ A' A (heq ▸ hγ'A') hγA
      · exact (hMin' γ hgt A hAIn hγA hMax).elim⟩
  have hFN : F ∈ fsNicePreorders M := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mpr ⟨hFM, fun pr hpr => by
      obtain ⟨z, hz, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hFFn.1 hpr)
      obtain ⟨hAM, hAAnti⟩ := (mem_antichainsIn Pα).mp hA
      exact ZFSet.pair_mem_prod.mpr ⟨hz, (mem_cntSubsetsIn hP2M).mpr ⟨hAM,
        fun t ht => fsDomain_mono hαM h2M hαSub (hAAnti.1 ht), hCCC A hAM hAAnti⟩⟩, hFFn.2⟩
  refine ⟨F, hFN, fun z hz => ?_⟩
  have hMem := pair_apply_mem (isFunction_of_isFunc hFFn) ((dom_eq_of_isFunc hFFn).symm ▸ hz)
  obtain ⟨_, _, _, _, hAIn, hp, _, _, _, hMax, _⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  refine ⟨hAIn, fun r hr => ?_, fun r hrP ⟨q, hqW, hrq, t, ht, htP, hrt⟩ => ?_⟩
  · obtain ⟨q, hqW, hrq, Fq, _, hqFq, B, _, hzB, t, htB, htP, hrt⟩ := hMax.2.1 r hr
    have hFqEq : Fq = apply pick q := (apply_eq_of_mem (isFunction_of_isFunc hPickFn) hqFq).symm
    subst hFqEq
    have hFqFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp (apply_mem_codomain hPickFn hqW)).2
    have hBEq : B = apply (apply pick q) z :=
      (apply_eq_of_mem (isFunction_of_isFunc hFqFn) hzB).symm
    exact ⟨q, hqW, hrq, t, hBEq ▸ htB, htP, hrt⟩
  · have hPickApp :=
      pair_apply_mem (isFunction_of_isFunc hPickFn) ((dom_eq_of_isFunc hPickFn).symm ▸ hqW)
    have hFqFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp (apply_mem_codomain hPickFn hqW)).2
    have hBApp := pair_apply_mem (isFunction_of_isFunc hFqFn) ((dom_eq_of_isFunc hFqFn).symm ▸ hz)
    exact hMax.2.2 r hrP ⟨q, hqW, hrq, apply pick q, mem_ran.mpr ⟨q, hPickApp⟩, hPickApp,
      apply (apply pick q) z, mem_ran.mpr ⟨z, hBApp⟩, hBApp, t, ht, htP, hrt⟩

/-- Under `CHIn M`, at any stage `α ∈ ω₂^M`, there exists a single global nice preorder
`F ∈ fsNicePreorders M` satisfying `b3FSStage7bGood M eStems α (fsIterLe book α) F`. -/
private theorem b3_exists_stage7b_nicePreorder (M : CTM.{u}) (hCH : CHIn M.carrier)
    {book α eStems : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : eStems ∈ M.carrier)
    (heSurj : IsSurjection (aleph1In M.carrier)
      (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In M.carrier)) eStems)
    (he0 : apply eStems ∅ = ZFSet.pair (ZFSet.pair ∅ ∅) ∅) :
    ∃ F ∈ fsNicePreorders M.carrier,
      b3FSStage7bGood M.carrier eStems α (fsIterLe M.carrier book α) F := by
  have : TransitiveModel M.carrier := M.model
  let hα := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have hCCC := fsIter_hasCCC M hBookM hBookFunc α hα
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M.carrier := finSeqs_mem_of_mem hW
  let S := ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega)
  have hSM : S ∈ M.carrier := TransitiveModel.prod_mem hFinWM hFSWM
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  -- Step 1: `D = { q ∈ Pα | ∃ F ∈ fsNicePreorders M, b3Local7bGood ... q F }` is in `M` and dense
  -- in `Pα`!
  let D := ZFSet.sep (fun q => ∃ F ∈ fsNicePreorders M.carrier,
      b3Local7bGood M.carrier eStems α Pα.le q F) Pα.P
  have hDM : D ∈ M.carrier :=
    TransitiveModel.sep_mem_of_definable
      (b3_local7bGood_definable_exists heM hα2 Pα.le_mem) Pα.P_mem
  have hDDense : Pα.IsDense D :=
    b3_stage7b_dense_localGood M hCH hBookM hBookFunc hα2 heM heSurj he0
  -- Step 2: Take a maximal antichain `W ⊆ D` in `Pα`, pick `q ↦ F_q` using
  -- `TransitiveModel.choice`, and glue!
  obtain ⟨W, hWAntIn, hWD, hWMax⟩ := exists_max_antichain_in_subset Pα hDM ZFSet.sep_subset
  obtain ⟨hWM, hWAnti⟩ := (mem_antichainsIn Pα).mp hWAntIn
  have hWMaxAll : ∀ u ∈ Pα.P, ∃ q ∈ W, Pα.Compat u q := fun u huP => by
    obtain ⟨d, hdD, hdu⟩ := hDDense u huP
    obtain ⟨q, hqW, v, hvP, hvd, hvq⟩ := hWMax d hdD
    exact ⟨q, hqW, v, hvP, Pα.le_trans hvd hdu, hvq⟩
  -- Choose `pick : W → fsNicePreorders M` with `b3Local7bGood ... q (pick q)` for all `q ∈ W`!
  obtain ⟨θ, hθM, hθOrd, enum, hEnumM, hEnumFn, hEnumSurj⟩ :=
    TransitiveModel.choice (M := M.carrier) fsNicePreorders_mem
  let pick := ZFSet.sep (fun pr => ∃ q ∈ W, ∃ F ∈ fsNicePreorders M.carrier, pr = ZFSet.pair q F ∧
      ∃ γ ∈ θ, ZFSet.pair γ F ∈ enum ∧ b3Local7bGood M.carrier eStems α Pα.le q F ∧
      ∀ γ' ∈ γ, ∀ F' ∈ fsNicePreorders M.carrier, ZFSet.pair γ' F' ∈ enum →
        ¬ b3Local7bGood M.carrier eStems α Pα.le q F') (ZFSet.prod W (fsNicePreorders M.carrier))
  have hPickM : pick ∈ M.carrier :=
    b3_stage7b_pick_mem hBookM hBookFunc hα2 heM hWM hθM hEnumM
  have hPickFn : ZFSet.IsFunc W (fsNicePreorders M.carrier) pick := ⟨ZFSet.sep_subset, fun q hqW =>
    by
    obtain ⟨_, F₀, hF₀N, hLoc₀⟩ := ZFSet.mem_sep.mp (hWD hqW)
    obtain ⟨γ₀, hγ₀θ, hγ₀F₀⟩ := hEnumSurj F₀ hF₀N
    let S_ord : Set Ordinal.{u} := { rk | ∃ γ ∈ θ, rk = γ.rank ∧ ∃ F ∈ fsNicePreorders M.carrier,
      ZFSet.pair γ F ∈ enum ∧ b3Local7bGood M.carrier eStems α Pα.le q F }
    obtain ⟨γ, hγθ, hγrk, F, hFN, hγF,
      hLoc⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S_ord
      ⟨γ₀.rank, γ₀, hγ₀θ, rfl, F₀, hF₀N, hγ₀F₀, hLoc₀⟩
    have hMin : ∀ γ' ∈ γ, ∀ F' ∈ fsNicePreorders M.carrier, ZFSet.pair γ' F' ∈ enum →
        ¬ b3Local7bGood M.carrier eStems α Pα.le q F' := fun γ' hγ'γ F' hF'N hγ'F' hLoc' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S_ord
        ⟨γ', hθOrd.isTransitive _ hγθ hγ'γ, rfl, F', hF'N, hγ'F',
          hLoc'⟩ (hγrk ▸ ZFSet.rank_lt_of_mem hγ'γ)
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqW, hFN⟩, q, hqW, F, hFN, rfl,
      γ, hγθ, hγF, hLoc, hMin⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, _, hF'N, hp, γ', hγ'θ, hγ'F', hLoc', hMin'⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hγ'θ) (hθOrd.mem hγθ) with hlt | heq | hgt
    · exact (hMin γ' hlt F' hF'N hγ'F' hLoc').elim
    · exact (isFunction_of_isFunc hEnumFn).2 γ F' F (heq ▸ hγ'F') hγF
    · exact (hMin' γ hgt F hFN hγF hLoc).elim⟩
  have hPickLoc : ∀ q ∈ W, b3Local7bGood M.carrier eStems α Pα.le q (apply pick q) := fun q hqW =>
    by
    have hMem :=
      pair_apply_mem (isFunction_of_isFunc hPickFn) ((dom_eq_of_isFunc hPickFn).symm ▸ hqW)
    obtain ⟨_, _, _, _, _, hp, _, _, _, hLoc, _⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hLoc
  -- Step 3: Glue `{ apply pick q | q ∈ W }` into a single `F ∈ fsNicePreorders M` by choosing, for
  -- each
  -- `z ∈ ω₁ × ω₁`, the least `A ∈ antichainsIn M Pα` maximal in `U_z = { r ∈ Pα | ∃ q ∈ W, r ≤ q ∧
  -- ∃ t ∈ (pick q)(z), r ≤ t }`!
  obtain ⟨F, hFN, hFGlue⟩ := b3_stage7b_glue_antichain hBookM hBookFunc hα2 hCCC hWM hPickM hPickFn
  -- Step 4: For EVERY generic `K` on `Pα`, `fsEvalRel F K = fsEvalRel (pick q) K` (for `q ∈ W ∩
  -- K`)!
  refine ⟨F, hFN,
    b3_local7bGood_of_all_generics M hBookM hBookFunc hα2 heM (empty_mem_fsDomain hαM) hFN
    fun K hK _ => ?_⟩
  let D_W := ZFSet.sep (fun v => ∃ q ∈ W, ZFSet.pair v q ∈ Pα.le) Pα.P
  have hD_WM : D_W ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ q ∈ ρ 1, ZFSet.pair (ρ 0) q ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [W, Pα.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> [exact hWM; exact Pα.le_mem])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) Pα.P_mem
  have hD_WDense : Pα.IsDense D_W := fun u huP => by
    obtain ⟨q, hqW, v, hvP, hvu, hvq⟩ := hWMaxAll u huP
    exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, q, hqW, hvq⟩, hvu⟩
  obtain ⟨v₀, hv₀K, hv₀D, _⟩ := hK.meets_denseBelow hK.one_mem hD_WM (hD_WDense.denseBelow _)
  obtain ⟨_, q, hqW, hv₀q⟩ := ZFSet.mem_sep.mp hv₀D
  have hqK : q ∈ K := hK.upward hv₀K (hWAnti.1 hqW) hv₀q
  have hFqN : apply pick q ∈ fsNicePreorders M.carrier := apply_mem_codomain hPickFn hqW
  have hEqRel : fsEvalRel M.carrier F (genericSet Pα K) =
    fsEvalRel M.carrier (apply pick q) (genericSet Pα K) := by
    refine ZFSet.ext fun z => ⟨fun hz => ?_, fun hz => ?_⟩
    · obtain ⟨ξ', hξ', ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      obtain ⟨_, _, r, hrF, hrK⟩ := mem_fsEvalRel.mp hz
      obtain ⟨_, hInU, _⟩ := hFGlue (ZFSet.pair ξ' ξ) (ZFSet.pair_mem_prod.mpr ⟨hξ', hξ⟩)
      obtain ⟨q', hq'W, hrq', t, htB, htP, hrt⟩ := hInU r hrF
      have hrK' := (mem_genericSet hK.subset).mp hrK
      have hq'K : q' ∈ K := hK.upward hrK' (hWAnti.1 hq'W) hrq'
      have hqEq : q' = q := by
        by_contra hne
        obtain ⟨w, hwK, hwq', hwq⟩ := hK.directed hq'K hqK
        exact hWAnti.2 q' hq'W q hqW hne ⟨w, hK.subset hwK, hwq', hwq⟩
      subst hqEq
      exact mem_fsEvalRel.mpr ⟨hξ', hξ, t, htB,
        (mem_genericSet hK.subset).mpr (hK.upward hrK' htP hrt)⟩
    · obtain ⟨ξ', hξ', ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      obtain ⟨_, _, t, htFq, htK⟩ := mem_fsEvalRel.mp hz
      have htK' := (mem_genericSet hK.subset).mp htK
      obtain ⟨u, huK, huq, hut⟩ := hK.directed hqK htK'
      obtain ⟨hAIn, _, hMaxU⟩ := hFGlue (ZFSet.pair ξ' ξ) (ZFSet.pair_mem_prod.mpr ⟨hξ', hξ⟩)
      let D_A := ZFSet.sep (fun w => ∃ a ∈ apply F (ZFSet.pair ξ' ξ), ZFSet.pair w a ∈ Pα.le) Pα.P
      have hD_AM : D_A ∈ M.carrier := by
        have hAM := ((mem_antichainsIn Pα).mp hAIn).1
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ a ∈ ρ 1, ZFSet.pair (ρ 0) a ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
        have hD1 := hRaw.toDefinable1 (M := M.carrier) [apply F (ZFSet.pair ξ' ξ),
          Pα.le] (fun x hx => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
          rcases hx with rfl | rfl <;> [exact hAM; exact Pα.le_mem])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) Pα.P_mem
      have hD_ADense : Pα.IsDenseBelow u D_A := fun v hvP hvu => by
        obtain ⟨a, haA, w, hwP, hwv, hwa⟩ := hMaxU v hvP
          ⟨q, hqW, Pα.le_trans hvu huq, t, htFq, hK.subset htK', Pα.le_trans hvu hut⟩
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩, hwv⟩
      obtain ⟨w, hwK, hwD, _⟩ := hK.meets_denseBelow huK hD_AM hD_ADense
      obtain ⟨_, a, haA, hwa⟩ := ZFSet.mem_sep.mp hwD
      have haP := ((mem_antichainsIn Pα).mp hAIn).2.1 haA
      exact mem_fsEvalRel.mpr ⟨hξ', hξ, a, haA,
        (mem_genericSet hK.subset).mpr (hK.upward hwK haP hwa)⟩
  rw [hEqRel]
  exact b3_all_generics_of_local7bGood M hBookM hBookFunc hα2 heM hFqN (hPickLoc q hqW) hK hqK

/-- Helper for `b3_exists_book7b`: `Definable3 M` for the stage-choice predicate `Choose`. -/
private theorem b3_book7b_choose_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {eStems F0 θ enum : ZFSet.{u}} (heM : eStems ∈ M) (hF0N : F0 ∈ fsNicePreorders M)
    (hθM : θ ∈ M) (hEnumM : enum ∈ M) :
    let Good (α leα F : ZFSet.{u}) : Prop :=
      α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ b3FSStage7bGood M eStems α leα F
    Definable3 M (fun α leα F =>
      (∃ γ ∈ θ, ZFSet.pair γ F ∈ enum ∧ Good α leα F ∧
        ∀ γ' ∈ γ, ∀ F' ∈ fsNicePreorders M, ZFSet.pair γ' F' ∈ enum → ¬ Good α leα F') ∨
      ((¬ ∃ F' ∈ fsNicePreorders M, Good α leα F') ∧ F = F0)) := by
  let Good (α leα F : ZFSet.{u}) : Prop :=
    α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ b3FSStage7bGood M eStems α leα F
  obtain ⟨φG, σG, hσG, hRealG⟩ := b3_fsStage7bGood_definable3 (M := M) heM
  -- Combine `φG` with parameters `θ, enum, fsNicePreorders, F0`!
  -- Pack `σ` as: `0=θ, 1=enum, 2=Nice, 3=F0, n+4=σG n`!
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => θ | 1 => enum | 2 => fsNicePreorders M | 3 => F0 | n + 4 => σG n
  have hσ : ∀ i, σ i ∈ M := fun
    | 0 => hθM | 1 => hEnumM | 2 => fsNicePreorders_mem
    | 3 => TransitiveModel.trans fsNicePreorders_mem hF0N | n + 4 => hσG n
  -- In `interleave ρ σ`: `0=ρ 0 (=α), 2=ρ 1 (=leα), 4=ρ 2 (=F), 1=θ, 3=enum, 5=Nice, 7=F0,
  -- 2*(n+4)+1=σG n`!
  let mpG1 : ℕ → ℕ := fun i =>
    if i % 2 = 1 then 2 * (i / 2 + 4) + 2 else match i with | 0 => 1 | 2 => 3 | 4 => 5 | _ => 1
  let mpG3 : ℕ → ℕ := fun i =>
    if i % 2 = 1 then 2 * (i / 2 + 4) + 4 else match i with | 0 => 3 | 2 => 5 | 4 => 0 | _ => 3
  let mpGEx : ℕ → ℕ := fun i =>
    if i % 2 = 1 then 2 * (i / 2 + 4) + 2 else match i with | 0 => 1 | 2 => 3 | 4 => 0 | _ => 1
  have hPM : ∀ a b c : ℕ, ∃ ψ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M) →
      (Realize M ψ ρ ↔ ZFSet.pair (ρ a) (ρ b) ∈ ρ c) := fun a b c => by
    obtain ⟨ψ, _, hR⟩ := (PureDelta0.pair_mem a b c).exists_formula
    exact ⟨ψ, fun ρ hρ => hR M TransitiveModel.trans ρ hρ⟩
  obtain ⟨ψEn1, hEn1⟩ := hPM 0 5 4
  obtain ⟨ψEn3, hEn3⟩ := hPM 1 0 6
  let fAllNeg : ZFFormula :=
    .not (.ex (.and (.mem 0 1) (.ex (.and (.mem 0 8) (.and ψEn3 (φG.reindex mpG3))))))
  let fB1 : ZFFormula := .ex (.and (.mem 0 2) (.and ψEn1 (.and (φG.reindex mpG1) fAllNeg)))
  let fB2 : ZFFormula := .and (.not (.ex (.and (.mem 0 6) (φG.reindex mpGEx)))) (.eq 4 7)
  let fOr : ZFFormula := .not (.and (.not fB1) (.not fB2))
  refine ⟨fOr, σ, hσ, fun ρ hρ => ?_⟩
  have hOrR : Realize M fOr (interleave ρ σ) ↔
      Realize M fB1 (interleave ρ σ) ∨ Realize M fB2 (interleave ρ σ) := by
    simp only [fOr, realize_not, realize_and]; tauto
  rw [hOrR]
  have hEvalG : ∀ (ρ' : ℕ → ZFSet.{u}) (α' le' F' : ZFSet.{u})
      (hα' : α' ∈ M) (hle' : le' ∈ M) (hF' : F' ∈ M) (mp : ℕ → ℕ),
      (∀ k, ρ' (mp (2 * k)) = match k with | 0 => α' | 1 => le' | 2 => F' | _ => α') →
      (∀ k, ρ' (mp (2 * k + 1)) = σG k) →
      (Realize M (φG.reindex mp) ρ' ↔ Good α' le' F') := by
    intro ρ' α' le' F' hα' hle' hF' mp hEv hOdd
    rw [realize_reindex]
    let ρ3 : ℕ → ZFSet.{u} := fun | 0 => α' | 1 => le' | 2 => F' | _ => α'
    have hρ3 : ∀ i, ρ3 i ∈ M := fun | 0 => hα' | 1 => hle' | 2 => hF' | _ + 3 => hα'
    have hEq : (ρ' ∘ mp) = interleave ρ3 σG := by
      funext i; dsimp only [Function.comp_apply]
      rcases Nat.even_or_odd i with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · rw [← two_mul, interleave_even, hEv k]
      · rw [interleave_odd]; exact hOdd k
    rw [hEq, ← hRealG ρ3 hρ3]; rfl
  have hOddShift : ∀ (k : ℕ), (2 * k + 1) % 2 = 1 ∧ (2 * k + 1) / 2 = k := fun k => ⟨by omega,
    by omega⟩
  have hEvMod : ∀ (k : ℕ), (2 * k) % 2 = 0 := fun k => by omega
  refine or_congr ?_ ?_
  · simp only [fB1, fAllNeg, realize_ex, realize_and, realize_mem, realize_not, not_exists, not_and,
      envCons_zero, envCons_succ]
    have hT : interleave ρ σ 1 = θ := interleave_odd ρ σ 0
    have hE : interleave ρ σ 3 = enum := interleave_odd ρ σ 1
    have hN : interleave ρ σ 5 = fsNicePreorders M := interleave_odd ρ σ 2
    have hF2 : interleave ρ σ 4 = ρ 2 := interleave_even ρ σ 2
    rw [hT, hN]
    constructor
    · rintro ⟨γ, hγθ, hE1, hG1, hMin⟩
      have hγM := TransitiveModel.trans hθM hγθ
      have hEnv1 : ∀ i, envCons γ (interleave ρ σ) i ∈ M := fun
        | 0 => hγM | n + 1 => interleave_mem hρ hσ n
      refine ⟨γ, hγM, hγθ, (hEn1 _ hEnv1).mpr (by
          simpa only [envCons_zero, envCons_succ, hF2, hE] using hE1),
        (hEvalG _ (ρ 0) (ρ 1) (ρ 2) (hρ 0) (hρ 1) (hρ 2) mpG1 (fun k => by
            dsimp only [mpG1]; rw [ite_eq_right_iff.mpr fun h => by omega]
            match k with
            | 0 => exact interleave_even ρ σ 0
            | 1 => exact interleave_even ρ σ 1
            | 2 => exact interleave_even ρ σ 2
            | _ + 3 => exact interleave_even ρ σ 0)
          (fun k => by
            dsimp only [mpG1]; rw [ite_eq_left_iff.mpr fun h => (h (hOddShift k).1).elim,
              (hOddShift k).2]
            exact interleave_odd ρ σ (k + 4))).mpr hG1,
        fun γ' hγ'M hγ'γ F' hF'M hF'N hE3 hG3 => ?_⟩
      have hEnv3 : ∀ i, envCons F' (envCons γ' (envCons γ (interleave ρ σ))) i ∈ M := fun
        | 0 => hF'M | 1 => hγ'M | 2 => hγM | n + 3 => interleave_mem hρ hσ n
      have hGF := (hEvalG _ (ρ 0) (ρ 1) F' (hρ 0) (hρ 1) hF'M mpG3 (fun k => by
            dsimp only [mpG3]; rw [ite_eq_right_iff.mpr fun h => by omega]
            match k with
            | 0 => exact interleave_even ρ σ 0
            | 1 => exact interleave_even ρ σ 1
            | 2 => rfl
            | _ + 3 => exact interleave_even ρ σ 0)
          (fun k => by
            dsimp only [mpG3]; rw [ite_eq_left_iff.mpr fun h => (h (hOddShift k).1).elim,
              (hOddShift k).2]
            exact interleave_odd ρ σ (k + 4))).mp hG3
      exact hMin γ' hγ'γ F' hF'N
        (by simpa only [envCons_zero, envCons_succ, hE] using (hEn3 _ hEnv3).mp hE3)
        hGF.1 hGF.2.1 hGF.2.2
    · rintro ⟨γ, hγM, hγθ, hE1, hG1, hMin⟩
      have hEnv1 : ∀ i, envCons γ (interleave ρ σ) i ∈ M := fun
        | 0 => hγM | n + 1 => interleave_mem hρ hσ n
      refine ⟨γ, hγθ, by simpa only [envCons_zero, envCons_succ, hF2,
        hE] using (hEn1 _ hEnv1).mp hE1,
        (hEvalG _ (ρ 0) (ρ 1) (ρ 2) (hρ 0) (hρ 1) (hρ 2) mpG1 (fun k => by
            dsimp only [mpG1]; rw [ite_eq_right_iff.mpr fun h => by omega]
            match k with
            | 0 => exact interleave_even ρ σ 0
            | 1 => exact interleave_even ρ σ 1
            | 2 => exact interleave_even ρ σ 2
            | _ + 3 => exact interleave_even ρ σ 0)
          (fun k => by
            dsimp only [mpG1]; rw [ite_eq_left_iff.mpr fun h => (h (hOddShift k).1).elim,
              (hOddShift k).2]
            exact interleave_odd ρ σ (k + 4))).mp hG1,
        fun γ' hγ'γ F' hF'N hE3 hα2' hF'N' hG3 => ?_⟩
      have hγ'M := TransitiveModel.trans hγM hγ'γ
      have hF'M := TransitiveModel.trans fsNicePreorders_mem hF'N
      have hEnv3 : ∀ i, envCons F' (envCons γ' (envCons γ (interleave ρ σ))) i ∈ M := fun
        | 0 => hF'M | 1 => hγ'M | 2 => hγM | n + 3 => interleave_mem hρ hσ n
      exact hMin γ' hγ'M hγ'γ F' hF'M hF'N
        ((hEn3 _ hEnv3).mpr (by simpa only [envCons_zero, envCons_succ, hE] using hE3))
        ((hEvalG _ (ρ 0) (ρ 1) F' (hρ 0) (hρ 1) hF'M mpG3 (fun k => by
            dsimp only [mpG3]; rw [ite_eq_right_iff.mpr fun h => by omega]
            match k with
            | 0 => exact interleave_even ρ σ 0
            | 1 => exact interleave_even ρ σ 1
            | 2 => rfl
            | _ + 3 => exact interleave_even ρ σ 0)
          (fun k => by
            dsimp only [mpG3]; rw [ite_eq_left_iff.mpr fun h => (h (hOddShift k).1).elim,
              (hOddShift k).2]
            exact interleave_odd ρ σ (k + 4))).mpr ⟨hα2', hF'N', hG3⟩)
  · simp only [fB2, realize_and, realize_not, realize_ex, realize_mem, realize_eq, envCons_zero,
      envCons_succ]
    have hN : interleave ρ σ 5 = fsNicePreorders M := interleave_odd ρ σ 2
    have hF0 : interleave ρ σ 7 = F0 := interleave_odd ρ σ 3
    have h2 : interleave ρ σ 4 = ρ 2 := interleave_even ρ σ 2
    rw [hN, hF0, h2]
    refine and_congr_left fun _ => not_congr ⟨fun ⟨F', hF'N, hG'⟩ => ?_, fun ⟨F', hF'M, hF'N,
      hG'⟩ => ?_⟩
    · have hF'M := TransitiveModel.trans fsNicePreorders_mem hF'N
      exact ⟨F', hF'M, hF'N, (hEvalG _ (ρ 0) (ρ 1) F' (hρ 0) (hρ 1) hF'M mpGEx (fun k => by
          dsimp only [mpGEx]; rw [ite_eq_right_iff.mpr fun h => by omega]
          match k with
          | 0 => exact interleave_even ρ σ 0
          | 1 => exact interleave_even ρ σ 1
          | 2 => rfl
          | _ + 3 => exact interleave_even ρ σ 0)
        (fun k => by
          dsimp only [mpGEx]; rw [ite_eq_left_iff.mpr fun h => (h (hOddShift k).1).elim,
            (hOddShift k).2]
          exact interleave_odd ρ σ (k + 4))).mpr hG'⟩
    · exact ⟨F', hF'N, (hEvalG _ (ρ 0) (ρ 1) F' (hρ 0) (hρ 1) hF'M mpGEx (fun k => by
          dsimp only [mpGEx]; rw [ite_eq_right_iff.mpr fun h => by omega]
          match k with
          | 0 => exact interleave_even ρ σ 0
          | 1 => exact interleave_even ρ σ 1
          | 2 => rfl
          | _ + 3 => exact interleave_even ρ σ 0)
        (fun k => by
          dsimp only [mpGEx]; rw [ite_eq_left_iff.mpr fun h => (h (hOddShift k).1).elim,
            (hOddShift k).2]
          exact interleave_odd ρ σ (k + 4))).mp hG'⟩

/-- Under `CHIn M`, there exists a dynamic FS bookkeeping function `book : ω₂^M → fsNicePreorders M`
in `M` such that at EVERY stage `α ∈ ω₂^M`, `b3FSStage7bGood`, `FSIsPreorder`, `b3FSIsSigmaCentred`,
and `FSStageGood` all hold! -/
private theorem b3_exists_book7b (M : CTM.{u}) (hCH : CHIn M.carrier) {eStems : ZFSet.{u}}
    (heM : eStems ∈ M.carrier)
    (heSurj : IsSurjection (aleph1In M.carrier)
      (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In M.carrier)) eStems)
    (he0 : apply eStems ∅ = ZFSet.pair (ZFSet.pair ∅ ∅) ∅) :
    ∃ book ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book ∧
      ∀ α ∈ aleph2In M.carrier,
        b3FSStage7bGood M.carrier eStems α (fsIterLe M.carrier book α) (apply book α) ∧
        FSIsPreorder M.carrier α (fsIterLe M.carrier book α) (apply book α) ∧
        b3FSIsSigmaCentred M.carrier α (fsIterLe M.carrier book α) (apply book α) ∧
        FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α) := by
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  let F0 := ZFSet.prod (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) ({∅} : ZFSet.{u})
  have hF0N : F0 ∈ fsNicePreorders M.carrier :=
    (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mpr ⟨TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M)
      (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M.carrier)),
    fun z hz => by
      obtain ⟨p, hp, A, hA, rfl⟩ := ZFSet.mem_prod.mp hz
      rw [ZFSet.mem_singleton.mp hA]
      exact ZFSet.pair_mem_prod.mpr ⟨hp,
        (mem_cntSubsetsIn hP2M).mpr ⟨TransitiveModel.empty_mem M.carrier,
        fun _ h => (ZFSet.notMem_empty _ h).elim,
          isCountableIn_of_isFiniteIn (TransitiveModel.empty_mem M.carrier)
          isFiniteIn_empty⟩⟩,
    fun p hp => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_singleton.mpr rfl⟩,
      fun A hA => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hA).2⟩⟩
  obtain ⟨θ, hθM, hθOrd, enum, hEnumM, hEnumFn,
    hEnumSurj⟩ := TransitiveModel.choice (M := M.carrier) fsNicePreorders_mem
  let Good (α leα F : ZFSet.{u}) : Prop :=
    α ∈ aleph2In M.carrier ∧ F ∈ fsNicePreorders M.carrier ∧
      b3FSStage7bGood M.carrier eStems α leα F
  let Choose (α leα F : ZFSet.{u}) : Prop :=
    (∃ γ ∈ θ, ZFSet.pair γ F ∈ enum ∧ Good α leα F ∧
      ∀ γ' ∈ γ, ∀ F' ∈ fsNicePreorders M.carrier, ZFSet.pair γ' F' ∈ enum → ¬ Good α leα F') ∨
    ((¬ ∃ F' ∈ fsNicePreorders M.carrier, Good α leα F') ∧ F = F0)
  have hChooseDef : Definable3 M.carrier Choose := b3_book7b_choose_def heM hF0N hθM hEnumM
  have hChooseUniq : ∀ α ∈ M.carrier, ∀ leα ∈ M.carrier, ∃! F, F ∈ fsNicePreorders M.carrier ∧
    Choose α leα F := by
    intro α _ leα _
    by_cases hEx : ∃ F' ∈ fsNicePreorders M.carrier, Good α leα F'
    · obtain ⟨F₀, hF₀N, hG₀⟩ := hEx
      obtain ⟨γ₀, hγ₀θ, hγ₀F₀⟩ := hEnumSurj F₀ hF₀N
      let S_ord : Set Ordinal.{u} := { rk | ∃ γ ∈ θ, rk = γ.rank ∧ ∃ F ∈ fsNicePreorders M.carrier,
        ZFSet.pair γ F ∈ enum ∧ Good α leα F }
      obtain ⟨γ, hγθ, hγrk, F, hFN, hγF,
        hG⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S_ord
        ⟨γ₀.rank, γ₀, hγ₀θ, rfl, F₀, hF₀N, hγ₀F₀, hG₀⟩
      have hMin : ∀ γ' ∈ γ, ∀ F' ∈ fsNicePreorders M.carrier, ZFSet.pair γ' F' ∈ enum →
        ¬ Good α leα F' :=
        fun γ' hγ'γ F' hF'N hγ'F' hG' =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S_ord
          ⟨γ', hθOrd.isTransitive _ hγθ hγ'γ, rfl, F', hF'N, hγ'F',
            hG'⟩ (hγrk ▸ ZFSet.rank_lt_of_mem hγ'γ)
      refine ⟨F, ⟨hFN, Or.inl ⟨γ, hγθ, hγF, hG, hMin⟩⟩, fun F' ⟨hF'N, hC'⟩ => ?_⟩
      rcases hC' with ⟨γ', hγ'θ, hγ'F', hG', hMin'⟩ | ⟨hNo, _⟩
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hγ'θ) (hθOrd.mem hγθ) with hlt | heq |
          hgt
        · exact (hMin γ' hlt F' hF'N hγ'F' hG').elim
        · exact (isFunction_of_isFunc hEnumFn).2 γ F' F (heq ▸ hγ'F') hγF
        · exact (hMin' γ hgt F hFN hγF hG).elim
      · exact (hNo ⟨F, hFN, hG⟩).elim
    · refine ⟨F0, ⟨hF0N, Or.inr ⟨hEx, rfl⟩⟩, fun F' ⟨hF'N, hC'⟩ => ?_⟩
      rcases hC' with ⟨_, _, _, hG', _⟩ | ⟨_, rfl⟩
      · exact (hEx ⟨F', hF'N, hG'⟩).elim
      · rfl
  obtain ⟨book, hBookM, hBookFunc, hBookSpec⟩ := b3_exists_dynamic_fsBook hChooseDef hChooseUniq
  refine ⟨book, hBookM, hBookFunc, fun α hα2 => ?_⟩
  have hGood : b3FSStage7bGood M.carrier eStems α (fsIterLe M.carrier book α) (apply book α) := by
    rcases hBookSpec α hα2 with ⟨_, _, _, ⟨_, _, hG⟩, _⟩ | ⟨hNo, _⟩
    · exact hG
    · obtain ⟨F, hFN,
        hG⟩ := b3_exists_stage7b_nicePreorder M hCH hBookM hBookFunc hα2 heM heSurj he0
      exact (hNo ⟨F, hFN, hα2, hFN, hG⟩).elim
  have ⟨hPre, hSC, hSG⟩ := b3_fsStage7bGood_implies_sigmaCentred M hBookM hBookFunc hα2 heM heSurj
    (apply_mem_codomain hBookFunc hα2) hGood
  exact ⟨hGood, hPre, hSC, hSG⟩

/-- Helper for `b3_book7b_not_splittingNumberEqAleph1In`: capture `𝒮` (of size `≤ ℵ₁`) at an earlier
stage `α < ω₂`. -/
private theorem b3_book7b_capture_splitting (M : CTM.{u}) {book : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    {𝒮 : ZFSet.{u}}
    (h𝒮MG : 𝒮 ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier)
    (h𝒮Inf : ∀ A ∈ 𝒮, IsInfiniteSubOmega A)
    (h𝒮Inj : HasInjectionIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier 𝒮
      (@aleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier
        (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
          (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).model)) :
    ∃ (α : ZFSet.{u}) (hα2 : α ∈ aleph2In M.carrier),
      ∀ A ∈ 𝒮, A ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2))
        (fsIter_generic_restrict hBookM hBookFunc (ZFSet.mem_insert _ _)
          (ZFSet.mem_insert_of_mem _ hα2) (fun _ hγ =>
            isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG)).carrier := by
  have : TransitiveModel M.carrier := M.model
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hSub := subset_genericExtension P₂ hG.one_mem
  have hCCC₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M P₂ hCCC₂ hG
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  obtain ⟨e, heMG, heInj⟩ := h1Eq ▸ h𝒮Inj
  -- Code `𝒮` as ONE relation `R_S ⊆ ω₁^M × ω₁^M` in `MG`!
  let R_S := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, pr = ZFSet.pair ξ n ∧
      ∃ A ∈ 𝒮, ZFSet.pair A ξ ∈ e ∧ n ∈ A) (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
  have hR_SMG : R_S ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair ξ n ∧ ∃ A ∈ ρ 3, ZFSet.pair A ξ ∈ ρ 4 ∧ n ∈ A) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.mem 1 0)))))
    have hD1 := hRaw.toDefinable1 (M := MG) [aleph1In M.carrier, ZFSet.omega, 𝒮, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hSub h1M
      · exact hSub hW
      · exact h𝒮MG
      · exact heMG)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (hSub h1M) (hSub h1M))
  obtain ⟨F_S, hF_SN, _,
    hF_SEq⟩ :=
    b3_exists_fsNicePreorder_of_subset M hBookM hBookFunc hω2Ins hG hR_SMG ZFSet.sep_subset
  obtain ⟨α, hα2, hSupp⟩ := fsNicePreorder_support_bound hF_SN
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns
    (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG
  let Mα := (M.extend Pα hGα).carrier
  have : TransitiveModel Mα := (M.extend Pα hGα).model
  have hSubα := subset_genericExtension Pα hGα.one_mem
  have hR_SMα : R_S ∈ Mα := by
    have hEqα : fsEvalRel M.carrier F_S (genericSet Pα Gα) = R_S := by
      rw [← hF_SEq]; refine ZFSet.ext fun z => ⟨fun hz => ?_, fun hz => ?_⟩
      · obtain ⟨ξ', hξ', ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        obtain ⟨_, _, t, htF, htGα⟩ := mem_fsEvalRel.mp hz
        exact mem_fsEvalRel.mpr ⟨hξ', hξ, t, htF,
          (mem_genericSet hG.subset).mpr ((mem_genericSet hGα.subset).mp htGα).1⟩
      · obtain ⟨ξ', hξ', ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        obtain ⟨_, _, t, htF, htG⟩ := mem_fsEvalRel.mp hz
        have htDom : t ∈ fsDomain M.carrier α :=
          hSupp (ZFSet.pair ξ' ξ) (ZFSet.pair_mem_prod.mpr ⟨hξ', hξ⟩) t htF
        exact mem_fsEvalRel.mpr ⟨hξ', hξ, t, htF,
          (mem_genericSet hGα.subset).mpr ⟨(mem_genericSet hG.subset).mp htG, htDom⟩⟩
    exact hEqα ▸ fsEvalRel_mem_ext (N :=
      Mα) hSubα hF_SN (genericSet_mem_genericExtension Pα hGα.toIsFilter)
  -- Every `A ∈ 𝒮` belongs to `Mα`!
  have h𝒮InMα : ∀ A ∈ 𝒮, A ∈ Mα := fun A hA𝒮 => by
    obtain ⟨ξ, hAξ, _⟩ := heInj.1.2 A hA𝒮
    have hξ1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hAξ)).2
    have hEqA : A = ZFSet.sep (fun n => ZFSet.pair ξ n ∈ R_S) ZFSet.omega := ZFSet.ext fun n =>
      ⟨fun hnA => ZFSet.mem_sep.mpr ⟨(h𝒮Inf A hA𝒮).1 hnA, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1,
          omega_subset_aleph1In (M := M.carrier) ((h𝒮Inf A hA𝒮).1 hnA)⟩,
         ξ, hξ1, n, (h𝒮Inf A hA𝒮).1 hnA, rfl, A, hA𝒮, hAξ, hnA⟩⟩,
       fun hn => by
        obtain ⟨_, _, _, _, _, hp, A', hA'𝒮, hA'ξ, hnA'⟩ := ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hn).2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact (heInj.2 A' hA'𝒮 A hA𝒮 ξ hξ1 hA'ξ hAξ) ▸ hnA'⟩
    rw [hEqA]
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2) :=
      PureDelta0.pair_mem 1 0 2
    have hD1 := hRaw.toDefinable1 (M := Mα) [ξ, R_S] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> [exact hSubα (TransitiveModel.trans h1M hξ1); exact hR_SMα])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubα hW)
  exact ⟨α, hα2, h𝒮InMα⟩

/-- Helper for `b3_book7b_not_splittingNumberEqAleph1In`: the dense set `DA` belongs to `Mα`. -/
private theorem b3_book7b_da_mem {M Mα : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel Mα]
    (hSubα : M ⊆ Mα) {eStems Rα A : ZFSet.{u}}
    (heM : eStems ∈ M) (hRαMα : Rα ∈ Mα) (hAMα : A ∈ Mα) :
    ZFSet.sep (fun ξ' => ∃ N₀ ∈ ZFSet.omega,
      (∀ ξ'' ∈ aleph1In M, ZFSet.pair ξ'' ξ' ∈ Rα →
        ∀ s'' ∈ b3FinSubsetsIn M ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega, ∀ η'' ∈ aleph1In M,
          ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
          ∀ m ∈ s'', m ∉ N₀ → m ∈ A) ∨
      (∀ ξ'' ∈ aleph1In M, ZFSet.pair ξ'' ξ' ∈ Rα →
        ∀ s'' ∈ b3FinSubsetsIn M ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega, ∀ η'' ∈ aleph1In M,
          ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
          ∀ m ∈ s'', m ∉ N₀ → m ∉ A)) (aleph1In M) ∈ Mα := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M ZFSet.omega ∈ M := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M := finSeqs_mem_of_mem hW
  let S := ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega)
  have hSM : S ∈ M := TransitiveModel.prod_mem hFinWM hFSWM
  -- env: `0=ξ', 1=ω, 2=ω₁, 3=Rα, 4=FinW, 5=FSW, 6=S, 7=S×ω₁, 8=eStems, 9=A`
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ ξ'' ∈ ρ 3, ZFSet.pair ξ'' (ρ 1) ∈ ρ 4 →
        ∀ s'' ∈ ρ 5, ∀ t'' ∈ ρ 6, ∀ η'' ∈ ρ 3, ∀ st'' ∈ ρ 7, st'' = ZFSet.pair s'' t'' →
          ∀ stη'' ∈ ρ 8, stη'' = ZFSet.pair st'' η'' → ZFSet.pair ξ'' stη'' ∈ ρ 9 →
          ∀ m ∈ s'', m ∉ ρ 0 → m ∈ ρ 10) :=
    PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 5).imp
      (PureDelta0.ball 6 (PureDelta0.ball 8 (PureDelta0.ball 6 (PureDelta0.ball 11
        ((PureDelta0.isPair 3 2 0).imp
        (PureDelta0.ball 13 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 5 0 15).imp
          (PureDelta0.ball 4 ((PureDelta0.mem 0 7).not.imp (PureDelta0.mem 0 17))))))))))))
  have hN : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ ξ'' ∈ ρ 3, ZFSet.pair ξ'' (ρ 1) ∈ ρ 4 →
        ∀ s'' ∈ ρ 5, ∀ t'' ∈ ρ 6, ∀ η'' ∈ ρ 3, ∀ st'' ∈ ρ 7, st'' = ZFSet.pair s'' t'' →
          ∀ stη'' ∈ ρ 8, stη'' = ZFSet.pair st'' η'' → ZFSet.pair ξ'' stη'' ∈ ρ 9 →
          ∀ m ∈ s'', m ∉ ρ 0 → m ∉ ρ 10) :=
    PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 5).imp
      (PureDelta0.ball 6 (PureDelta0.ball 8 (PureDelta0.ball 6 (PureDelta0.ball 11
        ((PureDelta0.isPair 3 2 0).imp
        (PureDelta0.ball 13 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 5 0 15).imp
          (PureDelta0.ball 4 ((PureDelta0.mem 0 7).not.imp ((PureDelta0.mem 0 17).not))))))))))))
  have hD1 := (PureDelta0.bex 1 (hP.or hN)).toDefinable1 (M := Mα)
    [ZFSet.omega, aleph1In M, Rα, b3FinSubsetsIn M ZFSet.omega, finSeqs ZFSet.omega,
     S, ZFSet.prod S (aleph1In M), eStems, A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hSubα hW
      · exact hSubα h1M
      · exact hRαMα
      · exact hSubα hFinWM
      · exact hSubα hFSWM
      · exact hSubα hSM
      · exact hSubα (TransitiveModel.prod_mem hSM h1M)
      · exact hSubα heM
      · exact hAMα)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun N₀ => and_congr_right fun _ => or_congr ?_ ?_
    · exact forall_congr' fun ξ'' => imp_congr_right fun _ => imp_congr_right fun _ =>
        forall_congr' fun s'' => imp_congr_right fun hs'' => forall_congr' fun t'' =>
          imp_congr_right fun ht'' =>
        forall_congr' fun η'' => imp_congr_right fun hη'' =>
        ⟨fun h he => h (ZFSet.pair s'' t'') (ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩) rfl
          (ZFSet.pair (ZFSet.pair s'' t'') η'') (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨hs'', ht''⟩, hη''⟩) rfl he,
         fun h _ _ h1 _ _ h2 he => h (h1 ▸ h2 ▸ he)⟩
    · exact forall_congr' fun ξ'' => imp_congr_right fun _ => imp_congr_right fun _ =>
        forall_congr' fun s'' => imp_congr_right fun hs'' => forall_congr' fun t'' =>
          imp_congr_right fun ht'' =>
        forall_congr' fun η'' => imp_congr_right fun hη'' =>
        ⟨fun h he => h (ZFSet.pair s'' t'') (ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩) rfl
          (ZFSet.pair (ZFSet.pair s'' t'') η'') (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨hs'', ht''⟩, hη''⟩) rfl he,
         fun h _ _ h1 _ _ h2 he => h (h1 ▸ h2 ▸ he)⟩) (hSubα h1M)

/-- Helper: in any FS extension with `book7b`, `¬ SplittingNumberEqAleph1In`. -/
private theorem b3_book7b_not_splittingNumberEqAleph1In (M : CTM.{u}) {book eStems : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heM : eStems ∈ M.carrier)
    (heFunc : ZFSet.IsFunc (aleph1In M.carrier)
      (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In M.carrier)) eStems)
    (hAllGood : ∀ α ∈ aleph2In M.carrier,
      b3FSStage7bGood M.carrier eStems α (fsIterLe M.carrier book α) (apply book α) ∧
      FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ SplittingNumberEqAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hSub := subset_genericExtension P₂ hG.one_mem
  have hCCC₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M P₂ hCCC₂ hG
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M.carrier := finSeqs_mem_of_mem hW
  let S := ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega)
  have hSM : S ∈ M.carrier := TransitiveModel.prod_mem hFinWM hFSWM
  rintro ⟨𝒮, h𝒮MG, h𝒮Inf, h𝒮Inj, hSplit⟩
  obtain ⟨α, hα2, h𝒮InMα⟩ := b3_book7b_capture_splitting M hBookM hBookFunc hG h𝒮MG h𝒮Inf h𝒮Inj
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns
    (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG
  let Mα := (M.extend Pα hGα).carrier
  have : TransitiveModel Mα := (M.extend Pα hGα).model
  have hSubα := subset_genericExtension Pα hGα.one_mem
  -- Extract stage-`α` generic filter `H ∈ MG` and Mathias–Prikry real `x_α ∈ MG`!
  obtain ⟨H, hHMG, hHSub, _, _, hHDir,
    hHDense⟩ := b3_fsIter_stage_generic_filter M hBookM hBookFunc hα2
    (hAllGood α hα2).2 hG
  let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
  have hRαMα : Rα ∈ Mα := fsEvalRel_mem_ext (N := Mα) hSubα (apply_mem_codomain hBookFunc hα2)
    (genericSet_mem_genericExtension Pα hGα.toIsFilter)
  have hProps := b3_all_generics_of_local7bGood M hBookM hBookFunc hα2 heM
    (apply_mem_codomain hBookFunc hα2) (hAllGood α hα2).1 hGα hGα.one_mem
  let xα := ZFSet.sep (fun m => ∃ ξ ∈ H, ∃ s ∈ b3FinSubsetsIn M.carrier ZFSet.omega,
      ∃ t ∈ finSeqs ZFSet.omega, ∃ η ∈ aleph1In M.carrier,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems ∧ m ∈ s) ZFSet.omega
  have hxαMG : xα ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ s ∈ ρ 2, ∃ t ∈ ρ 3, ∃ η ∈ ρ 4, ∃ st ∈ ρ 5, st = ZFSet.pair s t ∧
          ∃ stη ∈ ρ 6, stη = ZFSet.pair st η ∧ ZFSet.pair ξ stη ∈ ρ 7 ∧ ρ 0 ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 9
        ((PureDelta0.isPair 3 2 0).and (PureDelta0.bex 11 ((PureDelta0.isPair 1 2 0).and
          ((PureDelta0.pair_mem 5 0 13).and (PureDelta0.mem 6 4)))))))))
    have hD1 := hRaw.toDefinable1 (M := MG) [H, b3FinSubsetsIn M.carrier ZFSet.omega,
      finSeqs ZFSet.omega,
        aleph1In M.carrier, S, ZFSet.prod S (aleph1In M.carrier), eStems] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hHMG
      · exact hSub hFinWM
      · exact hSub hFSWM
      · exact hSub h1M
      · exact hSub hSM
      · exact hSub (TransitiveModel.prod_mem hSM h1M)
      · exact hSub heM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact exists_congr fun ξ => and_congr_right fun _ => exists_congr fun s =>
        and_congr_right fun hs =>
        exists_congr fun t => and_congr_right fun ht => exists_congr fun η =>
          and_congr_right fun hη =>
        ⟨fun ⟨_, _, h1, _, _, h2, he, hm⟩ => ⟨h1 ▸ h2 ▸ he, hm⟩,
         fun ⟨he, hm⟩ => ⟨ZFSet.pair s t, ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, rfl,
          ZFSet.pair (ZFSet.pair s t) η, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩,
            hη⟩,
          rfl, he, hm⟩⟩) (hSub hW)
  have hxαInf : IsInfiniteSubOmega xα := ⟨ZFSet.sep_subset, fun n hn => by
    let Dn := ZFSet.sep (fun ξ' => ∃ s' ∈ b3FinSubsetsIn M.carrier ZFSet.omega,
        ∃ t' ∈ finSeqs ZFSet.omega, ∃ η' ∈ aleph1In M.carrier,
          ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧ ∃ m ∈ s',
            n ∈ m) (aleph1In M.carrier)
    have hDnMα : Dn ∈ Mα := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s' ∈ ρ 1, ∃ t' ∈ ρ 2, ∃ η' ∈ ρ 3, ∃ st' ∈ ρ 4, st' = ZFSet.pair s' t' ∧
            ∃ stη' ∈ ρ 5, stη' = ZFSet.pair st' η' ∧ ZFSet.pair (ρ 0) stη' ∈ ρ 6 ∧ ∃ m ∈ s',
              ρ 7 ∈ m) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7
          ((PureDelta0.isPair 3 2 0).and
          (PureDelta0.bex 9 ((PureDelta0.isPair 1 2 0).and ((PureDelta0.pair_mem 5 0 11).and
            (PureDelta0.bex 4 (PureDelta0.mem 13 0)))))))))
      have hD1 := hRaw.toDefinable1 (M := Mα) [b3FinSubsetsIn M.carrier ZFSet.omega,
        finSeqs ZFSet.omega,
          aleph1In M.carrier, S, ZFSet.prod S (aleph1In M.carrier), eStems, n] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hSubα hFinWM
        · exact hSubα hFSWM
        · exact hSubα h1M
        · exact hSubα hSM
        · exact hSubα (TransitiveModel.prod_mem hSM h1M)
        · exact hSubα heM
        · exact hSubα (TransitiveModel.trans hW hn))
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        exact exists_congr fun s' => and_congr_right fun hs' => exists_congr fun t' =>
          and_congr_right fun ht' =>
          exists_congr fun η' => and_congr_right fun hη' =>
          ⟨fun ⟨_, _, h1, _, _, h2, he, hm⟩ => ⟨h1 ▸ h2 ▸ he, hm⟩,
           fun ⟨he, hm⟩ => ⟨ZFSet.pair s' t', ZFSet.pair_mem_prod.mpr ⟨hs', ht'⟩, rfl,
            ZFSet.pair (ZFSet.pair s' t') η', ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs',
              ht'⟩, hη'⟩,
            rfl, he, hm⟩⟩) (hSubα h1M)
    obtain ⟨ξ', hξ'H, hξ'Dn⟩ := hHDense Dn hDnMα fun ξ hξ => by
      obtain ⟨ξ', hξ'1, hR, hEx⟩ := hProps.2.2.2.2.2.2.1 n hn ξ hξ
      exact ⟨ξ', ZFSet.mem_sep.mpr ⟨hξ'1, hEx⟩, hξ'1, hR⟩
    obtain ⟨_, s', hs', t', ht', η', hη', hξ'e, m, hms', hnm⟩ := ZFSet.mem_sep.mp hξ'Dn
    exact ⟨m, ZFSet.mem_sep.mpr ⟨((mem_b3FinSubsetsIn hW).mp hs').2.1 hms',
      ξ', hξ'H, s', hs', t', ht', η', hη', hξ'e, hms'⟩, hnm⟩⟩
  -- `𝒮` claims some `A ∈ 𝒮` splits `xα`, contradicting clause (5) of `hProps`!
  obtain ⟨A, hA𝒮, hInterInf, hDiffInf⟩ := hSplit xα
    ((TransitiveModel.mem_powersetIn (M := MG) (hSub hW)).mpr ⟨hxαMG, ZFSet.sep_subset⟩) hxαInf
  have hAMα := h𝒮InMα A hA𝒮
  let DA := ZFSet.sep (fun ξ' => ∃ N₀ ∈ ZFSet.omega,
      (∀ ξ'' ∈ aleph1In M.carrier, ZFSet.pair ξ'' ξ' ∈ Rα →
        ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
          ∀ η'' ∈ aleph1In M.carrier,
            ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
            ∀ m ∈ s'', m ∉ N₀ → m ∈ A) ∨
      (∀ ξ'' ∈ aleph1In M.carrier, ZFSet.pair ξ'' ξ' ∈ Rα →
        ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
          ∀ η'' ∈ aleph1In M.carrier,
            ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
            ∀ m ∈ s'', m ∉ N₀ → m ∉ A)) (aleph1In M.carrier)
  have hDAMα : DA ∈ Mα := b3_book7b_da_mem (Mα := Mα) hSubα heM hRαMα hAMα
  obtain ⟨ξ', hξ'H, hξ'DA⟩ := hHDense DA hDAMα fun ξ hξ => by
    obtain ⟨ξ', hξ'1, hR, N₀, hN₀, hBr⟩ := hProps.2.2.2.2.2.2.2.1 A hAMα (h𝒮Inf A hA𝒮).1 ξ hξ
    exact ⟨ξ', ZFSet.mem_sep.mpr ⟨hξ'1, N₀, hN₀, hBr⟩, hξ'1, hR⟩
  obtain ⟨_, N₀, hN₀, hAllIn | hAllOut⟩ := ZFSet.mem_sep.mp hξ'DA
  · obtain ⟨m, hmDiff, hN₀m⟩ := hDiffInf.2 N₀ hN₀
    obtain ⟨hmX, hmNotA⟩ := ZFSet.mem_sdiff.mp hmDiff
    obtain ⟨hmW, ξ₁, hξ₁H, s₁, hs₁, t₁, ht₁, η₁, hη₁, hξ₁e, hms₁⟩ := ZFSet.mem_sep.mp hmX
    obtain ⟨ξ'', hξ''H, hR1, hR'⟩ := hHDir ξ₁ hξ₁H ξ' hξ'H
    have hξ''1 := hHSub hξ''H
    obtain ⟨stη'', hξ''e, _⟩ := heFunc.2 ξ'' hξ''1
    obtain ⟨st'', hst'', η'', hη'',
      hE1⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (heFunc.1 hξ''e)).2
    obtain ⟨s'', hs'', t'', ht'', hE2⟩ := ZFSet.mem_prod.mp hst''
    subst hE1; subst hE2
    have hms'' : m ∈ s'' := (hProps.2.2.2.2.2.1 ξ'' hξ''1 ξ₁ (hHSub hξ₁H) hR1
      s₁ hs₁ t₁ ht₁ η₁ hη₁ hξ₁e s'' hs'' t'' ht'' η'' hη'' hξ''e).1 hms₁
    have hmNotN₀ : m ∉ N₀ := fun hmN₀ =>
      ZFSet.mem_irrefl m ((isOrdinal_omega.mem hmW).isTransitive _ hN₀m hmN₀)
    exact hmNotA (hAllIn ξ'' hξ''1 hR' s'' hs'' t'' ht'' η'' hη'' hξ''e m hms'' hmNotN₀)
  · obtain ⟨m, hmInter, hN₀m⟩ := hInterInf.2 N₀ hN₀
    obtain ⟨hmX, hmA⟩ := ZFSet.mem_inter.mp hmInter
    obtain ⟨hmW, ξ₁, hξ₁H, s₁, hs₁, t₁, ht₁, η₁, hη₁, hξ₁e, hms₁⟩ := ZFSet.mem_sep.mp hmX
    obtain ⟨ξ'', hξ''H, hR1, hR'⟩ := hHDir ξ₁ hξ₁H ξ' hξ'H
    have hξ''1 := hHSub hξ''H
    obtain ⟨stη'', hξ''e, _⟩ := heFunc.2 ξ'' hξ''1
    obtain ⟨st'', hst'', η'', hη'',
      hE1⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (heFunc.1 hξ''e)).2
    obtain ⟨s'', hs'', t'', ht'', hE2⟩ := ZFSet.mem_prod.mp hst''
    subst hE1; subst hE2
    have hms'' : m ∈ s'' := (hProps.2.2.2.2.2.1 ξ'' hξ''1 ξ₁ (hHSub hξ₁H) hR1
      s₁ hs₁ t₁ ht₁ η₁ hη₁ hξ₁e s'' hs'' t'' ht'' η'' hη'' hξ''e).1 hms₁
    have hmNotN₀ : m ∉ N₀ := fun hmN₀ =>
      ZFSet.mem_irrefl m ((isOrdinal_omega.mem hmW).isTransitive _ hN₀m hmN₀)
    exact hAllOut ξ'' hξ''1 hR' s'' hs'' t'' ht'' η'' hη'' hξ''e m hms'' hmNotN₀ hmA

/-- Helper for `b3_book7b_not_boundingNumberEqAleph1In`: capture `ℱ` (of size `≤ ℵ₁`) at an earlier
stage `α < ω₂`. -/
private theorem b3_book7b_capture_bounding (M : CTM.{u}) {book : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    {ℱ : ZFSet.{u}}
    (hℱMG : ℱ ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier)
    (hℱInj : HasInjectionIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier ℱ
      (@aleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier
        (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
          (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).model))
    (hℱSub : ℱ ⊆ @omegaFunsIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier
      (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).model) :
    ∃ (α : ZFSet.{u}) (hα2 : α ∈ aleph2In M.carrier),
      ∀ g ∈ ℱ, g ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2))
        (fsIter_generic_restrict hBookM hBookFunc (ZFSet.mem_insert _ _)
          (ZFSet.mem_insert_of_mem _ hα2) (fun _ hγ =>
            isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG)).carrier := by
  have : TransitiveModel M.carrier := M.model
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hSub := subset_genericExtension P₂ hG.one_mem
  have hCCC₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M P₂ hCCC₂ hG
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  obtain ⟨e, heMG, heInj⟩ := h1Eq ▸ hℱInj
  obtain ⟨eWW, heWWM, heWWInj⟩ := hasInjectionIn_card_prod_self (M := M.carrier) hW
    (isCardinalIn_alephNatIn 0) (fun _ h => h)
  -- Code `ℱ` as ONE relation `R_F ⊆ ω₁^M × ω₁^M` via `eWW : ω × ω ↪ ω`!
  let R_F := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M.carrier, ∃ k ∈ ZFSet.omega, pr = ZFSet.pair ξ k ∧
      ∃ g ∈ ℱ, ZFSet.pair g ξ ∈ e ∧ ∃ z ∈ ZFSet.prod ZFSet.omega ZFSet.omega, z ∈ g ∧
        ZFSet.pair z k ∈ eWW)
    (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
  have hR_FMG : R_F ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ k ∈ ρ 2, ρ 0 = ZFSet.pair ξ k ∧
          ∃ g ∈ ρ 3, ZFSet.pair g ξ ∈ ρ 4 ∧ ∃ z ∈ ρ 5, z ∈ g ∧ ZFSet.pair z k ∈ ρ 6) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 7).and
          (PureDelta0.bex 8 ((PureDelta0.mem 0 1).and (PureDelta0.pair_mem 0 2 10)))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [aleph1In M.carrier, ZFSet.omega, ℱ, e, ZFSet.prod ZFSet.omega ZFSet.omega, eWW] (fun z hz =>
        by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hSub h1M
        · exact hSub hW
        · exact hℱMG
        · exact heMG
        · exact TransitiveModel.prod_mem (hSub hW) (hSub hW)
        · exact hSub heWWM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (hSub h1M) (hSub h1M))
  obtain ⟨F_F, hF_FN, _,
    hF_FEq⟩ :=
    b3_exists_fsNicePreorder_of_subset M hBookM hBookFunc hω2Ins hG hR_FMG ZFSet.sep_subset
  obtain ⟨α, hα2, hSupp⟩ := fsNicePreorder_support_bound hF_FN
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns
    (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG
  let Mα := (M.extend Pα hGα).carrier
  have : TransitiveModel Mα := (M.extend Pα hGα).model
  have hSubα := subset_genericExtension Pα hGα.one_mem
  have hR_FMα : R_F ∈ Mα := by
    have hEqα : fsEvalRel M.carrier F_F (genericSet Pα Gα) = R_F := by
      rw [← hF_FEq]; refine ZFSet.ext fun z => ⟨fun hz => ?_, fun hz => ?_⟩
      · obtain ⟨ξ', hξ', ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        obtain ⟨_, _, t, htF, htGα⟩ := mem_fsEvalRel.mp hz
        exact mem_fsEvalRel.mpr ⟨hξ', hξ, t, htF,
          (mem_genericSet hG.subset).mpr ((mem_genericSet hGα.subset).mp htGα).1⟩
      · obtain ⟨ξ', hξ', ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        obtain ⟨_, _, t, htF, htG⟩ := mem_fsEvalRel.mp hz
        have htDom : t ∈ fsDomain M.carrier α :=
          hSupp (ZFSet.pair ξ' ξ) (ZFSet.pair_mem_prod.mpr ⟨hξ', hξ⟩) t htF
        exact mem_fsEvalRel.mpr ⟨hξ', hξ, t, htF,
          (mem_genericSet hGα.subset).mpr ⟨(mem_genericSet hG.subset).mp htG, htDom⟩⟩
    exact hEqα ▸ fsEvalRel_mem_ext (N :=
      Mα) hSubα hF_FN (genericSet_mem_genericExtension Pα hGα.toIsFilter)
  -- Every `g ∈ ℱ` belongs to `Mα`!
  have hℱInMα : ∀ g ∈ ℱ, g ∈ Mα := fun g hgℱ => by
    obtain ⟨ξ, hgξ, _⟩ := heInj.1.2 g hgℱ
    have hξ1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hgξ)).2
    have hgFn := ((TransitiveModel.mem_funsIn (M := MG) (hSub hW) (hSub hW)).mp (hℱSub hgℱ)).2
    have hEqg : g = ZFSet.sep (fun z => ∃ k ∈ ZFSet.omega, ZFSet.pair z k ∈ eWW ∧
      ZFSet.pair ξ k ∈ R_F)
        (ZFSet.prod ZFSet.omega ZFSet.omega) := ZFSet.ext fun z =>
      ⟨fun hzg => by
        have hzWW := hgFn.1 hzg
        obtain ⟨k, hzk, _⟩ := heWWInj.1.2 z hzWW
        have hkW := (ZFSet.pair_mem_prod.mp (heWWInj.1.1 hzk)).2
        exact ZFSet.mem_sep.mpr ⟨hzWW, k, hkW, hzk, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, omega_subset_aleph1In (M := M.carrier) hkW⟩,
           ξ, hξ1, k, hkW, rfl, g, hgℱ, hgξ, z, hzWW, hzg, hzk⟩⟩,
       fun hz => by
        obtain ⟨hzWW, k, hkW, hzk, hR⟩ := ZFSet.mem_sep.mp hz
        obtain ⟨_, _, _, _, _, hp, g', hg'ℱ, hg'ξ, z', hz'WW, hz'g', hz'k⟩ := ZFSet.mem_sep.mp hR
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hgEq : g' = g := heInj.2 g' hg'ℱ g hgℱ ξ hξ1 hg'ξ hgξ
        have hzEq : z' = z := heWWInj.2 z' hz'WW z hzWW k hkW hz'k hzk
        exact hgEq ▸ hzEq ▸ hz'g'⟩
    rw [hEqg]
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k ∈ ρ 1, ZFSet.pair (ρ 0) k ∈ ρ 2 ∧ ZFSet.pair (ρ 3) k ∈ ρ 4) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.pair_mem 4 0 5))
    have hD1 := hRaw.toDefinable1 (M := Mα) [ZFSet.omega, eWW, ξ, R_F] (fun x hx => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl
      · exact hSubα hW
      · exact hSubα heWWM
      · exact hSubα (TransitiveModel.trans h1M hξ1)
      · exact hR_FMα)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (hSubα hW) (hSubα hW))
  exact ⟨α, hα2, hℱInMα⟩

/-- Helper for `b3_book7b_not_boundingNumberEqAleph1In`: the dense set `Dg` belongs to `Mα`. -/
private theorem b3_book7b_dg_mem {M Mα : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel Mα]
    (hSubα : M ⊆ Mα) {eStems Rα g : ZFSet.{u}}
    (heM : eStems ∈ M) (hRαMα : Rα ∈ Mα) (hgMα : g ∈ Mα) :
    ZFSet.sep (fun ξ' => ∃ N₀ ∈ ZFSet.omega,
      ∀ ξ'' ∈ aleph1In M, ZFSet.pair ξ'' ξ' ∈ Rα →
        ∀ s'' ∈ b3FinSubsetsIn M ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega, ∀ η'' ∈ aleph1In M,
          ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
          ∀ n ∈ ZFSet.omega, n ∉ N₀ → ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
            ZFSet.pair n y₁ ∈ g → ZFSet.pair n y₂ ∈ t'' → y₁ ⊆ y₂) (aleph1In M) ∈ Mα := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M ZFSet.omega ∈ M := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M := finSeqs_mem_of_mem hW
  let S := ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega)
  have hSM : S ∈ M := TransitiveModel.prod_mem hFinWM hFSWM
  -- env: `0=ξ', 1=ω, 2=ω₁, 3=Rα, 4=FinW, 5=FSW, 6=S, 7=S×ω₁, 8=eStems, 9=g`
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ N₀ ∈ ρ 1, ∀ ξ'' ∈ ρ 2, ZFSet.pair ξ'' (ρ 0) ∈ ρ 3 →
        ∀ s'' ∈ ρ 4, ∀ t'' ∈ ρ 5, ∀ η'' ∈ ρ 2, ∀ st'' ∈ ρ 6, st'' = ZFSet.pair s'' t'' →
          ∀ stη'' ∈ ρ 7, stη'' = ZFSet.pair st'' η'' → ZFSet.pair ξ'' stη'' ∈ ρ 8 →
          ∀ n ∈ ρ 1, n ∉ N₀ → ∀ y₁ ∈ ρ 1, ∀ y₂ ∈ ρ 1,
            ZFSet.pair n y₁ ∈ ρ 9 → ZFSet.pair n y₂ ∈ t'' → ∀ k ∈ y₁, k ∈ y₂) :=
    PureDelta0.bex 1 (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 5).imp
      (PureDelta0.ball 6 (PureDelta0.ball 8 (PureDelta0.ball 6 (PureDelta0.ball 11
        ((PureDelta0.isPair 3 2 0).imp
        (PureDelta0.ball 13 ((PureDelta0.isPair 1 2 0).imp ((PureDelta0.pair_mem 5 0 15).imp
          (PureDelta0.ball 8 ((PureDelta0.mem 0 7).not.imp
            (PureDelta0.ball 9 (PureDelta0.ball 10 ((PureDelta0.pair_mem 2 1 19).imp
              ((PureDelta0.pair_mem 2 0 6).imp (PureDelta0.ball 1
                (PureDelta0.mem 0 1))))))))))))))))))
  have hD1 := hRaw.toDefinable1 (M := Mα)
    [ZFSet.omega, aleph1In M, Rα, b3FinSubsetsIn M ZFSet.omega, finSeqs ZFSet.omega,
     S, ZFSet.prod S (aleph1In M), eStems, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hSubα hW
      · exact hSubα h1M
      · exact hRαMα
      · exact hSubα hFinWM
      · exact hSubα hFSWM
      · exact hSubα hSM
      · exact hSubα (TransitiveModel.prod_mem hSM h1M)
      · exact hSubα heM
      · exact hgMα)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact exists_congr fun N₀ => and_congr_right fun _ =>
      forall_congr' fun ξ'' => imp_congr_right fun _ => imp_congr_right fun _ =>
      forall_congr' fun s'' => imp_congr_right fun hs'' => forall_congr' fun t'' =>
        imp_congr_right fun ht'' =>
      forall_congr' fun η'' => imp_congr_right fun hη'' =>
      ⟨fun h he => h (ZFSet.pair s'' t'') (ZFSet.pair_mem_prod.mpr ⟨hs'', ht''⟩) rfl
        (ZFSet.pair (ZFSet.pair s'' t'') η'') (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hs'', ht''⟩, hη''⟩) rfl he,
       fun h _ _ h1 _ _ h2 he => h (h1 ▸ h2 ▸ he)⟩) (hSubα h1M)

/-- Helper: in any FS extension with `book7b`, `¬ BoundingNumberEqAleph1In`. -/
private theorem b3_book7b_not_boundingNumberEqAleph1In (M : CTM.{u}) {book eStems : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heM : eStems ∈ M.carrier)
    (heFunc : ZFSet.IsFunc (aleph1In M.carrier)
      (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In M.carrier)) eStems)
    (hAllGood : ∀ α ∈ aleph2In M.carrier,
      b3FSStage7bGood M.carrier eStems α (fsIterLe M.carrier book α) (apply book α) ∧
      FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ BoundingNumberEqAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hSub := subset_genericExtension P₂ hG.one_mem
  have hCCC₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M P₂ hCCC₂ hG
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinWM : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hW
  have hFSWM : finSeqs ZFSet.omega ∈ M.carrier := finSeqs_mem_of_mem hW
  let S := ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega)
  have hSM : S ∈ M.carrier := TransitiveModel.prod_mem hFinWM hFSWM
  rintro ⟨ℱ, hℱMG, hℱInj, hℱSub, hℱUnb⟩
  obtain ⟨α, hα2, hℱInMα⟩ := b3_book7b_capture_bounding M hBookM hBookFunc hG hℱMG hℱInj hℱSub
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns
    (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG
  let Mα := (M.extend Pα hGα).carrier
  have : TransitiveModel Mα := (M.extend Pα hGα).model
  have hSubα := subset_genericExtension Pα hGα.one_mem
  -- Extract stage-`α` generic filter `H ∈ MG` and Hechler dominating real `d_α ∈ omegaFunsIn MG`!
  obtain ⟨H, hHMG, hHSub, _, _, hHDir,
    hHDense⟩ := b3_fsIter_stage_generic_filter M hBookM hBookFunc hα2
    (hAllGood α hα2).2 hG
  let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
  have hRαMα : Rα ∈ Mα := fsEvalRel_mem_ext (N := Mα) hSubα (apply_mem_codomain hBookFunc hα2)
    (genericSet_mem_genericExtension Pα hGα.toIsFilter)
  have hProps := b3_all_generics_of_local7bGood M hBookM hBookFunc hα2 heM
    (apply_mem_codomain hBookFunc hα2) (hAllGood α hα2).1 hGα hGα.one_mem
  let dα := ZFSet.sep (fun pr => ∃ ξ ∈ H, ∃ s ∈ b3FinSubsetsIn M.carrier ZFSet.omega,
      ∃ t ∈ finSeqs ZFSet.omega, ∃ η ∈ aleph1In M.carrier,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems ∧
          pr ∈ t) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hdαMG : dα ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ s ∈ ρ 2, ∃ t ∈ ρ 3, ∃ η ∈ ρ 4, ∃ st ∈ ρ 5, st = ZFSet.pair s t ∧
          ∃ stη ∈ ρ 6, stη = ZFSet.pair st η ∧ ZFSet.pair ξ stη ∈ ρ 7 ∧ ρ 0 ∈ t) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 9
        ((PureDelta0.isPair 3 2 0).and (PureDelta0.bex 11 ((PureDelta0.isPair 1 2 0).and
          ((PureDelta0.pair_mem 5 0 13).and (PureDelta0.mem 6 3)))))))))
    have hD1 := hRaw.toDefinable1 (M := MG) [H, b3FinSubsetsIn M.carrier ZFSet.omega,
      finSeqs ZFSet.omega,
        aleph1In M.carrier, S, ZFSet.prod S (aleph1In M.carrier), eStems] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hHMG
      · exact hSub hFinWM
      · exact hSub hFSWM
      · exact hSub h1M
      · exact hSub hSM
      · exact hSub (TransitiveModel.prod_mem hSM h1M)
      · exact hSub heM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact exists_congr fun ξ => and_congr_right fun _ => exists_congr fun s =>
        and_congr_right fun hs =>
        exists_congr fun t => and_congr_right fun ht => exists_congr fun η =>
          and_congr_right fun hη =>
        ⟨fun ⟨_, _, h1, _, _, h2, he, hm⟩ => ⟨h1 ▸ h2 ▸ he, hm⟩,
         fun ⟨he, hm⟩ => ⟨ZFSet.pair s t, ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, rfl,
          ZFSet.pair (ZFSet.pair s t) η, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩,
            hη⟩,
          rfl, he, hm⟩⟩) (TransitiveModel.prod_mem (hSub hW) (hSub hW))
  have hdαFunc : ZFSet.IsFunc ZFSet.omega ZFSet.omega dα := ⟨ZFSet.sep_subset, fun n hn => by
    let Dn := ZFSet.sep (fun ξ' => ∃ s' ∈ b3FinSubsetsIn M.carrier ZFSet.omega,
        ∃ t' ∈ finSeqs ZFSet.omega, ∃ η' ∈ aleph1In M.carrier,
          ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧
            n ∈ dom t') (aleph1In M.carrier)
    have hDnMα : Dn ∈ Mα := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s' ∈ ρ 1, ∃ t' ∈ ρ 2, ∃ η' ∈ ρ 3, ∃ st' ∈ ρ 4, st' = ZFSet.pair s' t' ∧
            ∃ stη' ∈ ρ 5, stη' = ZFSet.pair st' η' ∧ ZFSet.pair (ρ 0) stη' ∈ ρ 6 ∧ ρ 7 ∈ dom t') :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7
          ((PureDelta0.isPair 3 2 0).and
          (PureDelta0.bex 9 ((PureDelta0.isPair 1 2 0).and ((PureDelta0.pair_mem 5 0 11).and
            (PureDelta0.mem_dom 12 3))))))))
      have hD1 := hRaw.toDefinable1 (M := Mα) [b3FinSubsetsIn M.carrier ZFSet.omega,
        finSeqs ZFSet.omega,
          aleph1In M.carrier, S, ZFSet.prod S (aleph1In M.carrier), eStems, n] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hSubα hFinWM
        · exact hSubα hFSWM
        · exact hSubα h1M
        · exact hSubα hSM
        · exact hSubα (TransitiveModel.prod_mem hSM h1M)
        · exact hSubα heM
        · exact hSubα (TransitiveModel.trans hW hn))
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        exact exists_congr fun s' => and_congr_right fun hs' => exists_congr fun t' =>
          and_congr_right fun ht' =>
          exists_congr fun η' => and_congr_right fun hη' =>
          ⟨fun ⟨_, _, h1, _, _, h2, he, hnd⟩ => ⟨h1 ▸ h2 ▸ he, hnd⟩,
           fun ⟨he, hnd⟩ => ⟨ZFSet.pair s' t', ZFSet.pair_mem_prod.mpr ⟨hs', ht'⟩, rfl,
            ZFSet.pair (ZFSet.pair s' t') η', ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs',
              ht'⟩, hη'⟩,
            rfl, he, hnd⟩⟩) (hSubα h1M)
    obtain ⟨ξ₁, hξ₁H, hξ₁Dn⟩ := hHDense Dn hDnMα fun ξ hξ => by
      obtain ⟨ξ', hξ'1, hR, hEx⟩ := hProps.2.2.2.2.2.2.2.2.1 n hn ξ hξ
      exact ⟨ξ', ZFSet.mem_sep.mpr ⟨hξ'1, hEx⟩, hξ'1, hR⟩
    obtain ⟨_, s₁, hs₁, t₁, ht₁, η₁, hη₁, hξ₁e, hnt₁⟩ := ZFSet.mem_sep.mp hξ₁Dn
    obtain ⟨y, hny⟩ := mem_dom.mp hnt₁
    have hyW : y ∈ ZFSet.omega :=
      (ZFSet.pair_mem_prod.mp ((mem_finSeqs.mp ht₁).choose_spec.2.1 hny)).2
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hyW⟩, ξ₁, hξ₁H, s₁, hs₁, t₁, ht₁, η₁,
      hη₁, hξ₁e, hny⟩,
      fun y' hy' => ?_⟩
    obtain ⟨_, ξ₂, hξ₂H, s₂, hs₂, t₂, ht₂, η₂, hη₂, hξ₂e, hny'⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨ξ₃, hξ₃H, hR1, hR2⟩ := hHDir ξ₁ hξ₁H ξ₂ hξ₂H
    have hξ₃1 := hHSub hξ₃H
    obtain ⟨stη₃, hξ₃e, _⟩ := heFunc.2 ξ₃ hξ₃1
    obtain ⟨st₃, hst₃, η₃, hη₃, hE1⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (heFunc.1 hξ₃e)).2
    obtain ⟨s₃, hs₃, t₃, ht₃, hE2⟩ := ZFSet.mem_prod.mp hst₃; subst hE1; subst hE2
    have h1 :=
      (hProps.2.2.2.2.2.1 ξ₃ hξ₃1 ξ₁
      (hHSub hξ₁H) hR1 s₁ hs₁ t₁ ht₁ η₁ hη₁ hξ₁e s₃ hs₃ t₃ ht₃ η₃ hη₃ hξ₃e).2 hny
    have h2 :=
      (hProps.2.2.2.2.2.1 ξ₃ hξ₃1 ξ₂
      (hHSub hξ₂H) hR2 s₂ hs₂ t₂ ht₂ η₂ hη₂ hξ₂e s₃ hs₃ t₃ ht₃ η₃ hη₃ hξ₃e).2 hny'
    exact (isFunction_of_isFunc (mem_finSeqs.mp ht₃).choose_spec.2).2 n y' y h2 h1⟩
  have hdαIn : dα ∈ omegaFunsIn MG := (TransitiveModel.mem_funsIn (M :=
    MG) (hSub hW) (hSub hW)).mpr ⟨hdαMG, hdαFunc⟩
  -- `ℱ` claims some `g ∈ ℱ` is not dominated by `dα`, contradicting clause (7) of `hProps`!
  obtain ⟨g, hgℱ, hNotLe⟩ := hℱUnb dα hdαIn
  have hgMα := hℱInMα g hgℱ
  have hgFn := ((TransitiveModel.mem_funsIn (M := MG) (hSub hW) (hSub hW)).mp (hℱSub hgℱ)).2
  let Dg := ZFSet.sep (fun ξ' => ∃ N₀ ∈ ZFSet.omega,
      ∀ ξ'' ∈ aleph1In M.carrier, ZFSet.pair ξ'' ξ' ∈ Rα →
        ∀ s'' ∈ b3FinSubsetsIn M.carrier ZFSet.omega, ∀ t'' ∈ finSeqs ZFSet.omega,
          ∀ η'' ∈ aleph1In M.carrier,
          ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
          ∀ n ∈ ZFSet.omega, n ∉ N₀ → ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
            ZFSet.pair n y₁ ∈ g → ZFSet.pair n y₂ ∈ t'' → y₁ ⊆ y₂) (aleph1In M.carrier)
  have hDgMα : Dg ∈ Mα := b3_book7b_dg_mem (Mα := Mα) hSubα heM hRαMα hgMα
  obtain ⟨ξ', hξ'H, hξ'Dg⟩ := hHDense Dg hDgMα fun ξ hξ => by
    obtain ⟨ξ', hξ'1, hR, N₀, hN₀, hDom⟩ := hProps.2.2.2.2.2.2.2.2.2 g hgMα hgFn ξ hξ
    exact ⟨ξ', ZFSet.mem_sep.mpr ⟨hξ'1, N₀, hN₀, hDom⟩, hξ'1, hR⟩
  obtain ⟨_, N₀, hN₀, hDom⟩ := ZFSet.mem_sep.mp hξ'Dg
  refine hNotLe ⟨N₀, hN₀, fun n hn hN₀n => ?_⟩
  have hgn := pair_apply_mem (isFunction_of_isFunc hgFn) ((dom_eq_of_isFunc hgFn).symm ▸ hn)
  have hdαn := pair_apply_mem (isFunction_of_isFunc hdαFunc) ((dom_eq_of_isFunc hdαFunc).symm ▸ hn)
  have hy₁W := (ZFSet.pair_mem_prod.mp (hgFn.1 hgn)).2
  have hy₂W := (ZFSet.pair_mem_prod.mp (hdαFunc.1 hdαn)).2
  obtain ⟨_, ξ₁, hξ₁H, s₁, hs₁, t₁, ht₁, η₁, hη₁, hξ₁e, hnt₁⟩ := ZFSet.mem_sep.mp hdαn
  obtain ⟨ξ'', hξ''H, hR1, hR'⟩ := hHDir ξ₁ hξ₁H ξ' hξ'H
  have hξ''1 := hHSub hξ''H
  obtain ⟨stη'', hξ''e, _⟩ := heFunc.2 ξ'' hξ''1
  obtain ⟨st'', hst'', η'', hη'',
    hE1⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (heFunc.1 hξ''e)).2
  obtain ⟨s'', hs'', t'', ht'', hE2⟩ := ZFSet.mem_prod.mp hst''; subst hE1; subst hE2
  have hnt'' := (hProps.2.2.2.2.2.1 ξ'' hξ''1 ξ₁ (hHSub hξ₁H) hR1
    s₁ hs₁ t₁ ht₁ η₁ hη₁ hξ₁e s'' hs'' t'' ht'' η'' hη'' hξ''e).2 hnt₁
  have hnNotN₀ : n ∉ N₀ := fun hnN₀ => ZFSet.mem_irrefl n (hN₀n hnN₀)
  exact hDom ξ'' hξ''1 hR' s'' hs'' t'' ht'' η'' hη'' hξ''e n hn hnNotN₀ _ hy₁W _ hy₂W hgn hnt''

/-- **Model 7b (14/14 = 100% of `content/consistency.yaml`, Entries #8 and #12):**
Forcing over `M₁ = L[Add(ω₁, ℵ₃)]` with a length-`ω₂` finite-support iteration of `M(U_α) × 𝔻_α`
(every iterand is `σ`-centred!) produces a CTM satisfying:
- `ST` (preserved by `Add(ω₁, ℵ₃)` and Kunen VII Ex. H10!),
- `¬(𝔰 = ℵ₁)` and `¬(𝔟 = ℵ₁)` (hence `𝔟 = 𝔰 = 𝔠 = ℵ₂`),
- `𝔠 = ℵ₂` and `¬ CH`,
- `¬(2^{ℵ₁} = 𝔠)` (`ℵ₃ ≤ 2^{ℵ₁}` preserved from `M₁`!),
- `¬(𝔭 = 𝔠)` (hence separating `𝔭 = ℵ₁ < 𝔟 = 𝔰 = ℵ₂`!),
- `¬ MA(σ-centred)`, `¬ MA(ℵ₁)`, `¬ ⋄`, and `¬(ℵ_ω ≤ 2^𝔠)`. -/
theorem exists_ctm_model7b_st_not_s1_large_2aleph1 :
    ∃ M : CTM.{u},
      ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ SplittingNumberEqAleph1In M.carrier ∧
      ¬ BoundingNumberEqAleph1In M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ CHIn M.carrier ∧
      ¬ PowerAleph1EqContinuumIn M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier := by
  -- Step 1: `M₁ = L[Add(ω₁, ℵ₃)]` with `CH`, `ST`, `ℵ₃ ↪ 𝒫(ω₁)`, and `|𝒫(ω₂)| ≤ ℵ₅`.
  obtain ⟨M₀, _, hGCH₀, _, hD₀⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD₀
  let pos1 := addOmega1Poset M₀.carrier (aleph3In M₀.carrier) aleph3In_mem
  have hClosed₁ : IsCountablyClosedIn M₀.carrier pos1 :=
    addOmega1Poset_isCountablyClosed aleph3In_mem
  have hcc₁ : HasAleph2CC M₀.carrier pos1 := addOmega1Poset_aleph2_cc_of_ch hCH₀ aleph3In_mem
  obtain ⟨G₁, hG₁, _⟩ := exists_generic M₀ pos1 pos1.one_mem_P
  let M₁ := M₀.extend pos1 hG₁
  have : TransitiveModel M₁.carrier := M₁.model
  have hCH₁ : CHIn M₁.carrier := countablyClosed_preserves_chIn M₀ pos1 hClosed₁ hG₁ hCH₀
  have hS₁M : S₀ ∈ M₁.carrier := subset_genericExtension pos1 hG₁.one_mem hS₀M
  have hS₁ : IsBinarySouslinTreeIn M₁.carrier S₀ :=
    countablyClosed_preserves_souslin_tree M₀ pos1 hClosed₁ hG₁ hS₀M hS₀
  have h3Eq₁ : aleph3In M₁.carrier = aleph3In M₀.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M₀ pos1 hClosed₁ hcc₁ hG₁ 3
  have h3ToPow1₁ : HasInjectionIn M₁.carrier (aleph3In M₁.carrier)
      (TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier)) :=
    h3Eq₁.symm ▸ addOmega1Poset_adds_kappa_subsets M₀ aleph3In_mem hG₁
  have hPow2To5₁ : HasInjectionIn M₁.carrier
      (TransitiveModel.powersetIn M₁.carrier (aleph2In M₁.carrier)) (alephNatIn M₁.carrier 5) :=
    b3_addOmega1_aleph3_pow2_le_aleph5 M₀ hGCH₀ hG₁
  -- Step 2: Run the length-`ω₂` FS iteration of `M(U_α) × 𝔻_α` over `M₁`!
  obtain ⟨eStems, heM, heSurj, he0⟩ := b3_exists_eStems (M := M₁.carrier)
  obtain ⟨book, hBookM, hBookFunc, hBookAll⟩ := b3_exists_book7b M₁ hCH₁ heM heSurj he0
  let hω2Ins : aleph2In M₁.carrier ∈ insert (aleph2In M₁.carrier) (aleph2In M₁.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M₁.carrier book hBookM hBookFunc (aleph2In M₁.carrier) hω2Ins
  have hCCC₂ : HasCCC M₁.carrier P₂ :=
    fsIter_hasCCC M₁ hBookM hBookFunc (aleph2In M₁.carrier) hω2Ins
  obtain ⟨G₂, hG₂, _⟩ := exists_generic M₁ P₂ P₂.one_mem_P
  let M₂ := M₁.extend P₂ hG₂
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension P₂ hG₂.one_mem
  have h1Eq : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ P₂ hCCC₂ hG₂
  have h2Eq : aleph2In M₂.carrier = aleph2In M₁.carrier := ccc_aleph2In_eq M₁ P₂ hCCC₂ hG₂
  have h3Eq : aleph3In M₂.carrier = aleph3In M₁.carrier := ccc_alephNatIn_eq M₁ P₂ hCCC₂ hG₂ 3
  have h5Eq : alephNatIn M₂.carrier 5 = alephNatIn M₁.carrier 5 :=
    ccc_alephNatIn_eq M₁ P₂ hCCC₂ hG₂ 5
  -- (1) `ST` preserved by Kunen VII Ex. H10!
  have hST : ExistsBinarySouslinTreeIn M₂.carrier :=
    ⟨S₀, hSub12 hS₁M, fsIter_sigmaCentred_preserves_binarySouslinTree M₁ hBookM hBookFunc
      (fun β hβ2 hGood Gβ hGβ =>
        (b3_fsIter_isSigmaCentred_iff M₁ hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
          (apply_mem_codomain hBookFunc hβ2) hGood.1).mp (hBookAll β hβ2).2.2.1 Gβ hGβ)
      hω2Ins hG₂ hS₁M hS₁⟩
  -- (2) `¬ (𝔰 = ℵ₁)` and (3) `¬ (𝔟 = ℵ₁)`!
  have hNotS1 : ¬ SplittingNumberEqAleph1In M₂.carrier :=
    b3_book7b_not_splittingNumberEqAleph1In M₁ hBookM hBookFunc heM heSurj.1
      (fun α hα2 => ⟨(hBookAll α hα2).1, (hBookAll α hα2).2.2.2⟩) hG₂
  have hNotB1 : ¬ BoundingNumberEqAleph1In M₂.carrier :=
    b3_book7b_not_boundingNumberEqAleph1In M₁ hBookM hBookFunc heM heSurj.1
      (fun α hα2 => ⟨(hBookAll α hα2).1, (hBookAll α hα2).2.2.2⟩) hG₂
  -- (4) `¬ CH` and (5) `𝔠 = ℵ₂`!
  have hNotCH : ¬ CHIn M₂.carrier := fun hCH => hNotB1 (chIn_implies_boundingNumberEqAleph1In hCH)
  have hPowWLe2 : HasInjectionIn M₂.carrier
      (TransitiveModel.powersetIn M₂.carrier ZFSet.omega) (aleph2In M₂.carrier) :=
    h2Eq.symm ▸ b3_ch_ccc_powerset_omega_bound M₁ P₂ hCCC₂ aleph2In_mem
      (omega_subset_alephNatIn 2) (b3_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH₁)
      hasInjectionIn_fsDomain_aleph2 hG₂
  have hC2 : ContinuumEqAleph2In M₂.carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH, hPowWLe2⟩
  -- (6) `¬ (2^{ℵ₁} = 𝔠)` (`ℵ₃ ↪ 𝒫(ω₁)` preserved from `M₁`, while `𝒫(ω) ↪ ℵ₂`)!
  have hNotPow1 : ¬ PowerAleph1EqContinuumIn M₂.carrier := by
    intro hEq1
    obtain ⟨e3, he3M, he3Inj⟩ := h3ToPow1₁
    have h3ToPow1₂ : HasInjectionIn M₂.carrier (aleph3In M₂.carrier)
        (TransitiveModel.powersetIn M₂.carrier (aleph1In M₂.carrier)) := by
      rw [h3Eq, h1Eq]
      exact hasInjectionIn_trans (hSub12 aleph3In_mem) (hSub12
        (TransitiveModel.powersetIn_mem aleph1In_mem))
        (TransitiveModel.powersetIn_mem (hSub12 aleph1In_mem)) ⟨e3, hSub12 he3M, he3Inj⟩
        (hasInjectionIn_of_subset (hSub12 (TransitiveModel.powersetIn_mem aleph1In_mem)) fun X hX =>
          by
          obtain ⟨hXM,
            hXSub⟩ := (TransitiveModel.mem_powersetIn (M := M₁.carrier) aleph1In_mem).mp hX
          exact (TransitiveModel.mem_powersetIn (M :=
            M₂.carrier) (hSub12 aleph1In_mem)).mpr ⟨hSub12 hXM, hXSub⟩)
    have h3To2 : HasInjectionIn M₂.carrier (aleph3In M₂.carrier) (aleph2In M₂.carrier) :=
      hasInjectionIn_trans aleph3In_mem
        (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem h3ToPow1₂
        (hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem)
          (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph2In_mem hEq1 hPowWLe2)
    exact (isCardinalIn_alephNatIn (M := M₂.carrier) 3).2 (aleph2In M₂.carrier)
      (alephNatIn_mem_succ 2) h3To2
  -- (7) `¬ (𝔭 = 𝔠)`, (8) `¬ MA(σ-centred)`, (9) `¬ MA(ℵ₁)`, (10) `¬ ⋄`!
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn M₂.carrier := fun hPC =>
    hNotPow1
      (pseudoIntersectionNumberEqContinuumIn_and_not_chIn_implies_powerAleph1EqContinuumIn hPC
      hNotCH)
  have hNotMASC : ¬ MartinAxiomSigmaCentredIn M₂.carrier := fun hMASC =>
    hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMASC)
  have hNotMA1 : ¬ MartinAxiomAleph1In M₂.carrier := fun hMA1 =>
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA1 hST
  have hNotDiam : ¬ DiamondIn M₂.carrier := fun hD => hNotCH (diamondIn_implies_chIn hD)
  -- (11) `¬ (ℵ_ω ≤ 2^𝔠)` (`𝒫(ω₂) ↪ ℵ₅ < ℵ_ω`)!
  have hPow2To5₂ : HasInjectionIn M₂.carrier
      (TransitiveModel.powersetIn M₂.carrier (aleph2In M₂.carrier)) (alephNatIn M₂.carrier 5) := by
    obtain ⟨e, heM, heInj⟩ := hPow2To5₁
    rw [h2Eq, h5Eq]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub12 aleph2In_mem))
      (hSub12 (TransitiveModel.powersetIn_mem aleph2In_mem)) (hSub12 (alephNatIn_mem 5))
      (b3_powerset_le_ground_of_inj M₁ P₂ hG₂ aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hasInjectionIn_fsDomain_aleph2) ⟨e, hSub12 heM, heInj⟩
  have hNotPowCGeW : ¬ PowerContinuumGeAlephOmegaIn M₂.carrier :=
    b3_not_powerContinuumGeAlephOmega_of_alephNat (M := M₂.carrier) hC2 hPow2To5₂
  exact ⟨M₂, hST, hNotS1, hNotB1, hC2, hNotCH, hNotPow1, hNotPC, hNotMASC, hNotMA1, hNotDiam,
    hNotPowCGeW⟩

end Part2DModel7b

end TopologyByExample.Forcing
