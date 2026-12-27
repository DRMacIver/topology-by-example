/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Forcing.Sentences.BlocksReals

/-!
# Countable subsets under the continuum hypothesis

Under CH a set of size at most `ℵ₁` has at most `ℵ₁` countable subsets.

This file was written by Gemini (Google's AI model), Claude (Anthropic's AI model) and Antigravity
(Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section OCACountableSubsetInjections

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under `CHIn M`, `cntSubsetsIn M (aleph1In M)` injects into `aleph1In M`. -/
theorem oca_ch_cntSubsets_aleph1_inj (hCH : CHIn M) :
    HasInjectionIn M (cntSubsetsIn M (aleph1In M)) (aleph1In M) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hP1M := TransitiveModel.powersetIn_mem (M := M) h1M
  -- Cover `cntSubsetsIn M ω₁` by `S = { 𝒫^M(γ) | γ ∈ ω₁ }`.
  let sur := ZFSet.sep (fun pr => ∃ γ ∈ aleph1In M,
      ∃ P ∈ TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M)),
      pr = ZFSet.pair γ P ∧ (∀ A ∈ P, A ⊆ γ) ∧
        ∀ A ∈ TransitiveModel.powersetIn M (aleph1In M), A ⊆ γ → A ∈ P)
    (ZFSet.prod (aleph1In M)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M))))
  have hSurM : sur ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ P ∈ ρ 2, ρ 0 = ZFSet.pair γ P ∧
          (∀ A ∈ P, ∀ x ∈ A, x ∈ γ) ∧ (∀ A ∈ ρ 3, (∀ x ∈ A, x ∈ γ) → A ∈ P)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.mem 0 3))).and
         (PureDelta0.ball 5 ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M)),
       TransitiveModel.powersetIn M (aleph1In M)] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact h1M
        · exact TransitiveModel.powersetIn_mem hP1M
        · exact hP1M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      rfl) (TransitiveModel.prod_mem h1M (TransitiveModel.powersetIn_mem hP1M))
  let S := ran sur
  have hSM : S ∈ M := ran_mem hSurM
  have hMemS : ∀ P, P ∈ S ↔ ∃ γ ∈ aleph1In M, P = TransitiveModel.powersetIn M γ := by
    intro P; rw [mem_ran]; constructor
    · rintro ⟨γ, hγP⟩
      obtain ⟨_, γ', hγ', P', hP'PP, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hγP
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hγM := hT h1M hγ'
      have hP'Sub := ((TransitiveModel.mem_powersetIn hP1M).mp hP'PP).2
      refine ⟨γ, hγ', ZFSet.ext fun A => ?_⟩
      rw [TransitiveModel.mem_powersetIn hγM]
      exact ⟨fun hA => ⟨((TransitiveModel.mem_powersetIn h1M).mp (hP'Sub hA)).1, h1 A hA⟩,
        fun ⟨hAM, hASub⟩ => h2 A ((TransitiveModel.mem_powersetIn h1M).mpr
          ⟨hAM, fun x hx => isOrdinal_aleph1In.isTransitive _ hγ' (hASub hx)⟩) hASub⟩
    · rintro ⟨γ, hγ, rfl⟩
      have hγM := hT h1M hγ
      have hPγM := TransitiveModel.powersetIn_mem (M := M) hγM
      have hPγPP : TransitiveModel.powersetIn M γ ∈
          TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M)) :=
        (TransitiveModel.mem_powersetIn hP1M).mpr ⟨hPγM, fun A hA => by
          obtain ⟨hAM, hASub⟩ := (TransitiveModel.mem_powersetIn hγM).mp hA
          exact (TransitiveModel.mem_powersetIn h1M).mpr
            ⟨hAM, fun x hx => isOrdinal_aleph1In.isTransitive _ hγ (hASub hx)⟩⟩
      exact ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hPγPP⟩, γ, hγ, _, hPγPP, rfl,
        fun A hA => ((TransitiveModel.mem_powersetIn hγM).mp hA).2,
        fun A hA hSub => (TransitiveModel.mem_powersetIn hγM).mpr
          ⟨((TransitiveModel.mem_powersetIn h1M).mp hA).1, hSub⟩⟩⟩
  have hSInj : HasInjectionIn M S (aleph1In M) := by
    refine hasInjectionIn_of_hasSurjectionIn hSM h1M ⟨sur, hSurM, ⟨fun pr hpr => ?_, fun γ hγ =>
        ?_⟩,
      fun P hP => ?_⟩
    · obtain ⟨_, γ, hγ, P, _, rfl, _, _⟩ := ZFSet.mem_sep.mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨hγ, mem_ran.mpr ⟨γ, hpr⟩⟩
    · have hPγS := (hMemS (TransitiveModel.powersetIn M γ)).mpr ⟨γ, hγ, rfl⟩
      obtain ⟨γ', hγ'P⟩ := mem_ran.mp hPγS
      have hγM := hT h1M hγ
      have hPγPP : TransitiveModel.powersetIn M γ ∈
          TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M)) :=
        (TransitiveModel.mem_powersetIn hP1M).mpr ⟨TransitiveModel.powersetIn_mem hγM,
          fun A hA => by
          obtain ⟨hAM, hASub⟩ := (TransitiveModel.mem_powersetIn hγM).mp hA
          exact (TransitiveModel.mem_powersetIn h1M).mpr
            ⟨hAM, fun x hx => isOrdinal_aleph1In.isTransitive _ hγ (hASub hx)⟩⟩
      refine ⟨TransitiveModel.powersetIn M γ,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hPγPP⟩, γ, hγ, _, hPγPP, rfl,
          fun A hA => ((TransitiveModel.mem_powersetIn hγM).mp hA).2,
          fun A hA hSub => (TransitiveModel.mem_powersetIn hγM).mpr
            ⟨((TransitiveModel.mem_powersetIn h1M).mp hA).1, hSub⟩⟩, fun P' hP' => ?_⟩
      obtain ⟨_, _, _, _, hP'PP, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hP'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hP'Sub := ((TransitiveModel.mem_powersetIn hP1M).mp hP'PP).2
      ext A; rw [TransitiveModel.mem_powersetIn hγM]
      exact ⟨fun hA => ⟨((TransitiveModel.mem_powersetIn h1M).mp (hP'Sub hA)).1, h1 A hA⟩,
        fun ⟨hAM, hASub⟩ => h2 A ((TransitiveModel.mem_powersetIn h1M).mpr
          ⟨hAM, fun x hx => isOrdinal_aleph1In.isTransitive _ hγ (hASub hx)⟩) hASub⟩
    · obtain ⟨γ, hγP⟩ := mem_ran.mp hP
      exact ⟨γ, (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hγP)).1, hγP⟩
  have hMemInj : ∀ P ∈ S, HasInjectionIn M P (aleph1In M) := fun P hP => by
    obtain ⟨γ, hγ, rfl⟩ := (hMemS P).mp hP
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hT h1M hγ))
      (TransitiveModel.powersetIn_mem hW) h1M
      (hasInjectionIn_powersetIn_of_hasInjectionIn (hT h1M hγ) hW (isCountableIn_of_mem_aleph1In
        hγ)) hCH
  have hSub : cntSubsetsIn M (aleph1In M) ⊆ ZFSet.sUnion S := fun A hA => by
    obtain ⟨hAM, hA1, hACnt⟩ := (mem_cntSubsetsIn h1M).mp hA
    obtain ⟨γ, hγ1, hγB⟩ := exists_bound_of_isCountableIn_aleph1 hAM hA1 hACnt
    exact ZFSet.mem_sUnion.mpr ⟨TransitiveModel.powersetIn M γ,
      (hMemS _).mpr ⟨γ, hγ1, rfl⟩,
      (TransitiveModel.mem_powersetIn (hT h1M hγ1)).mpr ⟨hAM, hγB⟩⟩
  exact hasInjectionIn_trans (cntSubsetsIn_mem h1M) (TransitiveModel.sUnion_mem hSM) h1M
    (hasInjectionIn_of_subset (cntSubsetsIn_mem h1M) hSub)
    (hasInjectionIn_sUnion_of_aleph1 hSM hSInj hMemInj)

