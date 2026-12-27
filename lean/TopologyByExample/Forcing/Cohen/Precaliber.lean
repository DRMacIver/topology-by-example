/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.AlephOmega
public import TopologyByExample.Forcing.Cohen.AlephTwo
public import TopologyByExample.Forcing.Cohen.Tower
public import TopologyByExample.Forcing.Examples.MartinAxiom
public import TopologyByExample.Forcing.Preservation.PowerBounds
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets

/-!
# The Knaster property of Cohen forcing

Among `ℵ₁` conditions of Cohen forcing there are uncountably many of which any two are compatible.
Hence Cohen forcing preserves Souslin trees.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section CohenPreservation

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Countable pigeonhole principle inside `M`: if `g : A → B` with `A` uncountable and `B`
countable, then some fiber `{a ∈ A | (a, b) ∈ g}` (`b ∈ B`) is in `M` and uncountable. -/
theorem exists_uncountable_fiber {A B g : ZFSet.{u}} (hAM : A ∈ M) (hBM : B ∈ M) (hgM : g ∈ M)
    (hgFunc : ZFSet.IsFunc A B g) (hAUnc : ¬ IsCountableIn M A) (hBCnt : IsCountableIn M B) :
    ∃ b ∈ B, ZFSet.sep (fun a => ZFSet.pair a b ∈ g) A ∈ M ∧
      ¬ IsCountableIn M (ZFSet.sep (fun a => ZFSet.pair a b ∈ g) A) := by
  by_contra hAllCnt; push Not at hAllCnt
  have hTrans := TransitiveModel.trans (M := M)
  have hPA := TransitiveModel.powersetIn_mem hAM
  have hFibMem : ∀ b ∈ B, ZFSet.sep (fun a => ZFSet.pair a b ∈ g) A ∈ M := by
    intro b hb
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) :=
      PureDelta0.pair_mem 0 1 2
    have hD1 := hRaw.toDefinable1 (M := M) [b, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hTrans hBM hb
      · exact hgM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hAM
  let Φ := ZFSet.sep (fun pr => ∃ b ∈ B, ∃ S ∈ TransitiveModel.powersetIn M A,
      pr = ZFSet.pair b S ∧ (∀ a ∈ S, ZFSet.pair a b ∈ g) ∧
      (∀ a ∈ A, ZFSet.pair a b ∈ g → a ∈ S))
    (ZFSet.prod B (TransitiveModel.powersetIn M A))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ b ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair b S ∧
          (∀ a ∈ S, ZFSet.pair a b ∈ ρ 4) ∧ (∀ a ∈ ρ 3, ZFSet.pair a b ∈ ρ 4 → a ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 7)).and
         (PureDelta0.ball 5 ((PureDelta0.pair_mem 0 2 7).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [B, TransitiveModel.powersetIn M A, A, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM hPA)
  have hΦFunc : ZFSet.IsFunc B (ran Φ) Φ := by
    refine ⟨fun z hz => ?_, fun b hb => ?_⟩
    · obtain ⟨b, hb, S, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact ZFSet.pair_mem_prod.mpr ⟨hb, mem_ran.mpr ⟨b, hz⟩⟩
    · let S := ZFSet.sep (fun a => ZFSet.pair a b ∈ g) A
      have hSP : S ∈ TransitiveModel.powersetIn M A :=
        (TransitiveModel.mem_powersetIn hAM).mpr ⟨hFibMem b hb, ZFSet.sep_subset⟩
      refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hSP⟩, b, hb, S, hSP, rfl,
        fun a ha => (ZFSet.mem_sep.mp ha).2, fun a ha hgab => ZFSet.mem_sep.mpr ⟨ha, hgab⟩⟩,
        fun S' hS' => ?_⟩
      obtain ⟨_, _, _, _, hS'P, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      ext a; rw [ZFSet.mem_sep]
      exact ⟨fun ha => ⟨((TransitiveModel.mem_powersetIn hAM).mp hS'P).2 ha, h1 a ha⟩,
        fun ⟨ha, hg⟩ => h2 a ha hg⟩
  have hRanCnt : IsCountableIn M (ran Φ) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hΦM) hBM ⟨Φ, hΦM, hΦFunc, fun S hS =>
      let ⟨b, hbS⟩ := mem_ran.mp hS
      ⟨b, (ZFSet.pair_mem_prod.mp (hΦFunc.1 hbS)).1, hbS⟩⟩ hBCnt
  have hAEq : A = ZFSet.sUnion (ran Φ) := by
    ext a; rw [ZFSet.mem_sUnion]; constructor
    · intro ha
      obtain ⟨b, hab, _⟩ := hgFunc.2 a ha
      have hb : b ∈ B := (ZFSet.pair_mem_prod.mp (hgFunc.1 hab)).2
      obtain ⟨S, hbS, _⟩ := hΦFunc.2 b hb
      obtain ⟨_, _, _, _, _, hp, _, h2⟩ := ZFSet.mem_sep.mp hbS
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨S, mem_ran.mpr ⟨b, hbS⟩, h2 a ha hab⟩
    · rintro ⟨S, hS, haS⟩
      obtain ⟨b, hbS⟩ := mem_ran.mp hS
      have hSP := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hbS).1).2
      exact ((TransitiveModel.mem_powersetIn hAM).mp hSP).2 haS
  apply hAUnc
  rw [hAEq]
  refine isCountableIn_sUnion_of_isCountableIn (ran_mem hΦM) hRanCnt fun S hS => ?_
  obtain ⟨b, hbS⟩ := mem_ran.mp hS
  obtain ⟨_, _, hb, _, hSP, hp, h1, h2⟩ := ZFSet.mem_sep.mp hbS
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hSEq : S = ZFSet.sep (fun a => ZFSet.pair a b ∈ g) A := by
    ext a; rw [ZFSet.mem_sep]
    exact ⟨fun ha => ⟨((TransitiveModel.mem_powersetIn hAM).mp hSP).2 ha, h1 a ha⟩,
      fun ⟨ha, hg⟩ => h2 a ha hg⟩
  rw [hSEq]
  exact hAllCnt b hb (hFibMem b hb)

