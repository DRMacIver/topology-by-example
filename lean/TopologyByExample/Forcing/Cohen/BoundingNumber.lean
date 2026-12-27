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
# Cohen forcing keeps a small unbounded family

Over a model of CH, Cohen forcing for any number of reals preserves `𝔟 = ℵ₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section CohenPreservation

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Coordinate support of a nice-name map `F : ω × ω → antichainsIn M (Add(ω, κ))` is countable. -/
private theorem cohenPoset_nice_support_prod_countable {κ F : ZFSet.{u}} (hκM : κ ∈ M)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (cohenPoset M κ hκM))) :
    let I := ZFSet.sep (fun α => ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      ∃ p ∈ apply F pr, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
    I ∈ M ∧ IsCountableIn M I := by
  let poset := cohenPoset M κ hκM
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hWW (antichainsIn_mem poset)).mp hFFuns
  let U := ZFSet.sUnion (ran F)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  have hRanCnt : IsCountableIn M (ran F) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hFM) hWW ⟨F, hFM, ⟨fun z hz => by
        obtain ⟨x, hx, A, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩, hFFunc.2⟩,
      fun A hA => let ⟨x, hxA⟩ := mem_ran.mp hA
        ⟨x, (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).1, hxA⟩⟩ hasInjectionIn_omega_prod_omega
  have hUCnt : IsCountableIn M U := isCountableIn_sUnion_of_isCountableIn (ran_mem hFM) hRanCnt
    fun A hA => by
      obtain ⟨x, hxA⟩ := mem_ran.mp hA
      have hAP := (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).2
      obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp hAP
      exact cohenPoset_hasCCC hκM A hAM hAnti
  have hUSubP : U ⊆ poset.P := fun p hp => by
    obtain ⟨A, hA, hpA⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨x, hxA⟩ := mem_ran.mp hA
    exact ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).2).2.1 hpA
  -- `D = ⋃_{p ∈ U} dom p` is a countable union of finite sets, hence countable; `I` is a
  -- surjective image of `D` (projection onto first coordinate).
  let D := ZFSet.sep (fun u => ∃ p ∈ U, u ∈ dom p) (ZFSet.prod κ ZFSet.omega)
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ρ 0 ∈ dom p) :=
      PureDelta0.bex 1 (PureDelta0.mem_dom 1 0)
    have hD1 := hRaw.toDefinable1 (M := M) [U] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hUM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hκM hW)
  let domF := ZFSet.sep (fun pr => ∃ p ∈ U, ∃ d ∈ TransitiveModel.powersetIn M D,
      pr = ZFSet.pair p d ∧ (∀ u ∈ d, u ∈ dom p) ∧ (∀ u ∈ dom p, u ∈ d))
    (ZFSet.prod U (TransitiveModel.powersetIn M D))
  have hDomFM : domF ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair p d ∧
          (∀ u ∈ d, u ∈ dom p) ∧ (∀ u ∈ dom p, u ∈ d)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
         (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [U, TransitiveModel.powersetIn M D] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hUM
      · exact TransitiveModel.powersetIn_mem hDM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hUM (TransitiveModel.powersetIn_mem hDM))
  have hDomFFunc : ZFSet.IsFunc U (ran domF) domF := by
    refine ⟨fun z hz => ?_, fun p hp => ?_⟩
    · obtain ⟨p, hp, d, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact ZFSet.pair_mem_prod.mpr ⟨hp, mem_ran.mpr ⟨p, hz⟩⟩
    · obtain ⟨hpM, hpSub, _, _⟩ := (mem_cohenPoset_P hκM).mp (hUSubP hp)
      have hdP : dom p ∈ TransitiveModel.powersetIn M D :=
        (TransitiveModel.mem_powersetIn hDM).mpr ⟨dom_mem hpM, fun u hu =>
          let ⟨y, huy⟩ := mem_dom.mp hu
          ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hpSub huy)).1, p, hp, hu⟩⟩
      refine ⟨dom p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hdP⟩, p, hp, dom p, hdP,
        rfl, fun _ h => h, fun _ h => h⟩, fun d' hd' => ?_⟩
      obtain ⟨_, _, _, _, _, hp', h1, h2⟩ := ZFSet.mem_sep.mp hd'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact ZFSet.ext fun u => ⟨h1 u, h2 u⟩
  have hDCnt : IsCountableIn M D := by
    have hDEq : D = ZFSet.sUnion (ran domF) := by
      ext u; rw [ZFSet.mem_sUnion]; constructor
      · intro hu
        obtain ⟨_, p, hp, hup⟩ := ZFSet.mem_sep.mp hu
        obtain ⟨d, hpd, _⟩ := hDomFFunc.2 p hp
        obtain ⟨_, _, _, _, _, hp', _, h2⟩ := ZFSet.mem_sep.mp hpd
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        exact ⟨d, mem_ran.mpr ⟨p, hpd⟩, h2 u hup⟩
      · rintro ⟨d, hd, hud⟩
        obtain ⟨p, hpd⟩ := mem_ran.mp hd
        have hdP := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hpd).1).2
        exact ((TransitiveModel.mem_powersetIn hDM).mp hdP).2 hud
    rw [hDEq]
    have hRanDomCnt : IsCountableIn M (ran domF) :=
      isCountableIn_of_hasSurjectionIn (ran_mem hDomFM) hUM ⟨domF, hDomFM, hDomFFunc, fun d hd =>
        let ⟨p, hpd⟩ := mem_ran.mp hd
        ⟨p, (ZFSet.pair_mem_prod.mp (hDomFFunc.1 hpd)).1, hpd⟩⟩ hUCnt
    exact isCountableIn_sUnion_of_isCountableIn (ran_mem hDomFM) hRanDomCnt fun d hd => by
      obtain ⟨p, hpd⟩ := mem_ran.mp hd
      obtain ⟨_, _, hpU, _, _, hp', h1, h2⟩ := ZFSet.mem_sep.mp hpd
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      have hdEq : d = dom p := ZFSet.ext fun u => ⟨h1 u, h2 u⟩
      exact hdEq ▸ isCountableIn_of_isFiniteIn (dom_mem (hTrans hUM hpU))
        ((mem_cohenPoset_P hκM).mp (hUSubP hpU)).2.2.2
  let I := ZFSet.sep (fun α => ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
    ∃ p ∈ apply F pr, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
  have hIEq : I = ZFSet.sep (fun α => ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair α m ∈ D) κ := by
    ext α; simp only [I, ZFSet.mem_sep]
    refine and_congr_right fun hακ => ⟨?_, ?_⟩
    · rintro ⟨pr, hpr, p, hpF, m, hmW, b, _, hmem⟩
      have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hpr)
      exact ⟨m, hmW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hακ, hmW⟩, p,
        ZFSet.mem_sUnion.mpr ⟨apply F pr, mem_ran.mpr ⟨pr, hPairF⟩, hpF⟩, mem_dom.mpr ⟨b, hmem⟩⟩⟩
    · rintro ⟨m, hmW, huD⟩
      obtain ⟨_, p, hpU, hup⟩ := ZFSet.mem_sep.mp huD
      obtain ⟨b, hbmem⟩ := mem_dom.mp hup
      have hb2 := (ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hκM).mp (hUSubP hpU)).2.1 hbmem)).2
      obtain ⟨A, hA, hpA⟩ := ZFSet.mem_sUnion.mp hpU
      obtain ⟨pr, hprA⟩ := mem_ran.mp hA
      have hpr := (ZFSet.pair_mem_prod.mp (hFFunc.1 hprA)).1
      have hAEq : apply F pr = A := apply_eq_of_mem (isFunction_of_isFunc hFFunc) hprA
      exact ⟨pr, hpr, p, hAEq.symm ▸ hpA, m, hmW, b, hb2, hbmem⟩
  have hIM : I ∈ M := by
    rw [hIEq]
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ m ∈ ρ 1, ZFSet.pair (ρ 0) m ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, D] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hκM
  -- Project `D ↠ I` via `(α, m) ↦ α`.
  let proj := ZFSet.sep (fun z => ∃ u ∈ D, ∃ α ∈ I, z = ZFSet.pair u α ∧
      ∃ m ∈ ZFSet.omega.{u}, u = ZFSet.pair α m) (ZFSet.prod D I)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair u α ∧ ∃ m ∈ ρ 3, u = ZFSet.pair α m) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.isPair 1 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [D, I, ZFSet.omega] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hDM hIM)
  have hSurj : HasSurjectionIn M D I := by
    refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun u hu => ?_⟩, fun α hα => ?_⟩
    · obtain ⟨α, hακ, m, hmW, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hu).1
      have hαI : α ∈ I := by rw [hIEq]; exact ZFSet.mem_sep.mpr ⟨hακ, m, hmW, hu⟩
      refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hαI⟩,
        ZFSet.pair α m, hu, α, hαI, rfl, m, hmW, rfl⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, m', _, hpeq⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (ZFSet.pair_inj.mp hpeq).1.symm
    · rw [hIEq] at hα
      obtain ⟨_, m, hmW, huD⟩ := ZFSet.mem_sep.mp hα
      exact ⟨ZFSet.pair α m, huD, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huD, hIEq.symm ▸ hα⟩,
        ZFSet.pair α m, huD, α, hIEq.symm ▸ hα, rfl, m, hmW, rfl⟩⟩
  exact ⟨hIM, isCountableIn_of_hasSurjectionIn hIM hDM hSurj hDCnt⟩

/-- Diagonalization over a grid `h : (ω × ω) → ω` in `M`: produces `f ∈ omegaFunsIn M` such that
`apply h (m, n) ∈ apply f n` whenever `m ⊆ n`. -/
private theorem exists_diag_above_grid {h : ZFSet.{u}} (hhM : h ∈ M)
    (hhFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} h) :
    ∃ f ∈ omegaFunsIn M, ∀ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n →
      apply h (ZFSet.pair m n) ∈ apply f n := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  let f := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u},
      pr = ZFSet.pair n y ∧
      (∀ m ∈ ZFSet.omega.{u}, m ⊆ n →
        ∀ k ∈ ZFSet.omega.{u}, (∃ mn ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          mn = ZFSet.pair m n ∧ ZFSet.pair mn k ∈ h) → k ∈ y) ∧
      (∀ y' ∈ y, ∃ m ∈ ZFSet.omega.{u}, m ⊆ n ∧
        ∃ k ∈ ZFSet.omega.{u}, (∃ mn ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          mn = ZFSet.pair m n ∧ ZFSet.pair mn k ∈ h) ∧ y' ⊆ k))
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hfM : f ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ y ∈ ρ 1, ρ 0 = ZFSet.pair n y ∧
          (∀ m ∈ ρ 1, m ⊆ n → ∀ k ∈ ρ 1,
            (∃ mn ∈ ρ 2, mn = ZFSet.pair m n ∧ ZFSet.pair mn k ∈ ρ 3) → k ∈ y) ∧
          (∀ y' ∈ y, ∃ m ∈ ρ 1, m ⊆ n ∧ ∃ k ∈ ρ 1,
            (∃ mn ∈ ρ 2, mn = ZFSet.pair m n ∧ ZFSet.pair mn k ∈ ρ 3) ∧ y' ⊆ k)) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 3 ((PureDelta0.subset 0 2).imp (PureDelta0.ball 4
          ((PureDelta0.bex 6 ((PureDelta0.isPair 2 4 0).and (PureDelta0.pair_mem 0 1 8))).imp
            (PureDelta0.mem 0 2))))).and
         (PureDelta0.ball 0 (PureDelta0.bex 4 ((PureDelta0.subset 0 3).and (PureDelta0.bex 5
          ((PureDelta0.bex 7 ((PureDelta0.isPair 2 5 0).and (PureDelta0.pair_mem 0 1 9))).and
            (PureDelta0.subset 2 0)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, ZFSet.prod ZFSet.omega ZFSet.omega, h]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hWW
  have hfFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} f := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hn
    have hMax : ∀ j : ℕ, ∃ mStar : ℕ, mStar ≤ j ∧ ∀ m : ℕ, m ≤ j →
        apply h (ZFSet.pair (zfNat m) (zfNat N)) ⊆
        apply h (ZFSet.pair (zfNat mStar) (zfNat N)) := by
      intro j; induction j with
      | zero => exact ⟨0, le_rfl, fun m hm => by rw [Nat.le_zero.mp hm]⟩
      | succ j ih =>
        obtain ⟨ms, hms, hAll⟩ := ih
        have h1 : apply h (ZFSet.pair (zfNat ms) (zfNat N)) ∈ ZFSet.omega :=
          apply_mem_codomain hhFunc
            (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega ms, zfNat_mem_omega N⟩)
        have h2 : apply h (ZFSet.pair (zfNat (j + 1)) (zfNat N)) ∈ ZFSet.omega :=
          apply_mem_codomain hhFunc
            (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega (j + 1), zfNat_mem_omega N⟩)
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem h1)
            (isOrdinal_omega.mem h2) with hlt | heq | hgt
        · refine ⟨j + 1, le_rfl, fun m hm => ?_⟩
          rcases Nat.lt_or_eq_of_le hm with hltm | rfl
          · exact fun z hz => (isOrdinal_omega.mem h2).isTransitive _ hlt (hAll m (by omega) hz)
          · exact fun _ hz => hz
        · refine ⟨ms, by omega, fun m hm => ?_⟩
          rcases Nat.lt_or_eq_of_le hm with hltm | rfl
          · exact hAll m (by omega)
          · exact fun _ hz => heq ▸ hz
        · refine ⟨ms, by omega, fun m hm => ?_⟩
          rcases Nat.lt_or_eq_of_le hm with hltm | rfl
          · exact hAll m (by omega)
          · exact fun z hz => (isOrdinal_omega.mem h1).isTransitive _ hgt hz
    obtain ⟨ms, hms, hmsMax⟩ := hMax N
    let kStar := apply h (ZFSet.pair (zfNat ms) (zfNat N))
    have hkStarW : kStar ∈ ZFSet.omega :=
      apply_mem_codomain hhFunc (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega ms, zfNat_mem_omega N⟩)
    let y := insert kStar kStar
    have hyW : y ∈ ZFSet.omega := ZFSet.omega_succ hkStarW
    have hmsSub : zfNat.{u} ms ⊆ zfNat.{u} N := fun z hz => by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega ms) hz)
      exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le (zfNat_mem_iff.mp hz) hms)
    have hPairStar := pair_apply_mem (isFunction_of_isFunc hhFunc)
      ((dom_eq_of_isFunc hhFunc).symm ▸
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega ms, zfNat_mem_omega N⟩)
    have hyCond1 : ∀ m ∈ ZFSet.omega.{u}, m ⊆ zfNat N → ∀ k ∈ ZFSet.omega.{u},
        (∃ mn ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          mn = ZFSet.pair m (zfNat N) ∧ ZFSet.pair mn k ∈ h) → k ∈ y := by
      rintro m hmW hmsub k hkW ⟨_, _, rfl, hmk⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hmW
      have hjle : j ≤ N := by
        by_contra hgt
        exact ZFSet.mem_irrefl _ (hmsub (zfNat_mem_iff.mpr (by omega : N < j)))
      have hkEq : k = apply h (ZFSet.pair (zfNat j) (zfNat N)) :=
        (apply_eq_of_mem (isFunction_of_isFunc hhFunc) hmk).symm
      have hsub : k ⊆ kStar := hkEq ▸ hmsMax j hjle
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hkW)
          (isOrdinal_omega.mem hkStarW) with hlt | rfl | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · exact ZFSet.mem_insert _ _
      · exact (ZFSet.mem_irrefl _ (hsub hgt)).elim
    have hyCond2 : ∀ y' ∈ y, ∃ m ∈ ZFSet.omega.{u}, m ⊆ zfNat N ∧ ∃ k ∈ ZFSet.omega.{u},
        (∃ mn ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          mn = ZFSet.pair m (zfNat N) ∧ ZFSet.pair mn k ∈ h) ∧ y' ⊆ k := by
      intro y' hy'
      refine ⟨zfNat ms, zfNat_mem_omega ms, hmsSub, kStar, hkStarW,
        ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega ms, zfNat_mem_omega N⟩, rfl, hPairStar⟩, ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy' with rfl | hlt
      · exact fun _ h => h
      · exact (isOrdinal_omega.mem hkStarW).isTransitive _ hlt
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega N, hyW⟩,
      zfNat N, zfNat_mem_omega N, y, hyW, rfl, hyCond1, hyCond2⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, _, _, hy'W, hp, hc1, hc2⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hy'W)
        (isOrdinal_omega.mem hyW) with hlt | heq | hgt
    · obtain ⟨m, hmW, hmsub, k, hkW, hmk, hsub⟩ := hyCond2 y' hlt
      exact (ZFSet.mem_irrefl _ (hsub (hc1 m hmW hmsub k hkW hmk))).elim
    · exact heq
    · obtain ⟨m, hmW, hmsub, k, hkW, hmk, hsub⟩ := hc2 y hgt
      exact (ZFSet.mem_irrefl _ (hsub (hyCond1 m hmW hmsub k hkW hmk))).elim
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hfM, hfFunc⟩, fun m hmW n hnW hmn => ?_⟩
  obtain ⟨y, hny, _⟩ := hfFunc.2 n hnW
  obtain ⟨_, _, _, _, _, hpf, hc1, _⟩ := ZFSet.mem_sep.mp hny
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpf
  rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hny]
  have hPairh := pair_apply_mem (isFunction_of_isFunc hhFunc)
    ((dom_eq_of_isFunc hhFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hmW, hnW⟩)
  exact hc1 m hmW hmn _ (apply_mem_codomain hhFunc (ZFSet.pair_mem_prod.mpr ⟨hmW, hnW⟩))
    ⟨_, ZFSet.pair_mem_prod.mpr ⟨hmW, hnW⟩, rfl, hPairh⟩

/-- Ground-model diagonal function `f ∈ omegaFunsIn M` for Cohen preservation of `𝔟 = ℵ₁`:
given countable `I ⊆ κ` and `F : (ω × ω) → antichainsIn M (Add(ω, κ))`, there exists
`f ∈ omegaFunsIn M` such that for every `r ∈ (Add(ω, I)).P` there is `m₀ ∈ ω` such that for all
`n ∈ ω` with `m₀ ⊆ n`, if `∃ k ∈ ω, ∃ u ∈ apply F (n, k), Compat r u`, then there is
`k ∈ apply f n` and `u ∈ apply F (n, k)` with `Compat r u`. -/
private theorem cohenPoset_bounding_diag_exists {κ I F : ZFSet.{u}}
    (hκM : κ ∈ M) (hIM : I ∈ M) (hICnt : IsCountableIn M I)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (cohenPoset M κ hκM))) :
    ∃ f ∈ omegaFunsIn M, ∀ r ∈ (cohenPoset M I hIM).P, ∃ m₀ ∈ ZFSet.omega.{u},
      ∀ n ∈ ZFSet.omega.{u}, m₀ ⊆ n →
        (∃ k ∈ ZFSet.omega.{u}, ∃ u ∈ apply F (ZFSet.pair n k),
          (cohenPoset M κ hκM).Compat r u) →
        ∃ k ∈ apply f n, ∃ u ∈ apply F (ZFSet.pair n k),
          (cohenPoset M κ hκM).Compat r u := by
  let poset := cohenPoset M κ hκM
  let posI := cohenPoset M I hIM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hWW (antichainsIn_mem poset)).mp hFFuns
  have hPICnt : IsCountableIn M posI.P := isCountableIn_cohenPoset_of_isCountableIn hIM hICnt
  obtain ⟨e, heFuns, heRan⟩ :=
    exists_funsIn_ran_eq_of_isCountableIn posI.P_mem posI.P_mem (fun _ h => h) hPICnt posI.one_mem_P
  obtain ⟨heM, heFunc⟩ := (TransitiveModel.mem_funsIn hW posI.P_mem).mp heFuns
  -- `Hit m n k` means `∃ u ∈ apply F (n, k), poset.Compat (apply e m) u`.
  let Hit (m n k : ZFSet.{u}) : Prop :=
    ∃ u ∈ apply F (ZFSet.pair n k), poset.Compat (apply e m) u
  have hHitIff : ∀ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      Hit m n k ↔ ∃ r ∈ posI.P, ZFSet.pair m r ∈ e ∧
        ∃ A ∈ ran F, (∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          pr = ZFSet.pair n k ∧ ZFSet.pair pr A ∈ F) ∧
        ∃ u ∈ A, ∃ w ∈ poset.P, ZFSet.pair w r ∈ poset.le ∧ ZFSet.pair w u ∈ poset.le := by
    intro m hm n hn k hk
    have hme := pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hm)
    have hnk : ZFSet.pair n k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩
    have hnkF := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hnk)
    constructor
    · rintro ⟨u, hu, w, hwP, hwr, hwu⟩
      exact ⟨apply e m, apply_mem_codomain heFunc hm, hme,
        apply F (ZFSet.pair n k), mem_ran.mpr ⟨_, hnkF⟩,
        ⟨_, hnk, rfl, hnkF⟩, u, hu, w, hwP, hwr, hwu⟩
    · rintro ⟨r, _, hmr, A, _, ⟨_, _, rfl, hprA⟩, u, hu, w, hwP, hwr, hwu⟩
      have hrEq : r = apply e m := (apply_eq_of_mem (isFunction_of_isFunc heFunc) hmr).symm
      have hAEq : A = apply F (ZFSet.pair n k) :=
        (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hprA).symm
      exact ⟨u, hAEq ▸ hu, w, hwP, hrEq ▸ hwr, hwu⟩
  -- `h(m, n)` = least `k ∈ ω` with `Hit m n k`, or `0` if none exists.
  let h := ZFSet.sep (fun pr => ∃ mn ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      ∃ k ∈ ZFSet.omega.{u}, pr = ZFSet.pair mn k ∧ ∃ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u},
        mn = ZFSet.pair m n ∧
        ((Hit m n k ∧ ∀ k' ∈ k, ¬ Hit m n k') ∨ (k = ∅ ∧ ∀ k' ∈ ZFSet.omega.{u}, ¬ Hit m n k')))
    (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u})
  have hhM : h ∈ M := by
    let hitRaw (im in_ ik iPI ie iF iWW iP ile : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ r ∈ ρ iPI, ZFSet.pair (ρ im) r ∈ ρ ie ∧ ∃ A ∈ ran (ρ iF),
          (∃ pr ∈ ρ iWW, pr = ZFSet.pair (ρ in_) (ρ ik) ∧ ZFSet.pair pr A ∈ ρ iF) ∧
          ∃ u ∈ A, ∃ w ∈ ρ iP, ZFSet.pair w r ∈ ρ ile ∧ ZFSet.pair w u ∈ ρ ile) :=
      PureDelta0.bex iPI ((PureDelta0.pair_mem (im + 1) 0 (ie + 1)).and
        (PureDelta0.bex_ran (iF + 1)
          ((PureDelta0.bex (iWW + 2) ((PureDelta0.isPair (in_ + 3) (ik + 3) 0).and
            (PureDelta0.pair_mem 0 1 (iF + 3)))).and
           (PureDelta0.bex 0 (PureDelta0.bex (iP + 3)
             ((PureDelta0.pair_mem 0 3 (ile + 4)).and (PureDelta0.pair_mem 0 1 (ile + 4))))))))
    -- Env: `0=pr, 1=ω×ω, 2=ω, 3=posI.P, 4=e, 5=F, 6=poset.P, 7=poset.le`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ mn ∈ ρ 1, ∃ k ∈ ρ 2, ρ 0 = ZFSet.pair mn k ∧ ∃ m ∈ ρ 2, ∃ n ∈ ρ 2,
          mn = ZFSet.pair m n ∧
          (((∃ r ∈ ρ 3, ZFSet.pair m r ∈ ρ 4 ∧ ∃ A ∈ ran (ρ 5),
              (∃ pr ∈ ρ 1, pr = ZFSet.pair n k ∧ ZFSet.pair pr A ∈ ρ 5) ∧
              ∃ u ∈ A, ∃ w ∈ ρ 6, ZFSet.pair w r ∈ ρ 7 ∧ ZFSet.pair w u ∈ ρ 7) ∧
            ∀ k' ∈ k, ¬ (∃ r ∈ ρ 3, ZFSet.pair m r ∈ ρ 4 ∧ ∃ A ∈ ran (ρ 5),
              (∃ pr ∈ ρ 1, pr = ZFSet.pair n k' ∧ ZFSet.pair pr A ∈ ρ 5) ∧
              ∃ u ∈ A, ∃ w ∈ ρ 6, ZFSet.pair w r ∈ ρ 7 ∧ ZFSet.pair w u ∈ ρ 7)) ∨
           (k = ∅ ∧ ∀ k' ∈ ρ 2, ¬ (∃ r ∈ ρ 3, ZFSet.pair m r ∈ ρ 4 ∧ ∃ A ∈ ran (ρ 5),
              (∃ pr ∈ ρ 1, pr = ZFSet.pair n k' ∧ ZFSet.pair pr A ∈ ρ 5) ∧
              ∃ u ∈ A, ∃ w ∈ ρ 6, ZFSet.pair w r ∈ ρ 7 ∧ ZFSet.pair w u ∈ ρ 7)))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          (((hitRaw 1 0 2 7 8 9 5 10 11).and
            (PureDelta0.ball 2 (hitRaw 2 1 0 8 9 10 6 11 12).not)).or
           ((PureDelta0.isEmpty 2).and
            (PureDelta0.ball 6 (hitRaw 2 1 0 8 9 10 6 11 12).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.prod ZFSet.omega ZFSet.omega, ZFSet.omega, posI.P, e, F, poset.P, poset.le]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hWW
        · exact hW
        · exact posI.P_mem
        · exact heM
        · exact hFM
        · exact poset.P_mem
        · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun mn => and_congr_right fun _ => exists_congr fun k =>
        and_congr_right fun hk => and_congr_right fun _ => exists_congr fun m =>
        and_congr_right fun hm => exists_congr fun n => and_congr_right fun hn =>
        and_congr_right fun _ => or_congr
          (and_congr (hHitIff m hm n hn k hk).symm (forall_congr' fun k' =>
            imp_congr_right fun hk' => not_congr
              (hHitIff m hm n hn k' (isOrdinal_omega.isTransitive _ hk hk')).symm))
          (and_congr_right fun _ => forall_congr' fun k' =>
            imp_congr_right fun hk' => not_congr (hHitIff m hm n hn k' hk').symm))
      (TransitiveModel.prod_mem hWW hW)
  have hhFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} h := by
    refine ⟨ZFSet.sep_subset, fun mn hmn => ?_⟩
    obtain ⟨m, hm, n, hn, rfl⟩ := ZFSet.mem_prod.mp hmn
    by_cases hex : ∃ k ∈ ZFSet.omega.{u}, Hit m n k
    · obtain ⟨k₀, hk₀, hHit₀⟩ := hex
      let S : Set Ordinal.{u} := { rk | ∃ k ∈ ZFSet.omega.{u}, rk = k.rank ∧ Hit m n k }
      obtain ⟨k, hk, hkrk, hHit⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S ⟨k₀.rank, k₀, hk₀, rfl, hHit₀⟩
      have hMin : ∀ k' ∈ k, ¬ Hit m n k' := fun k' hk' hHit' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨k', isOrdinal_omega.isTransitive _ hk hk', rfl, hHit'⟩
          (hkrk ▸ ZFSet.rank_lt_of_mem hk')
      refine ⟨k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmn, hk⟩, ZFSet.pair m n, hmn, k, hk,
        rfl, m, hm, n, hn, rfl, Or.inl ⟨hHit, hMin⟩⟩, fun k' hk' => ?_⟩
      obtain ⟨_, _, _, _, hk'W, hp, _, _, _, _, hp2, hdisj⟩ := ZFSet.mem_sep.mp hk'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rcases hdisj with ⟨hHit', hMin'⟩ | ⟨_, hNo⟩
      · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hk'W)
            (isOrdinal_omega.mem hk) with hlt | heq | hgt
        · exact (hMin k' hlt hHit').elim
        · exact heq
        · exact (hMin' k hgt hHit).elim
      · exact (hNo k hk hHit).elim
    · push Not at hex
      refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmn, ZFSet.omega_zero⟩,
        ZFSet.pair m n, hmn, ∅, ZFSet.omega_zero, rfl, m, hm, n, hn, rfl, Or.inr ⟨rfl, hex⟩⟩,
        fun k' hk' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, _, _, _, _, hp2, hdisj⟩ := ZFSet.mem_sep.mp hk'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rcases hdisj with ⟨hHit', _⟩ | ⟨rfl, _⟩
      · exact (hex k' (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hk').1).2 hHit').elim
      · rfl
  obtain ⟨f, hfIn, hfAbove⟩ := exists_diag_above_grid hhM hhFunc
  refine ⟨f, hfIn, fun r hrP => ?_⟩
  obtain ⟨m₀, hm₀r⟩ := mem_ran.mp (heRan.symm ▸ hrP)
  have hm₀W : m₀ ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (heFunc.1 hm₀r)).1
  refine ⟨m₀, hm₀W, fun n hnW hm₀n ⟨k₀, hk₀W, u₀, hu₀, hComp₀⟩ => ?_⟩
  have hHit₀ : Hit m₀ n k₀ := by
    dsimp only [Hit]
    rw [apply_eq_of_mem (isFunction_of_isFunc heFunc) hm₀r]; exact ⟨u₀, hu₀, hComp₀⟩
  obtain ⟨k, hmnk, _⟩ := hhFunc.2 (ZFSet.pair m₀ n) (ZFSet.pair_mem_prod.mpr ⟨hm₀W, hnW⟩)
  obtain ⟨_, _, _, _, _, hp, _, _, _, _, hp2, hdisj⟩ := ZFSet.mem_sep.mp hmnk
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
  rcases hdisj with ⟨hHitk, _⟩ | ⟨_, hNo⟩
  · have hkf : k ∈ apply f n := by
      rw [← apply_eq_of_mem (isFunction_of_isFunc hhFunc) hmnk]
      exact hfAbove m₀ hm₀W n hnW hm₀n
    dsimp only [Hit] at hHitk
    rw [apply_eq_of_mem (isFunction_of_isFunc heFunc) hm₀r] at hHitk
    exact ⟨k, hkf, hHitk⟩
  · exact (hNo k₀ hk₀W hHit₀).elim

/-- Over any `M ⊨ CH`, forcing with `Add(ω, κ)` (`κ ∈ M`) preserves `omegaFunsIn M` as an
unbounded family of size `ℵ₁`, so `BoundingNumberEqAleph1In MG`. -/
theorem cohenPoset_preserves_boundingNumberEqAleph1 (M : CTM.{u}) (hCH : CHIn M.carrier)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    BoundingNumberEqAleph1In (M.extend (cohenPoset M.carrier κ hκM) hG).carrier := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  -- In `M.carrier`, `omegaFunsIn M.carrier ↪ 𝒫^M(ω × ω) ↪ 𝒫^M(ω) ↪ ω₁^M`.
  obtain ⟨eF, heFM, heFInj, hOFM⟩ :
      ∃ eF ∈ M.carrier, IsInjection (omegaFunsIn M.carrier) (aleph1In M.carrier) eF ∧
        omegaFunsIn M.carrier ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
    have hWW := TransitiveModel.prod_mem hW hW
    have hSub : omegaFunsIn M.carrier ⊆
        TransitiveModel.powersetIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega) := fun f hf =>
      let ⟨hfM, hfF⟩ := mem_omegaFunsIn.mp hf
      (TransitiveModel.mem_powersetIn hWW).mpr ⟨hfM, hfF.1⟩
    obtain ⟨eF, heFM, heFInj⟩ := hasInjectionIn_trans omegaFunsIn_mem
      (TransitiveModel.powersetIn_mem hWW) aleph1In_mem
      (hasInjectionIn_of_subset omegaFunsIn_mem hSub)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hWW)
        (TransitiveModel.powersetIn_mem hW) aleph1In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega) hCH)
    exact ⟨eF, heFM, heFInj, omegaFunsIn_mem⟩
  have hOFSubMG : omegaFunsIn M.carrier ⊆ omegaFunsIn MG := fun f hf => by
    have : TransitiveModel M.carrier := M.model
    have : TransitiveModel MG := (M.extend poset hG).model
    obtain ⟨hfM, hfF⟩ := mem_omegaFunsIn.mp hf
    exact mem_omegaFunsIn.mpr ⟨subset_genericExtension poset hG.one_mem hfM, hfF⟩
  refine ⟨omegaFunsIn M.carrier, subset_genericExtension poset hG.one_mem hOFM,
    ⟨eF, subset_genericExtension poset hG.one_mem heFM, by rw [h1Eq]; exact heFInj⟩,
    hOFSubMG, fun g hg => ?_⟩
  -- For any `g ∈ omegaFunsIn MG`, find a name `τ`, nice-name map `F`, countable support `I`, and
  -- diagonal function `f ∈ omegaFunsIn M` with `¬ EventuallyLe f g`!
  have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} g := by
    have : TransitiveModel MG := (M.extend poset hG).model
    exact (mem_omegaFunsIn.mp hg).2
  have hgMG : g ∈ MG := by
    have : TransitiveModel MG := (M.extend poset hG).model
    exact (mem_omegaFunsIn.mp hg).1
  obtain ⟨τ, hτM, hτName, rfl⟩ := hgMG
  let φFunc : ZFFormula := ZFFormula.isFunc 0 0 1
  let ρFunc : ℕ → ZFSet.{u} := envCons (check poset.one ZFSet.omega.{u}) (envCons τ (fun _ => ∅))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact fun
      | 0 => check_mem poset.one_mem TransitiveModel.omega_mem
      | 1 => hτM
      | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => hτName | _ + 2 => isName_empty poset.P
  have hRealFunc : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φFunc (val H ∘ ρFunc) ↔
        ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} (val H τ)) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have hWH : ZFSet.omega.{u} ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem (TransitiveModel.omega_mem (M := M.carrier))
    have hτH : val H τ ∈ genericExtension M.carrier poset.P H := ⟨τ, hτM, hτName, rfl⟩
    dsimp only [φFunc]
    rw [ZFFormula.realize_isFunc hTransH (by simpa [ρFunc, val_check hH.one_mem] using hWH)
      (by simpa [ρFunc, val_check hH.one_mem] using hWH) (by simpa [ρFunc] using hτH)]
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ, val_check hH.one_mem]
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φFunc hρM hρN).mp ((hRealFunc G hG).mpr hgFunc)
  -- Switch to `M.carrier` to build `F`, `I`, and `f ∈ omegaFunsIn M.carrier`.
  have : TransitiveModel M.carrier := M.model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h2M : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset hWW hτM hτName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hWW (antichainsIn_mem poset)).mp hFFuns
  let I := ZFSet.sep (fun α => ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
    ∃ p ∈ apply F pr, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
  obtain ⟨hIM, hICnt⟩ := cohenPoset_nice_support_prod_countable (M := M.carrier) hκM hFFuns
  obtain ⟨f, hfIn, hfDiag⟩ := cohenPoset_bounding_diag_exists (M := M.carrier) hκM hIM hICnt hFFuns
  obtain ⟨hfM, hfFunc⟩ := mem_omegaFunsIn.mp hfIn
  refine ⟨f, hfIn, fun ⟨N, hNW, hLe⟩ => ?_⟩
  -- Show `D_N = { w ∈ poset.P | ∃ n ≥ N, ∃ k ∈ f(n), ∃ u ∈ F(n, k), w ≤ u }` is dense below `p₀`!
  let Q (w : ZFSet.{u}) : Prop :=
    ∃ n ∈ ZFSet.omega.{u}, N ⊆ n ∧ ∃ y ∈ ZFSet.omega.{u}, ZFSet.pair n y ∈ f ∧
      ∃ k ∈ y, ∃ A ∈ ran F, (∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
        pr = ZFSet.pair n k ∧ ZFSet.pair pr A ∈ F) ∧ ∃ u ∈ A, ZFSet.pair w u ∈ poset.le
  have hQDef : Definable1 M.carrier Q := by
    -- Env: `0=w, 1=ω, 2=N, 3=f, 4=F, 5=ω×ω, 6=le`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ρ 2 ⊆ n ∧ ∃ y ∈ ρ 1, ZFSet.pair n y ∈ ρ 3 ∧
          ∃ k ∈ y, ∃ A ∈ ran (ρ 4), (∃ pr ∈ ρ 5, pr = ZFSet.pair n k ∧ ZFSet.pair pr A ∈ ρ 4) ∧
          ∃ u ∈ A, ZFSet.pair (ρ 0) u ∈ ρ 6) :=
      PureDelta0.bex 1 ((PureDelta0.subset 3 0).and (PureDelta0.bex 2
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.bex 0 (PureDelta0.bex_ran 7 ((PureDelta0.bex 9
          ((PureDelta0.isPair 4 2 0).and (PureDelta0.pair_mem 0 1 9))).and
          (PureDelta0.bex 0 (PureDelta0.pair_mem 5 0 11))))))))
    have hNM : N ∈ M.carrier := TransitiveModel.trans hW hNW
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [ZFSet.omega, N, f, F, ZFSet.prod ZFSet.omega ZFSet.omega, poset.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact hNM
        · exact hfM
        · exact hFM
        · exact hWW
        · exact poset.le_mem)
    exact hD1.of_iff fun _ _ => by
      simp only [Q, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
  have hQDense : ∀ q ∈ poset.P, ZFSet.pair q p₀ ∈ poset.le →
      ∃ w ∈ poset.P, ZFSet.pair w q ∈ poset.le ∧ Q w := by
    intro q hqP hqp₀
    obtain ⟨hqM, hqSub, hqFn, hqFin⟩ := (mem_cohenPoset_P hκM).mp hqP
    let r := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair α' m) b) q
    obtain ⟨hrP, hrP'⟩ := cohenPoset_restrict_coord_mem hκM hIM hqP
    obtain ⟨m₀, hm₀W, hm₀Spec⟩ := hfDiag r hrP
    -- Take `n = max(m₀, N) ∈ ω`.
    obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hm₀W
    obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hNW
    let n : ZFSet.{u} := zfNat (max k₁ k₂)
    have hnW : n ∈ ZFSet.omega := zfNat_mem_omega _
    have hm₀n : zfNat.{u} k₁ ⊆ n := fun z hz => by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k₁) hz)
      exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) (le_max_left _ _))
    have hNn : zfNat.{u} k₂ ⊆ n := fun z hz => by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k₂) hz)
      exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) (le_max_right _ _))
    -- Pick a generic `H ∋ q` to show `∃ k ∈ ω, ∃ u ∈ F(n, k), Compat r u`.
    have hExHit : ∃ k ∈ ZFSet.omega.{u}, ∃ u ∈ apply F (ZFSet.pair n k), poset.Compat r u := by
      obtain ⟨H, hH, hqH⟩ := exists_generic M poset hqP
      have hp₀H := hH.upward hqH (hG.subset hp₀G) hqp₀
      have hHFunc := (hRealFunc H hH).mp ((truth_lemma hH φFunc hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)
      obtain ⟨k, hnkH, _⟩ := hHFunc.2 n hnW
      have hkW := (ZFSet.pair_mem_prod.mp (hHFunc.1 hnkH)).2
      obtain ⟨u, huF, huH⟩ :=
        (hFIff (ZFSet.pair n k) (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩) H hH).mp hnkH
      obtain ⟨w', hw'H, hw'q, hw'u⟩ := hH.directed hqH huH
      have hw'P := hH.subset hw'H
      exact ⟨k, hkW, u, huF, w', hw'P,
        (cohenPoset_le_iff hκM).mpr ⟨hw'P, hrP', fun z hz =>
          ((cohenPoset_le_iff hκM).mp hw'q).2.2 (ZFSet.sep_subset hz)⟩, hw'u⟩
    obtain ⟨k, hkfn, u, huF, w₀, hw₀P, hw₀r, hw₀u⟩ := hm₀Spec n hnW hm₀n hExHit
    have hkW : k ∈ ZFSet.omega :=
      isOrdinal_omega.isTransitive _ (apply_mem_codomain hfFunc hnW) hkfn
    have huP : u ∈ poset.P := ((mem_antichainsIn poset).mp
      (apply_mem_codomain hFFunc (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩))).2.1 huF
    have hquCompat : poset.Compat q u := by
      refine cohenPoset_union_compat hκM hqP huP fun x y₁ y₂ h1 h2 => ?_
      have huSub := ((mem_cohenPoset_P hκM).mp huP).2.1
      obtain ⟨α', hα'κ, m, hmW, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (huSub h2)).1
      have hy₂2 := (ZFSet.pair_mem_prod.mp (huSub h2)).2
      have hα'I : α' ∈ I := ZFSet.mem_sep.mpr ⟨hα'κ, ZFSet.pair n k,
        ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩, u, huF, m, hmW, y₂, hy₂2, h2⟩
      have h1r : ZFSet.pair (ZFSet.pair α' m) y₁ ∈ r :=
        ZFSet.mem_sep.mpr ⟨h1, α', hα'I, m, hmW, y₁, (ZFSet.pair_mem_prod.mp (hqSub h1)).2, rfl⟩
      have hw₀Fn := ((mem_cohenPoset_P hκM).mp hw₀P).2.2.1
      exact hw₀Fn.2 _ y₁ y₂ (((cohenPoset_le_iff hκM).mp hw₀r).2.2 h1r)
        (((cohenPoset_le_iff hκM).mp hw₀u).2.2 h2)
    obtain ⟨w, hwP, hwq, hwu⟩ := hquCompat
    have hPairf := pair_apply_mem (isFunction_of_isFunc hfFunc)
      ((dom_eq_of_isFunc hfFunc).symm ▸ hnW)
    have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
    exact ⟨w, hwP, hwq, n, hnW, hNn, apply f n, apply_mem_codomain hfFunc hnW, hPairf,
      k, hkfn, apply F (ZFSet.pair n k), mem_ran.mpr ⟨_, hPairF⟩,
      ⟨_, ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩, rfl, hPairF⟩, u, huF, hwu⟩
  obtain ⟨w, hwG, ⟨n, hnW, hNn, y, _, hny, k, hky, A, _, ⟨_, _, rfl, hprA⟩, u, huA, hwu⟩, _⟩ :=
    hG.meets_definable_denseBelow hp₀G hQDef hQDense
  have hAEq : A = apply F (ZFSet.pair n k) :=
    (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hprA).symm
  have huF : u ∈ apply F (ZFSet.pair n k) := hAEq ▸ huA
  have hkW : k ∈ ZFSet.omega :=
    isOrdinal_omega.isTransitive _ (ZFSet.pair_mem_prod.mp (hfFunc.1 hny)).2 hky
  have huP : u ∈ poset.P := ((mem_antichainsIn poset).mp
    (apply_mem_codomain hFFunc (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩))).2.1 huF
  have huG : u ∈ G := hG.upward hwG huP hwu
  have hnkG : ZFSet.pair n k ∈ val G τ :=
    (hFIff (ZFSet.pair n k) (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩) G hG).mpr ⟨u, huF, huG⟩
  have hgn : apply (val G τ) n = k := apply_eq_of_mem (isFunction_of_isFunc hgFunc) hnkG
  have hfn : apply f n = y := apply_eq_of_mem (isFunction_of_isFunc hfFunc) hny
  have hSub := hLe n hnW hNn
  rw [hfn, hgn] at hSub
  exact ZFSet.mem_irrefl k (hSub hky)

end CohenPreservation

end TopologyByExample.Forcing
