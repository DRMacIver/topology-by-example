/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.MartinAxiom.Unions
public import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Martin's axiom and towers

The Mathias–Prikry poset of a tower of length `ω₁` adds a set below the tower. So Martin's axiom for
`ℵ₁` dense sets implies `𝔱 > ℵ₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section Consequences

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! #### `MA(ℵ₁)` implies `𝔱 > ℵ₁` -/

/-- Mathias–Prikry forcing poset `M(T)` for a tower `T : ω₁^M → 𝒫^M(ω)`. -/
def mathiasTowerPoset (M : Set ZFSet.{u}) [TransitiveModel M] {T : ZFSet.{u}}
    (hTM : T ∈ M)
    (hTFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) T) :
    ForcingPoset M where
  P := ZFSet.prod (finSubsetsIn M ZFSet.omega) (finSubsetsIn M (aleph1In M))
  le := ZFSet.sep (fun pr =>
      ∃ s' ∈ finSubsetsIn M ZFSet.omega, ∃ F' ∈ finSubsetsIn M (aleph1In M),
      ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
        pr = ZFSet.pair (ZFSet.pair s' F') (ZFSet.pair s F) ∧
        s ⊆ s' ∧ F ⊆ F' ∧ ∀ n ∈ s', n ∉ s → ∀ α ∈ F, n ∈ apply T α)
    (ZFSet.prod (ZFSet.prod (finSubsetsIn M ZFSet.omega) (finSubsetsIn M (aleph1In M)))
      (ZFSet.prod (finSubsetsIn M ZFSet.omega) (finSubsetsIn M (aleph1In M))))
  one := ZFSet.pair ∅ ∅
  P_mem := TransitiveModel.prod_mem (finSubsetsIn_mem TransitiveModel.omega_mem)
    (finSubsetsIn_mem aleph1In_mem)
  le_mem := by
    have hFMω := finSubsetsIn_mem (M := M) TransitiveModel.omega_mem
    have hFM1 := finSubsetsIn_mem (M := M) aleph1In_mem
    have hPM := TransitiveModel.prod_mem hFMω hFM1
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p' ∈ ρ 4, ∃ p ∈ ρ 4, ρ 0 = ZFSet.pair p' p ∧
          ∃ s' ∈ ρ 1, ∃ F' ∈ ρ 2, p' = ZFSet.pair s' F' ∧
          ∃ s ∈ ρ 1, ∃ F ∈ ρ 2, p = ZFSet.pair s F ∧
          (∀ n ∈ s, n ∈ s') ∧ (∀ α ∈ F, α ∈ F') ∧
          ∀ n ∈ s', n ∉ s → ∀ α ∈ F, ∃ X ∈ ran (ρ 3), ZFSet.pair α X ∈ ρ 3 ∧ n ∈ X) :=
      PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 4).and
            ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
             ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
              (PureDelta0.ball 3 ((PureDelta0.mem 0 2).not.imp
                (PureDelta0.ball 1 (PureDelta0.bex_ran 11
                  ((PureDelta0.pair_mem 1 0 12).and (PureDelta0.mem 2 0))))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M), T,
       ZFSet.prod (finSubsetsIn M ZFSet.omega) (finSubsetsIn M (aleph1In M))] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hFMω
        · exact hFM1
        · exact hTM
        · exact hPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨p', _, p, _, hpr, s', hs', F', hF', hp', s, hs, F, hF, hp, hss, hFF, hNew⟩
        refine ⟨s', hs', F', hF', s, hs, F, hF, hp' ▸ hp ▸ hpr, hss, hFF,
          fun n hns' hns α hαF => ?_⟩
        obtain ⟨X, _, hαX, hnX⟩ := hNew n hns' hns α hαF
        rw [apply_eq_of_mem (isFunction_of_isFunc hTFunc) hαX]; exact hnX
      · rintro ⟨s', hs', F', hF', s, hs, F, hF, hpr, hss, hFF, hNew⟩
        refine ⟨ZFSet.pair s' F', ZFSet.pair_mem_prod.mpr ⟨hs', hF'⟩,
          ZFSet.pair s F, ZFSet.pair_mem_prod.mpr ⟨hs, hF⟩, hpr,
          s', hs', F', hF', rfl, s, hs, F, hF, rfl, hss, hFF, fun n hns' hns α hαF => ?_⟩
        have hα1 : α ∈ aleph1In M := ((mem_finSubsetsIn aleph1In_mem).mp hF).2.1 hαF
        have hApp := pair_apply_mem (isFunction_of_isFunc hTFunc)
          ((dom_eq_of_isFunc hTFunc).symm ▸ hα1)
        exact ⟨apply T α, mem_ran.mpr ⟨α, hApp⟩, hApp, hNew n hns' hns α hαF⟩)
      (TransitiveModel.prod_mem hPM hPM)
  le_subset := ZFSet.sep_subset
  one_mem := TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  one_mem_P := ZFSet.pair_mem_prod.mpr
    ⟨(mem_finSubsetsIn TransitiveModel.omega_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩,
     (mem_finSubsetsIn aleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩⟩
  le_refl p hp := by
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, s, hs, F, hF, s, hs, F, hF, rfl,
      fun _ h => h, fun _ h => h, fun _ hn hnot => (hnot hn).elim⟩
  le_trans p q r hpq hqr := by
    obtain ⟨_, s'', hs'', F'', hF'', s', hs', F', hF', h1, hss1, hFF1, hN1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨_, s'2, _, F'2, _, s, hs, F, hF, h2, hss2, hFF2, hN2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, hpqE⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨hqrE, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpqE.symm.trans hqrE)
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hs'', hF''⟩, ZFSet.pair_mem_prod.mpr ⟨hs, hF⟩⟩,
      s'', hs'', F'', hF'', s, hs, F, hF, rfl,
      fun n hn => hss1 (hss2 hn), fun α hα => hFF1 (hFF2 hα), fun n hns'' hns α hαF => ?_⟩
    by_cases hns' : n ∈ s'
    · exact hN2 n hns' hns α hαF
    · exact hN1 n hns'' hns' α (hFF2 hαF)
  le_one p hp := by
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    have h0ω : (∅ : ZFSet.{u}) ∈ finSubsetsIn M ZFSet.omega :=
      (mem_finSubsetsIn TransitiveModel.omega_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
    have h01 : (∅ : ZFSet.{u}) ∈ finSubsetsIn M (aleph1In M) :=
      (mem_finSubsetsIn aleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨h0ω, h01⟩⟩,
      s, hs, F, hF, ∅, h0ω, ∅, h01, rfl, ZFSet.empty_subset _, ZFSet.empty_subset _,
      fun _ _ _ α hα => (ZFSet.notMem_empty _ hα).elim⟩

theorem mathiasTowerPoset_le_iff {T s' F' s F : ZFSet.{u}}
    (hTM : T ∈ M) (hTFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) T)
    (hs' : s' ∈ finSubsetsIn M ZFSet.omega) (hF' : F' ∈ finSubsetsIn M (aleph1In M))
    (hs : s ∈ finSubsetsIn M ZFSet.omega) (hF : F ∈ finSubsetsIn M (aleph1In M)) :
    (mathiasTowerPoset M hTM hTFunc).Le (ZFSet.pair s' F') (ZFSet.pair s F) ↔
      s ⊆ s' ∧ F ⊆ F' ∧ ∀ n ∈ s', n ∉ s → ∀ α ∈ F, n ∈ apply T α := by
  rw [ForcingPoset.Le]; simp only [mathiasTowerPoset]
  constructor
  · intro hle
    obtain ⟨_, s'1, _, F'1, _, s1, _, F1, _, hEq, hss, hFF, hNew⟩ := ZFSet.mem_sep.mp hle
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hss, hFF, hNew⟩
  · rintro ⟨hss, hFF, hNew⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hs', hF'⟩, ZFSet.pair_mem_prod.mpr ⟨hs, hF⟩⟩,
      s', hs', F', hF', s, hs, F, hF, rfl, hss, hFF, hNew⟩

/-- Two families `𝒟₁, 𝒟₂ ∈ M` of size at most `ℵ₁`: the sets of conditions `(s, F)` with `α ∈ F`,
for `α ∈ ω₁^M`, and the sets of conditions `(s, F)` with a member of `s` above `k`, for `k ∈ ω`. -/
theorem mathiasTower_dense_parts {T : ZFSet.{u}}
    (hTM : T ∈ M)
    (hTFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) T) :
    let poset := mathiasTowerPoset M hTM hTFunc
    ∃ 𝒟₁ ∈ M, ∃ 𝒟₂ ∈ M, HasInjectionIn M 𝒟₁ (aleph1In M) ∧ HasInjectionIn M 𝒟₂ (aleph1In M) ∧
      (∀ α ∈ aleph1In M, ZFSet.sep (fun p =>
          ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
            p = ZFSet.pair s F ∧ α ∈ F) poset.P ∈ 𝒟₁) ∧
      (∀ k ∈ ZFSet.omega, ZFSet.sep (fun p =>
          ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
            p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) poset.P ∈ 𝒟₂) ∧
      (∀ D ∈ 𝒟₁, ∃ α ∈ aleph1In M, ∀ p ∈ poset.P,
          (∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
            p = ZFSet.pair s F ∧ α ∈ F) → p ∈ D) ∧
      (∀ D ∈ 𝒟₂, ∃ k ∈ ZFSet.omega, ∀ p ∈ poset.P,
          (∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
            p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) → p ∈ D) := by
  let poset := mathiasTowerPoset M hTM hTFunc
  have hFMω := finSubsetsIn_mem (M := M) TransitiveModel.omega_mem
  have hFM1 := finSubsetsIn_mem (M := M) aleph1In_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let Dα (α : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
        p = ZFSet.pair s F ∧ α ∈ F) poset.P
  let Ek (k : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
        p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) poset.P
  let 𝒟₁ := ZFSet.sep (fun D => ∃ α ∈ aleph1In M,
      (∀ p ∈ D, ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
        p = ZFSet.pair s F ∧ α ∈ F) ∧
      (∀ p ∈ poset.P, (∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
        p = ZFSet.pair s F ∧ α ∈ F) → p ∈ D)) (TransitiveModel.powersetIn M poset.P)
  let 𝒟₂ := ZFSet.sep (fun D => ∃ k ∈ ZFSet.omega,
      (∀ p ∈ D, ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
        p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) ∧
      (∀ p ∈ poset.P, (∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
        p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) → p ∈ D)) (TransitiveModel.powersetIn M poset.P)
  have h𝒟₁M : 𝒟₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1,
          (∀ p ∈ ρ 0, ∃ s ∈ ρ 2, ∃ F ∈ ρ 3, p = ZFSet.pair s F ∧ α ∈ F) ∧
          (∀ p ∈ ρ 4, (∃ s ∈ ρ 2, ∃ F ∈ ρ 3, p = ZFSet.pair s F ∧ α ∈ F) → p ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.bex 6
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 3 0))))).and
        (PureDelta0.ball 5 ((PureDelta0.bex 4 (PureDelta0.bex 6
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 3 0)))).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M), poset.P]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;>
          first | exact hω1M | exact hFMω | exact hFM1 | exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem poset.P_mem)
  have h𝒟₂M : 𝒟₂ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k ∈ ρ 1,
          (∀ p ∈ ρ 0, ∃ s ∈ ρ 2, ∃ F ∈ ρ 3, p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) ∧
          (∀ p ∈ ρ 4, (∃ s ∈ ρ 2, ∃ F ∈ ρ 3, p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) →
            p ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.bex 6
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 1 (PureDelta0.mem 4 0)))))).and
        (PureDelta0.ball 5 ((PureDelta0.bex 4 (PureDelta0.bex 6
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 1 (PureDelta0.mem 4 0))))).imp
            (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega, finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M), poset.P]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;>
          first | exact hW | exact hFMω | exact hFM1 | exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem poset.P_mem)
  have hDαMem : ∀ α ∈ aleph1In M, Dα α ∈ 𝒟₁ := by
    intro α hα1
    have hM : Dα α ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair s F ∧ ρ 3 ∈ F) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 5 0)))
      have hD1 := hRaw.toDefinable1 (M := M)
        [finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M), α] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hFMω
          · exact hFM1
          · exact TransitiveModel.trans hω1M hα1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨hM, ZFSet.sep_subset⟩, α, hα1, fun p hp => (ZFSet.mem_sep.mp hp).2,
      fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
  have hEkMem : ∀ k ∈ ZFSet.omega, Ek k ∈ 𝒟₂ := by
    intro k hkW
    have hM : Ek k ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair s F ∧ ∃ n ∈ s, ρ 3 ∈ n) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 1 (PureDelta0.mem 6 0))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M), k] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hFMω
          · exact hFM1
          · exact TransitiveModel.trans hW hkW)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨hM, ZFSet.sep_subset⟩, k, hkW, fun p hp => (ZFSet.mem_sep.mp hp).2,
      fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
  have hSurj1 : HasSurjectionIn M (aleph1In M) 𝒟₁ := by
    let g := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ D ∈ 𝒟₁, pr = ZFSet.pair α D ∧
        (∀ p ∈ D, ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
          p = ZFSet.pair s F ∧ α ∈ F) ∧
        (∀ p ∈ poset.P, (∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
          p = ZFSet.pair s F ∧ α ∈ F) → p ∈ D)) (ZFSet.prod (aleph1In M) 𝒟₁)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair α D ∧
            (∀ p ∈ D, ∃ s ∈ ρ 3, ∃ F ∈ ρ 4, p = ZFSet.pair s F ∧ α ∈ F) ∧
            (∀ p ∈ ρ 5, (∃ s ∈ ρ 3, ∃ F ∈ ρ 4, p = ZFSet.pair s F ∧ α ∈ F) → p ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 4 0))))).and
          (PureDelta0.ball 7 ((PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 4 0)))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [aleph1In M, 𝒟₁, finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M), poset.P]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;>
            first | exact hω1M | exact h𝒟₁M | exact hFMω | exact hFM1 | exact poset.P_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M h𝒟₁M)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun D hD => ?_⟩
    · refine ⟨Dα α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hDαMem α hα⟩,
        α, hα, Dα α, hDαMem α hα, rfl, fun p hp => (ZFSet.mem_sep.mp hp).2,
        fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn poset.P_mem).mp (ZFSet.mem_sep.mp hD'In).1).2
      exact ZFSet.ext fun p => ⟨fun hp => ZFSet.mem_sep.mpr ⟨hSub hp, h1 p hp⟩,
        fun hp => h2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
    · obtain ⟨_, α, hα, h1, h2⟩ := ZFSet.mem_sep.mp hD
      exact ⟨α, hα, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hD⟩, α, hα, D, hD, rfl, h1, h2⟩⟩
  have hSurj2 : HasSurjectionIn M ZFSet.omega 𝒟₂ := by
    let g := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega, ∃ D ∈ 𝒟₂, pr = ZFSet.pair k D ∧
        (∀ p ∈ D, ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
          p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) ∧
        (∀ p ∈ poset.P, (∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
          p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) → p ∈ D)) (ZFSet.prod ZFSet.omega 𝒟₂)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ k ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair k D ∧
            (∀ p ∈ D, ∃ s ∈ ρ 3, ∃ F ∈ ρ 4, p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) ∧
            (∀ p ∈ ρ 5, (∃ s ∈ ρ 3, ∃ F ∈ ρ 4, p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) →
              p ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 1 (PureDelta0.mem 5 0)))))).and
          (PureDelta0.ball 7 ((PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 1 (PureDelta0.mem 5 0))))).imp
              (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [ZFSet.omega, 𝒟₂, finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M), poset.P]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;>
            first | exact hW | exact h𝒟₂M | exact hFMω | exact hFM1 | exact poset.P_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW h𝒟₂M)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun k hk => ?_⟩, fun D hD => ?_⟩
    · refine ⟨Ek k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hEkMem k hk⟩,
        k, hk, Ek k, hEkMem k hk, rfl, fun p hp => (ZFSet.mem_sep.mp hp).2,
        fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn poset.P_mem).mp (ZFSet.mem_sep.mp hD'In).1).2
      exact ZFSet.ext fun p => ⟨fun hp => ZFSet.mem_sep.mpr ⟨hSub hp, h1 p hp⟩,
        fun hp => h2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
    · obtain ⟨_, k, hk, h1, h2⟩ := ZFSet.mem_sep.mp hD
      exact ⟨k, hk, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hD⟩, k, hk, D, hD, rfl, h1, h2⟩⟩
  exact ⟨𝒟₁, h𝒟₁M, 𝒟₂, h𝒟₂M, hasInjectionIn_of_hasSurjectionIn h𝒟₁M hω1M hSurj1,
    hasInjectionIn_trans h𝒟₂M hW hω1M (hasInjectionIn_of_hasSurjectionIn h𝒟₂M hW hSurj2)
      (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)),
    hDαMem, hEkMem,
    fun D hD => let ⟨_, α, hα, _, h2⟩ := ZFSet.mem_sep.mp hD; ⟨α, hα, h2⟩,
    fun D hD => let ⟨_, k, hk, _, h2⟩ := ZFSet.mem_sep.mp hD; ⟨k, hk, h2⟩⟩

/-- A family `𝒟 ∈ M` of at most `ℵ₁` dense sets of `mathiasTowerPoset`. It contains the set of
`(s, F)` with `α ∈ F` for each `α ∈ ω₁^M` and the set of `(s, F)` with a member of `s` above `k` for
each `k ∈ ω`. -/
theorem mathiasTower_dense_family {T : ZFSet.{u}}
    (hTM : T ∈ M) (hTower : IsTowerIn M (aleph1In M) T) :
    let poset := mathiasTowerPoset M hTM hTower.2.1
    ∃ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) ∧ (∀ D ∈ 𝒟, poset.IsDense D) ∧
      (∀ α ∈ aleph1In M, ZFSet.sep (fun p =>
          ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
            p = ZFSet.pair s F ∧ α ∈ F) poset.P ∈ 𝒟) ∧
      (∀ k ∈ ZFSet.omega, ZFSet.sep (fun p =>
          ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
            p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) poset.P ∈ 𝒟) := by
  let poset := mathiasTowerPoset M hTM hTower.2.1
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨𝒟₁, h𝒟₁M, 𝒟₂, h𝒟₂M, hInj1, hInj2, hDαMem, hEkMem, hSpec1, hSpec2⟩ :=
    mathiasTower_dense_parts hTM hTower.2.1
  refine ⟨𝒟₁ ∪ 𝒟₂, TransitiveModel.union_mem h𝒟₁M h𝒟₂M,
    hasInjectionIn_union_aleph1 h𝒟₁M h𝒟₂M hInj1 hInj2,
    fun D hD => ?_, fun α hα => ZFSet.mem_union.mpr (Or.inl (hDαMem α hα)),
    fun k hk => ZFSet.mem_union.mpr (Or.inr (hEkMem k hk))⟩
  rcases ZFSet.mem_union.mp hD with hD1 | hD2
  · obtain ⟨α, hα1, h2⟩ := hSpec1 D hD1
    intro p hp
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨hFM', hFSub, hFFin⟩ := (mem_finSubsetsIn hω1M).mp hF
    have hF' : insert α F ∈ finSubsetsIn M (aleph1In M) :=
      (mem_finSubsetsIn hω1M).mpr ⟨TransitiveModel.insert_mem (TransitiveModel.trans hω1M hα1) hFM',
        fun β hβ => (ZFSet.mem_insert_iff.mp hβ).elim (fun h => h ▸ hα1) (fun h => hFSub h),
        isFiniteIn_insert (TransitiveModel.trans hω1M hα1) hFM' hFFin⟩
    exact ⟨ZFSet.pair s (insert α F),
      h2 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hF'⟩) ⟨s, hs, insert α F, hF', rfl, ZFSet.mem_insert _ _⟩,
      (mathiasTowerPoset_le_iff hTM hTower.2.1 hs hF' hs hF).mpr
        ⟨fun _ h => h, fun β hβ => ZFSet.mem_insert_of_mem _ hβ, fun _ h h' => (h' h).elim⟩⟩
  · obtain ⟨k, hkW, h2⟩ := hSpec2 D hD2
    intro p hp
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨hsM, hsSub, hsFin⟩ := (mem_finSubsetsIn hW).mp hs
    have hExN : ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∀ α ∈ F, n ∈ apply T α := by
      by_cases hFne : ∃ α, α ∈ F
      · obtain ⟨α₀, hα₀F, hα₀Max⟩ := exists_max_finSubset_aleph1 hF hFne
        have hα₀1 : α₀ ∈ aleph1In M := ((mem_finSubsetsIn hω1M).mp hF).2.1 hα₀F
        have hEach : ∀ α ∈ F, ∃ N ∈ ZFSet.omega, ∀ n ∈ apply T α₀, N ∈ n → n ∈ apply T α := by
          intro α hαF
          rcases hα₀Max α hαF with hlt | rfl
          · exact (hTower.2.2.2.1 α (((mem_finSubsetsIn hω1M).mp hF).2.1 hαF) α₀ hα₀1 hlt).1
          · exact ⟨∅, ZFSet.omega_zero, fun _ hn _ => hn⟩
        obtain ⟨N, hNW, hkN, hNP⟩ := exists_uniform_omega_bound hω1M hF hkW
          (P := fun α N => ∀ n ∈ apply T α₀, N ∈ n → n ∈ apply T α)
          (fun α _ N₁ hN₁W N₂ hN₂W h12 h1 n hn hN₂n => h1 n hn (by
            rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hN₁W)
                (isOrdinal_omega.mem hN₂W) with hlt | rfl | hgt
            · exact (isOrdinal_omega.mem ((hTower.2.2.1 α₀ hα₀1).1 hn)).isTransitive _ hN₂n hlt
            · exact hN₂n
            · exact (ZFSet.mem_irrefl N₂ (h12 hgt)).elim))
          hEach
        obtain ⟨n, hnT, hNn⟩ := (hTower.2.2.1 α₀ hα₀1).2 N hNW
        exact ⟨n, (hTower.2.2.1 α₀ hα₀1).1 hnT,
          by
            rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hkW)
                (isOrdinal_omega.mem hNW) with hlt | rfl | hgt
            · exact (isOrdinal_omega.mem ((hTower.2.2.1 α₀ hα₀1).1 hnT)).isTransitive _ hNn hlt
            · exact hNn
            · exact (ZFSet.mem_irrefl N (hkN hgt)).elim,
          fun α hαF => hNP α hαF n hnT hNn⟩
      · push Not at hFne
        exact ⟨insert k k, ZFSet.omega_succ hkW, ZFSet.mem_insert _ _,
          fun α hαF => (hFne α hαF).elim⟩
    obtain ⟨n, hnW, hkn, hnT⟩ := hExN
    have hs' : insert n s ∈ finSubsetsIn M ZFSet.omega :=
      (mem_finSubsetsIn hW).mpr ⟨TransitiveModel.insert_mem (TransitiveModel.trans hW hnW) hsM,
        fun m hm => (ZFSet.mem_insert_iff.mp hm).elim (fun h => h ▸ hnW) (fun h => hsSub h),
        isFiniteIn_insert (TransitiveModel.trans hW hnW) hsM hsFin⟩
    exact ⟨ZFSet.pair (insert n s) F,
      h2 _ (ZFSet.pair_mem_prod.mpr ⟨hs', hF⟩)
        ⟨insert n s, hs', F, hF, rfl, n, ZFSet.mem_insert _ _, hkn⟩,
      (mathiasTowerPoset_le_iff hTM hTower.2.1 hs' hF hs hF).mpr
        ⟨fun m hm => ZFSet.mem_insert_of_mem _ hm, fun _ h => h,
          fun m hm hmNot α hαF => (ZFSet.mem_insert_iff.mp hm).elim
            (fun h => h ▸ hnT α hαF) (fun h => (hmNot h).elim)⟩⟩

/-- Martin's axiom for `ℵ₁` dense sets implies `¬ (𝔱 = ℵ₁)`, that is, `𝔱 > ℵ₁`. -/
theorem martinAxiomAleph1In_implies_not_towerNumberEqAleph1In
    (hMA : MartinAxiomAleph1In M) : ¬ TowerNumberEqAleph1In M := by
  rintro ⟨T, hTM, hTower⟩
  let poset := mathiasTowerPoset M hTM hTower.2.1
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hFMω := finSubsetsIn_mem (M := M) hW
  have hFM1 := finSubsetsIn_mem (M := M) hω1M
  have hCCC : HasCCC M poset :=
    hasCCC_of_first_coord_compat poset hFMω hFM1 isCountableIn_finSubsetsIn_omega
      (fun _ h => h) fun s hs F₁ hF₁ F₂ hF₂ _ _ => by
        obtain ⟨hF₁M, hF₁Sub, hF₁Fin⟩ := (mem_finSubsetsIn hω1M).mp hF₁
        obtain ⟨hF₂M, hF₂Sub, hF₂Fin⟩ := (mem_finSubsetsIn hω1M).mp hF₂
        have hU : F₁ ∪ F₂ ∈ finSubsetsIn M (aleph1In M) :=
          (mem_finSubsetsIn hω1M).mpr ⟨TransitiveModel.union_mem hF₁M hF₂M,
            fun α hα => (ZFSet.mem_union.mp hα).elim (fun h => hF₁Sub h) (fun h => hF₂Sub h),
            isFiniteIn_union hF₁M hF₂M hF₁Fin hF₂Fin⟩
        exact ⟨ZFSet.pair s (F₁ ∪ F₂), ZFSet.pair_mem_prod.mpr ⟨hs, hU⟩,
          (mathiasTowerPoset_le_iff hTM hTower.2.1 hs hU hs hF₁).mpr
            ⟨fun _ h => h, fun α hα => ZFSet.mem_union.mpr (Or.inl hα), fun _ h h' => (h' h).elim⟩,
          (mathiasTowerPoset_le_iff hTM hTower.2.1 hs hU hs hF₂).mpr
            ⟨fun _ h => h, fun α hα => ZFSet.mem_union.mpr (Or.inr hα), fun _ h h' => (h' h).elim⟩⟩
  have hPInj : HasInjectionIn M poset.P (aleph1In M) :=
    hasInjectionIn_trans poset.P_mem (TransitiveModel.prod_mem hω1M hω1M) hω1M
      (hasInjectionIn_prod_map hFMω hFM1 hω1M hω1M
        (hasInjectionIn_trans hFMω hW hω1M isCountableIn_finSubsetsIn_omega
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
        (hasInjectionIn_finSubsetsIn hω1M hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
          (hasInjectionIn_refl hω1M)))
      (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Dense, hDα, hEk⟩ := mathiasTower_dense_family hTM hTower
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ := hMA poset hCCC hPInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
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
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hW
  have hSInf : IsInfiniteSubOmega S := by
    refine ⟨ZFSet.sep_subset, fun k hkW => ?_⟩
    obtain ⟨p, hpH, hpE⟩ := hHMeet _ (hEk k hkW)
    obtain ⟨_, s, hs, F, hF, rfl, n, hns, hkn⟩ := ZFSet.mem_sep.mp hpE
    exact ⟨n, ZFSet.mem_sep.mpr ⟨((mem_finSubsetsIn hW).mp hs).2.1 hns,
      ZFSet.pair s F, hpH, s, hs, F, hF, rfl, hns⟩, hkn⟩
  obtain ⟨α, hα1, hNotSub⟩ := hTower.2.2.2.2 S
    ((TransitiveModel.mem_powersetIn hW).mpr ⟨hSM, ZFSet.sep_subset⟩) hSInf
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

end Consequences

end TopologyByExample.Forcing