/-- For any finite `d ∈ M`, `funsIn M d 2` is countable in `M` (embedding into `(Add(ω, d)).P`). -/
theorem isCountableIn_funsIn_two_of_isFiniteIn {d : ZFSet.{u}}
    (hdM : d ∈ M) (hdFin : IsFiniteIn M d) :
    IsCountableIn M (TransitiveModel.funsIn M d (zfNat.{u} 2)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hFdM := TransitiveModel.funsIn_mem hdM h2M
  let posD := cohenPoset M d hdM
  let Φ := ZFSet.sep (fun pr => ∃ h ∈ TransitiveModel.funsIn M d (zfNat.{u} 2), ∃ p ∈ posD.P,
      pr = ZFSet.pair h p ∧
      (∀ x ∈ d, ∀ b ∈ zfNat.{u} 2, ZFSet.pair x b ∈ h → ZFSet.pair (ZFSet.pair x ∅) b ∈ p) ∧
      (∀ z ∈ p, ∃ x ∈ d, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair (ZFSet.pair x ∅) b ∧ ZFSet.pair x b ∈ h))
    (ZFSet.prod (TransitiveModel.funsIn M d (zfNat.{u} 2)) posD.P)
  have hΦM : Φ ∈ M := by
    have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hPM (a b c s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ s) :=
      (PureDelta0.bex s (hPP (a + 1) (b + 1) (c + 1) 0)).of_iff fun ρ =>
        ⟨fun ⟨z, hz, heq⟩ => by simpa only using heq ▸ hz,
         fun h => ⟨_, h, rfl⟩⟩
    -- Env: `0=pr, 1=Fd, 2=posD.P, 3=d, 4=2, 5=∅`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ h ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair h p ∧
          (∀ x ∈ ρ 3, ∀ b ∈ ρ 4, ZFSet.pair x b ∈ h → ZFSet.pair (ZFSet.pair x (ρ 5)) b ∈ p) ∧
          (∀ z ∈ p, ∃ x ∈ ρ 3, ∃ b ∈ ρ 4,
            z = ZFSet.pair (ZFSet.pair x (ρ 5)) b ∧ ZFSet.pair x b ∈ h)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 3).imp
          (hPM 1 9 0 2)))).and
         (PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
          ((hPP 1 10 0 2).and (PureDelta0.pair_mem 1 0 4))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M d (zfNat.{u} 2), posD.P, d, zfNat.{u} 2, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hFdM
        · exact posD.P_mem
        · exact hdM
        · exact h2M
        · exact TransitiveModel.empty_mem M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFdM posD.P_mem)
  have hInj : HasInjectionIn M (TransitiveModel.funsIn M d (zfNat.{u} 2)) posD.P := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun h hh => ?_⟩, fun h₁ hh₁ h₂ hh₂ p _ h1 h2 => ?_⟩
    · obtain ⟨hhM, hhFunc⟩ := (TransitiveModel.mem_funsIn hdM h2M).mp hh
      let p := ZFSet.sep (fun z => ∃ x ∈ d, ∃ b ∈ zfNat.{u} 2,
          z = ZFSet.pair (ZFSet.pair x ∅) b ∧ ZFSet.pair x b ∈ h)
        (ZFSet.prod (ZFSet.prod d ZFSet.omega.{u}) (zfNat.{u} 2))
      have hpM : p ∈ M := by
        have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
          (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
            (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
              ⟨fun ⟨u, w, huw, hu, hw⟩ => by
                simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
               fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ b ∈ ρ 2, ρ 0 = ZFSet.pair (ZFSet.pair x (ρ 3)) b ∧ ZFSet.pair x b ∈ ρ 4) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((hPP 1 5 0 2).and (PureDelta0.pair_mem 1 0 6)))
        have hD1 := hRaw.toDefinable1 (M := M) [d, zfNat.{u} 2, ∅, h] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact hdM
          · exact h2M
          · exact TransitiveModel.empty_mem M
          · exact hhM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ])
          (TransitiveModel.prod_mem (TransitiveModel.prod_mem hdM hW) h2M)
      have hpFn : IsFunction p := by
        refine ⟨fun z hz => by
            obtain ⟨_, x, _, b, _, rfl, _⟩ := ZFSet.mem_sep.mp hz; exact ⟨ZFSet.pair x ∅, b, rfl⟩,
          fun u b₁ b₂ h1 h2 => ?_⟩
        obtain ⟨_, x₁, _, _, _, hp1, hx1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, x₂, _, _, _, hp2, hx2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨hu1, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨hu2, rfl⟩ := ZFSet.pair_inj.mp hp2
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hu1.symm.trans hu2)
        exact (isFunction_of_isFunc hhFunc).2 x₁ b₁ b₂ hx1 hx2
      have hpFin : IsFiniteIn M (dom p) := by
        obtain ⟨k, g, hgM, hgInj, hgSurj⟩ := hdFin
        let g' := ZFSet.sep (fun pr => ∃ i ∈ zfNat.{u} k, ∃ u ∈ dom p, pr = ZFSet.pair i u ∧
            ∃ x ∈ d, ZFSet.pair i x ∈ g ∧ u = ZFSet.pair x ∅)
          (ZFSet.prod (zfNat.{u} k) (dom p))
        have hg'M : g' ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ i ∈ ρ 1, ∃ u ∈ ρ 2, ρ 0 = ZFSet.pair i u ∧ ∃ x ∈ ρ 3,
                ZFSet.pair i x ∈ ρ 4 ∧ u = ZFSet.pair x (ρ 5)) :=
            PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
              (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.isPair 0 8 1)))))
          have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} k, dom p, d, g, ∅] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl
            · exact TransitiveModel.trans hW (zfNat_mem_omega k)
            · exact dom_mem hpM
            · exact hdM
            · exact hgM
            · exact TransitiveModel.empty_mem M)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ])
            (TransitiveModel.prod_mem (TransitiveModel.trans hW (zfNat_mem_omega k)) (dom_mem hpM))
        have hg'Func : ZFSet.IsFunc (zfNat.{u} k) (dom p) g' := by
          refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
          obtain ⟨x, hix, _⟩ := hgInj.1.2 i hi
          have hxd : x ∈ d := (ZFSet.pair_mem_prod.mp (hgInj.1.1 hix)).2
          obtain ⟨b, hxb, _⟩ := hhFunc.2 x hxd
          have hb2 := (ZFSet.pair_mem_prod.mp (hhFunc.1 hxb)).2
          have huP : ZFSet.pair x ∅ ∈ dom p := mem_dom.mpr ⟨b, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxd, ZFSet.omega_zero⟩, hb2⟩,
             x, hxd, b, hb2, rfl, hxb⟩⟩
          refine ⟨ZFSet.pair x ∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, huP⟩,
            i, hi, ZFSet.pair x ∅, huP, rfl, x, hxd, hix, rfl⟩, fun u' hu' => ?_⟩
          obtain ⟨_, _, _, _, _, hp', x', _, hix', rfl⟩ := ZFSet.mem_sep.mp hu'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rw [(isFunction_of_isFunc hgInj.1).2 i x' x hix' hix]
        refine ⟨k, g', hg'M, ⟨hg'Func, fun i₁ hi₁ i₂ hi₂ u _ h1 h2 => ?_⟩,
          ⟨hg'Func, fun u hu => ?_⟩⟩
        · obtain ⟨_, _, _, _, _, hp1, x₁, _, hg1, hu1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
          obtain ⟨_, _, _, _, _, hp2, x₂, _, hg2, hu2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hu1.symm.trans hu2)
          exact hgInj.2 i₁ hi₁ i₂ hi₂ x₁ (ZFSet.pair_mem_prod.mp (hgInj.1.1 hg1)).2 hg1 hg2
        · obtain ⟨b, hub⟩ := mem_dom.mp hu
          obtain ⟨_, x, hxd, _, _, hpeq, _⟩ := ZFSet.mem_sep.mp hub
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
          obtain ⟨i, hi, hix⟩ := hgSurj.2 x hxd
          exact ⟨i, hi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hu⟩,
            i, hi, ZFSet.pair x ∅, hu, rfl, x, hxd, hix, rfl⟩⟩
      have hpP : p ∈ posD.P := (mem_cohenPoset_P hdM).mpr ⟨hpM, ZFSet.sep_subset, hpFn, hpFin⟩
      refine ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hh, hpP⟩, h, hh, p, hpP, rfl,
        fun x hx b hb hxb => ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.omega_zero⟩, hb⟩,
           x, hx, b, hb, rfl, hxb⟩,
        fun z hz => (ZFSet.mem_sep.mp hz).2⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, hp'P, hpeq, h1, h2⟩ := ZFSet.mem_sep.mp hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
      ext z; rw [ZFSet.mem_sep]; constructor
      · intro hz; exact ⟨((mem_cohenPoset_P hdM).mp hp'P).2.1 hz, h2 z hz⟩
      · rintro ⟨_, x, hx, b, hb, rfl, hxb⟩; exact h1 x hx b hb hxb
    · obtain ⟨_, _, _, _, _, hp1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      have hh1F := ((TransitiveModel.mem_funsIn hdM h2M).mp hh₁).2
      have hh2F := ((TransitiveModel.mem_funsIn hdM h2M).mp hh₂).2
      ext z; constructor
      · intro hz
        obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hh1F.1 hz)
        obtain ⟨x', _, b', _, hpeq, h2z⟩ := h2b _ (h1a x hx b hb hz)
        obtain ⟨h1', rfl⟩ := ZFSet.pair_inj.mp hpeq
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
        exact h2z
      · intro hz
        obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hh2F.1 hz)
        obtain ⟨x', _, b', _, hpeq, h1z⟩ := h1b _ (h2a x hx b hb hz)
        obtain ⟨h1', rfl⟩ := ZFSet.pair_inj.mp hpeq
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
        exact h1z
  exact isCountableIn_of_hasInjectionIn hFdM posD.P_mem hInj
    (isCountableIn_cohenPoset_of_isCountableIn hdM (isCountableIn_of_isFiniteIn hdM hdFin))