/-- Under `CHIn M`, `cntSubsetsIn M A ↪ ω₁^M` for any `A ∈ M` with `A ↪ ω₁^M`. -/
theorem oca_ch_cntSubsets_inj (hCH : CHIn M) {A : ZFSet.{u}} (hAM : A ∈ M)
    (hInj : HasInjectionIn M A (aleph1In M)) :
    HasInjectionIn M (cntSubsetsIn M A) (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hCA := cntSubsetsIn_mem (M := M) hAM
  have hC1 := cntSubsetsIn_mem (M := M) h1M
  obtain ⟨e, heM, heInj⟩ := hInj
  -- Map `S ∈ cntSubsetsIn M A` to `e '' S ∈ cntSubsetsIn M ω₁^M`.
  obtain ⟨Φ, hΦM, hΦInj⟩ := hasInjectionIn_powersetIn_of_hasInjectionIn hAM h1M ⟨e, heM, heInj⟩
  -- Restrict `Φ` to `cntSubsetsIn M A`: its image lies in `cntSubsetsIn M ω₁^M`?
  -- Easier: use `hasInjectionIn_trans` via `powersetIn` directly on the image!
  have hSubCnt : HasInjectionIn M (cntSubsetsIn M A) (cntSubsetsIn M (aleph1In M)) := by
    let Ψ := ZFSet.sep (fun pr => ∃ S ∈ cntSubsetsIn M A, ∃ T ∈ cntSubsetsIn M (aleph1In M),
        pr = ZFSet.pair S T ∧ (∀ y ∈ T, ∃ x ∈ S, ZFSet.pair x y ∈ e) ∧
          ∀ x ∈ S, ∀ y ∈ aleph1In M, ZFSet.pair x y ∈ e → y ∈ T)
      (ZFSet.prod (cntSubsetsIn M A) (cntSubsetsIn M (aleph1In M)))
    have hΨM : Ψ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ S ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair S T ∧
            (∀ y ∈ T, ∃ x ∈ S, ZFSet.pair x y ∈ ρ 3) ∧
            ∀ x ∈ S, ∀ y ∈ ρ 4, ZFSet.pair x y ∈ ρ 3 → y ∈ T) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
           (PureDelta0.ball 1 (PureDelta0.ball 7
             ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.mem 0 2)))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [cntSubsetsIn M A, cntSubsetsIn M (aleph1In M), e, aleph1In M] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hCA hC1)
    refine ⟨Ψ, hΨM, ⟨ZFSet.sep_subset, fun S hS => ?_⟩, fun S₁ hS₁ S₂ hS₂ T _ h1 h2 => ?_⟩
    · obtain ⟨hSM, hSA, hSCnt⟩ := (mem_cntSubsetsIn hAM).mp hS
      let T := ZFSet.sep (fun y => ∃ x ∈ S, ZFSet.pair x y ∈ e) (aleph1In M)
      have hTM : T ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ZFSet.pair x (ρ 0) ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
        have hD1 := hRaw.toDefinable1 (M := M) [S, e] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) h1M
      have hTCnt : IsCountableIn M T := by
        let sur := restrict e S
        have hSurM : sur ∈ M := restrict_mem heM hSM
        refine isCountableIn_of_hasSurjectionIn hTM hSM ⟨sur, hSurM, ⟨fun pr hpr => ?_,
          fun x hx => ?_⟩, fun y hy => ?_⟩ hSCnt
        · obtain ⟨hpre, x, hxS, y, rfl⟩ := mem_restrict.mp hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hxS,
            ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (heInj.1.1 hpre)).2, x, hxS, hpre⟩⟩
        · obtain ⟨y, hxy, hu⟩ := heInj.1.2 x (hSA hx)
          exact ⟨y, mem_restrict.mpr ⟨hxy, x, hx, y, rfl⟩,
            fun y' hy' => hu y' (mem_restrict.mp hy').1⟩
        · obtain ⟨_, x, hxS, hxy⟩ := ZFSet.mem_sep.mp hy
          exact ⟨x, hxS, mem_restrict.mpr ⟨hxy, x, hxS, y, rfl⟩⟩
      have hTIn : T ∈ cntSubsetsIn M (aleph1In M) :=
        (mem_cntSubsetsIn h1M).mpr ⟨hTM, ZFSet.sep_subset, hTCnt⟩
      refine ⟨T, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hS, hTIn⟩, S, hS, T, hTIn, rfl,
        fun y hy => (ZFSet.mem_sep.mp hy).2,
        fun x hx y hy hxy => ZFSet.mem_sep.mpr ⟨hy, x, hx, hxy⟩⟩, fun T' hT' => ?_⟩
      obtain ⟨_, _, _, _, hT'C, hEq, hA, hB⟩ := ZFSet.mem_sep.mp hT'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hT'Sub := ((mem_cntSubsetsIn h1M).mp hT'C).2.1
      ext y; rw [ZFSet.mem_sep]
      exact ⟨fun hy => ⟨hT'Sub hy, hA y hy⟩, fun ⟨hy1, x, hxS, hxy⟩ => hB x hxS y hy1 hxy⟩
    · obtain ⟨_, _, _, _, _, hEq1, h1A, h1B⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, _, _, _, hEq2, h2A, h2B⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have h1Sub := ((mem_cntSubsetsIn hAM).mp hS₁).2.1
      have h2Sub := ((mem_cntSubsetsIn hAM).mp hS₂).2.1
      ext x; constructor
      · intro hx
        obtain ⟨y, hxy, _⟩ := heInj.1.2 x (h1Sub hx)
        have hy1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
        obtain ⟨x', hx', hx'y⟩ := h2A y (h1B x hx y hy1 hxy)
        exact heInj.2 x (h1Sub hx) x' (h2Sub hx') y hy1 hxy hx'y ▸ hx'
      · intro hx
        obtain ⟨y, hxy, _⟩ := heInj.1.2 x (h2Sub hx)
        have hy1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
        obtain ⟨x', hx', hx'y⟩ := h1A y (h2B x hx y hy1 hxy)
        exact heInj.2 x (h2Sub hx) x' (h1Sub hx') y hy1 hxy hx'y ▸ hx'
  exact hasInjectionIn_trans hCA hC1 h1M hSubCnt (oca_ch_cntSubsets_aleph1_inj hCH)

end OCACountableSubsetInjections

end TopologyByExample.Forcing
