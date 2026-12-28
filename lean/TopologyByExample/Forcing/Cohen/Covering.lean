/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.CantorSpace.Rothberger
public import TopologyByExample.Forcing.Cohen.Reals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Cohen reals avoid nowhere dense sets

A Cohen real at a new coordinate lies in no nowhere dense tree given by the other coordinates. So
`ℵ₂` Cohen reals give `cov(ℳ) > ℵ₁`, and there is no Sierpiński set.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section CohenCichon

/-- Lifting a finite binary sequence `t ∈ 2^{<ω}` onto coordinate `ξ₀ ∈ κ` yields a set with
finite domain in `M`. -/
private theorem cohenPoset_lift_fin {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ξ₀ t : ZFSet.{u}} (hκM : κ ∈ M) (hξ₀κ : ξ₀ ∈ κ) (htB : t ∈ rndBinSeqs.{u}) :
    let tLift := ZFSet.sep (fun z => ∃ m ∈ dom t, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair ξ₀ m) b ∧ ZFSet.pair m b ∈ t)
      (ZFSet.prod (ZFSet.prod κ ZFSet.omega.{u}) (zfNat.{u} 2))
    tLift ∈ M ∧ IsFiniteIn M (dom tLift) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hξ₀M : ξ₀ ∈ M := TransitiveModel.trans hκM hξ₀κ
  have htM : t ∈ M := TransitiveModel.trans hB htB
  obtain ⟨ntW, hntW, htF⟩ := mem_finSeqs.mp htB
  obtain ⟨nt, rfl⟩ := mem_omega_iff.mp hntW
  have hdomT : dom t = zfNat.{u} nt := dom_eq_of_isFunc htF
  have hntM : zfNat.{u} nt ∈ M := TransitiveModel.trans hW (zfNat_mem_omega nt)
  let tLift := ZFSet.sep (fun z => ∃ m ∈ dom t, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair ξ₀ m) b ∧ ZFSet.pair m b ∈ t)
    (ZFSet.prod (ZFSet.prod κ ZFSet.omega.{u}) (zfNat.{u} 2))
  have htLiftM : tLift ∈ M := by
    have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ dom (ρ 1), ∃ b ∈ ρ 2, ρ 0 = ZFSet.pair (ZFSet.pair (ρ 3) m) b ∧
          ZFSet.pair m b ∈ ρ 1) :=
      PureDelta0.bex_dom 1 (PureDelta0.bex 3 ((hPP 5 1 0 2).and (PureDelta0.pair_mem 1 0 3)))
    have hD1 := hRaw.toDefinable1 (M := M) [t, zfNat.{u} 2, ξ₀] (by simp [htM, h2M, hξ₀M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem (TransitiveModel.prod_mem hκM hW) h2M)
  have hDomTLift : dom tLift = ZFSet.prod {ξ₀} (zfNat.{u} nt) := by
    ext u; rw [mem_dom, ZFSet.mem_prod]; constructor
    · rintro ⟨b, hub⟩
      obtain ⟨_, m, hm, _, _, hEq, _⟩ := ZFSet.mem_sep.mp hub
      exact ⟨ξ₀, ZFSet.mem_singleton.mpr rfl, m, hdomT ▸ hm, (ZFSet.pair_inj.mp hEq).1⟩
    · rintro ⟨_, hξ, m, hm, rfl⟩
      rw [ZFSet.mem_singleton.mp hξ]
      obtain ⟨b, hmb, _⟩ := htF.2 m hm
      have hb2 := (ZFSet.pair_mem_prod.mp (htF.1 hmb)).2
      exact ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hξ₀κ, isOrdinal_omega.isTransitive _ (zfNat_mem_omega nt) hm⟩, hb2⟩,
        m, hdomT.symm ▸ hm, b, hb2, rfl, hmb⟩⟩
  refine ⟨htLiftM, ?_⟩
  rw [hDomTLift]
  have hProdM := TransitiveModel.prod_mem (TransitiveModel.singleton_mem hξ₀M) hntM
  let e := ZFSet.sep (fun pr => ∃ m ∈ zfNat.{u} nt, pr = ZFSet.pair m (ZFSet.pair ξ₀ m))
    (ZFSet.prod (zfNat.{u} nt) (ZFSet.prod {ξ₀} (zfNat.{u} nt)))
  have heM : e ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ ρ 1, ∃ u ∈ ρ 2, u = ZFSet.pair (ρ 3) m ∧ ρ 0 = ZFSet.pair m u) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 1 0).and (PureDelta0.isPair 1 0 2)))
    have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} nt, ZFSet.prod {ξ₀} (zfNat.{u} nt), ξ₀]
      (by simp [hntM, hProdM, hξ₀M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact exists_congr fun m => and_congr_right fun hm =>
        ⟨fun ⟨u, _, hu, h0⟩ => hu ▸ h0, fun h0 => ⟨ZFSet.pair ξ₀ m,
          ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hm⟩, rfl, h0⟩⟩)
      (TransitiveModel.prod_mem hntM hProdM)
  have heFunc : ZFSet.IsFunc (zfNat.{u} nt) (ZFSet.prod {ξ₀} (zfNat.{u} nt)) e :=
    ⟨ZFSet.sep_subset, fun m hm => ⟨ZFSet.pair ξ₀ m,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_singleton.mpr rfl, hm⟩⟩, m, hm, rfl⟩,
      fun u hu => by
        obtain ⟨_, m', _, hEq⟩ := ZFSet.mem_sep.mp hu
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl⟩⟩
  refine ⟨nt, e, heM, ⟨heFunc, fun m₁ _ m₂ _ u _ h1 h2 => ?_⟩, heFunc, fun u hu => by
      obtain ⟨x, hξ, m, hm, rfl⟩ := ZFSet.mem_prod.mp hu
      obtain rfl := ZFSet.mem_singleton.mp hξ
      exact ⟨m, hm, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hu⟩, m, hm, rfl⟩⟩⟩
  obtain ⟨_, _, _, h1'⟩ := ZFSet.mem_sep.mp h1
  obtain ⟨_, _, _, h2'⟩ := ZFSet.mem_sep.mp h2
  obtain ⟨rfl, hu1⟩ := ZFSet.pair_inj.mp h1'
  obtain ⟨rfl, hu2⟩ := ZFSet.pair_inj.mp h2'
  exact (ZFSet.pair_inj.mp (hu1.symm.trans hu2)).2

/-- Let `Φ : 2^{<ω} → antichainsIn M (Add(ω, κ))` be a name of a set `T` of finite sequences and
`ξ₀ ∈ κ` a coordinate outside its support. The conditions which force some initial part of the Cohen
real at `ξ₀` to be outside `T`, or force all extensions of some `s₀` into `T`, form a dense set in
`M`. -/
private theorem cohenPoset_nwd_avoid_dense {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ξ₀ Φ : ZFSet.{u}} (hκM : κ ∈ M) (hξ₀κ : ξ₀ ∈ κ)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M rndBinSeqs.{u} (antichainsIn M (cohenPoset M κ hκM)))
    (hFresh : ∀ s ∈ rndBinSeqs.{u}, ∀ u ∈ apply Φ s, ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair ξ₀ m) b ∉ u) :
    let poset := cohenPoset M κ hκM
    let D := ZFSet.sep (fun q =>
      (∃ s ∈ rndBinSeqs.{u},
        (∀ m ∈ dom s, ∀ b ∈ zfNat.{u} 2,
          ZFSet.pair m b ∈ s → ZFSet.pair (ZFSet.pair ξ₀ m) b ∈ q) ∧
        ∀ A ∈ ran Φ, ZFSet.pair s A ∈ Φ → ∀ u ∈ A, ¬ poset.Compat q u) ∨
      (∃ s₀ ∈ rndBinSeqs.{u}, ∀ t ∈ rndBinSeqs.{u}, s₀ ⊆ t →
        ∀ r ∈ poset.P, poset.Le r q →
          ∃ A ∈ ran Φ, ZFSet.pair t A ∈ Φ ∧ ∃ u ∈ A, poset.Compat r u)) poset.P
    D ∈ M ∧ poset.IsDense D := by
  classical
  let poset := cohenPoset M κ hκM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hξ₀M : ξ₀ ∈ M := TransitiveModel.trans hκM hξ₀κ
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hB (antichainsIn_mem poset)).mp hΦFuns
  constructor
  · have hBr1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1,
          (∀ m ∈ dom s, ∀ b ∈ ρ 2,
            ZFSet.pair m b ∈ s → ZFSet.pair (ZFSet.pair (ρ 3) m) b ∈ ρ 0) ∧
          ∀ A ∈ ran (ρ 4), ZFSet.pair s A ∈ ρ 4 → ∀ u ∈ A,
            ¬ ∃ w ∈ ρ 5, ZFSet.pair w (ρ 0) ∈ ρ 6 ∧ ZFSet.pair w u ∈ ρ 6) :=
      PureDelta0.bex 1
        ((PureDelta0.ball_dom 0 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 2).imp
          (rnd_pureDelta0_pairPairMem 6 1 0 3)))).and
         (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp
           (PureDelta0.ball 0 (PureDelta0.bex 8
             ((PureDelta0.pair_mem 0 4 10).and (PureDelta0.pair_mem 0 1 10))).not))))
    have hBr2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s₀ ∈ ρ 1, ∀ t ∈ ρ 1, s₀ ⊆ t → ∀ r ∈ ρ 5, ZFSet.pair r (ρ 0) ∈ ρ 6 →
          ∃ A ∈ ran (ρ 4), ZFSet.pair t A ∈ ρ 4 ∧ ∃ u ∈ A,
            ∃ w ∈ ρ 5, ZFSet.pair w r ∈ ρ 6 ∧ ZFSet.pair w u ∈ ρ 6) :=
      PureDelta0.bex 1 (PureDelta0.ball 2 ((PureDelta0.subset 1 0).imp
        (PureDelta0.ball 7 ((PureDelta0.pair_mem 0 3 9).imp
          (PureDelta0.bex_ran 7 ((PureDelta0.pair_mem 2 0 8).and
            (PureDelta0.bex 0 (PureDelta0.bex 10
              ((PureDelta0.pair_mem 0 3 12).and (PureDelta0.pair_mem 0 1 12))))))))))
    have hD1 := (hBr1.or hBr2).toDefinable1 (M := M)
      [rndBinSeqs.{u}, zfNat.{u} 2, ξ₀, Φ, poset.P, poset.le]
      (by simp [hB, h2M, hξ₀M, hΦM, poset.P_mem, poset.le_mem])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [poset, ForcingPoset.Le, ForcingPoset.Compat, envCons_zero, envCons_succ,
        envOfList, List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
  · intro p hpP
    obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
    obtain ⟨sz, eD, _, heI, heS⟩ := hpFin
    let idxOf (i : Fin sz) : ℕ :=
      if h : ∃ m : ℕ, ZFSet.pair (zfNat.{u} i.val) (ZFSet.pair ξ₀ (zfNat.{u} m)) ∈ eD
      then Classical.choose h + 1 else 0
    let m₀ : ℕ := Finset.univ.sup idxOf
    have hm₀Bound : ∀ m : ℕ, ZFSet.pair ξ₀ (zfNat.{u} m) ∈ dom p → m < m₀ := fun m hmDom => by
      obtain ⟨jW, hjW, hje⟩ := heS.2 _ hmDom
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega sz) hjW)
      let jf : Fin sz := ⟨j, zfNat_mem_iff.mp hjW⟩
      have hex : ∃ m' : ℕ, ZFSet.pair (zfNat.{u} jf.val) (ZFSet.pair ξ₀ (zfNat.{u} m')) ∈ eD :=
        ⟨m, hje⟩
      have hch : Classical.choose hex = m := zfNat_injective
        (ZFSet.pair_inj.mp ((isFunction_of_isFunc heI.1).2 _ _ _
          (Classical.choose_spec hex) hje)).2
      have hle : idxOf jf ≤ m₀ := Finset.le_sup (Finset.mem_univ jf)
      have hidx : idxOf jf = m + 1 := by simp only [idxOf, hex, ↓reduceDIte, hch]
      omega
    let v₀ : Fin m₀ → Bool := fun i =>
      decide (ZFSet.pair (ZFSet.pair ξ₀ (zfNat.{u} i.val)) (zfNat.{u} 1) ∈ p)
    let s₀ : ZFSet.{u} := rndOfFinBool.{u} v₀
    have hs₀B : s₀ ∈ rndBinSeqs.{u} :=
      mem_finSeqs.mpr ⟨zfNat m₀, zfNat_mem_omega m₀, rndOfFinBool_isFunc v₀⟩
    have hs₀Agree : ∀ m ∈ zfNat.{u} m₀, ∀ b₁ b₂,
        ZFSet.pair (ZFSet.pair ξ₀ m) b₁ ∈ p → ZFSet.pair m b₂ ∈ s₀ → b₁ = b₂ := by
      intro m hm b₁ b₂ h1p h2s
      obtain ⟨mv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m₀) hm)
      obtain ⟨i, hiEq, rfl⟩ := (pair_mem_rndOfFinBool_iff v₀ _ _).mp h2s
      have hEqI : mv = i.val := zfNat_injective hiEq; subst hEqI
      have hb12 := (ZFSet.pair_mem_prod.mp (hpSub h1p)).2
      rcases eq_zero_or_one_of_mem_two hb12 with rfl | rfl
      · have hNot1 : ZFSet.pair (ZFSet.pair ξ₀ (zfNat.{u} i.val)) (zfNat.{u} 1) ∉ p := fun h =>
          zfNat_zero_ne_zfNat_one (hpFn.2 _ _ _ h1p h)
        simp only [v₀, hNot1, decide_false, Bool.false_eq_true, ↓reduceIte]
      · simp only [v₀, h1p, decide_true, ↓reduceIte]
    by_cases hCase : ∃ t ∈ rndBinSeqs.{u}, s₀ ⊆ t ∧ ∃ r ∈ poset.P, poset.Le r p ∧
        ∀ A ∈ ran Φ, ZFSet.pair t A ∈ Φ → ∀ u ∈ A, ¬ poset.Compat r u
    · obtain ⟨t, htB, hs₀t, r, hrP, hrp, hrIncompat⟩ := hCase
      obtain ⟨hrM, hrSub, hrFn, hrFin⟩ := (mem_cohenPoset_P hκM).mp hrP
      have hprSub : p ⊆ r := ((cohenPoset_le_iff hκM).mp hrp).2.2
      -- Strip coordinates `(ξ₀, m)` not already in `p` from `r` to obtain `r'`.
      let r' := ZFSet.sep (fun z =>
          (∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, z ≠ ZFSet.pair (ZFSet.pair ξ₀ m) b) ∨
          z ∈ p) r
      have hr'M : r' ∈ M := by
        have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
          (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
            (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
              ⟨fun ⟨u, w, huw, hu, hw⟩ => by
                simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
               fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            (∀ m ∈ ρ 1, ∀ b ∈ ρ 2, ρ 0 ≠ ZFSet.pair (ZFSet.pair (ρ 3) m) b) ∨ ρ 0 ∈ ρ 4) :=
          (PureDelta0.ball 1 (PureDelta0.ball 3 (hPP 5 1 0 2).not)).or (PureDelta0.mem 0 4)
        have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, zfNat.{u} 2, ξ₀, p]
          (by simp [hW, h2M, hξ₀M, hpM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hrM
      have hpr'Sub : p ⊆ r' := fun z hz => ZFSet.mem_sep.mpr ⟨hprSub hz, Or.inr hz⟩
      obtain ⟨ntW, hntW, htF⟩ := mem_finSeqs.mp htB
      obtain ⟨nt, rfl⟩ := mem_omega_iff.mp hntW
      let tLift := ZFSet.sep (fun z => ∃ m ∈ dom t, ∃ b ∈ zfNat.{u} 2,
          z = ZFSet.pair (ZFSet.pair ξ₀ m) b ∧ ZFSet.pair m b ∈ t)
        (ZFSet.prod (ZFSet.prod κ ZFSet.omega.{u}) (zfNat.{u} 2))
      obtain ⟨htLiftM, hTLiftFin⟩ := cohenPoset_lift_fin hκM hξ₀κ htB
      let q := r' ∪ tLift
      have hqM : q ∈ M := TransitiveModel.union_mem hr'M htLiftM
      have hDomR'Sub : dom r' ⊆ dom r := fun x hx =>
        let ⟨y, hxy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, ZFSet.sep_subset hxy⟩
      have hDomQ : dom q = dom r' ∪ dom tLift := by
        ext u; simp only [q, mem_dom, ZFSet.mem_union]
        exact ⟨fun ⟨b, h⟩ => h.elim (fun h => Or.inl ⟨b, h⟩) (fun h => Or.inr ⟨b, h⟩),
          fun h => h.elim (fun ⟨b, h⟩ => ⟨b, Or.inl h⟩) (fun ⟨b, h⟩ => ⟨b, Or.inr h⟩)⟩
      have hAgreeR'T : ∀ x b₁ b₂, ZFSet.pair x b₁ ∈ r' → ZFSet.pair x b₂ ∈ tLift → b₁ = b₂ := by
        intro x b₁ b₂ h1' h2'
        obtain ⟨_, m, hm, b₂', hb₂', hEq, hmb₂⟩ := ZFSet.mem_sep.mp h2'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        have hmW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega nt) (dom_eq_of_isFunc htF ▸ hm)
        have hb₁2 := (ZFSet.pair_mem_prod.mp (hrSub (ZFSet.sep_subset h1'))).2
        have h1p : ZFSet.pair (ZFSet.pair ξ₀ m) b₁ ∈ p :=
          (ZFSet.mem_sep.mp h1').2.resolve_left (fun h => h m hmW b₁ hb₁2 rfl)
        obtain ⟨mv, rfl⟩ := mem_omega_iff.mp hmW
        have hmvLt : mv < m₀ := hm₀Bound mv (mem_dom.mpr ⟨b₁, h1p⟩)
        obtain ⟨b₀, hmb₀, _⟩ := (rndOfFinBool_isFunc v₀).2 (zfNat mv) (zfNat_mem_iff.mpr hmvLt)
        exact (hs₀Agree (zfNat mv) (zfNat_mem_iff.mpr hmvLt) b₁ b₀ h1p hmb₀).trans
          ((isFunction_of_isFunc htF).2 (zfNat mv) b₀ b₂ (hs₀t hmb₀) hmb₂)
      have hqP : q ∈ poset.P := (mem_cohenPoset_P hκM).mpr ⟨hqM, fun z hz =>
          (ZFSet.mem_union.mp hz).elim (fun h => hrSub (ZFSet.sep_subset h))
            (fun h => (ZFSet.mem_sep.mp h).1),
        ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hrFn.1 z (ZFSet.sep_subset h))
          (fun h => let ⟨_, m, _, b, _, hEq, _⟩ := ZFSet.mem_sep.mp h; ⟨ZFSet.pair ξ₀ m, b, hEq⟩),
         fun x b₁ b₂ h1 h2 => by
          rcases ZFSet.mem_union.mp h1 with h1' | h1' <;>
            rcases ZFSet.mem_union.mp h2 with h2' | h2'
          · exact hrFn.2 x b₁ b₂ (ZFSet.sep_subset h1') (ZFSet.sep_subset h2')
          · exact hAgreeR'T x b₁ b₂ h1' h2'
          · exact (hAgreeR'T x b₂ b₁ h2' h1').symm
          · obtain ⟨_, m₁, _, _, _, hEq1, hm1⟩ := ZFSet.mem_sep.mp h1'
            obtain ⟨_, m₂, _, _, _, hEq2, hm2⟩ := ZFSet.mem_sep.mp h2'
            obtain ⟨hx1, rfl⟩ := ZFSet.pair_inj.mp hEq1
            obtain ⟨hx2, rfl⟩ := ZFSet.pair_inj.mp hEq2
            have hmEq : m₁ = m₂ := (ZFSet.pair_inj.mp (hx1.symm.trans hx2)).2
            exact (isFunction_of_isFunc htF).2 m₁ b₁ b₂ hm1 (hmEq ▸ hm2)⟩,
        hDomQ ▸ isFiniteIn_union (dom_mem hr'M) (dom_mem htLiftM)
          (isFiniteIn_of_subset (dom_mem hr'M) (dom_mem hrM) hDomR'Sub hrFin) hTLiftFin⟩
      have hqIncompat : ∀ A ∈ ran Φ, ZFSet.pair t A ∈ Φ → ∀ u ∈ A, ¬ poset.Compat q u := by
        intro A hA htA u huA ⟨w, hwP, hwq, hwu⟩
        have hAEq : A = apply Φ t := (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) htA).symm
        have huΦ : u ∈ apply Φ t := hAEq ▸ huA
        have huP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hΦFunc.1 htA)).2).2.1 huA
        have hwFn := ((mem_cohenPoset_P hκM).mp hwP).2.2.1
        have hwqSub := ((cohenPoset_le_iff hκM).mp hwq).2.2
        have hwuSub := ((cohenPoset_le_iff hκM).mp hwu).2.2
        have huSub := ((mem_cohenPoset_P hκM).mp huP).2.1
        refine hrIncompat A hA htA u huA
          (cohenPoset_union_compat hκM hrP huP fun x b₁ b₂ h1 h2 => ?_)
        obtain ⟨x', hx', b₂', hb₂', hEq⟩ := ZFSet.mem_prod.mp (huSub h2)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨ξ, _, m, hmW, rfl⟩ := ZFSet.mem_prod.mp hx'
        have hNe : ξ ≠ ξ₀ := fun hEqξ => hFresh t htB u huΦ m hmW b₂ hb₂' (hEqξ ▸ h2)
        have h1r' : ZFSet.pair (ZFSet.pair ξ m) b₁ ∈ r' := ZFSet.mem_sep.mpr ⟨h1, Or.inl
          fun _ _ _ _ hEq' => hNe (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hEq').1).1⟩
        exact hwFn.2 _ b₁ b₂ (hwqSub (ZFSet.mem_union.mpr (Or.inl h1r'))) (hwuSub h2)
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inl ⟨t, htB, fun m hmDom b hb2 hmb => ?_,
        hqIncompat⟩⟩, (cohenPoset_le_iff hκM).mpr
          ⟨hqP, hpP, fun z hz => ZFSet.mem_union.mpr (Or.inl (hpr'Sub hz))⟩⟩
      exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₀κ, isOrdinal_omega.isTransitive _ (zfNat_mem_omega nt)
          (dom_eq_of_isFunc htF ▸ hmDom)⟩, hb2⟩, m, hmDom, b, hb2, rfl, hmb⟩))
    · push Not at hCase
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hpP, Or.inr ⟨s₀, hs₀B, hCase⟩⟩, poset.le_refl p hpP⟩

/-- If `T ∈ M[G]` is a nowhere-dense tree in `2^ω` represented by a nice antichain map `Φ : 2^{<ω}
→ antichainsIn M (Add(ω, κ))`, and `ξ₀ ∈ κ` does not occur in the coordinate support of `Φ`, then
`cohenReal M hκM G ξ₀` avoids `[T]`. -/
theorem cohenPoset_fresh_real_avoids_nwd_tree (M : CTM.{u}) {κ ξ₀ Φ T : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hξ₀κ : ξ₀ ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (hΦFuns : letI : TransitiveModel M.carrier := M.model
      Φ ∈ TransitiveModel.funsIn M.carrier rndBinSeqs.{u}
        (antichainsIn M.carrier (cohenPoset M.carrier κ hκM)))
    (hΦIff : ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ ∃ u ∈ apply Φ s, u ∈ G)
    (hFresh : ∀ s ∈ rndBinSeqs.{u}, ∀ u ∈ apply Φ s, ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair ξ₀ m) b ∉ u)
    (hTNwd : IsNowhereDenseTree T) :
    ¬ InTreeBody (cohenReal M hκM G ξ₀) T := by
  let poset := cohenPoset M.carrier κ hκM
  have : TransitiveModel M.carrier := M.model
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hB (antichainsIn_mem poset)).mp hΦFuns
  obtain ⟨hDM, hDDense⟩ := cohenPoset_nwd_avoid_dense hκM hξ₀κ hΦFuns hFresh
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _ hDM hDDense
  rcases (ZFSet.mem_sep.mp hqD).2 with ⟨s, hsB, hsAgree, hqIncompat⟩ | ⟨s₀, hs₀B, hqBranch⟩
  · -- Branch 1: `s ⊆ cohenReal G ξ₀` and `s ∉ T`.
    intro hxIn
    have hsSub : s ⊆ cohenReal M hκM G ξ₀ := fun pr hpr => by
      obtain ⟨mW, hmW, hsF⟩ := mem_finSeqs.mp hsB
      obtain ⟨m, hm, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
      exact (cohenReal_mem_cantorRealsIn M hκM hξ₀κ hG).2 q hqG m
        (isOrdinal_omega.isTransitive _ hmW hm) b hb2
        (hsAgree m (dom_eq_of_isFunc hsF ▸ hm) b hb2 hpr)
    obtain ⟨u, huΦ, huG⟩ := (hΦIff s hsB).mp (hxIn s hsB hsSub)
    obtain ⟨w, hwG, hwq, hwu⟩ := hG.directed hqG huG
    have hsPair := pair_apply_mem (isFunction_of_isFunc hΦFunc)
      ((dom_eq_of_isFunc hΦFunc).symm ▸ hsB)
    exact hqIncompat (apply Φ s) (mem_ran.mpr ⟨s, hsPair⟩) hsPair u huΦ ⟨w, hG.subset hwG, hwq, hwu⟩
  · -- Branch 2: contradicts `IsNowhereDenseTree T`!
    exfalso
    obtain ⟨t, htB, hs₀t, htNotT⟩ := hTNwd.2 s₀ hs₀B
    have hqP : q ∈ poset.P := hG.subset hqG
    have hqM : q ∈ M.carrier := TransitiveModel.trans poset.P_mem hqP
    have hAtM : apply Φ t ∈ M.carrier :=
      TransitiveModel.trans (antichainsIn_mem poset) (apply_mem_codomain hΦFunc htB)
    -- Dense set `E_t = {w ∈ P | (∃ u ∈ apply Φ t, w ≤ u) ∨ ¬ Compat w q}`.
    let Et := ZFSet.sep (fun w =>
        (∃ u ∈ apply Φ t, poset.Le w u) ∨ ¬ poset.Compat w q) poset.P
    have hEtM : Et ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ u ∈ ρ 1, ZFSet.pair (ρ 0) u ∈ ρ 2) ∨
          ¬ ∃ r ∈ ρ 3, ZFSet.pair r (ρ 0) ∈ ρ 2 ∧ ZFSet.pair r (ρ 4) ∈ ρ 2) :=
        (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).or
          (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 5 3))).not
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [apply Φ t, poset.le, poset.P, q]
        (by simp [hAtM, poset.le_mem, poset.P_mem, hqM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [ForcingPoset.Le, ForcingPoset.Compat, envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
    have hEtDense : poset.IsDense Et := fun p hpP => by
      by_cases hComp : poset.Compat p q
      · obtain ⟨r, hrP, hrp, hrq⟩ := hComp
        obtain ⟨A, _, htA, u, huA, w, hwP, hwr, hwu⟩ := hqBranch t htB hs₀t r hrP hrq
        have hAEq : A = apply Φ t := (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) htA).symm
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inl ⟨u, hAEq ▸ huA, hwu⟩⟩, poset.le_trans hwr hrp⟩
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hpP, Or.inr hComp⟩, poset.le_refl p hpP⟩
    obtain ⟨w, hwG, hwEt⟩ := hG.meets_dense Et hEtM hEtDense
    rcases (ZFSet.mem_sep.mp hwEt).2 with ⟨u, huΦ, hwu⟩ | hIncompat
    · have huP := ((mem_antichainsIn poset).mp (apply_mem_codomain hΦFunc htB)).2.1 huΦ
      exact htNotT ((hΦIff t htB).mpr ⟨u, huΦ, hG.upward hwG huP hwu⟩)
    · obtain ⟨r, hrG, hrw, hrq⟩ := hG.directed hwG hqG
      exact hIncompat ⟨r, hG.subset hrG, hrw, hrq⟩

/-- Forcing with `Add(ω, κ)` over any CTM `M` with `|κ| ≥ ℵ₂` (i.e. `¬ HasInjectionIn M κ
(aleph1In M)`) refutes `MeagreCoveringEqAleph1In`. -/
theorem cohenPoset_not_meagreCoveringEqAleph1In (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκBig : ¬ HasInjectionIn M.carrier κ (aleph1In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    ¬ MeagreCoveringEqAleph1In (M.extend (cohenPoset M.carrier κ hκM) hG).carrier := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  rintro ⟨ℱ, hℱMG, hℱInj, hℱNwd, hℱCov⟩
  have hℱNe : ∃ T₀, T₀ ∈ ℱ := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
    let z0 := ZFSet.prod ZFSet.omega.{u} {(∅ : ZFSet.{u})}
    have hz0In : z0 ∈ cantorRealsIn MG := mem_cantorRealsIn.mpr
      ⟨TransitiveModel.prod_mem hW (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG)),
       fun pr hpr => let ⟨n, hn, b, hb, hE⟩ := ZFSet.mem_prod.mp hpr
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hb ▸ zero_mem_two⟩,
       fun n hn => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
         fun b hb => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
    obtain ⟨T₀, hT₀, _⟩ := hℱCov z0 hz0In
    exact ⟨T₀, hT₀⟩
  obtain ⟨T₀, hT₀ℱ⟩ := hℱNe
  let Dom := ZFSet.prod (aleph1In M.carrier) rndBinSeqs.{u}
  obtain ⟨e, heMG, heFunc, heSurj, X, hXMG, hXMem⟩ :
      ∃ e ∈ MG, ZFSet.IsFunc (aleph1In M.carrier) ℱ e ∧
        (∀ T ∈ ℱ, ∃ α ∈ aleph1In M.carrier, ZFSet.pair α T ∈ e) ∧
      ∃ X ∈ MG, ∀ α ∈ aleph1In M.carrier, ∀ s ∈ rndBinSeqs.{u},
          ZFSet.pair α s ∈ X ↔ s ∈ apply e α := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have h1MG : aleph1In M.carrier ∈ MG := h1Eq ▸ aleph1In_mem
    obtain ⟨e, heMG, heFunc, heSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn hℱMG h1MG hT₀ℱ (h1Eq ▸ hℱInj)
    let X := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M.carrier, ∃ s ∈ rndBinSeqs.{u},
        pr = ZFSet.pair α s ∧ ∃ T ∈ ℱ, ZFSet.pair α T ∈ e ∧ s ∈ T) Dom
    have hXMG : X ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair α s ∧ ∃ T ∈ ρ 3, ZFSet.pair α T ∈ ρ 4 ∧ s ∈ T) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0)))))
      have hD1 := hRaw.toDefinable1 (M := MG) [aleph1In M.carrier, rndBinSeqs.{u}, ℱ, e]
        (by simp [MG, poset, h1MG, rndBinSeqs_mem, hℱMG, heMG])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem h1MG rndBinSeqs_mem)
    refine ⟨e, heMG, heFunc, heSurj, X, hXMG, fun α hα s hs => ?_⟩
    simp only [X, Dom, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, _, _, _, _, hp, T, _, hαT, hsT⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (apply_eq_of_mem (isFunction_of_isFunc heFunc) hαT) ▸ hsT
    · intro hsT
      have hαT := pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hα)
      exact ⟨⟨hα, hs⟩, α, hα, s, hs, rfl, apply e α,
        (ZFSet.pair_mem_prod.mp (heFunc.1 hαT)).2, hαT, hsT⟩
  have hDomM : Dom ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact TransitiveModel.prod_mem aleph1In_mem rndBinSeqs_mem
  obtain ⟨τ, hτM, hτName, hXeq⟩ := hXMG
  obtain ⟨Φ, hΦFuns, _, hΦIff⟩ := ccc_nice_antichain_map M poset hDomM hτM hτName
  -- Find a fresh coordinate `ξ₀ ∈ κ` outside the `≤ ℵ₁` coordinate support of `Φ`.
  obtain ⟨ξ₀, hξ₀κ, hξ₀Fresh⟩ : ∃ ξ₀ ∈ κ, ∀ u ∈ Dom, ∀ p ∈ apply Φ u,
      ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ₀ m) b ∉ p := by
    have : TransitiveModel M.carrier := M.model
    have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
    have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    have hDomInj1 : HasInjectionIn M.carrier Dom (aleph1In M.carrier) :=
      hasInjectionIn_trans hDomM (TransitiveModel.prod_mem hω1M hω1M) hω1M
        (hasInjectionIn_prod_map hω1M rndBinSeqs_mem hω1M hω1M
          (hasInjectionIn_of_subset hω1M fun _ h => h)
          (hasInjectionIn_trans rndBinSeqs_mem hW hω1M isCountableIn_rndBinSeqs
            (hasInjectionIn_of_subset hW omega_subset_aleph1In)))
        (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
    obtain ⟨hIM, hIInj1⟩ := cohenPoset_support_card_le hκM hDomM hω1M isOrdinal_aleph1In
      omega_subset_aleph1In hDomInj1 hΦFuns
    have hEx : ∃ ξ₀ ∈ κ, ξ₀ ∉ ZFSet.sep (fun ξ => ∃ u ∈ Dom, ∃ p ∈ apply Φ u,
        ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ := by
      by_contra hAll; push Not at hAll
      exact hκBig (hasInjectionIn_trans hκM hIM hω1M (hasInjectionIn_of_subset hκM hAll) hIInj1)
    obtain ⟨ξ₀, hξ₀κ, hξ₀Not⟩ := hEx
    exact ⟨ξ₀, hξ₀κ, fun u hu p hp m hm b hb hmem =>
      hξ₀Not (ZFSet.mem_sep.mpr ⟨hξ₀κ, u, hu, p, hp, m, hm, b, hb, hmem⟩)⟩
  -- `cohenReal M hκM G ξ₀` must lie in `[T]` for some `T = e(α) ∈ ℱ`.
  obtain ⟨T, hTℱ, hxInT⟩ := hℱCov (cohenReal M hκM G ξ₀)
    (cohenReal_mem_cantorRealsIn M hκM hξ₀κ hG).1
  obtain ⟨α, hα1, hαT⟩ := heSurj T hTℱ
  have hTeq : apply e α = T := apply_eq_of_mem (isFunction_of_isFunc heFunc) hαT
  -- Slice `Φ` at `α` to obtain `Φα : rndBinSeqs → antichainsIn M poset`.
  have : TransitiveModel M.carrier := M.model
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph1In_mem hα1
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let Φα := ZFSet.sep (fun pr => ∃ s ∈ rndBinSeqs.{u}, ∃ A ∈ antichainsIn M.carrier poset,
      pr = ZFSet.pair s A ∧ ZFSet.pair (ZFSet.pair α s) A ∈ Φ)
    (ZFSet.prod rndBinSeqs.{u} (antichainsIn M.carrier poset))
  have hΦαM : Φα ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair s A ∧ ZFSet.pair (ZFSet.pair (ρ 3) s) A ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (rnd_pureDelta0_pairPairMem 5 1 0 6)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [rndBinSeqs.{u}, antichainsIn M.carrier poset, α, Φ]
      (by simp [hB, antichainsIn_mem poset, hαM, hΦM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hB (antichainsIn_mem poset))
  have hΦαFunc : ZFSet.IsFunc rndBinSeqs.{u} (antichainsIn M.carrier poset) Φα := by
    refine ⟨ZFSet.sep_subset, fun s hsB => ?_⟩
    obtain ⟨A, hαsA, hU⟩ := hΦFunc.2 (ZFSet.pair α s) (ZFSet.pair_mem_prod.mpr ⟨hα1, hsB⟩)
    have hAP := (ZFSet.pair_mem_prod.mp (hΦFunc.1 hαsA)).2
    refine ⟨A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, hAP⟩, s, hsB, A, hAP, rfl, hαsA⟩,
      fun A' hA' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, hαsA'⟩ := ZFSet.mem_sep.mp hA'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact hU A' hαsA'
  have hΦαApp : ∀ s ∈ rndBinSeqs.{u}, apply Φα s = apply Φ (ZFSet.pair α s) := fun s hsB => by
    have hαsDom : ZFSet.pair α s ∈ Dom := ZFSet.pair_mem_prod.mpr ⟨hα1, hsB⟩
    have hαsA := pair_apply_mem (isFunction_of_isFunc hΦFunc)
      ((dom_eq_of_isFunc hΦFunc).symm ▸ hαsDom)
    have hAP := (ZFSet.pair_mem_prod.mp (hΦFunc.1 hαsA)).2
    exact apply_eq_of_mem (isFunction_of_isFunc hΦαFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, hAP⟩, s, hsB, apply Φ (ZFSet.pair α s), hAP, rfl, hαsA⟩)
  exact cohenPoset_fresh_real_avoids_nwd_tree M hκM hξ₀κ hG
    ((TransitiveModel.mem_funsIn hB (antichainsIn_mem poset)).mpr ⟨hΦαM, hΦαFunc⟩)
    (fun s hsB => by
      rw [hΦαApp s hsB, ← hTeq, ← hXMem α hα1 s hsB, ← hXeq]
      exact hΦIff _ (ZFSet.pair_mem_prod.mpr ⟨hα1, hsB⟩) G hG)
    (fun s hsB u hu => hξ₀Fresh _ (ZFSet.pair_mem_prod.mpr ⟨hα1, hsB⟩) u (hΦαApp s hsB ▸ hu))
    (hℱNwd T hTℱ) hxInT

/-- Forcing with `Add(ω, κ)` (`|κ| ≥ ℵ₂`) refutes `ExistsSierpinskiSetIn`. -/
theorem cohenPoset_not_existsSierpinskiSetIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκBig : ¬ HasInjectionIn M.carrier κ (aleph1In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    ¬ ExistsSierpinskiSetIn (M.extend (cohenPoset M.carrier κ hκM) hG).carrier :=
  fun hS => cohenPoset_not_meagreCoveringEqAleph1In M hκM hκBig hG
    (existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In hS)

end CohenCichon

end TopologyByExample.Forcing