/-- The case of `cohenPoset_precaliber_aleph1` in which the conditions have uncountably many
different domains. It uses a `Δ`-system of domains. -/
private theorem cohenPoset_precaliber_delta_case {κ f domMap : ZFSet.{u}}
    (hκM : κ ∈ M) (hfM : f ∈ M)
    (hfFunc : ZFSet.IsFunc (aleph1In M) (cohenPoset M κ hκM).P f)
    (hDomMapM : domMap ∈ M) (hDomMapFunc : ZFSet.IsFunc (aleph1In M) (ran domMap) domMap)
    (hDomSpec : ∀ α d, ZFSet.pair α d ∈ domMap → d = dom (apply f α))
    (hDUnc : ¬ IsCountableIn M (ran domMap)) (hDFin : ∀ d ∈ ran domMap, IsFiniteIn M d) :
    ∃ U ∈ M, U ⊆ aleph1In M ∧ ¬ IsCountableIn M U ∧
      ∀ α ∈ U, ∀ β ∈ U, (cohenPoset M κ hκM).Compat (apply f α) (apply f β) := by
  let poset := cohenPoset M κ hκM
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  let D := ran domMap
  have hDM : D ∈ M := ran_mem hDomMapM
  obtain ⟨B, hBM, hBSub, hBUnc, r, hrM, hBRoot⟩ := delta_system_lemma hDM hDUnc hDFin
  have hrSub : ∀ d ∈ B, r ⊆ d := by
    intro d hd
    have hEx : ∃ d' ∈ B, d' ≠ d := by
      by_contra hno; push Not at hno
      have hEq : B = {d} := ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_singleton.mpr (hno x hx),
        fun hx => (ZFSet.mem_singleton.mp hx) ▸ hd⟩
      exact hBUnc (hEq ▸ isCountableIn_singleton (hTrans hBM hd))
    obtain ⟨d', hd', hne⟩ := hEx
    rw [← hBRoot d hd d' hd' hne.symm]
    exact fun x hx => (ZFSet.mem_inter.mp hx).1
  have hrFin : IsFiniteIn M r := by
    rcases ZFSet.eq_empty_or_nonempty B with rfl | ⟨d, hd⟩
    · exact (hBUnc isCountableIn_empty).elim
    · exact isFiniteIn_of_subset hrM (hTrans hBM hd) (hrSub d hd) (hDFin d (hBSub hd))
  let pick := ZFSet.sep (fun pr => ∃ d ∈ B, ∃ α ∈ aleph1In M, pr = ZFSet.pair d α ∧
      ZFSet.pair α d ∈ domMap ∧ ∀ α' ∈ α, ZFSet.pair α' d ∉ domMap)
    (ZFSet.prod B (aleph1In M))
  have hPickM : pick ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ d ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair d α ∧
          ZFSet.pair α d ∈ ρ 3 ∧ ∀ α' ∈ α, ZFSet.pair α' d ∉ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.pair_mem 0 1 5).and (PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 6).not))))
    have hD1 := hRaw.toDefinable1 (M := M) [B, aleph1In M, domMap] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM h1M)
  have hPickFunc : ZFSet.IsFunc B (aleph1In M) pick := by
    refine ⟨ZFSet.sep_subset, fun d hd => ?_⟩
    obtain ⟨α₀, hα₀d⟩ := mem_ran.mp (hBSub hd)
    have hα₀1 := (ZFSet.pair_mem_prod.mp (hDomMapFunc.1 hα₀d)).1
    let S : Set Ordinal.{u} := { rk | ∃ α ∈ aleph1In M, rk = α.rank ∧ ZFSet.pair α d ∈ domMap }
    obtain ⟨α, hα1, hαrk, hαd⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S ⟨α₀.rank, α₀, hα₀1, rfl, hα₀d⟩
    have hMin : ∀ α' ∈ α, ZFSet.pair α' d ∉ domMap := fun α' hα' hα'd =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨α', isOrdinal_aleph1In.isTransitive _ hα1 hα', rfl, hα'd⟩
        (hαrk ▸ ZFSet.rank_lt_of_mem hα')
    refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hα1⟩, d, hd, α, hα1, rfl,
      hαd, hMin⟩, fun α' hα' => ?_⟩
    obtain ⟨_, _, _, _, hα'1, hp, hα'd, hMin'⟩ := ZFSet.mem_sep.mp hα'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα'1)
        (isOrdinal_aleph1In.mem hα1) with hlt | heq | hgt
    · exact (hMin α' hlt hα'd).elim
    · exact heq
    · exact (hMin' α hgt hαd).elim
  have hFrM := TransitiveModel.funsIn_mem hrM h2M
  let restr := ZFSet.sep (fun pr => ∃ d ∈ B, ∃ h ∈ TransitiveModel.funsIn M r (zfNat.{u} 2),
      pr = ZFSet.pair d h ∧
      ∃ α ∈ aleph1In M, ZFSet.pair d α ∈ pick ∧ ∃ p ∈ poset.P, ZFSet.pair α p ∈ f ∧ h ⊆ p)
    (ZFSet.prod B (TransitiveModel.funsIn M r (zfNat.{u} 2)))
  have hRestrM : restr ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ d ∈ ρ 1, ∃ h ∈ ρ 2, ρ 0 = ZFSet.pair d h ∧
          ∃ α ∈ ρ 3, ZFSet.pair d α ∈ ρ 4 ∧ ∃ p ∈ ρ 5, ZFSet.pair α p ∈ ρ 6 ∧ h ⊆ p) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          (PureDelta0.bex 8 ((PureDelta0.pair_mem 1 0 10).and (PureDelta0.subset 2 0)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [B, TransitiveModel.funsIn M r (zfNat.{u} 2), aleph1In M, pick, poset.P, f]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hBM
        · exact hFrM
        · exact h1M
        · exact hPickM
        · exact poset.P_mem
        · exact hfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM hFrM)
  have hRestrFunc : ZFSet.IsFunc B (TransitiveModel.funsIn M r (zfNat.{u} 2)) restr := by
    refine ⟨ZFSet.sep_subset, fun d hd => ?_⟩
    obtain ⟨α, hdα, _⟩ := hPickFunc.2 d hd
    have hα1 := (ZFSet.pair_mem_prod.mp (hPickFunc.1 hdα)).2
    obtain ⟨_, _, _, _, _, hpp, hαd, _⟩ := ZFSet.mem_sep.mp hdα
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpp
    obtain ⟨p, hαp, _⟩ := hfFunc.2 α hα1
    have hpP : p ∈ poset.P := (ZFSet.pair_mem_prod.mp (hfFunc.1 hαp)).2
    have hdEq : d = dom p :=
      (hDomSpec α d hαd).trans (by rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hαp])
    obtain ⟨hpM, hpSub, hpFn, _⟩ := (mem_cohenPoset_P hκM).mp hpP
    let h := ZFSet.sep (fun z => ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) p
    have hhM : h ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair x y) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2))
      have hD1 := hRaw.toDefinable1 (M := M) [r, zfNat.{u} 2] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hpM
    have hhTwo : h ∈ TransitiveModel.funsIn M r (zfNat.{u} 2) :=
      (TransitiveModel.mem_funsIn hrM h2M).mpr ⟨hhM, fun z hz => by
        obtain ⟨_, x, hx, y, hy, rfl⟩ := ZFSet.mem_sep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩,
      fun x hx => by
        obtain ⟨y, hxy⟩ := mem_dom.mp (hdEq ▸ hrSub d hd hx)
        have hy2 := (ZFSet.pair_mem_prod.mp (hpSub hxy)).2
        exact ⟨y, ZFSet.mem_sep.mpr ⟨hxy, x, hx, y, hy2, rfl⟩,
          fun y' hy' => hpFn.2 x y' y (ZFSet.sep_subset hy') hxy⟩⟩
    refine ⟨h, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hhTwo⟩, d, hd, h, hhTwo, rfl,
      α, hα1, hdα, p, hpP, hαp, ZFSet.sep_subset⟩, fun h' hh' => ?_⟩
    obtain ⟨_, _, _, _, hh'Two, hp', α', _, hdα', p', _, hα'p', hh'Sub⟩ := ZFSet.mem_sep.mp hh'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hαEq : α' = α := (isFunction_of_isFunc hPickFunc).2 d α' α hdα' hdα
    have hpEq : p' = p := (isFunction_of_isFunc hfFunc).2 α p' p (hαEq ▸ hα'p') hαp
    have hh'Fn := ((TransitiveModel.mem_funsIn hrM h2M).mp hh'Two).2
    ext z; constructor
    · intro hz
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hh'Fn.1 hz)
      exact ZFSet.mem_sep.mpr ⟨hpEq ▸ hh'Sub hz, x, hx, y, hy, rfl⟩
    · intro hz
      obtain ⟨hzp, x, hx, y, _, rfl⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨y', hxy', _⟩ := hh'Fn.2 x hx
      exact (hpFn.2 x y' y (hpEq ▸ hh'Sub hxy') hzp) ▸ hxy'
  obtain ⟨h, hhTwo, hB'M, hB'Unc⟩ := exists_uncountable_fiber hBM hFrM
    hRestrM hRestrFunc hBUnc (isCountableIn_funsIn_two_of_isFiniteIn hrM hrFin)
  let B' := ZFSet.sep (fun d => ZFSet.pair d h ∈ restr) B
  let U := ran (restrict pick B')
  have hUM : U ∈ M := ran_mem (restrict_mem hPickM hB'M)
  have hUSub : U ⊆ aleph1In M := fun α hα => by
    obtain ⟨d, hdα⟩ := mem_ran.mp hα
    exact (ZFSet.pair_mem_prod.mp (hPickFunc.1 (mem_restrict.mp hdα).1)).2
  have hB'InjU : HasInjectionIn M B' U := by
    refine ⟨restrict pick B', restrict_mem hPickM hB'M, ⟨fun z hz => ?_, fun d hd => ?_⟩,
      fun d₁ hd₁ d₂ hd₂ α _ h1 h2 => ?_⟩
    · obtain ⟨_, d, hd, α, rfl⟩ := mem_restrict.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hd, mem_ran.mpr ⟨d, hz⟩⟩
    · obtain ⟨α, hdα, hU⟩ := hPickFunc.2 d (ZFSet.sep_subset hd)
      exact ⟨α, mem_restrict.mpr ⟨hdα, d, hd, α, rfl⟩,
        fun α' hα' => hU α' (mem_restrict.mp hα').1⟩
    · obtain ⟨_, _, _, _, _, hp1, hαd1, _⟩ := ZFSet.mem_sep.mp (mem_restrict.mp h1).1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, hαd2, _⟩ := ZFSet.mem_sep.mp (mem_restrict.mp h2).1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact (isFunction_of_isFunc hDomMapFunc).2 α d₁ d₂ hαd1 hαd2
  refine ⟨U, hUM, hUSub,
    fun hUCnt => hB'Unc (isCountableIn_of_hasInjectionIn hB'M hUM hB'InjU hUCnt),
    fun α₁ hα₁ α₂ hα₂ => ?_⟩
  obtain ⟨d₁, hd₁α₁⟩ := mem_ran.mp hα₁
  obtain ⟨d₂, hd₂α₂⟩ := mem_ran.mp hα₂
  obtain ⟨hP1, _, hd₁B', _, hpeq1⟩ := mem_restrict.mp hd₁α₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq1
  obtain ⟨hP2, _, hd₂B', _, hpeq2⟩ := mem_restrict.mp hd₂α₂
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq2
  obtain ⟨hd₁B, hR1⟩ := ZFSet.mem_sep.mp hd₁B'
  obtain ⟨hd₂B, hR2⟩ := ZFSet.mem_sep.mp hd₂B'
  obtain ⟨_, _, _, _, _, hrp1, α₁', _, hP1', p₁, hp₁P, hα₁p₁, hhSub1⟩ := ZFSet.mem_sep.mp hR1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hrp1
  obtain ⟨_, _, _, _, _, hrp2, α₂', _, hP2', p₂, hp₂P, hα₂p₂, hhSub2⟩ := ZFSet.mem_sep.mp hR2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hrp2
  have hα₁Eq : α₁' = α₁ := (isFunction_of_isFunc hPickFunc).2 d₁ α₁' α₁ hP1' hP1
  have hα₂Eq : α₂' = α₂ := (isFunction_of_isFunc hPickFunc).2 d₂ α₂' α₂ hP2' hP2
  rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) (hα₁Eq ▸ hα₁p₁),
    apply_eq_of_mem (isFunction_of_isFunc hfFunc) (hα₂Eq ▸ hα₂p₂)]
  by_cases hdeq : d₁ = d₂
  · have hαEq : α₁ = α₂ := (isFunction_of_isFunc hPickFunc).2 d₁ α₁ α₂ hP1 (hdeq ▸ hP2)
    have hpEq : p₁ = p₂ :=
      (isFunction_of_isFunc hfFunc).2 α₁ p₁ p₂ (hα₁Eq ▸ hα₁p₁) (hαEq ▸ hα₂Eq ▸ hα₂p₂)
    exact hpEq ▸ ⟨p₁, hp₁P, poset.le_refl p₁ hp₁P, poset.le_refl p₁ hp₁P⟩
  · refine cohenPoset_union_compat hκM hp₁P hp₂P fun x y₁ y₂ hx1 hx2 => ?_
    obtain ⟨_, _, _, _, _, hpp1, hα₁d₁, _⟩ := ZFSet.mem_sep.mp hP1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpp1
    obtain ⟨_, _, _, _, _, hpp2, hα₂d₂, _⟩ := ZFSet.mem_sep.mp hP2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpp2
    have hd1Eq : d₁ = dom p₁ := (hDomSpec α₁ d₁ hα₁d₁).trans
      (by rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) (hα₁Eq ▸ hα₁p₁)])
    have hd2Eq : d₂ = dom p₂ := (hDomSpec α₂ d₂ hα₂d₂).trans
      (by rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) (hα₂Eq ▸ hα₂p₂)])
    have hxr : x ∈ r := by
      rw [← hBRoot d₁ hd₁B d₂ hd₂B hdeq, ZFSet.mem_inter, hd1Eq, hd2Eq]
      exact ⟨mem_dom.mpr ⟨y₁, hx1⟩, mem_dom.mpr ⟨y₂, hx2⟩⟩
    obtain ⟨y, hxyh, _⟩ := ((TransitiveModel.mem_funsIn hrM h2M).mp hhTwo).2.2 x hxr
    have hp₁Fn := ((mem_cohenPoset_P hκM).mp hp₁P).2.2.1
    have hp₂Fn := ((mem_cohenPoset_P hκM).mp hp₂P).2.2.1
    exact (hp₁Fn.2 x y₁ y hx1 (hhSub1 hxyh)).trans (hp₂Fn.2 x y y₂ (hhSub2 hxyh) hx2)

