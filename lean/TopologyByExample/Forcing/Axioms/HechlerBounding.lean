/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Axioms.SmallSubposets

/-!
# `MA(σ-centred)` gives `𝔟 > ℵ₁`

Martin's axiom for `σ`-centred posets of size `ℵ₁`, applied to Hechler forcing for a family of `ℵ₁`
functions, gives one function which is eventually above every function of the family. So `𝔟 > ℵ₁`
(`b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In`), and `CH` fails
(`m6b_ma_aleph1_sigmaCentred_implies_not_chIn`).

This file was written by Gemini (Google's AI model) and refactored by Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Hechler forcing poset `𝔻(ℱ)` for a family `ℱ ⊆ ω^ω` inside `M`: conditions are pairs
`(s, A) ∈ finSeqs ω × b3FinSubsetsIn M ℱ`, ordered by `(s', A') ≤ (s, A)` iff `s ⊆ s'`,
`A ⊆ A'`, and `∀ n ∈ dom s' \ dom s, ∀ f ∈ A, f(n) ∈ s'(n)`. -/
private def b3HechlerPoset (M : Set ZFSet.{u}) [TransitiveModel M] {ℱ : ZFSet.{u}}
    (hℱM : ℱ ∈ M) : ForcingPoset M where
  P := ZFSet.prod (finSeqs ZFSet.omega) (b3FinSubsetsIn M ℱ)
  le := ZFSet.sep (fun pr =>
      ∃ s' ∈ finSeqs ZFSet.omega, ∃ A' ∈ b3FinSubsetsIn M ℱ,
      ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ,
        pr = ZFSet.pair (ZFSet.pair s' A') (ZFSet.pair s A) ∧
        s ⊆ s' ∧ A ⊆ A' ∧
        ∀ n ∈ dom s', n ∉ dom s → ∀ f ∈ A, ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
          ZFSet.pair n y₁ ∈ f → ZFSet.pair n y₂ ∈ s' → y₁ ∈ y₂)
    (ZFSet.prod (ZFSet.prod (finSeqs ZFSet.omega) (b3FinSubsetsIn M ℱ))
      (ZFSet.prod (finSeqs ZFSet.omega) (b3FinSubsetsIn M ℱ)))
  one := ZFSet.pair ∅ ∅
  P_mem := TransitiveModel.prod_mem (finSeqs_mem_of_mem TransitiveModel.omega_mem)
    (b3FinSubsetsIn_mem hℱM)
  le_mem := by
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hFS := finSeqs_mem_of_mem (M := M) hW
    have hFℱ := b3FinSubsetsIn_mem (M := M) hℱM
    have hPM := TransitiveModel.prod_mem hFS hFℱ
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p' ∈ ρ 4, ∃ p ∈ ρ 4, ρ 0 = ZFSet.pair p' p ∧
          ∃ s' ∈ ρ 1, ∃ A' ∈ ρ 2, p' = ZFSet.pair s' A' ∧
          ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, p = ZFSet.pair s A ∧
          (∀ z ∈ s, z ∈ s') ∧ (∀ f ∈ A, f ∈ A') ∧
          ∀ n ∈ dom s', n ∉ dom s → ∀ f ∈ A, ∀ y₁ ∈ ρ 3, ∀ y₂ ∈ ρ 3,
            ZFSet.pair n y₁ ∈ f → ZFSet.pair n y₂ ∈ s' → y₁ ∈ y₂) :=
      PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 4).and
            ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
             ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
              (PureDelta0.ball_dom 3 ((PureDelta0.mem_dom 0 2).not.imp
                (PureDelta0.ball 1 (PureDelta0.ball 11 (PureDelta0.ball 12
                  ((PureDelta0.pair_mem 3 1 2).imp
                    ((PureDelta0.pair_mem 3 0 7).imp (PureDelta0.mem 1 0))))))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, b3FinSubsetsIn M ℱ, ZFSet.omega,
      ZFSet.prod (finSeqs ZFSet.omega) (b3FinSubsetsIn M ℱ)] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact ⟨fun ⟨_, _, _, _, hp, s', hs', A', hA', hp', s, hs, A, hA, hp'', h⟩ =>
          ⟨s', hs', A', hA', s, hs, A, hA, hp' ▸ hp'' ▸ hp, h⟩,
        fun ⟨s', hs', A', hA', s, hs, A, hA, hp, h⟩ =>
          ⟨ZFSet.pair s' A', ZFSet.pair_mem_prod.mpr ⟨hs', hA'⟩,
           ZFSet.pair s A, ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩, hp, s', hs', A', hA', rfl,
           s, hs, A, hA, rfl, h⟩⟩) (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  one_mem_P := ZFSet.pair_mem_prod.mpr
    ⟨mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩,
     (mem_b3FinSubsetsIn hℱM).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩⟩
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp => by
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, s, hs, A, hA, s, hs, A, hA, rfl,
      fun _ h => h, fun _ h => h, fun _ h h' => (h' h).elim⟩
  le_trans := fun p₁ p₂ p₃ h12 h23 => by
    obtain ⟨h12P, s₁, hs₁, A₁, hA₁, s₂, hs₂, A₂, hA₂, hp12, hs21, hA21,
      hD12⟩ := ZFSet.mem_sep.mp h12
    obtain ⟨h23P, s₂', hs₂', A₂', hA₂', s₃, hs₃, A₃, hA₃, hp23, hs32, hA32,
      hD23⟩ := ZFSet.mem_sep.mp h23
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp12
    obtain ⟨hEq2, rfl⟩ := ZFSet.pair_inj.mp hp23
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp h12P).1, (ZFSet.pair_mem_prod.mp h23P).2⟩,
      s₁, hs₁, A₁, hA₁, s₃, hs₃, A₃, hA₃, rfl, fun z hz => hs21 (hs32 hz),
      fun f hf => hA21 (hA32 hf), fun n hn1 hn3 f hfA₃ y₁ hy₁ y₂ hy₂ hny₁ hny₂ => ?_⟩
    by_cases hn2 : n ∈ dom s₂
    · obtain ⟨_, _, hs₁F⟩ := mem_finSeqs.mp hs₁
      obtain ⟨y', hny'⟩ := mem_dom.mp hn2
      have hy'Eq : y₂ = y' := (isFunction_of_isFunc hs₁F).2 n y₂ y' hny₂ (hs21 hny')
      exact hD23 n hn2 hn3 f hfA₃ y₁ hy₁ y₂ hy₂ hny₁ (hy'Eq ▸ hny')
    · exact hD12 n hn1 hn2 f (hA32 hfA₃) y₁ hy₁ y₂ hy₂ hny₁ hny₂
  le_one := fun p hp => by
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    have h0FS : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr
      ⟨∅, ZFSet.omega_zero, ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩
    have h0F : (∅ : ZFSet.{u}) ∈ b3FinSubsetsIn M ℱ := (mem_b3FinSubsetsIn hℱM).mpr
      ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨h0FS, h0F⟩⟩,
      s, hs, A, hA, ∅, h0FS, ∅, h0F, rfl, fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ _ hf => (ZFSet.notMem_empty _ hf).elim⟩

