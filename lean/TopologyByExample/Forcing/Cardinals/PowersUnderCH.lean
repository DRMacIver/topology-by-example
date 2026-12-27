/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition

/-!
# Sequences in small sets under CH

Under CH a set of size at most `ℵ₁` has at most `ℵ₁` sequences of length `ω`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ChainConditions

/-- Under `CH`, if `|U|^M ≤ ℵ₁^M` then `|funsIn M ω U|^M ≤ ℵ₁^M`. -/
theorem hasInjectionIn_funsIn_omega_of_inj_aleph1 {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) {U : ZFSet.{u}} (hUM : U ∈ M) (hUInj : HasInjectionIn M U (aleph1In M)) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} U) (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨ι, hιM, hιInj⟩ := hUInj
  let FU := TransitiveModel.funsIn M ZFSet.omega.{u} U
  let F1 := TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)
  have hFUM : FU ∈ M := TransitiveModel.funsIn_mem hW hUM
  have hF1M : F1 ∈ M := TransitiveModel.funsIn_mem hW h1M
  let push := ZFSet.sep (fun pr => ∃ f ∈ FU, ∃ g ∈ F1, pr = ZFSet.pair f g ∧
    ∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ U, ∀ y ∈ aleph1In M,
      ZFSet.pair n u ∈ f → ZFSet.pair u y ∈ ι → ZFSet.pair n y ∈ g) (ZFSet.prod FU F1)
  have hPushM : push ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair f g ∧
          ∀ n ∈ ρ 3, ∀ u ∈ ρ 4, ∀ y ∈ ρ 5,
            ZFSet.pair n u ∈ f → ZFSet.pair u y ∈ ρ 6 → ZFSet.pair n y ∈ g) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 (PureDelta0.ball 9
          ((PureDelta0.pair_mem 2 1 4).imp
            ((PureDelta0.pair_mem 1 0 11).imp (PureDelta0.pair_mem 2 0 3))))))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1
      [FU, F1, ZFSet.omega.{u}, U, aleph1In M, ι] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFUM hF1M)
  have hPushInj : IsInjection FU F1 push := by
    refine ⟨⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
    · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW hUM).mp hf
      let g := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega.{u}, ∃ u ∈ U, ∃ y ∈ aleph1In M,
        ZFSet.pair n u ∈ f ∧ ZFSet.pair u y ∈ ι ∧ z = ZFSet.pair n y)
        (ZFSet.prod ZFSet.omega.{u} (aleph1In M))
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ n ∈ ρ 1, ∃ u ∈ ρ 2, ∃ y ∈ ρ 3,
              ZFSet.pair n u ∈ ρ 4 ∧ ZFSet.pair u y ∈ ρ 5 ∧ ρ 0 = ZFSet.pair n y) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
            ((PureDelta0.pair_mem 2 1 7).and
              ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.isPair 2 0 3)))))
        exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1
          [ZFSet.omega.{u}, U, aleph1In M, f, ι] fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (TransitiveModel.prod_mem hW h1M)
      have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} (aleph1In M) g := by
        refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
        obtain ⟨u, hnu, huUniq⟩ := hfFunc.2 n hn
        have huU := (ZFSet.pair_mem_prod.mp (hfFunc.1 hnu)).2
        obtain ⟨y, huy, hyUniq⟩ := hιInj.1.2 u huU
        have hy1 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 huy)).2
        refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hy1⟩,
          n, hn, u, huU, y, hy1, hnu, huy, rfl⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, u', _, _, _, hnu', hu'y', hEq⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [huUniq u' hnu'] at hu'y'; exact hyUniq y' hu'y'
      have hgF1 : g ∈ F1 := (TransitiveModel.mem_funsIn hW h1M).mpr ⟨hgM, hgFunc⟩
      refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hgF1⟩, f, hf, g, hgF1, rfl,
        fun n hn u hu y hy hnu huy => ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩, n, hn, u, hu, y, hy, hnu, huy, rfl⟩⟩, fun g' hg' => ?_⟩
      obtain ⟨_, _, _, _, hg'F1, hEq, hStep⟩ := ZFSet.mem_sep.mp hg'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hg'Func := ((TransitiveModel.mem_funsIn hW h1M).mp hg'F1).2
      ext z; constructor
      · intro hz
        obtain ⟨n, hn, y', hy', rfl⟩ := ZFSet.mem_prod.mp (hg'Func.1 hz)
        obtain ⟨u, hnu, _⟩ := hfFunc.2 n hn
        have huU := (ZFSet.pair_mem_prod.mp (hfFunc.1 hnu)).2
        obtain ⟨y, huy, _⟩ := hιInj.1.2 u huU
        have hy1 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 huy)).2
        have hnyg' := hStep n hn u huU y hy1 hnu huy
        rw [(isFunction_of_isFunc hg'Func).2 n y' y hz hnyg']
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hy1⟩,
          n, hn, u, huU, y, hy1, hnu, huy, rfl⟩
      · intro hz
        obtain ⟨_, n, hn, u, hu, y, hy, hnu, huy, rfl⟩ := ZFSet.mem_sep.mp hz
        exact hStep n hn u hu y hy hnu huy
    · obtain ⟨_, _, _, _, _, hE1, hS1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, _, _, _, hgF1, hE2, hS2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      have hf₁F := ((TransitiveModel.mem_funsIn hW hUM).mp hf₁).2
      have hf₂F := ((TransitiveModel.mem_funsIn hW hUM).mp hf₂).2
      have hgFn := isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW h1M).mp hgF1).2
      have hSub : ∀ a b, ZFSet.IsFunc ZFSet.omega.{u} U a → ZFSet.IsFunc ZFSet.omega.{u} U b →
          (∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ U, ∀ y ∈ aleph1In M,
            ZFSet.pair n u ∈ a → ZFSet.pair u y ∈ ι → ZFSet.pair n y ∈ g) →
          (∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ U, ∀ y ∈ aleph1In M,
            ZFSet.pair n u ∈ b → ZFSet.pair u y ∈ ι → ZFSet.pair n y ∈ g) → a ⊆ b := by
        intro a b ha hb hSa hSb z hz
        obtain ⟨n, hn, u₁, hu₁, rfl⟩ := ZFSet.mem_prod.mp (ha.1 hz)
        obtain ⟨u₂, hnu₂, _⟩ := hb.2 n hn
        have hu₂ := (ZFSet.pair_mem_prod.mp (hb.1 hnu₂)).2
        obtain ⟨y₁, hu₁y₁, _⟩ := hιInj.1.2 u₁ hu₁
        have hy₁ := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hu₁y₁)).2
        obtain ⟨y₂, hu₂y₂, _⟩ := hιInj.1.2 u₂ hu₂
        have hy₂ := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hu₂y₂)).2
        have hyEq : y₁ = y₂ := hgFn.2 n y₁ y₂ (hSa n hn u₁ hu₁ y₁ hy₁ hz hu₁y₁)
          (hSb n hn u₂ hu₂ y₂ hy₂ hnu₂ hu₂y₂)
        have huEq : u₁ = u₂ := hιInj.2 u₁ hu₁ u₂ hu₂ y₂ hy₂ (hyEq ▸ hu₁y₁) hu₂y₂
        exact huEq ▸ hnu₂
      exact ZFSet.ext fun z => ⟨fun h => hSub f₁ f₂ hf₁F hf₂F hS1 hS2 h,
        fun h => hSub f₂ f₁ hf₂F hf₁F hS2 hS1 h⟩
  exact hasInjectionIn_trans hFUM hF1M h1M ⟨push, hPushM, hPushInj⟩
    (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH)

end ChainConditions

end TopologyByExample.Forcing