/-- Every `ω₁`-indexed family `f : ω₁ → Add(ω, κ)` in `M` admits an uncountable `U ⊆ ω₁` (`U ∈ M`)
whose conditions are pairwise compatible. -/
theorem cohenPoset_precaliber_aleph1 {κ f : ZFSet.{u}} (hκM : κ ∈ M) (hfM : f ∈ M)
    (hfFunc : ZFSet.IsFunc (aleph1In M) (cohenPoset M κ hκM).P f) :
    ∃ U ∈ M, U ⊆ aleph1In M ∧ ¬ IsCountableIn M U ∧
      ∀ α ∈ U, ∀ β ∈ U, (cohenPoset M κ hκM).Compat (apply f α) (apply f β) := by
  let poset := cohenPoset M κ hκM
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hκWM := TransitiveModel.prod_mem hκM hW
  have hPκWM := TransitiveModel.powersetIn_mem hκWM
  -- Map each `α ∈ ω₁` to `dom (apply f α) ∈ 𝒫(κ × ω)`.
  let domMap := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M,
      ∃ d ∈ TransitiveModel.powersetIn M (ZFSet.prod κ ZFSet.omega), pr = ZFSet.pair α d ∧
        ∃ p ∈ poset.P, ZFSet.pair α p ∈ f ∧ (∀ x ∈ d, x ∈ dom p) ∧ (∀ x ∈ dom p, x ∈ d))
    (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M (ZFSet.prod κ ZFSet.omega)))
  have hDomMapM : domMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair α d ∧
          ∃ p ∈ ρ 3, ZFSet.pair α p ∈ ρ 4 ∧ (∀ x ∈ d, x ∈ dom p) ∧ (∀ x ∈ dom p, x ∈ d)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
           (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, TransitiveModel.powersetIn M (ZFSet.prod κ ZFSet.omega), poset.P, f]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact h1M
        · exact hPκWM
        · exact poset.P_mem
        · exact hfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M hPκWM)
  have hDomMapFunc : ZFSet.IsFunc (aleph1In M) (ran domMap) domMap := by
    refine ⟨fun z hz => ?_, fun α hα => ?_⟩
    · obtain ⟨α, hα, d, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hz⟩⟩
    · obtain ⟨p, hαp, _⟩ := hfFunc.2 α hα
      have hpP : p ∈ poset.P := (ZFSet.pair_mem_prod.mp (hfFunc.1 hαp)).2
      obtain ⟨hpM, hpSub, _, _⟩ := (mem_cohenPoset_P hκM).mp hpP
      have hdP : dom p ∈ TransitiveModel.powersetIn M (ZFSet.prod κ ZFSet.omega) :=
        (TransitiveModel.mem_powersetIn hκWM).mpr ⟨dom_mem hpM, fun x hx =>
          let ⟨y, hxy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hpSub hxy)).1⟩
      refine ⟨dom p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hdP⟩, α, hα, dom p, hdP,
        rfl, p, hpP, hαp, fun _ h => h, fun _ h => h⟩, fun d' hd' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, p', _, hαp', h1, h2⟩ := ZFSet.mem_sep.mp hd'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hpEq : p' = p := (isFunction_of_isFunc hfFunc).2 α p' p hαp' hαp
      exact ZFSet.ext fun x => ⟨fun hx => hpEq ▸ h1 x hx, fun hx => h2 x (hpEq.symm ▸ hx)⟩
  let D := ran domMap
  have hDM : D ∈ M := ran_mem hDomMapM
  have hDFin : ∀ d ∈ D, IsFiniteIn M d := by
    intro d hd
    obtain ⟨α, hαd⟩ := mem_ran.mp hd
    obtain ⟨_, _, _, _, _, hp, p, hpP, _, h1, h2⟩ := ZFSet.mem_sep.mp hαd
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hdEq : d = dom p := ZFSet.ext fun x => ⟨h1 x, h2 x⟩
    exact hdEq ▸ ((mem_cohenPoset_P hκM).mp hpP).2.2.2
  by_cases hDCnt : IsCountableIn M D
  · -- Countably many domains: pigeonhole onto one domain `d`, then onto one `p ∈ funsIn M d 2`.
    obtain ⟨d, hdD, hWM, hWUnc⟩ := exists_uncountable_fiber h1M hDM hDomMapM hDomMapFunc
      not_isCountableIn_aleph1In hDCnt
    have hdM : d ∈ M := hTrans hDM hdD
    have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
    let W := ZFSet.sep (fun α => ZFSet.pair α d ∈ domMap) (aleph1In M)
    have hWSub : W ⊆ aleph1In M := ZFSet.sep_subset
    have hfWFunc : ZFSet.IsFunc W (TransitiveModel.funsIn M d (zfNat.{u} 2)) (restrict f W) := by
      refine ⟨fun z hz => ?_, fun α hα => ?_⟩
      · obtain ⟨hzf, α, hαW, p, rfl⟩ := mem_restrict.mp hz
        have hαd := (ZFSet.mem_sep.mp hαW).2
        obtain ⟨_, _, _, _, _, hp, p', hp'P, hαp', h1, h2⟩ := ZFSet.mem_sep.mp hαd
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hpEq : p = p' := (isFunction_of_isFunc hfFunc).2 α p p' hzf hαp'
        obtain ⟨hpM, hpSub, hpFn, _⟩ := (mem_cohenPoset_P hκM).mp (hpEq ▸ hp'P)
        have hdomEq : dom p = d := ZFSet.ext fun x => ⟨fun hx => h2 x (hpEq ▸ hx),
          fun hx => hpEq.symm ▸ h1 x hx⟩
        refine ZFSet.pair_mem_prod.mpr ⟨hαW, (TransitiveModel.mem_funsIn hdM h2M).mpr
          ⟨hpM, fun u hu => ?_, fun x hx => ?_⟩⟩
        · obtain ⟨x, y, rfl⟩ := hpFn.1 u hu
          exact ZFSet.pair_mem_prod.mpr
            ⟨hdomEq ▸ mem_dom.mpr ⟨y, hu⟩, (ZFSet.pair_mem_prod.mp (hpSub hu)).2⟩
        · obtain ⟨y, hxy⟩ := mem_dom.mp (hdomEq.symm ▸ hx)
          exact ⟨y, hxy, fun y' hy' => hpFn.2 x y' y hy' hxy⟩
      · obtain ⟨p, hαp, hU⟩ := hfFunc.2 α (hWSub hα)
        exact ⟨p, mem_restrict.mpr ⟨hαp, α, hα, p, rfl⟩,
          fun p' hp' => hU p' (mem_restrict.mp hp').1⟩
    obtain ⟨p, hpTwo, hUM, hUUnc⟩ := exists_uncountable_fiber hWM
      (TransitiveModel.funsIn_mem hdM h2M) (restrict_mem hfM hWM) hfWFunc hWUnc
      (isCountableIn_funsIn_two_of_isFiniteIn hdM (hDFin d hdD))
    refine ⟨ZFSet.sep (fun α => ZFSet.pair α p ∈ restrict f W) W, hUM,
      fun α hα => hWSub (ZFSet.sep_subset hα), hUUnc, fun α hα β hβ => ?_⟩
    have hαf := (mem_restrict.mp (ZFSet.mem_sep.mp hα).2).1
    have hβf := (mem_restrict.mp (ZFSet.mem_sep.mp hβ).2).1
    have hpP : p ∈ poset.P := (ZFSet.pair_mem_prod.mp (hfFunc.1 hαf)).2
    rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hαf,
      apply_eq_of_mem (isFunction_of_isFunc hfFunc) hβf]
    exact ⟨p, hpP, poset.le_refl p hpP, poset.le_refl p hpP⟩
  · exact cohenPoset_precaliber_delta_case hκM hfM hfFunc hDomMapM hDomMapFunc (fun α d hαd => by
        obtain ⟨_, _, _, _, _, hp, p, _, hαp, h1, h2⟩ := ZFSet.mem_sep.mp hαd
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hαp]
        exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩) hDCnt hDFin

