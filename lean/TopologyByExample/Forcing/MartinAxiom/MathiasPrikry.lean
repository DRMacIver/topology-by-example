/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Cohen.Support
public import TopologyByExample.Forcing.Combinatorics.TowerOfCH
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.Hechler
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.MartinAxiom.Towers
public import TopologyByExample.Forcing.MartinAxiom.Unions

/-!
# Pseudointersections from Martin's axiom

The Mathias–Prikry poset of a family of sets is `σ`-centred, and its generic set is almost
contained in each member of the family. So Martin's axiom for `σ`-centred posets implies `𝔭 = 𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The Mathias–Prikry forcing poset `M(ℱ)` for a family `ℱ ∈ M` of subsets of `ω`. -/
def mathiasPrikryPoset (M : Set ZFSet.{u}) [TransitiveModel M]
    (ℱ : ZFSet.{u}) (hℱM : ℱ ∈ M) : ForcingPoset M :=
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let FinW := finSubsetsIn M ZFSet.omega
  let FinF := finSubsetsIn M ℱ
  have hFinWM : FinW ∈ M := finSubsetsIn_mem hW
  have hFinFM : FinF ∈ M := finSubsetsIn_mem hℱM
  let Pset := ZFSet.prod FinW FinF
  have hPM : Pset ∈ M := TransitiveModel.prod_mem hFinWM hFinFM
  have h0FW : (∅ : ZFSet.{u}) ∈ FinW := (mem_finSubsetsIn hW).mpr
    ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
  have h0FF : (∅ : ZFSet.{u}) ∈ FinF := (mem_finSubsetsIn hℱM).mpr
    ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
  let leSet := ZFSet.sep (fun pr => ∃ s₁ ∈ FinW, ∃ F₁ ∈ FinF, ∃ s₂ ∈ FinW, ∃ F₂ ∈ FinF,
      pr = ZFSet.pair (ZFSet.pair s₁ F₁) (ZFSet.pair s₂ F₂) ∧
      s₂ ⊆ s₁ ∧ F₂ ⊆ F₁ ∧ ∀ n ∈ s₁, n ∉ s₂ → ∀ X ∈ F₂, n ∈ X) (ZFSet.prod Pset Pset)
  have hLeM : leSet ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p q, ρ 0 = ZFSet.pair p q ∧ p ∈ ρ 3 ∧ q ∈ ρ 3 ∧
          ∃ s₁ ∈ ρ 1, ∃ F₁ ∈ ρ 2, p = ZFSet.pair s₁ F₁ ∧
          ∃ s₂ ∈ ρ 1, ∃ F₂ ∈ ρ 2, q = ZFSet.pair s₂ F₂ ∧
          s₂ ⊆ s₁ ∧ F₂ ⊆ F₁ ∧ ∀ n ∈ s₁, n ∉ s₂ → ∀ X ∈ F₂, n ∈ X) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 5).and ((PureDelta0.mem 0 5).and
        (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 4).and
            ((PureDelta0.subset 1 3).and ((PureDelta0.subset 0 2).and
              (PureDelta0.ball 3 ((PureDelta0.mem 0 2).not.imp
                (PureDelta0.ball 1 (PureDelta0.mem 1 0))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [FinW, FinF, Pset] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    have hEq : leSet = ZFSet.sep (fun pr => ∃ p q, pr = ZFSet.pair p q ∧
        p ∈ Pset ∧ q ∈ Pset ∧
        ∃ s₁ ∈ FinW, ∃ F₁ ∈ FinF, p = ZFSet.pair s₁ F₁ ∧
        ∃ s₂ ∈ FinW, ∃ F₂ ∈ FinF, q = ZFSet.pair s₂ F₂ ∧
        s₂ ⊆ s₁ ∧ F₂ ⊆ F₁ ∧ ∀ n ∈ s₁, n ∉ s₂ → ∀ X ∈ F₂, n ∈ X)
        (ZFSet.prod Pset Pset) := by
      ext pr; simp only [leSet, ZFSet.mem_sep]; refine and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨s₁, hs₁, F₁, hF₁, s₂, hs₂, F₂, hF₂, rfl, h1, h2, h3⟩
        exact ⟨ZFSet.pair s₁ F₁, ZFSet.pair s₂ F₂, rfl,
          ZFSet.pair_mem_prod.mpr ⟨hs₁, hF₁⟩, ZFSet.pair_mem_prod.mpr ⟨hs₂, hF₂⟩,
          s₁, hs₁, F₁, hF₁, rfl, s₂, hs₂, F₂, hF₂, rfl, h1, h2, h3⟩
      · rintro ⟨_, _, rfl, _, _, s₁, hs₁, F₁, hF₁, rfl, s₂, hs₂, F₂, hF₂, rfl, h1, h2, h3⟩
        exact ⟨s₁, hs₁, F₁, hF₁, s₂, hs₂, F₂, hF₂, rfl, h1, h2, h3⟩
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hPM hPM)
  { P := Pset
    le := leSet
    one := ZFSet.pair ∅ ∅
    P_mem := hPM
    le_mem := hLeM
    one_mem := TransitiveModel.pair_mem
      (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
    one_mem_P := ZFSet.pair_mem_prod.mpr ⟨h0FW, h0FF⟩
    le_subset := ZFSet.sep_subset
    le_refl := fun p hp => by
      obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩,
        s, hs, F, hF, s, hs, F, hF, rfl, fun _ h => h, fun _ h => h,
        fun _ h hno => (hno h).elim⟩
    le_trans := fun p q r hpq hqr => by
      obtain ⟨_, s₁, hs₁, F₁, hF₁, s₂, hs₂, F₂, hF₂, h1, hs21, hF21, hOut1⟩ :=
        ZFSet.mem_sep.mp hpq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨_, s₂', _, F₂', _, s₃, hs₃, F₃, hF₃, h2, hs32, hF32, hOut2⟩ :=
        ZFSet.mem_sep.mp hqr
      obtain ⟨h2a, rfl⟩ := ZFSet.pair_inj.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2a
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs₁, hF₁⟩, ZFSet.pair_mem_prod.mpr ⟨hs₃, hF₃⟩⟩,
        s₁, hs₁, F₁, hF₁, s₃, hs₃, F₃, hF₃, rfl, fun _ h => hs21 (hs32 h),
        fun _ h => hF21 (hF32 h), fun n hn1 hn3 X hX3 => ?_⟩
      by_cases hn2 : n ∈ s₂
      · exact hOut2 n hn2 hn3 X hX3
      · exact hOut1 n hn1 hn2 X (hF32 hX3)
    le_one := fun p hp => by
      obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨h0FW, h0FF⟩⟩,
        s, hs, F, hF, ∅, h0FW, ∅, h0FF, rfl, ZFSet.empty_subset _, ZFSet.empty_subset _,
        fun _ _ _ X hX => (ZFSet.notMem_empty X hX).elim⟩ }

theorem mathiasPrikryPoset_le_iff {ℱ : ZFSet.{u}} (hℱM : ℱ ∈ M)
    (s₁ F₁ s₂ F₂ : ZFSet.{u}) :
    (mathiasPrikryPoset M ℱ hℱM).Le (ZFSet.pair s₁ F₁) (ZFSet.pair s₂ F₂) ↔
      s₁ ∈ finSubsetsIn M ZFSet.omega ∧ F₁ ∈ finSubsetsIn M ℱ ∧
      s₂ ∈ finSubsetsIn M ZFSet.omega ∧ F₂ ∈ finSubsetsIn M ℱ ∧
      s₂ ⊆ s₁ ∧ F₂ ⊆ F₁ ∧ ∀ n ∈ s₁, n ∉ s₂ → ∀ X ∈ F₂, n ∈ X := by
  change ZFSet.pair (ZFSet.pair s₁ F₁) (ZFSet.pair s₂ F₂) ∈
    (mathiasPrikryPoset M ℱ hℱM).le ↔ _
  simp only [mathiasPrikryPoset, ZFSet.mem_sep, ZFSet.pair_mem_prod]; constructor
  · rintro ⟨⟨⟨hs₁, hF₁⟩, ⟨hs₂, hF₂⟩⟩, s₁', _, F₁', _, s₂', _, F₂', _, hp, h1, h2, h3⟩
    obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact ⟨hs₁, hF₁, hs₂, hF₂, h1, h2, h3⟩
  · rintro ⟨hs₁, hF₁, hs₂, hF₂, h1, h2, h3⟩
    exact ⟨⟨⟨hs₁, hF₁⟩, ⟨hs₂, hF₂⟩⟩, s₁, hs₁, F₁, hF₁, s₂, hs₂, F₂, hF₂, rfl, h1, h2, h3⟩

/-- The poset `mathiasPrikryPoset M ℱ hℱM` is `σ`-centred: for each finite `s ⊆ ω` the conditions
`(s, F)` form a centred set. -/
theorem mathiasPrikryPoset_isSigmaCentred {ℱ : ZFSet.{u}} (hℱM : ℱ ∈ M) :
    IsSigmaCentredIn M (mathiasPrikryPoset M ℱ hℱM) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let poset := mathiasPrikryPoset M ℱ hℱM
  let FinW := finSubsetsIn M ZFSet.omega
  let FinF := finSubsetsIn M ℱ
  have hFinWM : FinW ∈ M := finSubsetsIn_mem hW
  have hFinFM : FinF ∈ M := finSubsetsIn_mem hℱM
  let Pset := poset.P
  have hPM : Pset ∈ M := poset.P_mem
  let Φ := ZFSet.sep (fun pr => ∃ s ∈ FinW, ∃ C ∈ TransitiveModel.powersetIn M Pset,
      pr = ZFSet.pair s C ∧ (∀ p ∈ C, ∃ F ∈ FinF, p = ZFSet.pair s F) ∧
      ∀ F ∈ FinF, ZFSet.pair s F ∈ C) (ZFSet.prod FinW (TransitiveModel.powersetIn M Pset))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ C ∈ ρ 2, ρ 0 = ZFSet.pair s C ∧
          (∀ p ∈ C, ∃ F ∈ ρ 3, p = ZFSet.pair s F) ∧ ∀ F ∈ ρ 3, ZFSet.pair s F ∈ C) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.isPair 3 0 1))).and
         (PureDelta0.ball 5 (PureDelta0.pair_mem 2 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [FinW, TransitiveModel.powersetIn M Pset, FinF]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hFinWM
        · exact TransitiveModel.powersetIn_mem hPM
        · exact hFinFM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFinWM (TransitiveModel.powersetIn_mem hPM))
  have hΦFunc : ZFSet.IsFunc FinW (ran Φ) Φ := by
    refine ⟨fun pr hpr => by
        obtain ⟨s, hs, C, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, hpr⟩⟩,
      fun s hs => ?_⟩
    let Cs := ZFSet.prod {s} FinF
    have hCsM : Cs ∈ M := TransitiveModel.prod_mem
      (TransitiveModel.singleton_mem (hTrans hFinWM hs)) hFinFM
    have hCsSub : Cs ⊆ Pset := fun p hp => by
      obtain ⟨s', hs', F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_singleton.mp hs') ▸ hs, hF⟩
    have hCsP : Cs ∈ TransitiveModel.powersetIn M Pset :=
      (TransitiveModel.mem_powersetIn hPM).mpr ⟨hCsM, hCsSub⟩
    refine ⟨Cs, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hCsP⟩, s, hs, Cs, hCsP, rfl,
      fun p hp => let ⟨s', hs', F, hF, hE⟩ := ZFSet.mem_prod.mp hp
        ⟨F, hF, (ZFSet.mem_singleton.mp hs') ▸ hE⟩,
      fun F hF => ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hF⟩⟩,
      fun C' hC' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hC'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    ext p; constructor
    · intro hp; obtain ⟨F, hF, rfl⟩ := h1 p hp
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hF⟩
    · intro hp; obtain ⟨s', hs', F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      rw [ZFSet.mem_singleton.mp hs']; exact h2 F hF
  have h𝒞Cnt : IsCountableIn M (ran Φ) :=
    isCountableIn_of_hasInjectionIn (ran_mem hΦM) hFinWM
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hΦM) hFinWM ⟨Φ, hΦM, hΦFunc, fun C hC =>
        let ⟨s, hsC⟩ := mem_ran.mp hC
        ⟨s, (ZFSet.pair_mem_prod.mp (hΦFunc.1 hsC)).1, hsC⟩⟩)
      isCountableIn_finSubsetsIn_omega
  refine ⟨ran Φ, ran_mem hΦM, h𝒞Cnt, fun C hC => ?_, fun p hp => ?_⟩
  · obtain ⟨s, hsC⟩ := mem_ran.mp hC
    obtain ⟨_, _, hsFW, _, hCP, hpq, h1, _⟩ := ZFSet.mem_sep.mp hsC
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    refine ⟨((TransitiveModel.mem_powersetIn hPM).mp hCP).2, fun E hEM hEC hEFin => ?_⟩
    let Fcol := ran E
    have hFcolM : Fcol ∈ M := ran_mem hEM
    have hFcolSub : Fcol ⊆ FinF := fun F hF => by
      obtain ⟨s', hs'F⟩ := mem_ran.mp hF
      obtain ⟨F', hF', hEq⟩ := h1 _ (hEC hs'F)
      exact (ZFSet.pair_inj.mp hEq).2 ▸ hF'
    have hFcolFin : IsFiniteIn M Fcol := by
      obtain ⟨n, f, hfM, hfBij⟩ := hEFin
      let g := ZFSet.sep (fun pr => ∃ i ∈ zfNat n, ∃ F ∈ Fcol, pr = ZFSet.pair i F ∧
          ∃ p ∈ E, ZFSet.pair i p ∈ f ∧ p = ZFSet.pair s F) (ZFSet.prod (zfNat n) Fcol)
      have hnM : zfNat.{u} n ∈ M := hTrans hW (zfNat_mem_omega n)
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ i ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair i F ∧
              ∃ p ∈ ρ 3, ZFSet.pair i p ∈ ρ 4 ∧ p = ZFSet.pair (ρ 5) F) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.isPair 8 1 0)))))
        have hD1 := hRaw.toDefinable1 (M := M) [zfNat n, Fcol, E, f, s] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hnM
          · exact hFcolM
          · exact hEM
          · exact hfM
          · exact hTrans hFinWM hsFW)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hnM hFcolM)
      have hgFunc : ZFSet.IsFunc (zfNat.{u} n) Fcol g := by
        refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
        obtain ⟨p, hip, _⟩ := hfBij.1.1.2 i hi
        have hpE : p ∈ E := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hip)).2
        obtain ⟨F, hF, rfl⟩ := h1 p (hEC hpE)
        have hFFcol : F ∈ Fcol := mem_ran.mpr ⟨s, hpE⟩
        refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hFFcol⟩, i, hi, F, hFFcol,
          rfl, ZFSet.pair s F, hpE, hip, rfl⟩, fun F' hF' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, p', _, hip', hp'Eq⟩ := ZFSet.mem_sep.mp hF'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        exact (ZFSet.pair_inj.mp (hp'Eq.symm.trans
          ((isFunction_of_isFunc hfBij.1.1).2 i p' _ hip' hip))).2
      have hRanEq : ran g = Fcol := by
        ext F; rw [mem_ran]; constructor
        · rintro ⟨i, hiF⟩; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hiF)).2
        · intro hF
          obtain ⟨s', hs'F⟩ := mem_ran.mp hF
          obtain ⟨F', _, hEq⟩ := h1 _ (hEC hs'F)
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          obtain ⟨i, hi, hip⟩ := hfBij.2.2 _ hs'F
          exact ⟨i, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hF⟩, i, hi, F, hF, rfl,
            ZFSet.pair s' F, hs'F, hip, rfl⟩⟩
      exact hRanEq ▸ isFiniteIn_ran_of_finSeq hgM hgFunc
    let Fstar := ZFSet.sUnion Fcol
    have hFstarIn : Fstar ∈ FinF := (mem_finSubsetsIn hℱM).mpr
      ⟨TransitiveModel.sUnion_mem hFcolM,
       fun X hX => let ⟨F, hFF, hXF⟩ := ZFSet.mem_sUnion.mp hX
        ((mem_finSubsetsIn hℱM).mp (hFcolSub hFF)).2.1 hXF,
       isFiniteIn_sUnion_of_isFiniteIn hFcolM hFcolFin fun F hF =>
        ((mem_finSubsetsIn hℱM).mp (hFcolSub hF)).2.2⟩
    refine ⟨ZFSet.pair s Fstar, ZFSet.pair_mem_prod.mpr ⟨hsFW, hFstarIn⟩, fun p hpE => ?_⟩
    obtain ⟨F, hF, rfl⟩ := h1 p (hEC hpE)
    exact (mathiasPrikryPoset_le_iff hℱM s Fstar s F).mpr ⟨hsFW, hFstarIn, hsFW, hF,
      fun _ h => h, fun X hXF => ZFSet.mem_sUnion.mpr ⟨F, mem_ran.mpr ⟨s, hpE⟩, hXF⟩,
      fun _ h hno => (hno h).elim⟩
  · obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    have hsΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc)
      (by rw [dom_eq_of_isFunc hΦFunc]; exact hs)
    obtain ⟨_, _, _, _, _, hpq, _, h2⟩ := ZFSet.mem_sep.mp hsΦ
    obtain ⟨rfl, hCEq⟩ := ZFSet.pair_inj.mp hpq
    exact ⟨apply Φ s, mem_ran.mpr ⟨s, hsΦ⟩, hCEq ▸ h2 F hF⟩

