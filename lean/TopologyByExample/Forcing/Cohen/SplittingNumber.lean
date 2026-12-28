/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Cohen.Support
public import TopologyByExample.Forcing.Combinatorics.Splitting
public import TopologyByExample.Forcing.Combinatorics.TowerOfCH
public import TopologyByExample.Forcing.MartinAxiom.Hechler
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Cohen forcing keeps a small splitting family

Over a model of CH, Cohen forcing for any number of reals preserves `𝔰 = ℵ₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Cohen forcing and splitting families -/

section

theorem cohenPoset_restrict_coord_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ I q : ZFSet.{u}} (hκM : κ ∈ M) (hIM : I ∈ M) (hqP : q ∈ (cohenPoset M κ hκM).P) :
    let r := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair α' m) b) q
    r ∈ (cohenPoset M I hIM).P ∧ r ∈ (cohenPoset M κ hκM).P := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨hqM, hqSub, hqFn, hqFin⟩ := (mem_cohenPoset_P hκM).mp hqP
  let r := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
    z = ZFSet.pair (ZFSet.pair α' m) b) q
  have hrM : r ∈ M := by
    have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α' ∈ ρ 1, ∃ m ∈ ρ 2, ∃ b ∈ ρ 3, ρ 0 = ZFSet.pair (ZFSet.pair α' m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (hPP 2 1 0 3)))
    have hD1 := hRaw.toDefinable1 (M := M) [I, ZFSet.omega, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hqM
  have hrFn : IsFunction r := ⟨fun z hz => hqFn.1 z (ZFSet.sep_subset hz),
    fun x y₁ y₂ h1 h2 => hqFn.2 x y₁ y₂ (ZFSet.sep_subset h1) (ZFSet.sep_subset h2)⟩
  have hrFin : IsFiniteIn M (dom r) := isFiniteIn_of_subset (dom_mem hrM) (dom_mem hqM)
    (fun x hx => let ⟨y, hxy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, ZFSet.sep_subset hxy⟩) hqFin
  exact ⟨(mem_cohenPoset_P hIM).mpr ⟨hrM, fun z hz => by
      obtain ⟨_, α', hα', m, hm, b, hb, rfl⟩ := ZFSet.mem_sep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα', hm⟩, hb⟩, hrFn, hrFin⟩,
    (mem_cohenPoset_P hκM).mpr ⟨hrM, fun z hz => hqSub (ZFSet.sep_subset hz), hrFn, hrFin⟩⟩

/-- Build the interleaved sequence `seq : ω → ω × ω` of strictly increasing pairs `(a_m, b_m)`
hitting every `(r, K) ∈ GoodI × ω` for Cohen splitting-family preservation. -/
private theorem cohenPoset_split_seq {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ I F p₀ : ZFSet.{u}} (hκM : κ ∈ M) (hIM : I ∈ M) (hICnt : IsCountableIn M I)
    (hFFuns : F ∈ TransitiveModel.funsIn M ZFSet.omega (antichainsIn M (cohenPoset M κ hκM)))
    (hp₀P : p₀ ∈ (cohenPoset M κ hκM).P)
    (hHit : ∀ r ∈ (cohenPoset M I hIM).P, (cohenPoset M κ hκM).Compat p₀ r →
      ∀ B ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, B ∈ a ∧
        ∃ u ∈ apply F a, (cohenPoset M κ hκM).Compat r u) :
    let poset := cohenPoset M κ hκM
    let GoodI := ZFSet.sep (fun r => poset.Compat p₀ r) (cohenPoset M I hIM).P
    ∃ enum ∈ TransitiveModel.funsIn M ZFSet.omega (ZFSet.prod GoodI ZFSet.omega),
      ran enum = ZFSet.prod GoodI ZFSet.omega ∧
      ∃ seq ∈ TransitiveModel.funsIn M ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega),
        apply seq (zfNat.{u} 0) = ZFSet.pair ∅ ∅ ∧
        ∀ m : ℕ, ∃ pA ∈ ZFSet.omega.{u}, ∃ pB ∈ ZFSet.omega.{u},
          apply seq (zfNat.{u} m) = ZFSet.pair pA pB ∧
          ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            apply seq (zfNat.{u} (m + 1)) = ZFSet.pair a b ∧ pB ∈ a ∧ a ∈ b ∧
            ∃ pr ∈ ZFSet.prod GoodI ZFSet.omega, ZFSet.pair (zfNat.{u} m) pr ∈ enum ∧
              ∃ r ∈ GoodI, ∃ K ∈ ZFSet.omega.{u}, pr = ZFSet.pair r K ∧ K ∈ a ∧
                (∃ A ∈ ran F, ZFSet.pair a A ∈ F ∧ ∃ u ∈ A, poset.Compat r u) ∧
                (∃ B ∈ ran F, ZFSet.pair b B ∈ F ∧ ∃ u ∈ B, poset.Compat r u) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  let poset := cohenPoset M κ hκM
  let posI := cohenPoset M I hIM
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hW (antichainsIn_mem poset)).mp hFFuns
  let GoodI := ZFSet.sep (fun r => poset.Compat p₀ r) posI.P
  have hGoodIM : GoodI ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ w ∈ ρ 1, ZFSet.pair w (ρ 2) ∈ ρ 3 ∧ ZFSet.pair w (ρ 0) ∈ ρ 3) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 4))
    have hD1 := hRaw.toDefinable1 (M := M) [poset.P, p₀, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact poset.P_mem
      · exact hTrans poset.P_mem hp₀P
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [ForcingPoset.Compat, ForcingPoset.Le, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) posI.P_mem
  have hGoodICnt : IsCountableIn M GoodI :=
    isCountableIn_of_subset hGoodIM posI.P_mem ZFSet.sep_subset
      (isCountableIn_cohenPoset_of_isCountableIn hIM hICnt)
  let r₀ := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u},
      ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair (ZFSet.pair α' m) b) p₀
  have hr₀Good : r₀ ∈ GoodI := by
    obtain ⟨hr₀I, hr₀κ⟩ := cohenPoset_restrict_coord_mem hκM hIM hp₀P
    exact ZFSet.mem_sep.mpr ⟨hr₀I, p₀, hp₀P, poset.le_refl p₀ hp₀P,
      (cohenPoset_le_iff hκM).mpr ⟨hp₀P, hr₀κ, ZFSet.sep_subset⟩⟩
  let Pairs := ZFSet.prod GoodI ZFSet.omega.{u}
  have hPairsM : Pairs ∈ M := TransitiveModel.prod_mem hGoodIM hW
  have hPairsCnt : IsCountableIn M Pairs :=
    hasInjectionIn_trans hPairsM hWW hW
      (hasInjectionIn_prod_map hGoodIM hW hW hW hGoodICnt (hasInjectionIn_refl hW))
      hasInjectionIn_omega_prod_omega
  obtain ⟨enum, hEnumFuns, hEnumRan⟩ :=
    exists_funsIn_ran_eq_of_isCountableIn hPairsM hPairsM (fun _ h => h) hPairsCnt
      (ZFSet.pair_mem_prod.mpr ⟨hr₀Good, ZFSet.omega_zero⟩)
  obtain ⟨hEnumM, hEnumFunc⟩ := (TransitiveModel.mem_funsIn hW hPairsM).mp hEnumFuns
  let Step (m prev y : ZFSet.{u}) : Prop :=
    ∃ pA ∈ ZFSet.omega.{u}, ∃ pB ∈ ZFSet.omega.{u}, prev = ZFSet.pair pA pB ∧
    ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u}, y = ZFSet.pair a b ∧
      pB ∈ a ∧ a ∈ b ∧
      ∃ pr ∈ Pairs, ZFSet.pair m pr ∈ enum ∧
        ∃ r ∈ GoodI, ∃ K ∈ ZFSet.omega.{u}, pr = ZFSet.pair r K ∧ K ∈ a ∧
          (∃ A ∈ ran F, ZFSet.pair a A ∈ F ∧ ∃ u ∈ A, poset.Compat r u) ∧
          (∃ B ∈ ran F, ZFSet.pair b B ∈ F ∧ ∃ u ∈ B, poset.Compat r u)
  have hStepDef : Definable3 M Step := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ pA ∈ ρ 3, ∃ pB ∈ ρ 3, ρ 1 = ZFSet.pair pA pB ∧
        ∃ a ∈ ρ 3, ∃ b ∈ ρ 3, ρ 2 = ZFSet.pair a b ∧ pB ∈ a ∧ a ∈ b ∧
        ∃ pr ∈ ρ 4, ZFSet.pair (ρ 0) pr ∈ ρ 5 ∧
          ∃ r ∈ ρ 6, ∃ K ∈ ρ 3, pr = ZFSet.pair r K ∧ K ∈ a ∧
            (∃ A ∈ ran (ρ 7), ZFSet.pair a A ∈ ρ 7 ∧ ∃ u ∈ A,
              ∃ w ∈ ρ 8, ZFSet.pair w r ∈ ρ 9 ∧ ZFSet.pair w u ∈ ρ 9) ∧
            (∃ B ∈ ran (ρ 7), ZFSet.pair b B ∈ ρ 7 ∧ ∃ u ∈ B,
              ∃ w ∈ ρ 8, ZFSet.pair w r ∈ ρ 9 ∧ ZFSet.pair w u ∈ ρ 9)) :=
      PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 3).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 6).and
          ((PureDelta0.mem 2 1).and ((PureDelta0.mem 1 0).and
            (PureDelta0.bex 8 ((PureDelta0.pair_mem 5 0 10).and
              (PureDelta0.bex 11 (PureDelta0.bex 9 ((PureDelta0.isPair 1 0 2).and
                ((PureDelta0.mem 0 4).and
                  ((PureDelta0.bex_ran 14 ((PureDelta0.pair_mem 5 0 15).and
                    (PureDelta0.bex 0 (PureDelta0.bex 17
                      ((PureDelta0.pair_mem 0 4 19).and
                        (PureDelta0.pair_mem 0 1 19)))))).and
                  (PureDelta0.bex_ran 14 ((PureDelta0.pair_mem 4 0 15).and
                    (PureDelta0.bex 0 (PureDelta0.bex 17
                      ((PureDelta0.pair_mem 0 4 19).and
                        (PureDelta0.pair_mem 0 1 19))))))))))))))))))))
    have hD3 := hRaw.toDefinable3 (M := M)
      [ZFSet.omega, Pairs, enum, GoodI, F, poset.P, poset.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact hPairsM
        · exact hEnumM
        · exact hGoodIM
        · exact hFM
        · exact poset.P_mem
        · exact poset.le_mem)
    exact hD3.of_iff fun _ _ => by
      simp only [Step, ForcingPoset.Compat, ForcingPoset.Le, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
  have hStepEx : ∀ m ∈ ZFSet.omega.{u}, ∀ prev ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      ∃ y ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, Step m prev y := by
    intro m hmW prev hprev
    obtain ⟨pA, hpAW, pB, hpBW, rfl⟩ := ZFSet.mem_prod.mp hprev
    have hmDom : m ∈ dom enum := by rw [dom_eq_of_isFunc hEnumFunc]; exact hmW
    have hprMem := apply_mem_codomain hEnumFunc hmW
    have hPairEnum := pair_apply_mem (isFunction_of_isFunc hEnumFunc) hmDom
    obtain ⟨r, hrG, K, hKW, hrKEq⟩ := ZFSet.mem_prod.mp hprMem
    obtain ⟨hrI, hrComp⟩ := ZFSet.mem_sep.mp hrG
    obtain ⟨kB, rfl⟩ := mem_omega_iff.mp hpBW
    obtain ⟨kK, rfl⟩ := mem_omega_iff.mp hKW
    obtain ⟨a, haW, haGt, u₁, hu₁F, hu₁C⟩ :=
      hHit r hrI hrComp (zfNat (max kB kK)) (zfNat_mem_omega _)
    obtain ⟨ka, rfl⟩ := mem_omega_iff.mp haW
    have hka : max kB kK < ka := zfNat_mem_iff.mp haGt
    obtain ⟨b, hbW, hbGt, u₂, hu₂F, hu₂C⟩ := hHit r hrI hrComp (zfNat ka) (zfNat_mem_omega ka)
    have haDom : zfNat.{u} ka ∈ dom F := by
      rw [dom_eq_of_isFunc hFFunc]; exact zfNat_mem_omega ka
    have hbDom : b ∈ dom F := by rw [dom_eq_of_isFunc hFFunc]; exact hbW
    refine ⟨ZFSet.pair (zfNat ka) b, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega ka, hbW⟩,
      pA, hpAW, zfNat kB, zfNat_mem_omega kB, rfl, zfNat ka, zfNat_mem_omega ka, b, hbW, rfl,
      zfNat_mem_iff.mpr (by omega), hbGt, apply enum m, hprMem, hPairEnum, r, hrG, zfNat kK,
      zfNat_mem_omega kK, hrKEq, zfNat_mem_iff.mpr (by omega),
      ⟨apply F (zfNat ka), mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hFFunc) haDom⟩,
        pair_apply_mem (isFunction_of_isFunc hFFunc) haDom, u₁, hu₁F, hu₁C⟩,
      ⟨apply F b, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hFFunc) hbDom⟩,
        pair_apply_mem (isFunction_of_isFunc hFFunc) hbDom, u₂, hu₂F, hu₂C⟩⟩
  obtain ⟨seq, hSeqFuns, hSeq0, hSeqStep⟩ := exists_omega_chain_of_step hWW
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.omega_zero⟩) hStepDef hStepEx
  exact ⟨enum, hEnumFuns, hEnumRan, seq, hSeqFuns, hSeq0, hSeqStep⟩

private theorem cohenPoset_build_split_set {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ I F p₀ : ZFSet.{u}} (hκM : κ ∈ M) (hIM : I ∈ M) (hICnt : IsCountableIn M I)
    (hFFuns : F ∈ TransitiveModel.funsIn M ZFSet.omega (antichainsIn M (cohenPoset M κ hκM)))
    (hp₀P : p₀ ∈ (cohenPoset M κ hκM).P)
    (hHit : ∀ r ∈ (cohenPoset M I hIM).P, (cohenPoset M κ hκM).Compat p₀ r →
      ∀ B ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, B ∈ a ∧
        ∃ u ∈ apply F a, (cohenPoset M κ hκM).Compat r u) :
    ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega, IsInfiniteSubOmega S ∧
      ∀ r ∈ (cohenPoset M I hIM).P, (cohenPoset M κ hκM).Compat p₀ r →
        ∀ K ∈ ZFSet.omega.{u},
          (∃ a ∈ S, K ∈ a ∧ ∃ u ∈ apply F a, (cohenPoset M κ hκM).Compat r u) ∧
          (∃ b ∈ ZFSet.omega.{u}, b ∉ S ∧ K ∈ b ∧
            ∃ u ∈ apply F b, (cohenPoset M κ hκM).Compat r u) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  let poset := cohenPoset M κ hκM
  let posI := cohenPoset M I hIM
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hW (antichainsIn_mem poset)).mp hFFuns
  let GoodI := ZFSet.sep (fun r => poset.Compat p₀ r) posI.P
  let Pairs := ZFSet.prod GoodI ZFSet.omega.{u}
  obtain ⟨enum, hEnumFuns, hEnumRan, seq, hSeqFuns, hSeq0, hSeqStep⟩ :=
    cohenPoset_split_seq hκM hIM hICnt hFFuns hp₀P hHit
  have hGoodIM : GoodI ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ w ∈ ρ 1, ZFSet.pair w (ρ 2) ∈ ρ 3 ∧ ZFSet.pair w (ρ 0) ∈ ρ 3) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 4))
    have hD1 := hRaw.toDefinable1 (M := M) [poset.P, p₀, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact poset.P_mem
      · exact hTrans poset.P_mem hp₀P
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [ForcingPoset.Compat, ForcingPoset.Le, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) posI.P_mem
  obtain ⟨hEnumM, hEnumFunc⟩ :=
    (TransitiveModel.mem_funsIn hW (TransitiveModel.prod_mem hGoodIM hW)).mp hEnumFuns
  obtain ⟨hSeqM, hSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hWW).mp hSeqFuns
  have hSeqCoords : ∀ m : ℕ, ∃ a b : ℕ,
      apply seq (zfNat.{u} (m + 1)) = ZFSet.pair (zfNat.{u} a) (zfNat.{u} b) ∧ a < b ∧
      ∀ a' b' : ℕ, apply seq (zfNat.{u} m) = ZFSet.pair (zfNat.{u} a') (zfNat.{u} b') →
        b' < a := by
    intro m
    obtain ⟨pA, hpAW, pB, hpBW, hPrevEq, a, haW, b, hbW, hNextEq, hpBa, hab, _⟩ := hSeqStep m
    obtain ⟨ka, rfl⟩ := mem_omega_iff.mp haW
    obtain ⟨kb, rfl⟩ := mem_omega_iff.mp hbW
    obtain ⟨kpA, rfl⟩ := mem_omega_iff.mp hpAW
    obtain ⟨kpB, rfl⟩ := mem_omega_iff.mp hpBW
    refine ⟨ka, kb, hNextEq, zfNat_mem_iff.mp hab, fun a' b' hEq => ?_⟩
    rw [hPrevEq] at hEq
    obtain ⟨_, hbb⟩ := ZFSet.pair_inj.mp hEq
    rw [← zfNat_injective hbb]
    exact zfNat_mem_iff.mp hpBa
  have hStrict : ∀ m k : ℕ, m < k → ∀ am bm ak bk : ℕ,
      apply seq (zfNat.{u} (m + 1)) = ZFSet.pair (zfNat.{u} am) (zfNat.{u} bm) →
      apply seq (zfNat.{u} (k + 1)) = ZFSet.pair (zfNat.{u} ak) (zfNat.{u} bk) → bm < ak := by
    intro m k hlt
    induction k with
    | zero => omega
    | succ k ih =>
      intro am bm ak bk hm hk
      obtain ⟨ak', bk', hk', hab', hStep'⟩ := hSeqCoords (k + 1)
      rw [hk] at hk'; obtain ⟨h1, _⟩ := ZFSet.pair_inj.mp hk'
      rw [zfNat_injective h1]
      rcases Nat.lt_succ_iff_lt_or_eq.mp hlt with hlt' | rfl
      · obtain ⟨a0, b0, h0, hab0, _⟩ := hSeqCoords k
        exact lt_trans (lt_trans (ih hlt' am bm a0 b0 hm h0) hab0) (hStep' a0 b0 h0)
      · exact hStep' am bm hm
  let S := ZFSet.sep (fun a => ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
    ZFSet.pair (insert m m) (ZFSet.pair a b) ∈ seq) ZFSet.omega.{u}
  have hSM : S ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ ρ 1, ∃ b ∈ ρ 1, ∃ s ∈ ρ 1, s = insert m m ∧
          ∃ p ∈ ρ 2, ∃ q ∈ p, ∃ u ∈ q, p = ZFSet.pair s u ∧ u = ZFSet.pair (ρ 0) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 3 ((PureDelta0.isSucc 2 0).and
        (PureDelta0.bex 5 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 3 0 2).and (PureDelta0.isPair 6 4 0))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hW
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun m => and_congr_right fun hm =>
      exists_congr fun b => and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨s, _, rfl, p, hp, _, _, u, _, rfl, rfl⟩; exact hp
    · intro hp
      obtain ⟨km, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨zfNat (km + 1), zfNat_mem_omega (km + 1), rfl,
        ZFSet.pair (zfNat (km + 1)) (ZFSet.pair (ρ 0) b), hp,
        {zfNat (km + 1), ZFSet.pair (ρ 0) b}, ZFSet.mem_pair.mpr (Or.inr rfl),
        ZFSet.pair (ρ 0) b, ZFSet.mem_pair.mpr (Or.inr rfl), rfl, rfl⟩
  have hMemS_iff : ∀ m am bm : ℕ,
      apply seq (zfNat.{u} (m + 1)) = ZFSet.pair (zfNat.{u} am) (zfNat.{u} bm) →
      zfNat.{u} am ∈ S := by
    intro m am bm hEq
    refine ZFSet.mem_sep.mpr ⟨zfNat_mem_omega am, zfNat m, zfNat_mem_omega m,
      zfNat bm, zfNat_mem_omega bm, ?_⟩
    rw [← hEq]
    exact pair_apply_mem (isFunction_of_isFunc hSeqFunc)
      (by rw [dom_eq_of_isFunc hSeqFunc]; exact zfNat_mem_omega (m + 1))
  have hBNotS : ∀ m am bm : ℕ,
      apply seq (zfNat.{u} (m + 1)) = ZFSet.pair (zfNat.{u} am) (zfNat.{u} bm) →
      zfNat.{u} bm ∉ S := by
    intro m am bm hEq hIn
    obtain ⟨_, kW, hkW, bkW, hbkW, hPair⟩ := ZFSet.mem_sep.mp hIn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    obtain ⟨bk, rfl⟩ := mem_omega_iff.mp hbkW
    have hkEq : apply seq (zfNat.{u} (k + 1)) = ZFSet.pair (zfNat.{u} bm) (zfNat.{u} bk) :=
      apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hPair
    rcases lt_trichotomy m k with hlt | rfl | hgt
    · exact Nat.lt_irrefl bm (hStrict m k hlt am bm bm bk hEq hkEq)
    · rw [hEq] at hkEq
      have h1 := zfNat_injective (ZFSet.pair_inj.mp hkEq).1
      obtain ⟨_, _, h2, hab, _⟩ := hSeqCoords m
      rw [hEq] at h2
      obtain ⟨ha, hb⟩ := ZFSet.pair_inj.mp h2
      rw [← zfNat_injective ha, ← zfNat_injective hb] at hab; omega
    · obtain ⟨_, _, h2, hab, _⟩ := hSeqCoords m
      rw [hEq] at h2
      obtain ⟨ha, hb⟩ := ZFSet.pair_inj.mp h2
      have hlt2 := hStrict k m hgt bm bk am bm hkEq hEq
      have hab' : am < bm := by rw [zfNat_injective ha, zfNat_injective hb]; exact hab
      obtain ⟨_, _, hk2, hbk, _⟩ := hSeqCoords k
      rw [hkEq] at hk2
      obtain ⟨ha', hb'⟩ := ZFSet.pair_inj.mp hk2
      have hbk' : bm < bk := by rw [zfNat_injective ha', zfNat_injective hb']; exact hbk
      omega
  have hGe : ∀ m am bm : ℕ,
      apply seq (zfNat.{u} (m + 1)) = ZFSet.pair (zfNat.{u} am) (zfNat.{u} bm) → m < am := by
    intro m; induction m with
    | zero =>
      intro am bm hEq
      obtain ⟨_, _, h2, _, hStep0⟩ := hSeqCoords 0
      rw [hEq] at h2
      obtain ⟨ha, _⟩ := ZFSet.pair_inj.mp h2
      rw [zfNat_injective ha]
      exact hStep0 0 0 hSeq0
    | succ m ih =>
      intro am bm hEq
      obtain ⟨a0, b0, h0, hab0, _⟩ := hSeqCoords m
      have hlt1 := ih a0 b0 h0
      have hlt2 := hStrict m (m + 1) (Nat.lt_succ_self m) a0 b0 am bm h0 hEq
      omega
  refine ⟨S, (TransitiveModel.mem_powersetIn hW).mpr ⟨hSM, ZFSet.sep_subset⟩,
    ⟨ZFSet.sep_subset, fun N hNW => ?_⟩, fun r hrI hrComp K hKW => ?_⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hNW
    obtain ⟨ak, bk, hkEq, _, _⟩ := hSeqCoords k
    exact ⟨zfNat ak, hMemS_iff k ak bk hkEq, zfNat_mem_iff.mpr (hGe k ak bk hkEq)⟩
  · have hprPairs : ZFSet.pair r K ∈ Pairs :=
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hrI, hrComp⟩, hKW⟩
    obtain ⟨mW, hmPair⟩ := mem_ran.mp (by rw [hEnumRan]; exact hprPairs)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hEnumFunc.1 hmPair)).1
    obtain ⟨_, _, _, _, _, a, haW, b, hbW, hNextEq, _, hab, pr, _, hEnumM',
      r', _, K', _, hprEq, hKa, ⟨A, _, haA, u₁, hu₁A, hu₁C⟩, ⟨B, _, hbB, u₂, hu₂B, hu₂C⟩⟩ :=
      hSeqStep m
    have hprEq' : pr = ZFSet.pair r K :=
      (isFunction_of_isFunc hEnumFunc).2 (zfNat m) pr (ZFSet.pair r K) hEnumM' hmPair
    rw [hprEq'] at hprEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hprEq
    obtain ⟨am, rfl⟩ := mem_omega_iff.mp haW
    obtain ⟨bm, rfl⟩ := mem_omega_iff.mp hbW
    have hAEq : A = apply F (zfNat am) :=
      (apply_eq_of_mem (isFunction_of_isFunc hFFunc) haA).symm
    have hBEq : B = apply F (zfNat bm) :=
      (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hbB).symm
    rw [hAEq] at hu₁A; rw [hBEq] at hu₂B
    exact ⟨⟨zfNat am, hMemS_iff m am bm hNextEq, hKa, u₁, hu₁A, hu₁C⟩,
      ⟨zfNat bm, zfNat_mem_omega bm, hBNotS m am bm hNextEq,
        (isOrdinal_omega.mem (zfNat_mem_omega bm)).isTransitive _ hab hKa, u₂, hu₂B, hu₂C⟩⟩

/-- Over any `M ⊨ CH`, forcing with `Add(ω, κ)` (`κ ∈ M`) preserves the family of infinite
ground-model subsets of `ω` as a splitting family of size `≤ ℵ₁`, so `SplittingNumberEqAleph1In
MG`. -/
theorem cohenPoset_preserves_splitting_aleph1 (M : CTM.{u}) (hCH : CHIn M.carrier)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    SplittingNumberEqAleph1In (M.extend (cohenPoset M.carrier κ hκM) hG).carrier := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  -- `𝒮 = { S ∈ 𝒫^M(ω) | IsInfiniteSubOmega S }` has size `≤ ℵ₁^M = ℵ₁^{MG}`.
  obtain ⟨𝒮, h𝒮M, h𝒮Sub, h𝒮Inf, h𝒮Mem, eS, heSM, heSInj⟩ :
      ∃ 𝒮 ∈ M.carrier, 𝒮 ⊆ TransitiveModel.powersetIn M.carrier ZFSet.omega ∧
        (∀ S ∈ 𝒮, IsInfiniteSubOmega S) ∧
        (∀ S ∈ TransitiveModel.powersetIn M.carrier ZFSet.omega,
          IsInfiniteSubOmega S → S ∈ 𝒮) ∧
        ∃ eS ∈ M.carrier, IsInjection 𝒮 (aleph1In M.carrier) eS := by
    have : TransitiveModel M.carrier := M.model
    have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
    have hPW := TransitiveModel.powersetIn_mem (M := M.carrier) hW
    let 𝒮 := ZFSet.sep (fun S => ∀ n ∈ ZFSet.omega.{u}, ∃ m ∈ S, n ∈ m)
      (TransitiveModel.powersetIn M.carrier ZFSet.omega)
    have h𝒮M : 𝒮 ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∀ n ∈ ρ 1, ∃ m ∈ ρ 0, n ∈ m) :=
        PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.mem 1 0))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hW)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hPW
    obtain ⟨eS, heSM, heSInj⟩ := hasInjectionIn_trans h𝒮M hPW aleph1In_mem
      (hasInjectionIn_of_subset h𝒮M ZFSet.sep_subset) hCH
    refine ⟨𝒮, h𝒮M, ZFSet.sep_subset, fun S hS => ?_,
      fun S hSP hInf => ZFSet.mem_sep.mpr ⟨hSP, hInf.2⟩, eS, heSM, heSInj⟩
    obtain ⟨hSP, hCof⟩ := ZFSet.mem_sep.mp hS
    exact ⟨((TransitiveModel.mem_powersetIn hW).mp hSP).2, hCof⟩
  refine ⟨𝒮, subset_genericExtension poset hG.one_mem h𝒮M, h𝒮Inf,
    ⟨eS, subset_genericExtension poset hG.one_mem heSM, by rw [h1Eq]; exact heSInj⟩,
    fun A hAP hAInf => ?_⟩
  have hAMG : A ∈ MG := by
    have : TransitiveModel MG := (M.extend poset hG).model
    exact ((TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mp hAP).1
  obtain ⟨τ, hτM, hτName, rfl⟩ := hAMG
  -- Formula expressing `IsInfiniteSubOmega (val H τ)` with `ρ 0 = check ω, ρ 1 = τ`.
  let φInf : ZFFormula :=
    (ZFFormula.subset 1 0).and (ZFFormula.ball 0 (ZFFormula.bex 2 (ZFFormula.mem 1 0)))
  let ρInf : ℕ → ZFSet.{u} := envCons (check poset.one ZFSet.omega.{u}) (envCons τ (fun _ => ∅))
  have hρM : ∀ i, ρInf i ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact fun
      | 0 => check_mem poset.one_mem TransitiveModel.omega_mem
      | 1 => hτM
      | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρInf i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => hτName | _ + 2 => isName_empty poset.P
  have hRealInf : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φInf (val H ∘ ρInf) ↔
        IsInfiniteSubOmega (val H τ)) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have hWH : ZFSet.omega.{u} ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem (TransitiveModel.omega_mem (M := M.carrier))
    have hτH : val H τ ∈ genericExtension M.carrier poset.P H := ⟨τ, hτM, hτName, rfl⟩
    dsimp only [φInf, IsInfiniteSubOmega]
    rw [Realize, ZFFormula.realize_subset hTransH (by simpa [ρInf] using hτH),
      realize_ball_of_transitive hTransH (by simpa [ρInf, val_check hH.one_mem] using hWH)]
    simp only [Function.comp_apply, ρInf, envCons_zero, envCons_succ, val_check hH.one_mem]
    refine and_congr Iff.rfl (forall_congr' fun n => imp_congr_right fun _ => ?_)
    rw [realize_bex_of_transitive hTransH (by simpa using hτH)]
    simp only [Realize, Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φInf hρM hρN).mp ((hRealInf G hG).mpr hAInf)
  -- Switch to `M.carrier` to build `F`, `I`, and the splitting set `S ∈ 𝒮`.
  have : TransitiveModel M.carrier := M.model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset hW hτM hτName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hW (antichainsIn_mem poset)).mp hFFuns
  let I := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u},
    ∃ p ∈ apply F n, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
  obtain ⟨hIM, hICnt⟩ := cohenPoset_support_countable (M := M.carrier) hκM hW
    isCountableIn_omega hFFuns
  have hHit : ∀ r ∈ (cohenPoset M.carrier I hIM).P, poset.Compat p₀ r →
      ∀ B ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, B ∈ a ∧
        ∃ u ∈ apply F a, poset.Compat r u := by
    intro r _ ⟨w₀, hw₀P, hw₀p₀, hw₀r⟩ B hBW
    obtain ⟨H, hH, hw₀H⟩ := exists_generic M poset hw₀P
    have hp₀H := hH.upward hw₀H (hG.subset hp₀G) hw₀p₀
    have hHInf := (hRealInf H hH).mp ((truth_lemma hH φInf hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)
    obtain ⟨a, haH, hBa⟩ := hHInf.2 B hBW
    have haW := hHInf.1 haH
    obtain ⟨u, huF, huH⟩ := (hFIff a haW H hH).mp haH
    obtain ⟨w, hwH, hww₀, hwu⟩ := hH.directed hw₀H huH
    exact ⟨a, haW, hBa, u, huF, w, hH.subset hwH, poset.le_trans hww₀ hw₀r, hwu⟩
  obtain ⟨S, hSP, hSInf, hSSplit⟩ :=
    cohenPoset_build_split_set (M := M.carrier) hκM hIM hICnt hFFuns (hG.subset hp₀G) hHit
  have hSIn𝒮 : S ∈ 𝒮 := h𝒮Mem S hSP hSInf
  -- Helper: any `T ∈ 𝒫^M(ω)` witnessing `∀ r, K, ∃ n ∈ T, K ∈ n ∧ ∃ u ∈ F(n), Compat r u`
  -- has `val G τ ∩ T` infinite.
  have hCofIn : ∀ T ∈ TransitiveModel.powersetIn M.carrier ZFSet.omega,
      (∀ r ∈ (cohenPoset M.carrier I hIM).P, poset.Compat p₀ r →
        ∀ K ∈ ZFSet.omega.{u}, ∃ n ∈ T, K ∈ n ∧ ∃ u ∈ apply F n, poset.Compat r u) →
      ∀ K ∈ ZFSet.omega.{u}, ∃ n ∈ val G τ, n ∈ T ∧ K ∈ n := by
    intro T hTP hTHit K hKW
    obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hW).mp hTP
    let Q (w : ZFSet.{u}) : Prop :=
      ∃ n ∈ T, K ∈ n ∧ ∃ A ∈ ran F, ZFSet.pair n A ∈ F ∧ ∃ u ∈ A, ZFSet.pair w u ∈ poset.le
    have hQDef : Definable1 M.carrier Q := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ρ 2 ∈ n ∧ ∃ A ∈ ran (ρ 3), ZFSet.pair n A ∈ ρ 3 ∧
            ∃ u ∈ A, ZFSet.pair (ρ 0) u ∈ ρ 4) :=
        PureDelta0.bex 1 ((PureDelta0.mem 3 0).and (PureDelta0.bex_ran 4
          ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.bex 0 (PureDelta0.pair_mem 3 0 7)))))
      have hKM : K ∈ M.carrier := TransitiveModel.trans hW hKW
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [T, K, F, poset.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hTM
        · exact hKM
        · exact hFM
        · exact poset.le_mem)
      exact hD1.of_iff fun _ _ => by
        simp only [Q, envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
    have hQDense : ∀ q ∈ poset.P, ZFSet.pair q p₀ ∈ poset.le →
        ∃ w ∈ poset.P, ZFSet.pair w q ∈ poset.le ∧ Q w := by
      intro q hqP hqp₀
      obtain ⟨_, hqSub, _, _⟩ := (mem_cohenPoset_P hκM).mp hqP
      let r := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        z = ZFSet.pair (ZFSet.pair α' m) b) q
      obtain ⟨hrI, hrκ⟩ := cohenPoset_restrict_coord_mem hκM hIM hqP
      have hrComp : poset.Compat p₀ r :=
        ⟨q, hqP, hqp₀, (cohenPoset_le_iff hκM).mpr ⟨hqP, hrκ, ZFSet.sep_subset⟩⟩
      obtain ⟨n, hnT, hKn, u, huF, w₀, hw₀P, hw₀r, hw₀u⟩ := hTHit r hrI hrComp K hKW
      have hnW := hTSub hnT
      have huP : u ∈ poset.P :=
        ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc hnW)).2.1 huF
      have hquCompat : poset.Compat q u := by
        refine cohenPoset_union_compat hκM hqP huP fun x y₁ y₂ h1 h2 => ?_
        have huSub := ((mem_cohenPoset_P hκM).mp huP).2.1
        obtain ⟨α', hα'κ, m, hmW, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (huSub h2)).1
        have hy₂2 := (ZFSet.pair_mem_prod.mp (huSub h2)).2
        have hα'I : α' ∈ I := ZFSet.mem_sep.mpr ⟨hα'κ, n, hnW, u, huF, m, hmW, y₂, hy₂2, h2⟩
        have h1r : ZFSet.pair (ZFSet.pair α' m) y₁ ∈ r :=
          ZFSet.mem_sep.mpr ⟨h1, α', hα'I, m, hmW, y₁, (ZFSet.pair_mem_prod.mp (hqSub h1)).2, rfl⟩
        have hw₀Fn := ((mem_cohenPoset_P hκM).mp hw₀P).2.2.1
        exact hw₀Fn.2 _ y₁ y₂ (((cohenPoset_le_iff hκM).mp hw₀r).2.2 h1r)
          (((cohenPoset_le_iff hκM).mp hw₀u).2.2 h2)
      obtain ⟨w, hwP, hwq, hwu⟩ := hquCompat
      have hnDom : n ∈ dom F := by rw [dom_eq_of_isFunc hFFunc]; exact hnW
      have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc) hnDom
      exact ⟨w, hwP, hwq, n, hnT, hKn, apply F n, mem_ran.mpr ⟨n, hPairF⟩, hPairF, u, huF, hwu⟩
    obtain ⟨w, hwG, ⟨n, hnT, hKn, A, _, hnA, u, huA, hwu⟩, _⟩ :=
      hG.meets_definable_denseBelow hp₀G hQDef hQDense
    have hnW := hTSub hnT
    have hAEq : A = apply F n := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hnA).symm
    have huF : u ∈ apply F n := hAEq ▸ huA
    have huP : u ∈ poset.P :=
      ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc hnW)).2.1 huF
    have huG : u ∈ G := hG.upward hwG huP hwu
    exact ⟨n, (hFIff n hnW G hG).mpr ⟨u, huF, huG⟩, hnT, hKn⟩
  have hSM : S ∈ M.carrier := ((TransitiveModel.mem_powersetIn hW).mp hSP).1
  have hDiffP : ZFSet.omega.{u} \ S ∈ TransitiveModel.powersetIn M.carrier ZFSet.omega :=
    (TransitiveModel.mem_powersetIn hW).mpr ⟨TransitiveModel.sdiff_mem hW hSM,
      fun x hx => (ZFSet.mem_sdiff.mp hx).1⟩
  refine ⟨S, hSIn𝒮, ⟨fun x hx => hAInf.1 (ZFSet.mem_inter.mp hx).1, fun K hKW => ?_⟩,
    ⟨fun x hx => hAInf.1 (ZFSet.mem_sdiff.mp hx).1, fun K hKW => ?_⟩⟩
  · obtain ⟨n, hnG, hnS, hKn⟩ :=
      hCofIn S hSP (fun r hrI hrC K hK => (hSSplit r hrI hrC K hK).1) K hKW
    exact ⟨n, ZFSet.mem_inter.mpr ⟨hnG, hnS⟩, hKn⟩
  · obtain ⟨n, hnG, hnD, hKn⟩ := hCofIn (ZFSet.omega \ S) hDiffP (fun r hrI hrC K hK => by
      obtain ⟨b, hbW, hbNS, hKb, u, huF, huC⟩ := (hSSplit r hrI hrC K hK).2
      exact ⟨b, ZFSet.mem_sdiff.mpr ⟨hbW, hbNS⟩, hKb, u, huF, huC⟩) K hKW
    exact ⟨n, ZFSet.mem_sdiff.mpr ⟨hnG, (ZFSet.mem_sdiff.mp hnD).2⟩, hKn⟩

end

end TopologyByExample.Forcing