/-- Choice in the ground model. Suppose that `F : ω₁ × T → antichainsIn M (Add(ω, κ))` and that for
every `α ∈ ω₁` some condition `p ≤ p₀` lies below a member of `F(α, t)` for some `t ∈ T`. Then there
are `f : ω₁ → Add(ω, κ)` and `h : ω₁ → T` in `M` which choose such `p` and `t` for every `α ∈ ω₁`.
-/
private theorem cohenPoset_souslin_pick {κ T F p₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hTM : T ∈ M) (hFM : F ∈ M) (hp₀M : p₀ ∈ M)
    (hFFunc : ZFSet.IsFunc (ZFSet.prod (aleph1In M) T)
      (antichainsIn M (cohenPoset M κ hκM)) F)
    (hEx : ∀ α ∈ aleph1In M, ∃ p ∈ (cohenPoset M κ hκM).P, ∃ t ∈ T,
      ZFSet.pair p p₀ ∈ (cohenPoset M κ hκM).le ∧
      ∃ q ∈ apply F (ZFSet.pair α t), ZFSet.pair p q ∈ (cohenPoset M κ hκM).le) :
    ∃ f ∈ M, ZFSet.IsFunc (aleph1In M) (cohenPoset M κ hκM).P f ∧
    ∃ h ∈ M, ZFSet.IsFunc (aleph1In M) T h ∧
      ∀ α ∈ aleph1In M,
        ZFSet.pair (apply f α) p₀ ∈ (cohenPoset M κ hκM).le ∧
        ∃ q ∈ apply F (ZFSet.pair α (apply h α)),
          ZFSet.pair (apply f α) q ∈ (cohenPoset M κ hκM).le := by
  let poset := cohenPoset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPTM := TransitiveModel.prod_mem poset.P_mem hTM
  obtain ⟨γ, hγM, hγOrd, e, heM, heSurj⟩ := TransitiveModel.choice hPTM
  have hGoodIff : ∀ α ∈ aleph1In M, ∀ p ∈ poset.P, ∀ t ∈ T,
      (ZFSet.pair p p₀ ∈ poset.le ∧ ∃ q ∈ apply F (ZFSet.pair α t), ZFSet.pair p q ∈ poset.le) ↔
      (ZFSet.pair p p₀ ∈ poset.le ∧ ∃ A ∈ ran F,
        (∃ u ∈ ZFSet.prod (aleph1In M) T, u = ZFSet.pair α t ∧ ZFSet.pair u A ∈ F) ∧
        ∃ q ∈ A, ZFSet.pair p q ∈ poset.le) := by
    intro α hα p _ t ht
    have hαt : ZFSet.pair α t ∈ ZFSet.prod (aleph1In M) T := ZFSet.pair_mem_prod.mpr ⟨hα, ht⟩
    have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hαt)
    refine and_congr_right fun _ => ⟨fun ⟨q, hq, hpq⟩ =>
      ⟨apply F (ZFSet.pair α t), mem_ran.mpr ⟨_, hPairF⟩, ⟨_, hαt, rfl, hPairF⟩, q, hq, hpq⟩,
      fun ⟨A, _, ⟨_, _, rfl, huA⟩, q, hq, hpq⟩ =>
        ⟨q, ((isFunction_of_isFunc hFFunc).2 _ A _ huA hPairF) ▸ hq, hpq⟩⟩
  let Good (α p t : ZFSet.{u}) : Prop :=
    ZFSet.pair p p₀ ∈ poset.le ∧ ∃ q ∈ apply F (ZFSet.pair α t), ZFSet.pair p q ∈ poset.le
  -- Pick for each `α ∈ ω₁` the `∈`-least `ξ ∈ γ` with `e(ξ) = (p, t)` satisfying `Good α p t`.
  let sel := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ z ∈ ZFSet.prod poset.P T,
      pr = ZFSet.pair α z ∧ ∃ p ∈ poset.P, ∃ t ∈ T, z = ZFSet.pair p t ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ z ∈ e ∧ Good α p t ∧
        ∀ ξ' ∈ ξ, ∀ z' ∈ ZFSet.prod poset.P T, ZFSet.pair ξ' z' ∈ e →
          ∀ p' ∈ poset.P, ∀ t' ∈ T, z' = ZFSet.pair p' t' → ¬ Good α p' t')
    (ZFSet.prod (aleph1In M) (ZFSet.prod poset.P T))
  have hSelM : sel ∈ M := by
    -- `GoodR α p t` in env with `p0, le, F, W1T` at given offsets:
    let goodRaw (iα ip it ip0 ile iF iW1T : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ ip) (ρ ip0) ∈ ρ ile ∧ ∃ A ∈ ran (ρ iF),
          (∃ u ∈ ρ iW1T, u = ZFSet.pair (ρ iα) (ρ it) ∧ ZFSet.pair u A ∈ ρ iF) ∧
          ∃ q ∈ A, ZFSet.pair (ρ ip) q ∈ ρ ile) :=
      (PureDelta0.pair_mem ip ip0 ile).and (PureDelta0.bex_ran iF
        ((PureDelta0.bex (iW1T + 1) ((PureDelta0.isPair (iα + 2) (it + 2) 0).and
          (PureDelta0.pair_mem 0 1 (iF + 2)))).and
         (PureDelta0.bex 0 (PureDelta0.pair_mem (ip + 2) 0 (ile + 2)))))
    -- Env: `0=pr, 1=ω₁, 2=P×T, 3=P, 4=T, 5=γ, 6=e, 7=p0, 8=le, 9=F, 10=ω₁×T`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair α z ∧ ∃ p ∈ ρ 3, ∃ t ∈ ρ 4, z = ZFSet.pair p t ∧
          ∃ ξ ∈ ρ 5, ZFSet.pair ξ z ∈ ρ 6 ∧
            (ZFSet.pair p (ρ 7) ∈ ρ 8 ∧ ∃ A ∈ ran (ρ 9),
              (∃ u ∈ ρ 10, u = ZFSet.pair α t ∧ ZFSet.pair u A ∈ ρ 9) ∧
              ∃ q ∈ A, ZFSet.pair p q ∈ ρ 8) ∧
            ∀ ξ' ∈ ξ, ∀ z' ∈ ρ 2, ZFSet.pair ξ' z' ∈ ρ 6 →
              ∀ p' ∈ ρ 3, ∀ t' ∈ ρ 4, z' = ZFSet.pair p' t' →
                ¬ (ZFSet.pair p' (ρ 7) ∈ ρ 8 ∧ ∃ A ∈ ran (ρ 9),
                  (∃ u ∈ ρ 10, u = ZFSet.pair α t' ∧ ZFSet.pair u A ∈ ρ 9) ∧
                  ∃ q ∈ A, ZFSet.pair p' q ∈ ρ 8)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 3 11).and
            ((goodRaw 4 2 1 12 13 14 15).and
             (PureDelta0.ball 0 (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 13).imp
               (PureDelta0.ball 10 (PureDelta0.ball 12 ((PureDelta0.isPair 1 0 2).imp
                 (goodRaw 8 1 0 16 17 18 19).not))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, ZFSet.prod poset.P T, poset.P, T, γ, e, p₀, poset.le, F,
       ZFSet.prod (aleph1In M) T] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hPTM
        · exact poset.P_mem
        · exact hTM
        · exact hγM
        · exact heM
        · exact hp₀M
        · exact poset.le_mem
        · exact hFM
        · exact TransitiveModel.prod_mem h1M hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun α => and_congr_right fun hα => exists_congr fun z =>
        and_congr_right fun _ => and_congr_right fun _ => exists_congr fun p =>
        and_congr_right fun hp => exists_congr fun t => and_congr_right fun ht =>
        and_congr_right fun _ => exists_congr fun ξ => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr (hGoodIff α hα p hp t ht).symm
          (forall_congr' fun ξ' => imp_congr_right fun _ => forall_congr' fun z' =>
            imp_congr_right fun _ => imp_congr_right fun _ => forall_congr' fun p' =>
            imp_congr_right fun hp' => forall_congr' fun t' => imp_congr_right fun ht' =>
            imp_congr_right fun _ => not_congr (hGoodIff α hα p' hp' t' ht').symm))
      (TransitiveModel.prod_mem h1M hPTM)
  have hSelFunc : ZFSet.IsFunc (aleph1In M) (ZFSet.prod poset.P T) sel := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨p₀', hp₀'P, t₀, ht₀T, hG₀⟩ := hEx α hα
    obtain ⟨ξ₀, hξ₀γ, heξ₀⟩ := heSurj.2 (ZFSet.pair p₀' t₀) (ZFSet.pair_mem_prod.mpr ⟨hp₀'P, ht₀T⟩)
    let S : Set Ordinal.{u} := { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ p ∈ poset.P, ∃ t ∈ T,
      ZFSet.pair ξ (ZFSet.pair p t) ∈ e ∧ Good α p t }
    obtain ⟨ξ, hξγ, hξrk, p, hpP, t, htT, heξ, hG⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, p₀', hp₀'P, t₀, ht₀T, heξ₀, hG₀⟩
    have hMin : ∀ ξ' ∈ ξ, ∀ z' ∈ ZFSet.prod poset.P T, ZFSet.pair ξ' z' ∈ e →
        ∀ p' ∈ poset.P, ∀ t' ∈ T, z' = ZFSet.pair p' t' → ¬ Good α p' t' := by
      rintro ξ' hξ' _ _ he' p' hp' t' ht' rfl hG'
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ', hγOrd.isTransitive _ hξγ hξ', rfl, p', hp', t', ht', he', hG'⟩
        (hξrk ▸ ZFSet.rank_lt_of_mem hξ')
    refine ⟨ZFSet.pair p t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hα, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩⟩, α, hα, ZFSet.pair p t,
      ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, p, hpP, t, htT, rfl, ξ, hξγ, heξ, hG, hMin⟩,
      fun z' hz' => ?_⟩
    obtain ⟨_, _, _, _, hz'PT, hp', p', hp'P, t', ht'T, rfl, ξ', hξ'γ, heξ', hG', hMin'⟩ :=
      ZFSet.mem_sep.mp hz'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with hlt | heq | hgt
    · exact (hMin ξ' hlt _ hz'PT heξ' p' hp'P t' ht'T rfl hG').elim
    · exact (isFunction_of_isFunc heSurj.1).2 ξ _ _ (heq ▸ heξ') heξ
    · exact (hMin' ξ hgt _ (ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩) heξ p hpP t htT rfl hG).elim
  -- Project `sel : ω₁ → P × T` onto `f : ω₁ → P` and `h : ω₁ → T`.
  let f := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ p ∈ poset.P, pr = ZFSet.pair α p ∧
      ∃ t ∈ T, ∃ z ∈ ZFSet.prod poset.P T, z = ZFSet.pair p t ∧ ZFSet.pair α z ∈ sel)
    (ZFSet.prod (aleph1In M) poset.P)
  let h := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ t ∈ T, pr = ZFSet.pair α t ∧
      ∃ p ∈ poset.P, ∃ z ∈ ZFSet.prod poset.P T, z = ZFSet.pair p t ∧ ZFSet.pair α z ∈ sel)
    (ZFSet.prod (aleph1In M) T)
  have hfM : f ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair α p ∧
          ∃ t ∈ ρ 3, ∃ z ∈ ρ 4, z = ZFSet.pair p t ∧ ZFSet.pair α z ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 2 1 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, T, ZFSet.prod poset.P T, sel]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact poset.P_mem
        · exact hTM
        · exact hPTM
        · exact hSelM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M poset.P_mem)
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair α t ∧
          ∃ p ∈ ρ 3, ∃ z ∈ ρ 4, z = ZFSet.pair p t ∧ ZFSet.pair α z ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 2 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, T, poset.P, ZFSet.prod poset.P T, sel]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hTM
        · exact poset.P_mem
        · exact hPTM
        · exact hSelM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M hTM)
  have hfFunc : ZFSet.IsFunc (aleph1In M) poset.P f := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨z, hαz, hU⟩ := hSelFunc.2 α hα
    obtain ⟨p, hpP, t, htT, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hαz)).2
    refine ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hpP⟩, α, hα, p, hpP, rfl,
      t, htT, ZFSet.pair p t, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, hαz⟩, fun p' hp' => ?_⟩
    obtain ⟨_, _, _, _, _, hpeq, t', _, z', _, rfl, hαz'⟩ := ZFSet.mem_sep.mp hp'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    exact (ZFSet.pair_inj.mp (hU _ hαz')).1
  have hhFunc : ZFSet.IsFunc (aleph1In M) T h := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨z, hαz, hU⟩ := hSelFunc.2 α hα
    obtain ⟨p, hpP, t, htT, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hαz)).2
    refine ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, htT⟩, α, hα, t, htT, rfl,
      p, hpP, ZFSet.pair p t, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, hαz⟩, fun t' ht' => ?_⟩
    obtain ⟨_, _, _, _, _, hpeq, p', _, z', _, rfl, hαz'⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    exact (ZFSet.pair_inj.mp (hU _ hαz')).2
  refine ⟨f, hfM, hfFunc, h, hhM, hhFunc, fun α hα => ?_⟩
  obtain ⟨z, hαz, _⟩ := hSelFunc.2 α hα
  obtain ⟨_, _, _, _, _, hpeq, p, hpP, t, htT, rfl, _, _, _, hG, _⟩ := ZFSet.mem_sep.mp hαz
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
  have hαp : ZFSet.pair α p ∈ f := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hpP⟩,
    α, hα, p, hpP, rfl, t, htT, ZFSet.pair p t, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, hαz⟩
  have hαt : ZFSet.pair α t ∈ h := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, htT⟩,
    α, hα, t, htT, rfl, p, hpP, ZFSet.pair p t, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, hαz⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hαp,
    apply_eq_of_mem (isFunction_of_isFunc hhFunc) hαt]
  exact hG

