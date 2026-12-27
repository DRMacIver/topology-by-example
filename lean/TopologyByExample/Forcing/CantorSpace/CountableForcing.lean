/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.Random.Bounding
public import TopologyByExample.Forcing.Random.BoundingTree
public import TopologyByExample.Forcing.Random.ChainCondition
public import TopologyByExample.Forcing.Random.Counting
public import TopologyByExample.Forcing.Random.Definable
public import TopologyByExample.Forcing.Random.Exhaustion
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.Merge
public import TopologyByExample.Forcing.Random.Model
public import TopologyByExample.Forcing.Random.Poset
public import TopologyByExample.Forcing.Random.Pullback
public import TopologyByExample.Forcing.Random.Reals
public import TopologyByExample.Forcing.Random.Supports
public import TopologyByExample.Forcing.Random.TreeMeasure

/-!
# The poset of finite binary sequences

Suppose that for every countable poset and every family of `ℵ₁` dense sets some filter meets all of
them. Then `cov(ℳ)` is larger than `ℵ₁`; the proof uses the poset of finite binary sequences. In
particular this follows from Martin's axiom for `ℵ₁` dense sets.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section ZFCImplications

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Single-Cohen-real forcing poset `(2^{<ω}, ⊇, ∅)` inside `M`. -/
def cohenOnePoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := rndBinSeqs.{u}
  le := ZFSet.sep (fun pr => ∃ t ∈ rndBinSeqs.{u}, ∃ s ∈ rndBinSeqs.{u},
      pr = ZFSet.pair t s ∧ s ⊆ t) (ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u})
  one := ∅
  P_mem := rndBinSeqs_mem
  le_mem := by
    have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ s ∈ ρ 1, ρ 0 = ZFSet.pair t s ∧ s ⊆ t) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and (PureDelta0.subset 0 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [rndBinSeqs.{u}] (by simp [hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hB hB)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
    fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  le_subset := ZFSet.sep_subset
  le_refl := fun s hs => ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hs⟩, s, hs, s, hs, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, p', hp', q', hq', hEq1, hqp⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨_, q'', _, r', hr', hEq2, hrq⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun z hz => hqp (hrq hz)⟩
  le_one := fun s hs => by
    have h0B : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} :=
      mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, h0B⟩,
      s, hs, ∅, h0B, rfl, fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem cohenOnePoset_le_iff {t s : ZFSet.{u}} :
    (cohenOnePoset M).Le t s ↔ t ∈ rndBinSeqs.{u} ∧ s ∈ rndBinSeqs.{u} ∧ s ⊆ t := by
  unfold ForcingPoset.Le cohenOnePoset
  dsimp only
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, t', ht', s', hs', hEq, hst⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨ht', hs', hst⟩
  · rintro ⟨ht, hs, hst⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hs⟩, t, ht, s, hs, rfl, hst⟩

/-- Meeting ℵ₁ dense sets just for countable forcing posets suffices for cov(ℳ) > ℵ₁.
Use the poset of finite binary strings and meet one dense set per tree and length. -/
theorem not_meagreCoveringEqAleph1In_of_countable_forcing
    (hMA : ∀ (P : ForcingPoset M), IsCountableIn M P.P →
      ∀ D ∈ M, HasInjectionIn M D (aleph1In M) → (∀ d ∈ D, P.IsDense d) →
        ∃ H ∈ M, H ⊆ P.P ∧ P.one ∈ H ∧
          (∀ p ∈ H, ∀ q ∈ P.P, P.Le p q → q ∈ H) ∧
          (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, P.Le r p ∧ P.Le r q) ∧
          (∀ d ∈ D, ∃ p ∈ H, p ∈ d)) :
    ¬ MeagreCoveringEqAleph1In M := by
  intro hCov
  obtain ⟨ℱ, hℱM, hℱInj, hℱNwd, hℱCov⟩ := hCov
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  let P1 := cohenOnePoset M
  have hP1Cnt : IsCountableIn M P1.P := isCountableIn_rndBinSeqs
  -- Dense sets: `D_T = {s | s ∉ T}` for `T ∈ ℱ`, and `E_n = {s | n ∈ dom s}`.
  let hPowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowBM : hPowB ∈ M := TransitiveModel.powersetIn_mem hB
  let 𝒟₀ := ZFSet.sep (fun D => ∃ T ∈ ℱ,
      (∀ s ∈ D, s ∉ T) ∧ (∀ s ∈ rndBinSeqs.{u}, s ∉ T → s ∈ D)) hPowB
  let 𝒟₁ := ZFSet.sep (fun D => ∃ n ∈ ZFSet.omega.{u},
      (∀ s ∈ D, n ∈ dom s) ∧ (∀ s ∈ rndBinSeqs.{u}, n ∈ dom s → s ∈ D)) hPowB
  have h𝒟₀M : 𝒟₀ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ T ∈ ρ 1, (∀ s ∈ ρ 0, s ∉ T) ∧ (∀ s ∈ ρ 2, s ∉ T → s ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem 0 1).not).and
        (PureDelta0.ball 3 ((PureDelta0.mem 0 1).not.imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ℱ, rndBinSeqs.{u}] (by simp [hℱM, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hPowBM
  have h𝒟₁M : 𝒟₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, (∀ s ∈ ρ 0, n ∈ dom s) ∧ (∀ s ∈ ρ 2, n ∈ dom s → s ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 1 0)).and
        (PureDelta0.ball 3 ((PureDelta0.mem_dom 1 0).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, rndBinSeqs.{u}] (by simp [hW, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hPowBM
  have hMem𝒟₀ : ∀ D, D ∈ 𝒟₀ ↔ ∃ T ∈ ℱ, D = ZFSet.sep (fun s => s ∉ T) rndBinSeqs.{u} := by
    intro D; constructor
    · intro hD
      obtain ⟨hDPow, T, hTℱ, h1, h2⟩ := ZFSet.mem_sep.mp hD
      have hDSub := ((TransitiveModel.mem_powersetIn hB).mp hDPow).2
      exact ⟨T, hTℱ, ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hDSub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩⟩
    · rintro ⟨T, hTℱ, rfl⟩
      have hTM := TransitiveModel.trans hℱM hTℱ
      have hSepM : ZFSet.sep (fun s => s ∉ T) rndBinSeqs.{u} ∈ M := by
        have hD1 := (PureDelta0.mem 0 1).not.toDefinable1 (M := M) [T] (by simp [hTM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hB
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hB).mpr ⟨hSepM, ZFSet.sep_subset⟩,
        T, hTℱ, fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩
  have hMem𝒟₁ : ∀ D, D ∈ 𝒟₁ ↔
      ∃ n ∈ ZFSet.omega.{u}, D = ZFSet.sep (fun s => n ∈ dom s) rndBinSeqs.{u} := by
    intro D; constructor
    · intro hD
      obtain ⟨hDPow, n, hnW, h1, h2⟩ := ZFSet.mem_sep.mp hD
      have hDSub := ((TransitiveModel.mem_powersetIn hB).mp hDPow).2
      exact ⟨n, hnW, ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hDSub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩⟩
    · rintro ⟨n, hnW, rfl⟩
      have hnM := TransitiveModel.trans hW hnW
      have hSepM : ZFSet.sep (fun s => n ∈ dom s) rndBinSeqs.{u} ∈ M := by
        have hD1 := (PureDelta0.mem_dom 1 0).toDefinable1 (M := M) [n] (by simp [hnM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hB
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hB).mpr ⟨hSepM, ZFSet.sep_subset⟩,
        n, hnW, fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩
  have h𝒟₀Inj : HasInjectionIn M 𝒟₀ (aleph1In M) := by
    let sur := ZFSet.sep (fun pr => ∃ T ∈ ℱ, ∃ D ∈ 𝒟₀, pr = ZFSet.pair T D ∧
        (∀ s ∈ D, s ∉ T) ∧ (∀ s ∈ rndBinSeqs.{u}, s ∉ T → s ∈ D)) (ZFSet.prod ℱ 𝒟₀)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ T ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair T D ∧
            (∀ s ∈ D, s ∉ T) ∧ (∀ s ∈ ρ 3, s ∉ T → s ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.mem 0 2).not).and
           (PureDelta0.ball 5 ((PureDelta0.mem 0 2).not.imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ℱ, 𝒟₀, rndBinSeqs.{u}] (by simp [hℱM, h𝒟₀M, hB])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hℱM h𝒟₀M)
    refine hasInjectionIn_trans h𝒟₀M hℱM hω1M (hasInjectionIn_of_hasSurjectionIn h𝒟₀M hℱM
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun T hTℱ => ?_⟩, fun D hD => ?_⟩) hℱInj
    · refine ⟨ZFSet.sep (fun s => s ∉ T) rndBinSeqs.{u}, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hTℱ, (hMem𝒟₀ _).mpr ⟨T, hTℱ, rfl⟩⟩, T, hTℱ, _, (hMem𝒟₀ _).mpr ⟨T, hTℱ, rfl⟩, rfl,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩,
        fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'0, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hD'Sub := ((TransitiveModel.mem_powersetIn hB).mp (ZFSet.mem_sep.mp hD'0).1).2
      exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hD'Sub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
    · obtain ⟨T, hTℱ, rfl⟩ := (hMem𝒟₀ D).mp hD
      exact ⟨T, hTℱ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hTℱ, hD⟩, T, hTℱ, _, hD, rfl,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩⟩
  have h𝒟₁Inj : HasInjectionIn M 𝒟₁ (aleph1In M) := by
    let sur := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ D ∈ 𝒟₁, pr = ZFSet.pair n D ∧
        (∀ s ∈ D, n ∈ dom s) ∧ (∀ s ∈ rndBinSeqs.{u}, n ∈ dom s → s ∈ D))
      (ZFSet.prod ZFSet.omega.{u} 𝒟₁)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair n D ∧
            (∀ s ∈ D, n ∈ dom s) ∧ (∀ s ∈ ρ 3, n ∈ dom s → s ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.mem_dom 2 0)).and
           (PureDelta0.ball 5 ((PureDelta0.mem_dom 2 0).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, 𝒟₁, rndBinSeqs.{u}]
        (by simp [hW, h𝒟₁M, hB])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hW h𝒟₁M)
    exact hasInjectionIn_trans h𝒟₁M hW hω1M (hasInjectionIn_of_hasSurjectionIn h𝒟₁M hW
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun n hnW => by
        refine ⟨ZFSet.sep (fun s => n ∈ dom s) rndBinSeqs.{u}, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, (hMem𝒟₁ _).mpr ⟨n, hnW, rfl⟩⟩, n, hnW, _,
            (hMem𝒟₁ _).mpr ⟨n, hnW, rfl⟩, rfl,
            fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩,
          fun D' hD' => ?_⟩
        obtain ⟨_, _, _, _, hD'1, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        have hD'Sub := ((TransitiveModel.mem_powersetIn hB).mp (ZFSet.mem_sep.mp hD'1).1).2
        exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hD'Sub hs, h1 s hs⟩,
          fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩⟩,
      fun D hD => by
        obtain ⟨n, hnW, rfl⟩ := (hMem𝒟₁ D).mp hD
        exact ⟨n, hnW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hD⟩, n, hnW, _, hD, rfl,
          fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩⟩⟩)
      (hasInjectionIn_of_subset hW omega_subset_aleph1In)
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ := hMA P1 hP1Cnt (𝒟₀ ∪ 𝒟₁)
    (TransitiveModel.union_mem h𝒟₀M h𝒟₁M) (hasInjectionIn_union_aleph1 h𝒟₀M h𝒟₁M h𝒟₀Inj h𝒟₁Inj)
    (fun D hD => by
      rcases ZFSet.mem_union.mp hD with h0 | h1
      · obtain ⟨T, hTℱ, rfl⟩ := (hMem𝒟₀ D).mp h0
        intro s hsB
        have hsB' : s ∈ rndBinSeqs.{u} := hsB
        obtain ⟨t, htB, hst, htnot⟩ := (hℱNwd T hTℱ).2 s hsB'
        exact ⟨t, ZFSet.mem_sep.mpr ⟨htB, htnot⟩, cohenOnePoset_le_iff.mpr ⟨htB, hsB', hst⟩⟩
      · obtain ⟨n, hnW, rfl⟩ := (hMem𝒟₁ D).mp h1
        obtain ⟨nN, rfl⟩ := mem_omega_iff.mp hnW
        intro s hsB
        have hsB' : s ∈ rndBinSeqs.{u} := hsB
        obtain ⟨t, htB, hst, hLt, _⟩ := extend_const_mem_rndBinSeqs hsB' zero_mem_two (nN + 1)
        exact ⟨t, ZFSet.mem_sep.mpr ⟨htB, hLt (zfNat_mem_iff.mpr (Nat.lt_succ_self nN))⟩,
          cohenOnePoset_le_iff.mpr ⟨htB, hsB', hst⟩⟩)
  let x := ZFSet.sUnion H
  have hxM : x ∈ M := TransitiveModel.sUnion_mem hHM
  have hxF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x := by
    refine ⟨fun pr hpr => ?_, fun n hnW => ?_⟩
    · obtain ⟨s, hsH, hprs⟩ := ZFSet.mem_sUnion.mp hpr
      have hsB : s ∈ rndBinSeqs.{u} := hHSub hsH
      obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsB
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hprs)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hmW ha, hb⟩
    · obtain ⟨s, hsH, hsD⟩ := hHMeet _ (ZFSet.mem_union.mpr (Or.inr ((hMem𝒟₁ _).mpr ⟨n, hnW, rfl⟩)))
      obtain ⟨b, hnb⟩ := mem_dom.mp (ZFSet.mem_sep.mp hsD).2
      refine ⟨b, ZFSet.mem_sUnion.mpr ⟨s, hsH, hnb⟩, fun b' hb' => ?_⟩
      obtain ⟨s', hs'H, hnb'⟩ := ZFSet.mem_sUnion.mp hb'
      obtain ⟨r, hrH, hrs, hrs'⟩ := hHDir s hsH s' hs'H
      have hsr : s ⊆ r := (cohenOnePoset_le_iff.mp hrs).2.2
      have hs'r : s' ⊆ r := (cohenOnePoset_le_iff.mp hrs').2.2
      have hrB : r ∈ rndBinSeqs.{u} := hHSub hrH
      obtain ⟨_, _, hrF⟩ := mem_finSeqs.mp hrB
      exact (isFunction_of_isFunc hrF).2 n b' b (hs'r hnb') (hsr hnb)
  obtain ⟨T, hTℱ, hxT⟩ := hℱCov x (mem_cantorRealsIn.mpr ⟨hxM, hxF⟩)
  obtain ⟨s, hsH, hsD⟩ := hHMeet _ (ZFSet.mem_union.mpr (Or.inl ((hMem𝒟₀ _).mpr ⟨T, hTℱ, rfl⟩)))
  exact (ZFSet.mem_sep.mp hsD).2 (hxT s (hHSub hsH) fun z hz => ZFSet.mem_sUnion.mpr ⟨s, hsH, hz⟩)

/-- Martin's axiom at ℵ₁ implies cov(ℳ) > ℵ₁ internally. -/
theorem martinAxiomAleph1In_implies_not_meagreCoveringEqAleph1In
    (hMA : MartinAxiomAleph1In M) : ¬ MeagreCoveringEqAleph1In M := by
  apply not_meagreCoveringEqAleph1In_of_countable_forcing
  intro P hP
  have hw : ZFSet.omega ∈ M := TransitiveModel.omega_mem
  exact hMA P (fun _ ha h ↦
    hasInjectionIn_trans ha P.P_mem hw (hasInjectionIn_of_subset ha h.1) hP)
    (hasInjectionIn_trans P.P_mem hw aleph1In_mem hP
      (hasInjectionIn_of_subset hw omega_subset_aleph1In))

end ZFCImplications

end TopologyByExample.Forcing