/-- If `A` is countable and `B` injects into an ordinal `κ < 𝔠`, then `A ∪ B` has size `< 𝔠`. -/
private theorem union_lt_continuum {κ A B : ZFSet.{u}}
    (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hκLt : ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) κ)
    (hAM : A ∈ M) (hBM : B ∈ M)
    (hAInj : HasInjectionIn M A ZFSet.omega) (hBInj : HasInjectionIn M B κ) :
    ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (A ∪ B) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have hABM : A ∪ B ∈ M := TransitiveModel.union_mem hAM hBM
  by_cases hκFin : κ ∈ ZFSet.omega
  · have hκCnt : IsCountableIn M κ :=
      hasInjectionIn_of_subset hκM (isOrdinal_omega.isTransitive _ hκFin)
    have hABCnt : IsCountableIn M (A ∪ B) := isCountableIn_union hAM hBM
      hAInj (isCountableIn_of_hasInjectionIn hBM hκM hBInj hκCnt)
    intro hPowAB
    exact not_hasSurjectionIn_powersetIn hW (hasSurjectionIn_of_hasInjectionIn hPW hW
      ((TransitiveModel.mem_powersetIn hW).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩)
      (hasInjectionIn_trans hPW hABM hW hPowAB hABCnt))
  · have hWκ : ZFSet.omega ⊆ κ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hκOrd with hlt | rfl | hgt
      · exact hκOrd.isTransitive _ hlt
      · exact fun _ h => h
      · exact (hκFin hgt).elim
    obtain ⟨e₁, he₁M, he₁Inj⟩ := hasInjectionIn_trans hAM hW hκM hAInj
      (hasInjectionIn_of_subset hW hWκ)
    obtain ⟨e₂, he₂M, he₂Inj⟩ := hBInj
    let 𝒟 := A ∪ B
    let g := ZFSet.sep (fun pr => ∃ x ∈ 𝒟, ∃ q ∈ ZFSet.prod κ ZFSet.omega,
        pr = ZFSet.pair x q ∧
        ((x ∈ A ∧ ∃ α ∈ κ, ZFSet.pair x α ∈ e₁ ∧ q = ZFSet.pair α (zfNat 0)) ∨
         (x ∉ A ∧ ∃ α ∈ κ, ZFSet.pair x α ∈ e₂ ∧ q = ZFSet.pair α (zfNat 1))))
      (ZFSet.prod 𝒟 (ZFSet.prod κ ZFSet.omega))
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair x q ∧
            ((x ∈ ρ 3 ∧ ∃ α ∈ ρ 4, ZFSet.pair x α ∈ ρ 5 ∧ q = ZFSet.pair α (ρ 7)) ∨
             (x ∉ ρ 3 ∧ ∃ α ∈ ρ 4, ZFSet.pair x α ∈ ρ 6 ∧ q = ZFSet.pair α (ρ 8)))) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (((PureDelta0.mem 1 5).and (PureDelta0.bex 6
            ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.isPair 0 10 1)))).or
           ((PureDelta0.mem 1 5).not.and (PureDelta0.bex 6
            ((PureDelta0.pair_mem 2 0 9).and (PureDelta0.isPair 0 11 1)))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [𝒟, ZFSet.prod κ ZFSet.omega, A, κ, e₁, e₂, zfNat.{u} 0, zfNat.{u} 1] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hABM
          · exact TransitiveModel.prod_mem hκM hW
          · exact hAM
          · exact hκM
          · exact he₁M
          · exact he₂M
          · exact hTrans hW (zfNat_mem_omega 0)
          · exact hTrans hW (zfNat_mem_omega 1))
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hABM (TransitiveModel.prod_mem hκM hW))
    have h𝒟Injκ : HasInjectionIn M 𝒟 κ := by
      refine hasInjectionIn_trans hABM (TransitiveModel.prod_mem hκM hW) hκM
        ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ q _ h1 h2 => ?_⟩
        (hasInjectionIn_infinite_ord_prod_omega hκM hκOrd hWκ)
      · by_cases hxA : x ∈ A
        · obtain ⟨α, hxα, _⟩ := he₁Inj.1.2 x hxA
          have hακ := (ZFSet.pair_mem_prod.mp (he₁Inj.1.1 hxα)).2
          have hqP := ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega 0⟩
          refine ⟨ZFSet.pair α (zfNat 0), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hqP⟩,
            x, hx, _, hqP, rfl, Or.inl ⟨hxA, α, hακ, hxα, rfl⟩⟩, fun q' hq' => ?_⟩
          obtain ⟨_, _, _, _, _, hpq, ⟨_, α', _, hxα', rfl⟩ | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hq'
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
            rw [(isFunction_of_isFunc he₁Inj.1).2 x α' α hxα' hxα]
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hNo hxA).elim
        · have hxB : x ∈ B := (ZFSet.mem_union.mp hx).resolve_left hxA
          obtain ⟨α, hxα, _⟩ := he₂Inj.1.2 x hxB
          have hακ := (ZFSet.pair_mem_prod.mp (he₂Inj.1.1 hxα)).2
          have hqP := ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega 1⟩
          refine ⟨ZFSet.pair α (zfNat 1), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hqP⟩,
            x, hx, _, hqP, rfl, Or.inr ⟨hxA, α, hακ, hxα, rfl⟩⟩, fun q' hq' => ?_⟩
          obtain ⟨_, _, _, _, _, hpq, ⟨hYes, _⟩ | ⟨_, α', _, hxα', rfl⟩⟩ := ZFSet.mem_sep.mp hq'
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hxA hYes).elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
            rw [(isFunction_of_isFunc he₂Inj.1).2 x α' α hxα' hxα]
      · obtain ⟨_, _, _, _, _, hpq1,
            ⟨hx1A, α₁, hα₁, hx1α, hq1⟩ | ⟨hx1N, α₁, hα₁, hx1α, hq1⟩⟩ := ZFSet.mem_sep.mp h1 <;>
        obtain ⟨_, _, _, _, _, hpq2,
            ⟨hx2A, α₂, hα₂, hx2α, hq2⟩ | ⟨hx2N, α₂, hα₂, hx2α, hq2⟩⟩ := ZFSet.mem_sep.mp h2
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
          exact he₁Inj.2 x₁ hx1A x₂ hx2A α₁ hα₁ hx1α hx2α
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
          have := zfNat_injective (ZFSet.pair_inj.mp (hq1.symm.trans hq2)).2; omega
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
          have := zfNat_injective (ZFSet.pair_inj.mp (hq1.symm.trans hq2)).2; omega
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
          have hx1B :=
            (ZFSet.mem_union.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1).resolve_left hx1N
          have hx2B :=
            (ZFSet.mem_union.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).1).resolve_left hx2N
          exact he₂Inj.2 x₁ hx1B x₂ hx2B α₁ hα₁ hx1α hx2α
    exact fun hPow𝒟 => hκLt (hasInjectionIn_trans hPW hABM hκM hPow𝒟 h𝒟Injκ)