/-- Forcing with `Add(ω, κ)` (`κ ∈ M`) preserves every ground-model normal binary Souslin tree `T
∈ M`. -/
theorem cohenPoset_preserves_binarySouslinTree (M : CTM.{u}) {κ T : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (hTM : T ∈ M.carrier) (hST : IsBinarySouslinTreeIn M.carrier T) :
    let MG := (M.extend (cohenPoset M.carrier κ hκM) hG).carrier
    IsBinarySouslinTreeIn MG T := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  obtain ⟨hLevels, hNe, hInit, hSplit, hNorm, hNoUnc⟩ := hST
  refine ⟨h1Eq.symm ▸ hLevels, hNe, hInit, hSplit, h1Eq.symm ▸ hNorm, ?_⟩
  intro A hAMG hAT hAnti
  by_contra hAUnc
  -- Get an injection `g : ω₁^{MG} ↪ A` in `MG` and a `poset`-name `σ ∈ M` for `g`.
  obtain ⟨g, hgMG, hgInj⟩ :=
    hasInjectionIn_aleph1_of_not_isCountableIn (M := MG) hAMG hAUnc
  obtain ⟨σ, hσM, hσName, rfl⟩ := hgMG
  -- Build the `ZFFormula` `φInj` for `(0 = ω₁, 1 = T, 2 = σ)` saying `σ` maps every `α ∈ ω₁` to
  -- some `t ∈ T` and maps distinct `α, β ∈ ω₁` to `⊆`-incomparable nodes of `T`.
  let φInj : ZFFormula :=
    (ZFFormula.ball 0 (ZFFormula.bex 2 (ZFFormula.bex 4 (ZFFormula.isPair 2 1 0)))).and
    (ZFFormula.ball 0 (ZFFormula.ball 1 (ZFFormula.ball 3 (ZFFormula.ball 4
      ((ZFFormula.bex 6 (ZFFormula.isPair 4 2 0)).imp
        ((ZFFormula.bex 6 (ZFFormula.isPair 3 1 0)).imp
          ((ZFFormula.eq 3 2).not.imp (ZFFormula.subset 1 0).not)))))))
  let ρ : ℕ → ZFSet.{u} := envCons (check poset.one (aleph1In M.carrier))
    (envCons (check poset.one T) (envCons σ (fun _ => ∅)))
  have hρM : ∀ i, ρ i ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact fun
      | 0 => check_mem poset.one_mem aleph1In_mem
      | 1 => check_mem poset.one_mem hTM
      | 2 => hσM
      | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => isName_check poset.one_mem_P _
    | 2 => hσName | _ + 3 => isName_empty poset.P
  have hReal : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φInj (val H ∘ ρ) ↔
        (∀ α ∈ aleph1In M.carrier, ∃ t ∈ T, ZFSet.pair α t ∈ val H σ) ∧
        (∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, ∀ t₁ ∈ T, ∀ t₂ ∈ T,
          ZFSet.pair α t₁ ∈ val H σ → ZFSet.pair β t₂ ∈ val H σ → α ≠ β → ¬ (t₁ ⊆ t₂))) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have h1H : aleph1In M.carrier ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem (aleph1In_mem (M := M.carrier))
    have hTH : T ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem hTM
    have hσH : val H σ ∈ genericExtension M.carrier poset.P H := ⟨σ, hσM, hσName, rfl⟩
    dsimp only [φInj]
    rw [realize_and,
      realize_ball_of_transitive hTransH (by simpa [ρ, val_check hH.one_mem] using h1H),
      realize_ball_of_transitive hTransH (by simpa [ρ, val_check hH.one_mem] using h1H)]
    simp only [Function.comp_apply, ρ, envCons_zero, val_check hH.one_mem]
    refine and_congr (forall_congr' fun α => imp_congr_right fun hα => ?_)
      (forall_congr' fun α => imp_congr_right fun hα => ?_)
    · rw [realize_bex_of_transitive hTransH (by simpa [val_check hH.one_mem] using hTH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine exists_congr fun t => and_congr_right fun ht => ?_
      rw [realize_bex_of_transitive hTransH (by simpa using hσH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      exact ⟨fun ⟨pr, hpr, hp⟩ => by
          have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
          simpa only using this ▸ hpr,
        fun hmem => ⟨ZFSet.pair α t, hmem,
          (ZFFormula.realize_isPair hTransH (hTransH hσH hmem)).mpr (by simp)⟩⟩
    · rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using h1H)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun β => imp_congr_right fun hβ => ?_
      rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hTH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun t₁ => imp_congr_right fun ht₁ => ?_
      rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hTH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun t₂ => imp_congr_right fun ht₂ => ?_
      rw [realize_imp, realize_imp, realize_imp, realize_not, realize_not, realize_eq,
        ZFFormula.realize_subset hTransH (hTransH hTH ht₁),
        realize_bex_of_transitive hTransH (by simpa using hσH),
        realize_bex_of_transitive hTransH (by simpa using hσH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      have hPair1 : (∃ pr ∈ val H σ,
            Realize (genericExtension M.carrier poset.P H) (ZFFormula.isPair 4 2 0)
              (envCons pr (envCons t₂ (envCons t₁ (envCons β (envCons α
                (val H ∘ envCons (check poset.one (aleph1In M.carrier))
                  (envCons (check poset.one T) (envCons σ fun x => ∅))))))))) ↔
          ZFSet.pair α t₁ ∈ val H σ :=
        ⟨fun ⟨pr, hpr, hp⟩ => by
            have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
            simpa only using this ▸ hpr,
         fun hm => ⟨ZFSet.pair α t₁, hm,
            (ZFFormula.realize_isPair hTransH (hTransH hσH hm)).mpr (by simp)⟩⟩
      have hPair2 : (∃ pr ∈ val H σ,
            Realize (genericExtension M.carrier poset.P H) (ZFFormula.isPair 3 1 0)
              (envCons pr (envCons t₂ (envCons t₁ (envCons β (envCons α
                (val H ∘ envCons (check poset.one (aleph1In M.carrier))
                  (envCons (check poset.one T) (envCons σ fun x => ∅))))))))) ↔
          ZFSet.pair β t₂ ∈ val H σ :=
        ⟨fun ⟨pr, hpr, hp⟩ => by
            have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
            simpa only using this ▸ hpr,
         fun hm => ⟨ZFSet.pair β t₂, hm,
            (ZFFormula.realize_isPair hTransH (hTransH hσH hm)).mpr (by simp)⟩⟩
      simp only [hPair1, hPair2]
  have hRealG : Realize MG φInj (val G ∘ ρ) := (hReal G hG).mpr ⟨fun α hα => by
      obtain ⟨t, hαt, _⟩ := hgInj.1.2 α (h1Eq.symm ▸ hα)
      exact ⟨t, hAT (ZFSet.pair_mem_prod.mp (hgInj.1.1 hαt)).2, hαt⟩,
    fun α hα β hβ t₁ _ t₂ _ h1 h2 hne => by
      have ht₁A := (ZFSet.pair_mem_prod.mp (hgInj.1.1 h1)).2
      have ht₂A := (ZFSet.pair_mem_prod.mp (hgInj.1.1 h2)).2
      have htne : t₁ ≠ t₂ := fun h => hne (hgInj.2 α (h1Eq.symm ▸ hα) β (h1Eq.symm ▸ hβ) t₁
        ht₁A h1 (h ▸ h2))
      exact hAnti t₁ ht₁A t₂ ht₂A htne⟩
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φInj hρM hρN).mp hRealG
  -- Now work entirely in `M.carrier`!
  have : TransitiveModel M.carrier := M.model
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := TransitiveModel.trans poset.P_mem hp₀P
  have h1TM : ZFSet.prod (aleph1In M.carrier) T ∈ M.carrier :=
    TransitiveModel.prod_mem aleph1In_mem hTM
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset h1TM hσM hσName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn h1TM (antichainsIn_mem poset)).mp hFFuns
  have hExPick : ∀ α ∈ aleph1In M.carrier, ∃ p ∈ poset.P, ∃ t ∈ T,
      ZFSet.pair p p₀ ∈ poset.le ∧
      ∃ q ∈ apply F (ZFSet.pair α t), ZFSet.pair p q ∈ poset.le := by
    intro α hα
    obtain ⟨H, hH, hp₀H⟩ := exists_generic M poset hp₀P
    have hRH := (hReal H hH).mp ((truth_lemma hH φInj hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)
    obtain ⟨t, htT, hαtH⟩ := hRH.1 α hα
    obtain ⟨q, hqF, hqH⟩ :=
      (hFIff (ZFSet.pair α t) (ZFSet.pair_mem_prod.mpr ⟨hα, htT⟩) H hH).mp hαtH
    obtain ⟨p, hpH, hpp₀, hpq⟩ := hH.directed hp₀H hqH
    exact ⟨p, hH.subset hpH, t, htT, hpp₀, q, hqF, hpq⟩
  obtain ⟨f, hfM, hfFunc, h, hhM, hhFunc, hPickSpec⟩ :=
    cohenPoset_souslin_pick hκM hTM hFM hp₀M hFFunc hExPick
  obtain ⟨U, hUM, hUSub, hUUnc, hUCompat⟩ := cohenPoset_precaliber_aleph1 hκM hfM hfFunc
  let B := ran (restrict h U)
  have hBM : B ∈ M.carrier := ran_mem (restrict_mem hhM hUM)
  have hBSub : B ⊆ T := fun t ht => by
    obtain ⟨α, hαt⟩ := mem_ran.mp ht
    exact (ZFSet.pair_mem_prod.mp (hhFunc.1 (mem_restrict.mp hαt).1)).2
  -- Distinct `α, β ∈ U` have compatible `f(α), f(β) ≤ p₀`, forcing `¬ (h(α) ⊆ h(β))`!
  have hIncomp : ∀ α ∈ U, ∀ β ∈ U, α ≠ β → ¬ (apply h α ⊆ apply h β) := by
    intro α hαU β hβU hne
    obtain ⟨hαp₀, qα, hqαF, hαqα⟩ := hPickSpec α (hUSub hαU)
    obtain ⟨hβp₀, qβ, hqβF, hβqβ⟩ := hPickSpec β (hUSub hβU)
    obtain ⟨w, hwP, hwα, hwβ⟩ := hUCompat α hαU β hβU
    obtain ⟨H, hH, hwH⟩ := exists_generic M poset hwP
    have hfαH := hH.upward hwH (apply_mem_codomain hfFunc (hUSub hαU)) hwα
    have hfβH := hH.upward hwH (apply_mem_codomain hfFunc (hUSub hβU)) hwβ
    have hp₀H := hH.upward hfαH hp₀P hαp₀
    have hqαP : qα ∈ poset.P :=
      ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc
        (ZFSet.pair_mem_prod.mpr ⟨hUSub hαU, apply_mem_codomain hhFunc (hUSub hαU)⟩))).2.1 hqαF
    have hqβP : qβ ∈ poset.P :=
      ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc
        (ZFSet.pair_mem_prod.mpr ⟨hUSub hβU, apply_mem_codomain hhFunc (hUSub hβU)⟩))).2.1 hqβF
    have hqαH := hH.upward hfαH hqαP hαqα
    have hqβH := hH.upward hfβH hqβP hβqβ
    have hαtH := (hFIff _ (ZFSet.pair_mem_prod.mpr
      ⟨hUSub hαU, apply_mem_codomain hhFunc (hUSub hαU)⟩) H hH).mpr ⟨qα, hqαF, hqαH⟩
    have hβtH := (hFIff _ (ZFSet.pair_mem_prod.mpr
      ⟨hUSub hβU, apply_mem_codomain hhFunc (hUSub hβU)⟩) H hH).mpr ⟨qβ, hqβF, hqβH⟩
    exact ((hReal H hH).mp ((truth_lemma hH φInj hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)).2
      α (hUSub hαU) β (hUSub hβU) (apply h α) (apply_mem_codomain hhFunc (hUSub hαU))
      (apply h β) (apply_mem_codomain hhFunc (hUSub hβU)) hαtH hβtH hne
  have hBAnti : ∀ s ∈ B, ∀ t ∈ B, s ≠ t → ¬ (s ⊆ t) := by
    intro s hs t ht hne
    obtain ⟨α, hαs⟩ := mem_ran.mp hs
    obtain ⟨β, hβt⟩ := mem_ran.mp ht
    obtain ⟨hs1, _, hαU, _, hp1⟩ := mem_restrict.mp hαs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨ht1, _, hβU, _, hp2⟩ := mem_restrict.mp hβt
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hsEq := apply_eq_of_mem (isFunction_of_isFunc hhFunc) hs1
    have htEq := apply_eq_of_mem (isFunction_of_isFunc hhFunc) ht1
    rw [← hsEq, ← htEq]
    exact hIncomp α hαU β hβU (fun hEq => hne (hsEq.symm.trans (hEq ▸ htEq)))
  have hUInjB : HasInjectionIn M.carrier U B := by
    refine ⟨restrict h U, restrict_mem hhM hUM, ⟨fun z hz => ?_, fun α hα => ?_⟩,
      fun α₁ hα₁ α₂ hα₂ t _ h1 h2 => ?_⟩
    · obtain ⟨_, α, hαU, t, rfl⟩ := mem_restrict.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hαU, mem_ran.mpr ⟨α, hz⟩⟩
    · obtain ⟨t, hαt, hU⟩ := hhFunc.2 α (hUSub hα)
      exact ⟨t, mem_restrict.mpr ⟨hαt, α, hα, t, rfl⟩,
        fun t' ht' => hU t' (mem_restrict.mp ht').1⟩
    · by_contra hne
      have ht1 := apply_eq_of_mem (isFunction_of_isFunc hhFunc) (mem_restrict.mp h1).1
      have ht2 := apply_eq_of_mem (isFunction_of_isFunc hhFunc) (mem_restrict.mp h2).1
      exact hIncomp α₁ hα₁ α₂ hα₂ hne (by rw [ht1, ht2])
  exact hUUnc (isCountableIn_of_hasInjectionIn hUM hBM hUInjB (hNoUnc B hBM hBSub hBAnti))

end CohenPreservation

end TopologyByExample.Forcing