private theorem b3HechlerPoset_le_iff {M : Set ZFSet.{u}} [TransitiveModel M] {ℱ : ZFSet.{u}}
    (hℱM : ℱ ∈ M) {s' A' s A : ZFSet.{u}}
    (hs' : s' ∈ finSeqs ZFSet.omega) (hA' : A' ∈ b3FinSubsetsIn M ℱ)
    (hs : s ∈ finSeqs ZFSet.omega) (hA : A ∈ b3FinSubsetsIn M ℱ) :
    (b3HechlerPoset M hℱM).Le (ZFSet.pair s' A') (ZFSet.pair s A) ↔
      s ⊆ s' ∧ A ⊆ A' ∧
      ∀ n ∈ dom s', n ∉ dom s → ∀ f ∈ A, ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
        ZFSet.pair n y₁ ∈ f → ZFSet.pair n y₂ ∈ s' → y₁ ∈ y₂ := by
  change ZFSet.pair (ZFSet.pair s' A') (ZFSet.pair s A) ∈ (b3HechlerPoset M hℱM).le ↔ _
  dsimp only [b3HechlerPoset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, _, _, _, _, _, _, _, _, hp, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h
  · intro h
    exact ⟨⟨ZFSet.pair_mem_prod.mpr ⟨hs', hA'⟩, ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩⟩,
      s', hs', A', hA', s, hs, A, hA, rfl, h⟩

/-- Hechler forcing `b3HechlerPoset M hℱM` is `σ`-centred in `M` (fibres indexed by `finSeqs ω`). -/
private theorem b3HechlerPoset_isSigmaCentred {M : Set ZFSet.{u}} [TransitiveModel M]
    {ℱ : ZFSet.{u}} (hℱM : ℱ ∈ M) : IsSigmaCentredIn M (b3HechlerPoset M hℱM) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFℱ := b3FinSubsetsIn_mem (M := M) hℱM
  let P := (b3HechlerPoset M hℱM).P
  have hPM : P ∈ M := (b3HechlerPoset M hℱM).P_mem
  let PP := TransitiveModel.powersetIn M P
  have hPPM : PP ∈ M := TransitiveModel.powersetIn_mem hPM
  let mapS := ZFSet.sep (fun pr => ∃ s ∈ finSeqs ZFSet.omega, ∃ C ∈ PP, pr = ZFSet.pair s C ∧
      (∀ p ∈ C, ∃ A ∈ b3FinSubsetsIn M ℱ, p = ZFSet.pair s A) ∧
      ∀ A ∈ b3FinSubsetsIn M ℱ, ZFSet.pair s A ∈ C) (ZFSet.prod (finSeqs ZFSet.omega) PP)
  have hMapSM : mapS ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ C ∈ ρ 2, ρ 0 = ZFSet.pair s C ∧
          (∀ p ∈ C, ∃ A ∈ ρ 3, p = ZFSet.pair s A) ∧ ∀ A ∈ ρ 3, ZFSet.pair s A ∈ C) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.isPair 3 0 1))).and
         (PureDelta0.ball 5 (PureDelta0.pair_mem 2 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, PP,
      b3FinSubsetsIn M ℱ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFS hPPM)
  let 𝒞 := ran mapS
  have h𝒞M : 𝒞 ∈ M := ran_mem hMapSM
  have hMapFunc : ZFSet.IsFunc (finSeqs ZFSet.omega) 𝒞 mapS :=
    ⟨fun z hz => by
      obtain ⟨s, hs, C, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, hz⟩⟩,
     fun s hs => by
      have hsM := TransitiveModel.trans hFS hs
      let Cs := ZFSet.prod {s} (b3FinSubsetsIn M ℱ)
      have hCsIn : Cs ∈ PP := (TransitiveModel.mem_powersetIn hPM).mpr
        ⟨TransitiveModel.prod_mem (TransitiveModel.singleton_mem hsM) hFℱ, fun p hp => by
          obtain ⟨s', hs', A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mp hs' ▸ hs, hA⟩⟩
      refine ⟨Cs, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hCsIn⟩, s, hs, Cs, hCsIn, rfl,
        fun p hp => let ⟨s', hs', A, hA, hE⟩ := ZFSet.mem_prod.mp hp
          ⟨A, hA, ZFSet.mem_singleton.mp hs' ▸ hE⟩,
        fun A hA => ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hA⟩⟩, fun C' hC' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hC'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.ext fun p => ⟨fun hp' => let ⟨A, hA, hE⟩ := h1 p hp'
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hA⟩,
        fun hp' => let ⟨s', hs', A, hA, hE⟩ := ZFSet.mem_prod.mp hp'
          hE ▸ (ZFSet.mem_singleton.mp hs').symm ▸ h2 A hA⟩⟩
  have hFSCnt : IsCountableIn M (finSeqs ZFSet.omega) :=
    hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFS
  have h𝒞Cnt : IsCountableIn M 𝒞 := isCountableIn_of_hasInjectionIn h𝒞M hFS
    (hasInjectionIn_of_hasSurjectionIn h𝒞M hFS ⟨mapS, hMapSM, hMapFunc, fun C hC =>
      let ⟨s, hsC⟩ := mem_ran.mp hC
      ⟨s, (ZFSet.pair_mem_prod.mp (hMapFunc.1 hsC)).1, hsC⟩⟩) hFSCnt
  refine ⟨𝒞, h𝒞M, h𝒞Cnt, fun C hC => ?_, fun p hp => ?_⟩
  · obtain ⟨s, hsC⟩ := mem_ran.mp hC
    obtain ⟨_, _, hs, _, hCIn, hp, h1, _⟩ := ZFSet.mem_sep.mp hsC
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    refine ⟨((TransitiveModel.mem_powersetIn hPM).mp hCIn).2, fun F hFM hFC hFFin => ?_⟩
    -- Take the union `U := ⋃ { A | (s, A) ∈ F } ∈ b3FinSubsetsIn M ℱ`!
    obtain ⟨n, f, hfM, hfBij⟩ := hFFin
    have hUnion : ∃ U ∈ b3FinSubsetsIn M ℱ, ∀ p ∈ F, ∀ A ∈ b3FinSubsetsIn M ℱ,
        p = ZFSet.pair s A → A ⊆ U := by
      induction n generalizing F f with
      | zero =>
        refine ⟨∅, (mem_b3FinSubsetsIn hℱM).mpr ⟨TransitiveModel.empty_mem M,
          fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩, fun p hp => ?_⟩
        obtain ⟨i, hi, _⟩ := hfBij.2.2 p hp; exact (ZFSet.notMem_empty _ hi).elim
      | succ k ih =>
        obtain ⟨p₀, hp₀F, hF'M, hf'M, hf'Bij⟩ := isBijection_sdiff_singleton hFM hfM hfBij
        obtain ⟨U', hU'In, hU'Sub⟩ := ih (F := F \ {p₀}) hF'M
          (fun p hp => hFC (ZFSet.mem_sdiff.mp hp).1) (f := restrict f (zfNat k)) hf'M hf'Bij
        obtain ⟨A₀, hA₀In, hp₀Eq⟩ := h1 p₀ (hFC hp₀F)
        obtain ⟨hU'M, hU'ℱ, hU'Fin⟩ := (mem_b3FinSubsetsIn hℱM).mp hU'In
        obtain ⟨hA₀M, hA₀ℱ, hA₀Fin⟩ := (mem_b3FinSubsetsIn hℱM).mp hA₀In
        have hUIn : A₀ ∪ U' ∈ b3FinSubsetsIn M ℱ := (mem_b3FinSubsetsIn hℱM).mpr
          ⟨TransitiveModel.union_mem hA₀M hU'M, fun x hx => (ZFSet.mem_union.mp hx).elim
            (fun h => hA₀ℱ h) (fun h => hU'ℱ h), isFiniteIn_union hA₀M hU'M hA₀Fin hU'Fin⟩
        refine ⟨A₀ ∪ U', hUIn, fun p hpF A hAIn hpEq => ?_⟩
        by_cases hEq : p = p₀
        · have hAEq : A = A₀ := (ZFSet.pair_inj.mp (hpEq.symm.trans (hEq.trans hp₀Eq))).2
          exact fun x hx => ZFSet.mem_union.mpr (Or.inl (hAEq ▸ hx))
        · exact fun x hx => ZFSet.mem_union.mpr (Or.inr
            (hU'Sub p (ZFSet.mem_sdiff.mpr ⟨hpF, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
              A hAIn hpEq hx))
    obtain ⟨U, hUIn, hUSub⟩ := hUnion
    refine ⟨ZFSet.pair s U, ZFSet.pair_mem_prod.mpr ⟨hs, hUIn⟩, fun p hpF => ?_⟩
    obtain ⟨A, hAIn, rfl⟩ := h1 p (hFC hpF)
    exact (b3HechlerPoset_le_iff hℱM hs hUIn hs hAIn).mpr
      ⟨fun _ h => h, hUSub _ hpF A hAIn rfl, fun _ h h' => (h' h).elim⟩
  · obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨C, hsC, _⟩ := hMapFunc.2 s hs
    obtain ⟨_, _, _, _, _, hp', _, h2⟩ := ZFSet.mem_sep.mp hsC
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact ⟨C, mem_ran.mpr ⟨s, hsC⟩, h2 A hA⟩

/-- Helper: extending a finite sequence `s ∈ finSeqs ω` above `n ∈ ω` dominating a finite set
`A ⊆ ω^ω`! -/
private theorem b3_hechler_extend_seq {M : Set ZFSet.{u}} [TransitiveModel M] {ℱ s A n : ZFSet.{u}}
    (hℱM : ℱ ∈ M) (hℱSub : ℱ ⊆ omegaFunsIn M) (hs : s ∈ finSeqs ZFSet.omega)
    (hA : A ∈ b3FinSubsetsIn M ℱ) (hnW : n ∈ ZFSet.omega) :
    ∃ s' ∈ finSeqs ZFSet.omega, n ∈ dom s' ∧ s ⊆ s' ∧
      ∀ m ∈ dom s', m ∉ dom s → ∀ f ∈ A, ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
        ZFSet.pair m y₁ ∈ f → ZFSet.pair m y₂ ∈ s' → y₁ ∈ y₂ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨k, hkW, hsF⟩ := mem_finSeqs.mp hs
  have hsM : s ∈ M := TransitiveModel.trans (finSeqs_mem_of_mem hW) hs
  have hDomS : dom s = k := dom_eq_of_isFunc hsF
  obtain ⟨kNat, rfl⟩ := mem_omega_iff.mp hkW
  obtain ⟨nNat, rfl⟩ := mem_omega_iff.mp hnW
  -- Helper: upper bound in `ω` strictly above `{ f(m) | f ∈ A }` for any `m ∈ ω`!
  have hBoundAt : ∀ m ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega,
      ∀ f ∈ A, ∀ y ∈ ZFSet.omega, ZFSet.pair m y ∈ f → y ∈ b := by
    intro m hmW
    obtain ⟨hAM, hAℱ, sz, e, heM, heBij⟩ := (mem_b3FinSubsetsIn hℱM).mp hA
    clear hA
    induction sz generalizing A e with
    | zero =>
      refine ⟨∅, ZFSet.omega_zero, fun f hf => ?_⟩
      obtain ⟨i, hi, _⟩ := heBij.2.2 f hf; exact (ZFSet.notMem_empty _ hi).elim
    | succ r ih =>
      obtain ⟨f₀, hf₀A, hA'M, he'M, he'Bij⟩ := isBijection_sdiff_singleton hAM heM heBij
      obtain ⟨b₁, hb₁W, hb₁Spec⟩ := ih (A := A \ {f₀}) hA'M
        (fun f hf => hAℱ (ZFSet.mem_sdiff.mp hf).1) (e := restrict e (zfNat r)) he'M he'Bij
      have hf₀Func := (mem_omegaFunsIn.mp (hℱSub (hAℱ hf₀A))).2
      obtain ⟨y₀, hmy₀, _⟩ := hf₀Func.2 m hmW
      have hy₀W : y₀ ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hf₀Func.1 hmy₀)).2
      have hb₀W : insert y₀ y₀ ∈ ZFSet.omega := by
        obtain ⟨yNat, rfl⟩ := mem_omega_iff.mp hy₀W; exact zfNat_mem_omega (yNat + 1)
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hb₁W)
          (isOrdinal_omega.mem hb₀W) with hlt | heq | hgt
      · refine ⟨insert y₀ y₀, hb₀W, fun f hfA y hyW hmy => ?_⟩
        by_cases hEq : f = f₀
        · rw [(isFunction_of_isFunc hf₀Func).2 m y y₀ (hEq ▸ hmy) hmy₀]; exact ZFSet.mem_insert _ _
        · exact (isOrdinal_omega.mem hb₀W).isTransitive _ hlt
            (hb₁Spec f (ZFSet.mem_sdiff.mpr ⟨hfA, fun h =>
              hEq (ZFSet.mem_singleton.mp h)⟩) y hyW hmy)
      · refine ⟨b₁, hb₁W, fun f hfA y hyW hmy => ?_⟩
        by_cases hEq : f = f₀
        · rw [heq,
            (isFunction_of_isFunc hf₀Func).2 m y y₀ (hEq ▸ hmy) hmy₀]; exact ZFSet.mem_insert _ _
        · exact hb₁Spec f (ZFSet.mem_sdiff.mpr ⟨hfA, fun h =>
            hEq (ZFSet.mem_singleton.mp h)⟩) y hyW hmy
      · refine ⟨b₁, hb₁W, fun f hfA y hyW hmy => ?_⟩
        by_cases hEq : f = f₀
        · rw [(isFunction_of_isFunc hf₀Func).2 m y y₀ (hEq ▸ hmy) hmy₀]
          exact (isOrdinal_omega.mem hb₁W).isTransitive _ hgt (ZFSet.mem_insert _ _)
        · exact hb₁Spec f (ZFSet.mem_sdiff.mpr ⟨hfA, fun h =>
            hEq (ZFSet.mem_singleton.mp h)⟩) y hyW hmy
  -- Extend `s` step-by-step from `kNat` to `max kNat (nNat + 1)`!
  have hStep : ∀ d : ℕ, ∃ s' ∈ finSeqs ZFSet.omega, dom s' = zfNat (kNat + d) ∧ s ⊆ s' ∧
      ∀ m ∈ dom s', m ∉ dom s → ∀ f ∈ A, ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
        ZFSet.pair m y₁ ∈ f → ZFSet.pair m y₂ ∈ s' → y₁ ∈ y₂ := by
    intro d
    induction d with
    | zero => exact ⟨s, hs, by simpa using hDomS, fun _ h => h, fun _ h h' => (h' h).elim⟩
    | succ d ih =>
      obtain ⟨s₁, hs₁, hDom1, hs1Sub, hDomProp⟩ := ih
      obtain ⟨l₁, hl₁W, hs₁F⟩ := mem_finSeqs.mp hs₁
      have hl₁Eq : l₁ = zfNat (kNat + d) := (dom_eq_of_isFunc hs₁F).symm.trans hDom1
      subst hl₁Eq
      obtain ⟨b, hbW, hbSpec⟩ := hBoundAt (zfNat (kNat + d)) (zfNat_mem_omega _)
      let s₂ := insert (ZFSet.pair (zfNat (kNat + d)) b) s₁
      have hs₂F : ZFSet.IsFunc (zfNat (kNat + d + 1)) ZFSet.omega s₂ := by
        refine ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hbW⟩)
            (fun h => let ⟨i, hi, y, hy, hE⟩ := ZFSet.mem_prod.mp (hs₁F.1 h)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi, hy⟩),
          fun i hi => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hik
        · refine ⟨b, ZFSet.mem_insert _ _, fun y' hy' => (ZFSet.mem_insert_iff.mp hy').elim
            (fun h => (ZFSet.pair_inj.mp h).2)
            (fun h => (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hs₁F.1 h)).1).elim)⟩
        · obtain ⟨y, hiy, hu⟩ := hs₁F.2 i hik
          refine ⟨y, ZFSet.mem_insert_of_mem _ hiy, fun y' hy' => (ZFSet.mem_insert_iff.mp hy').elim
            (fun h => (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp h).1 ▸ hik)).elim) (hu y')⟩
      have hs₂ : s₂ ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr ⟨zfNat (kNat + d + 1),
        zfNat_mem_omega _, hs₂F⟩
      refine ⟨s₂, hs₂, dom_eq_of_isFunc hs₂F, fun z hz => ZFSet.mem_insert_of_mem _ (hs1Sub hz),
        fun m hm2 hms f hfA y₁ hy₁ y₂ hy₂ hmy₁ hmy₂ => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hmy₂ with hEq | h1
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact hbSpec f hfA y₁ hy₁ hmy₁
      · exact hDomProp m (mem_dom.mpr ⟨y₂, h1⟩) hms f hfA y₁ hy₁ y₂ hy₂ hmy₁ h1
  obtain ⟨s', hs', hDom', hsSub, hDomProp⟩ := hStep (nNat + 1)
  refine ⟨s', hs', hDom'.symm ▸ zfNat_mem_iff.mpr (by omega), hsSub, hDomProp⟩

/-- Helper for `b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In`: build the
`≤ ℵ₁`-sized dense family `𝒟`. -/
private theorem b3_hechler_dense_family {M : Set ZFSet.{u}} [TransitiveModel M]
    {ℱ : ZFSet.{u}} (hℱM : ℱ ∈ M) (hℱInj : HasInjectionIn M ℱ (aleph1In M))
    (hℱSub : ℱ ⊆ omegaFunsIn M) :
    let poset := b3HechlerPoset M hℱM
    ∃ mapD1 mapD2 : ZFSet.{u},
      ran mapD1 ∪ ran mapD2 ∈ M ∧ HasInjectionIn M (ran mapD1 ∪ ran mapD2) (aleph1In M) ∧
      (∀ D ∈ ran mapD1 ∪ ran mapD2, poset.IsDense D) ∧
      ZFSet.IsFunc ℱ (ran mapD1) mapD1 ∧ ZFSet.IsFunc ZFSet.omega (ran mapD2) mapD2 ∧
      (∀ f D, ZFSet.pair f D ∈ mapD1 → ∀ p ∈ D,
        ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ, p = ZFSet.pair s A ∧ f ∈ A) ∧
      (∀ n E, ZFSet.pair n E ∈ mapD2 → ∀ p ∈ E,
        ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ, p = ZFSet.pair s A ∧ n ∈ dom s) := by
  let poset := b3HechlerPoset M hℱM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFℱ := b3FinSubsetsIn_mem (M := M) hℱM
  let PP := TransitiveModel.powersetIn M poset.P
  have hPPM : PP ∈ M := TransitiveModel.powersetIn_mem poset.P_mem
  let mapD1 := ZFSet.sep (fun pr => ∃ f ∈ ℱ, ∃ D ∈ PP, pr = ZFSet.pair f D ∧
      (∀ p ∈ D, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ, p = ZFSet.pair s A ∧ f ∈ A) ∧
      ∀ s ∈ finSeqs ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M ℱ, f ∈ A →
        ZFSet.pair s A ∈ D) (ZFSet.prod ℱ PP)
  have hMapD1M : mapD1 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair f D ∧
          (∀ p ∈ D, ∃ s ∈ ρ 3, ∃ A ∈ ρ 4, p = ZFSet.pair s A ∧ f ∈ A) ∧
          ∀ s ∈ ρ 3, ∀ A ∈ ρ 4, f ∈ A → ZFSet.pair s A ∈ D) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 4 0))))).and
         (PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.mem 3 0).imp
           (PureDelta0.pair_mem 1 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ℱ, PP, finSeqs ZFSet.omega,
      b3FinSubsetsIn M ℱ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hℱM hPPM)
  let mapD2 := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ E ∈ PP, pr = ZFSet.pair n E ∧
      (∀ p ∈ E, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ, p = ZFSet.pair s A ∧
        n ∈ dom s) ∧
      ∀ s ∈ finSeqs ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M ℱ, n ∈ dom s → ZFSet.pair s A ∈ E)
    (ZFSet.prod ZFSet.omega PP)
  have hMapD2M : mapD2 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ E ∈ ρ 2, ρ 0 = ZFSet.pair n E ∧
          (∀ p ∈ E, ∃ s ∈ ρ 3, ∃ A ∈ ρ 4, p = ZFSet.pair s A ∧ n ∈ dom s) ∧
          ∀ s ∈ ρ 3, ∀ A ∈ ρ 4, n ∈ dom s → ZFSet.pair s A ∈ E) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem_dom 4 1))))).and
         (PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.mem_dom 3 1).imp
           (PureDelta0.pair_mem 1 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, PP, finSeqs ZFSet.omega,
      b3FinSubsetsIn M ℱ]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW hPPM)
  let 𝒟₁ := ran mapD1; let 𝒟₂ := ran mapD2; let 𝒟 := 𝒟₁ ∪ 𝒟₂
  have h𝒟₁M : 𝒟₁ ∈ M := ran_mem hMapD1M
  have h𝒟₂M : 𝒟₂ ∈ M := ran_mem hMapD2M
  have h𝒟M : 𝒟 ∈ M := TransitiveModel.union_mem h𝒟₁M h𝒟₂M
  have hMap1F : ZFSet.IsFunc ℱ 𝒟₁ mapD1 :=
    ⟨fun z hz => by
      obtain ⟨f, hf, D, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hf, mem_ran.mpr ⟨f, hz⟩⟩,
     fun f hf => by
      let Df := ZFSet.sep (fun p => ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ,
          p = ZFSet.pair s A ∧ f ∈ A) poset.P
      have hDfM : Df ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair s A ∧ ρ 3 ∈ A) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 5 0)))
        have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, b3FinSubsetsIn M ℱ,
          f] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hFS
          · exact hFℱ
          · exact TransitiveModel.trans hℱM hf)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ])
          poset.P_mem
      have hDfIn : Df ∈ PP := (TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hDfM,
        ZFSet.sep_subset⟩
      refine ⟨Df, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hDfIn⟩, f, hf, Df, hDfIn, rfl,
        fun p hp => (ZFSet.mem_sep.mp hp).2, fun s hs A hA hfA => ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩, s, hs, A, hA, rfl, hfA⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.ext fun p => ⟨fun hp' => let ⟨s, hs, A, hA, hE, hfA⟩ := h1 p hp'
          ZFSet.mem_sep.mpr ⟨hE ▸ ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩, s, hs, A, hA, hE, hfA⟩,
        fun hp' => let ⟨_, s, hs, A, hA, hE, hfA⟩ := ZFSet.mem_sep.mp hp'; hE ▸ h2 s hs A hA hfA⟩⟩
  have hMap2F : ZFSet.IsFunc ZFSet.omega 𝒟₂ mapD2 :=
    ⟨fun z hz => by
      obtain ⟨n, hn, E, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩,
     fun n hn => by
      let En := ZFSet.sep (fun p => ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ,
          p = ZFSet.pair s A ∧ n ∈ dom s) poset.P
      have hEnM : En ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair s A ∧ ρ 3 ∈ dom s) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.mem_dom 5 1)))
        have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, b3FinSubsetsIn M ℱ,
          n] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hFS
          · exact hFℱ
          · exact TransitiveModel.trans hW hn)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ])
          poset.P_mem
      have hEnIn : En ∈ PP := (TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hEnM,
        ZFSet.sep_subset⟩
      refine ⟨En, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hEnIn⟩, n, hn, En, hEnIn, rfl,
        fun p hp => (ZFSet.mem_sep.mp hp).2, fun s hs A hA hns => ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩, s, hs, A, hA, rfl, hns⟩⟩, fun E' hE' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hE'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.ext fun p => ⟨fun hp' => let ⟨s, hs, A, hA, hE, hns⟩ := h1 p hp'
          ZFSet.mem_sep.mpr ⟨hE ▸ ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩, s, hs, A, hA, hE, hns⟩,
        fun hp' => let ⟨_, s, hs, A, hA, hE, hns⟩ := ZFSet.mem_sep.mp hp'; hE ▸ h2 s hs A hA hns⟩⟩
  have h𝒟Inj : HasInjectionIn M 𝒟 (aleph1In M) :=
    hasInjectionIn_union_aleph1 h𝒟₁M h𝒟₂M
      (hasInjectionIn_trans h𝒟₁M hℱM h1M
        (hasInjectionIn_of_hasSurjectionIn h𝒟₁M hℱM ⟨mapD1, hMapD1M, hMap1F, fun D hD =>
          let ⟨f, hfD⟩ := mem_ran.mp hD; ⟨f, (ZFSet.pair_mem_prod.mp (hMap1F.1 hfD)).1,
            hfD⟩⟩) hℱInj)
      (hasInjectionIn_trans h𝒟₂M hW h1M
        (hasInjectionIn_of_hasSurjectionIn h𝒟₂M hW ⟨mapD2, hMapD2M, hMap2F, fun E hE =>
          let ⟨n, hnE⟩ := mem_ran.mp hE; ⟨n, (ZFSet.pair_mem_prod.mp (hMap2F.1 hnE)).1, hnE⟩⟩)
        (hasInjectionIn_of_subset hW omega_subset_aleph1In))
  have h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D := fun D hD p hp => by
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    rcases ZFSet.mem_union.mp hD with hD1 | hD2
    · obtain ⟨f, hfD⟩ := mem_ran.mp hD1
      obtain ⟨_, _, hfℱ, _, _, hp', _, h2⟩ := ZFSet.mem_sep.mp hfD
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨hAM, hASub, hAFin⟩ := (mem_b3FinSubsetsIn hℱM).mp hA
      have hA' : insert f A ∈ b3FinSubsetsIn M ℱ := (mem_b3FinSubsetsIn hℱM).mpr
        ⟨TransitiveModel.insert_mem (TransitiveModel.trans hℱM hfℱ) hAM,
          fun g hg => (ZFSet.mem_insert_iff.mp hg).elim (· ▸ hfℱ) (fun h => hASub h),
          isFiniteIn_insert (TransitiveModel.trans hℱM hfℱ) hAM hAFin⟩
      exact ⟨ZFSet.pair s (insert f A), h2 s hs (insert f A) hA' (ZFSet.mem_insert _ _),
        (b3HechlerPoset_le_iff hℱM hs hA' hs hA).mpr
          ⟨fun _ h => h, fun g hg => ZFSet.mem_insert_of_mem _ hg, fun _ h h' => (h' h).elim⟩⟩
    · obtain ⟨n, hnE⟩ := mem_ran.mp hD2
      obtain ⟨_, _, hnW, _, _, hp', _, h2⟩ := ZFSet.mem_sep.mp hnE
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨s', hs', hns', hss', hDom⟩ := b3_hechler_extend_seq hℱM hℱSub hs hA hnW
      exact ⟨ZFSet.pair s' A, h2 s' hs' A hA hns',
        (b3HechlerPoset_le_iff hℱM hs' hA hs hA).mpr ⟨hss', fun _ h => h, hDom⟩⟩
  refine ⟨mapD1, mapD2, h𝒟M, h𝒟Inj, h𝒟Dense, hMap1F, hMap2F, ?_, ?_⟩
  · intro f D hfD p hpD
    obtain ⟨_, _, _, _, _, hp', h1Df, _⟩ := ZFSet.mem_sep.mp hfD
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact h1Df p hpD
  · intro n E hnE p hpE
    obtain ⟨_, _, _, _, _, hp'', h1En, _⟩ := ZFSet.mem_sep.mp hnE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp''
    exact h1En p hpE

/-- `b3MAaleph1SigmaCentred` implies `¬ BoundingNumberEqAleph1In` (via `σ`-centred Hechler forcing).
-/
theorem b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In
    {M : Set ZFSet.{u}} [TransitiveModel M] (hMA : b3MAaleph1SigmaCentred M) :
    ¬ BoundingNumberEqAleph1In M := by
  rintro ⟨ℱ, hℱM, hℱInj, hℱSub, hℱUnb⟩
  let poset := b3HechlerPoset M hℱM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFℱ := b3FinSubsetsIn_mem (M := M) hℱM
  have hSC : IsSigmaCentredIn M poset := b3HechlerPoset_isSigmaCentred hℱM
  have hPInj : HasInjectionIn M poset.P (aleph1In M) :=
    hasInjectionIn_trans poset.P_mem (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hFS hFℱ h1M h1M
        (hasInjectionIn_trans hFS hW h1M
          (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFS)
          (hasInjectionIn_of_subset hW omega_subset_aleph1In))
        (b3_hasInjectionIn_finSubsetsIn hℱM h1M isCardinalIn_aleph1In omega_subset_aleph1In hℱInj))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In)
  -- Build dense family `𝒟 = 𝒟₁ ∪ 𝒟₂` (`D_f` for `f ∈ ℱ`, `E_n` for `n ∈ ω`) inside `𝒫^M(poset.P)`!
  obtain ⟨mapD1, mapD2, h𝒟M, h𝒟Inj, h𝒟Dense, hMap1F, hMap2F, hD1Spec, hD2Spec⟩ :=
    b3_hechler_dense_family hℱM hℱInj hℱSub
  let 𝒟 := ran mapD1 ∪ ran mapD2
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ := hMA poset hSC hPInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  let g := ZFSet.sep (fun pr => ∃ p ∈ H, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ,
      p = ZFSet.pair s A ∧ pr ∈ s) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ s ∈ ρ 2, ∃ A ∈ ρ 3, p = ZFSet.pair s A ∧ ρ 0 ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 3 1))))
    have hD1 := hRaw.toDefinable1 (M := M) [H, finSeqs ZFSet.omega, b3FinSubsetsIn M ℱ] (fun z hz =>
      by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW hW)
  have hgFunc : ZFSet.IsFunc ZFSet.omega ZFSet.omega g := by
    refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
    obtain ⟨En, hnEn, _⟩ := hMap2F.2 n hnW
    obtain ⟨p, hpH, hpE⟩ := hHMeet En (ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨n, hnEn⟩)))
    obtain ⟨s, hs, A, hA, rfl, hns⟩ := hD2Spec n En hnEn p hpE
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hs
    have hny := pair_apply_mem (isFunction_of_isFunc hsF) hns
    have hyW : apply s n ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hsF.1 hny)).2
    refine ⟨apply s n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hyW⟩,
      ZFSet.pair s A, hpH, s, hs, A, hA, rfl, hny⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, hp'H, s', hs', A', hA', rfl, hny'⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨p₂, hp₂H, hp₂1, hp₂2⟩ := hHDir _ hpH _ hp'H
    obtain ⟨s₂, hs₂, A₂, hA₂, rfl⟩ := ZFSet.mem_prod.mp (hHSub hp₂H)
    have hle1 := (b3HechlerPoset_le_iff hℱM hs₂ hA₂ hs hA).mp hp₂1
    have hle2 := (b3HechlerPoset_le_iff hℱM hs₂ hA₂ hs' hA').mp hp₂2
    obtain ⟨_, _, hs₂F⟩ := mem_finSeqs.mp hs₂
    exact (isFunction_of_isFunc hs₂F).2 n y' (apply s n) (hle2.1 hny') (hle1.1 hny)
  obtain ⟨f, hfℱ, hNotDom⟩ := hℱUnb g (mem_omegaFunsIn.mpr ⟨hgM, hgFunc⟩)
  apply hNotDom
  obtain ⟨Df, hfDf, _⟩ := hMap1F.2 f hfℱ
  obtain ⟨p₀, hp₀H, hp₀D⟩ := hHMeet Df (ZFSet.mem_union.mpr (Or.inl (mem_ran.mpr ⟨f, hfDf⟩)))
  obtain ⟨s₀, hs₀, A₀, hA₀, rfl, hfA₀⟩ := hD1Spec f Df hfDf p₀ hp₀D
  obtain ⟨N, hNW, hs₀F⟩ := mem_finSeqs.mp hs₀
  refine ⟨N, hNW, fun n hnW hNn => ?_⟩
  obtain ⟨En, hnEn, _⟩ := hMap2F.2 n hnW
  obtain ⟨p₁, hp₁H, hp₁E⟩ := hHMeet En (ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨n, hnEn⟩)))
  obtain ⟨s₁, hs₁, A₁, hA₁, rfl, hns₁⟩ := hD2Spec n En hnEn p₁ hp₁E
  obtain ⟨p₂, hp₂H, hp₂₀, hp₂₁⟩ := hHDir _ hp₀H _ hp₁H
  obtain ⟨s₂, hs₂, A₂, hA₂, rfl⟩ := ZFSet.mem_prod.mp (hHSub hp₂H)
  have hle₀ := (b3HechlerPoset_le_iff hℱM hs₂ hA₂ hs₀ hA₀).mp hp₂₀
  have hle₁ := (b3HechlerPoset_le_iff hℱM hs₂ hA₂ hs₁ hA₁).mp hp₂₁
  have hns₂ : n ∈ dom s₂ := let ⟨y, hy⟩ := mem_dom.mp hns₁; mem_dom.mpr ⟨y, hle₁.1 hy⟩
  have hnNot : n ∉ dom s₀ := fun h => ZFSet.mem_irrefl n (hNn ((dom_eq_of_isFunc hs₀F) ▸ h))
  obtain ⟨_, _, hs₂F⟩ := mem_finSeqs.mp hs₂
  have hs₂n := pair_apply_mem (isFunction_of_isFunc hs₂F) hns₂
  have hfFunc := (mem_omegaFunsIn.mp (hℱSub hfℱ)).2
  have hfn := pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hnW)
  have hgnEq : apply g n = apply s₂ n := apply_eq_of_mem (isFunction_of_isFunc hgFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, (ZFSet.pair_mem_prod.mp (hs₂F.1 hs₂n)).2⟩,
      ZFSet.pair s₂ A₂, hp₂H, s₂, hs₂, A₂, hA₂, rfl, hs₂n⟩)
  rw [hgnEq]
  exact (isOrdinal_omega.mem (ZFSet.pair_mem_prod.mp (hs₂F.1 hs₂n)).2).isTransitive _
    (hle₀.2.2 n hns₂ hnNot f hfA₀ (apply f n) (ZFSet.pair_mem_prod.mp (hfFunc.1 hfn)).2
      (apply s₂ n) (ZFSet.pair_mem_prod.mp (hs₂F.1 hs₂n)).2 hfn hs₂n)

/-- Martin's axiom for `σ`-centred posets of size `ℵ₁` refutes `CH`. -/
theorem m6b_ma_aleph1_sigmaCentred_implies_not_chIn
    {M : Set ZFSet.{u}} [TransitiveModel M] (hMA : b3MAaleph1SigmaCentred M) :
    ¬ CHIn M :=
  fun hCH => b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMA
    (chIn_implies_boundingNumberEqAleph1In hCH)

end TopologyByExample.Forcing