/-- `MA(σ-centred)` implies `𝔭 = 𝔠` via the `σ`-centred Mathias–Prikry poset `M(ℱ)`. -/
theorem martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn
    (hMA : MartinAxiomSigmaCentredIn M) : PseudoIntersectionNumberEqContinuumIn M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  intro κ hκM hκOrd hκLt ℱ hℱM hℱκ ⟨hℱSub, hℱNe, hSFIP⟩
  let poset := mathiasPrikryPoset M ℱ hℱM
  let FinW := finSubsetsIn M ZFSet.omega
  let FinF := finSubsetsIn M ℱ
  let Pset := poset.P
  have hPM : Pset ∈ M := poset.P_mem
  have hSC : IsSigmaCentredIn M poset := mathiasPrikryPoset_isSigmaCentred hℱM
  let fD := ZFSet.sep (fun pr => ∃ N ∈ ZFSet.omega, ∃ D ∈ TransitiveModel.powersetIn M Pset,
      pr = ZFSet.pair N D ∧ (∀ p ∈ D, ∃ s F, p = ZFSet.pair s F ∧ ∃ n ∈ s, N ∈ n) ∧
      ∀ p ∈ Pset, (∃ s F, p = ZFSet.pair s F ∧ ∃ n ∈ s, N ∈ n) → p ∈ D)
    (ZFSet.prod ZFSet.omega (TransitiveModel.powersetIn M Pset))
  let fE := ZFSet.sep (fun pr => ∃ X ∈ ℱ, ∃ E ∈ TransitiveModel.powersetIn M Pset,
      pr = ZFSet.pair X E ∧ (∀ p ∈ E, ∃ s F, p = ZFSet.pair s F ∧ X ∈ F) ∧
      ∀ p ∈ Pset, (∃ s F, p = ZFSet.pair s F ∧ X ∈ F) → p ∈ E)
    (ZFSet.prod ℱ (TransitiveModel.powersetIn M Pset))
  have hfDM : fD ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ N ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair N D ∧
          (∀ p ∈ D, ∃ s F, p = ZFSet.pair s F ∧ ∃ n ∈ s, N ∈ n) ∧
          ∀ p ∈ ρ 3, (∃ s F, p = ZFSet.pair s F ∧ ∃ n ∈ s, N ∈ n) → p ∈ D) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.bex 1 (PureDelta0.mem 5 0)))).and
         (PureDelta0.ball 5 ((PureDelta0.bex_pair 0 (PureDelta0.bex 1 (PureDelta0.mem 5 0))).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, TransitiveModel.powersetIn M Pset, Pset]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hW
        · exact TransitiveModel.powersetIn_mem hPM
        · exact hPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW (TransitiveModel.powersetIn_mem hPM))
  have hfEM : fE ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ X ∈ ρ 1, ∃ E ∈ ρ 2, ρ 0 = ZFSet.pair X E ∧
          (∀ p ∈ E, ∃ s F, p = ZFSet.pair s F ∧ X ∈ F) ∧
          ∀ p ∈ ρ 3, (∃ s F, p = ZFSet.pair s F ∧ X ∈ F) → p ∈ E) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 4 0))).and
         (PureDelta0.ball 5 ((PureDelta0.bex_pair 0 (PureDelta0.mem 4 0)).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ℱ, TransitiveModel.powersetIn M Pset, Pset]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hℱM
        · exact TransitiveModel.powersetIn_mem hPM
        · exact hPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hℱM (TransitiveModel.powersetIn_mem hPM))
  have hfDFunc : ZFSet.IsFunc ZFSet.omega (ran fD) fD := by
    refine ⟨fun pr hpr => by
        obtain ⟨N, hN, _, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hN, mem_ran.mpr ⟨N, hpr⟩⟩,
      fun N hN => ?_⟩
    let DN := ZFSet.sep (fun p => ∃ s F, p = ZFSet.pair s F ∧ ∃ n ∈ s, N ∈ n) Pset
    have hDNM : DN ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s F, ρ 0 = ZFSet.pair s F ∧ ∃ n ∈ s, ρ 1 ∈ n) :=
        PureDelta0.bex_pair 0 (PureDelta0.bex 1 (PureDelta0.mem 4 0))
      have hD1 := hRaw.toDefinable1 (M := M) [N] (by simp [hTrans hW hN])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hPM
    have hDNP : DN ∈ TransitiveModel.powersetIn M Pset :=
      (TransitiveModel.mem_powersetIn hPM).mpr ⟨hDNM, ZFSet.sep_subset⟩
    refine ⟨DN, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hN, hDNP⟩, N, hN, DN, hDNP, rfl,
      fun p hp => (ZFSet.mem_sep.mp hp).2, fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩,
      fun D' hD' => ?_⟩
    obtain ⟨_, _, _, _, hD'P, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    ext p; rw [ZFSet.mem_sep]
    exact ⟨fun hp => ⟨((TransitiveModel.mem_powersetIn hPM).mp hD'P).2 hp, h1 p hp⟩,
      fun ⟨hp, h⟩ => h2 p hp h⟩
  have hfEFunc : ZFSet.IsFunc ℱ (ran fE) fE := by
    refine ⟨fun pr hpr => by
        obtain ⟨X, hX, _, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hX, mem_ran.mpr ⟨X, hpr⟩⟩,
      fun X hX => ?_⟩
    let EX := ZFSet.sep (fun p => ∃ s F, p = ZFSet.pair s F ∧ X ∈ F) Pset
    have hEXM : EX ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s F, ρ 0 = ZFSet.pair s F ∧ ρ 1 ∈ F) :=
        PureDelta0.bex_pair 0 (PureDelta0.mem 3 0)
      have hD1 := hRaw.toDefinable1 (M := M) [X] (by simp [hTrans hℱM hX])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hPM
    have hEXP : EX ∈ TransitiveModel.powersetIn M Pset :=
      (TransitiveModel.mem_powersetIn hPM).mpr ⟨hEXM, ZFSet.sep_subset⟩
    refine ⟨EX, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hX, hEXP⟩, X, hX, EX, hEXP, rfl,
      fun p hp => (ZFSet.mem_sep.mp hp).2, fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩,
      fun E' hE' => ?_⟩
    obtain ⟨_, _, _, _, hE'P, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hE'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    ext p; rw [ZFSet.mem_sep]
    exact ⟨fun hp => ⟨((TransitiveModel.mem_powersetIn hPM).mp hE'P).2 hp, h1 p hp⟩,
      fun ⟨hp, h⟩ => h2 p hp h⟩
  let 𝒟 := ran fD ∪ ran fE
  have h𝒟M : 𝒟 ∈ M := TransitiveModel.union_mem (ran_mem hfDM) (ran_mem hfEM)
  have hRanDInj : HasInjectionIn M (ran fD) ZFSet.omega :=
    hasInjectionIn_of_hasSurjectionIn (ran_mem hfDM) hW ⟨fD, hfDM, hfDFunc, fun D hD =>
      let ⟨N, hND⟩ := mem_ran.mp hD
      ⟨N, (ZFSet.pair_mem_prod.mp (hfDFunc.1 hND)).1, hND⟩⟩
  have hRanEInj : HasInjectionIn M (ran fE) κ :=
    hasInjectionIn_trans (ran_mem hfEM) hℱM hκM
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hfEM) hℱM ⟨fE, hfEM, hfEFunc, fun E hE =>
        let ⟨X, hXE⟩ := mem_ran.mp hE
        ⟨X, (ZFSet.pair_mem_prod.mp (hfEFunc.1 hXE)).1, hXE⟩⟩) hℱκ
  have h𝒟Lt : ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) 𝒟 :=
    union_lt_continuum hκM hκOrd hκLt (ran_mem hfDM) (ran_mem hfEM) hRanDInj hRanEInj
  have h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D := by
    intro D hD𝒟
    rcases ZFSet.mem_union.mp hD𝒟 with hD | hE
    · obtain ⟨N, hND⟩ := mem_ran.mp hD
      obtain ⟨_, _, hNW, _, _, hpq, _, h2⟩ := ZFSet.mem_sep.mp hND
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      intro p hp
      obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨hsM, hsW, hsFin⟩ := (mem_finSubsetsIn hW).mp hs
      obtain ⟨hFM, hFF, hFFin⟩ := (mem_finSubsetsIn hℱM).mp hF
      have hExn : ∃ n ∈ ZFSet.omega, N ∈ n ∧ ∀ X ∈ F, n ∈ X := by
        by_cases hF0 : F = ∅
        · exact ⟨insert N N, ZFSet.omega_succ hNW, ZFSet.mem_insert _ _,
            fun X hX => (ZFSet.notMem_empty X (hF0 ▸ hX)).elim⟩
        · exact hSFIP F hFM hFF hF0 hFFin N hNW
      obtain ⟨n, hnW, hNn, hnF⟩ := hExn
      have hs'In : insert n s ∈ FinW := (mem_finSubsetsIn hW).mpr
        ⟨TransitiveModel.insert_mem (hTrans hW hnW) hsM,
         fun x hx => (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hnW) (fun h => hsW h),
         isFiniteIn_insert (hTrans hW hnW) hsM hsFin⟩
      refine ⟨ZFSet.pair (insert n s) F, h2 _ (ZFSet.pair_mem_prod.mpr ⟨hs'In, hF⟩)
        ⟨insert n s, F, rfl, n, ZFSet.mem_insert _ _, hNn⟩,
        (mathiasPrikryPoset_le_iff hℱM _ _ _ _).mpr ⟨hs'In, hF, hs, hF,
          fun _ h => ZFSet.mem_insert_of_mem _ h, fun _ h => h, fun m hm hms X hXF =>
            (ZFSet.mem_insert_iff.mp hm).elim (· ▸ hnF X hXF) (fun h => (hms h).elim)⟩⟩
    · obtain ⟨X, hXE⟩ := mem_ran.mp hE
      obtain ⟨_, _, hXℱ, _, _, hpq, _, h2⟩ := ZFSet.mem_sep.mp hXE
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      intro p hp
      obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨hFM, hFF, hFFin⟩ := (mem_finSubsetsIn hℱM).mp hF
      have hF'In : insert X F ∈ FinF := (mem_finSubsetsIn hℱM).mpr
        ⟨TransitiveModel.insert_mem (hTrans hℱM hXℱ) hFM,
         fun Y hY => (ZFSet.mem_insert_iff.mp hY).elim (· ▸ hXℱ) (fun h => hFF h),
         isFiniteIn_insert (hTrans hℱM hXℱ) hFM hFFin⟩
      exact ⟨ZFSet.pair s (insert X F), h2 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hF'In⟩)
        ⟨s, insert X F, rfl, ZFSet.mem_insert _ _⟩,
        (mathiasPrikryPoset_le_iff hℱM _ _ _ _).mpr ⟨hs, hF'In, hs, hF, fun _ h => h,
          fun _ h => ZFSet.mem_insert_of_mem _ h, fun _ h hno => (hno h).elim⟩⟩
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ := hMA poset hSC 𝒟 h𝒟M h𝒟Lt h𝒟Dense
  let P := ZFSet.sep (fun n => ∃ s F, ZFSet.pair s F ∈ H ∧ n ∈ s) ZFSet.omega
  have hPM' : P ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ s F, p = ZFSet.pair s F ∧ ρ 0 ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.mem 3 1))
    have hD1 := hRaw.toDefinable1 (M := M) [H] (by simp [hHM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact ⟨fun ⟨p, hp, s, F, hEq, hn⟩ => ⟨s, F, hEq ▸ hp, hn⟩,
        fun ⟨s, F, hp, hn⟩ => ⟨ZFSet.pair s F, hp, s, F, rfl, hn⟩⟩) hW
  refine ⟨P, (TransitiveModel.mem_powersetIn hW).mpr ⟨hPM', ZFSet.sep_subset⟩,
    ⟨ZFSet.sep_subset, fun N hNW => ?_⟩, fun X hXℱ => ?_⟩
  · have hND := pair_apply_mem (isFunction_of_isFunc hfDFunc)
      ((dom_eq_of_isFunc hfDFunc).symm ▸ hNW)
    obtain ⟨p, hpH, hpD⟩ := hHMeet _ (ZFSet.mem_union.mpr (Or.inl (mem_ran.mpr ⟨N, hND⟩)))
    obtain ⟨_, _, _, _, _, hpq, h1, _⟩ := ZFSet.mem_sep.mp hND
    obtain ⟨rfl, hDEq⟩ := ZFSet.pair_inj.mp hpq
    obtain ⟨s, F, rfl, n, hns, hNn⟩ := h1 p (hDEq ▸ hpD)
    have hnW : n ∈ ZFSet.omega :=
      ((mem_finSubsetsIn hW).mp (ZFSet.pair_mem_prod.mp (hHSub hpH)).1).2.1 hns
    exact ⟨n, ZFSet.mem_sep.mpr ⟨hnW, s, F, hpH, hns⟩, hNn⟩
  · have hXE := pair_apply_mem (isFunction_of_isFunc hfEFunc)
      ((dom_eq_of_isFunc hfEFunc).symm ▸ hXℱ)
    obtain ⟨p₀, hp₀H, hp₀E⟩ := hHMeet _ (ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨X, hXE⟩)))
    obtain ⟨_, _, _, _, _, hpq, h1, _⟩ := ZFSet.mem_sep.mp hXE
    obtain ⟨rfl, hEEq⟩ := ZFSet.pair_inj.mp hpq
    obtain ⟨s₀, F₀, rfl, hXF₀⟩ := h1 p₀ (hEEq ▸ hp₀E)
    obtain ⟨hs₀, _⟩ := ZFSet.pair_mem_prod.mp (hHSub hp₀H)
    let N₀ := ZFSet.sUnion s₀
    have hN₀W : N₀ ∈ ZFSet.omega := sUnion_finSubset_omega_mem hs₀
    refine ⟨N₀, hN₀W, fun n hnP hN₀n => ?_⟩
    obtain ⟨_, s₁, F₁, hp₁H, hns₁⟩ := ZFSet.mem_sep.mp hnP
    obtain ⟨p₂, hp₂H, hp₂p₀, hp₂p₁⟩ := hHDir _ hp₀H _ hp₁H
    obtain ⟨s₂, _, F₂, _, rfl⟩ := ZFSet.mem_prod.mp (hHSub hp₂H)
    have hLe0 := (mathiasPrikryPoset_le_iff hℱM _ _ _ _).mp hp₂p₀
    have hLe1 := (mathiasPrikryPoset_le_iff hℱM _ _ _ _).mp hp₂p₁
    have hnNotS₀ : n ∉ s₀ := fun hns₀ =>
      ZFSet.mem_irrefl N₀ (ZFSet.mem_sUnion.mpr ⟨n, hns₀, hN₀n⟩)
    exact hLe0.2.2.2.2.2.2 n (hLe1.2.2.2.2.1 hns₁) hnNotS₀ X hXF₀

end

end TopologyByExample.Forcing
