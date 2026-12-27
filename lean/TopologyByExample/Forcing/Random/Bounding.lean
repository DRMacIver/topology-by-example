/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Finset.Max
public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Random.BoundingTree
public import TopologyByExample.Forcing.Random.ChainCondition
public import TopologyByExample.Forcing.Random.Merge
public import TopologyByExample.Forcing.Random.Poset
public import TopologyByExample.Forcing.Random.Pullback
public import TopologyByExample.Forcing.Random.TreeMeasure
public import TopologyByExample.Forcing.Sequence.BinaryAll
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.TypeStar

/-!
# Random forcing adds no unbounded functions

Every function from `ω` to `ω` in an extension by random reals is bounded by one in the ground
model. In particular `𝔡 = ℵ₁` is preserved.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- For any antichain map `F : (ω × ω) → antichainsIn M poset` and any condition `p₀ ∈ P`, either
some `q ≤ p₀` forces some `n` to have no value, or some `q ≤ p₀` and `f ∈ omegaFunsIn M` force
`g(n) < f(n)` for all `n ∈ ω`. -/
theorem rnd_omega_omega_bounding_dense {κ F p₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hp₀ : p₀ ∈ (randomPoset M κ hκM hωκ).P)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ))) :
    let poset := randomPoset M κ hκM hωκ
    ∃ q ∈ poset.P, poset.Le q p₀ ∧
      ((∃ f ∈ omegaFunsIn M, ∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ poset.P, poset.Le u q →
          ∃ v ∈ poset.P, poset.Le v u ∧ ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
            ZFSet.pair n k ∈ f ∧ m ∈ k ∧ ∃ t ∈ apply F (ZFSet.pair n m), poset.Le v t) ∨
       (∃ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
          ∀ t ∈ apply F (ZFSet.pair n m), ¬ poset.Compat q t)) := by
  let poset := randomPoset M κ hκM hωκ
  by_cases hFail : ∃ q ∈ poset.P, poset.Le q p₀ ∧
      ∃ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
        ∀ t ∈ apply F (ZFSet.pair n m), ¬ poset.Compat q t
  · obtain ⟨q, hqP, hqLe, hBranchB⟩ := hFail
    exact ⟨q, hqP, hqLe, Or.inr hBranchB⟩
  push Not at hFail
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  have hWWProdM : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hW hW
  obtain ⟨e₀, he₀F, T₀, hT₀P, rfl, he₀Inj, hCov₀, hPr₀, hPos₀⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  have hT₀M : T₀ ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT₀P).1
  obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM (antichainsIn_mem poset)).mp hFFuns
  obtain ⟨e, heFuns, heInj, hRan0, hPAllM, hPAllSub, ⟨g, hgM, hgInj⟩, hEachRan,
    pullMap, hPullMapFuns, hPullMapEq⟩ := rnd_merge_F_supports hκM hωκ hp₀ hFFuns
  have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heFuns).1
  let S₀ := rndPullbackTree e₀ e T₀
  have hS₀M : S₀ ∈ M := rndPullbackTree_mem he₀M heM hT₀M
  have hS₀Pr : rndIsPrunedTree S₀ := rndPullbackTree_isPrunedTree he₀Inj heInj hPr₀
  have hS₀Pos : 0 < rndMeas S₀ := by
    rw [rndMeas_rndPullbackTree he₀Inj heInj hRan0 hPr₀]; exact hPos₀
  obtain ⟨K, hK⟩ := exists_nat_gt (1 / rndMeas S₀)
  have hS₀Meas : (1 : ℝ) / ((K : ℝ) + 1) ≤ rndMeas S₀ := by
    rw [div_le_iff₀ (by positivity)]
    have h1 := (div_lt_iff₀ hS₀Pos).mp hK
    nlinarith
  obtain ⟨UMap, hUMapFuns, hUMapChar⟩ :=
    rnd_build_UMap hκM hωκ hFFuns hS₀M hS₀Pr.1.1 hgM hgInj hPullMapFuns
  have hUTree : ∀ n j : ℕ, rndIsTree (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) := by
    intro n j
    refine ⟨fun s hs => hS₀Pr.1.1 ((hUMapChar n j s).mp hs).1, fun s hs len hlen hSub => ?_⟩
    obtain ⟨hsS₀, m, hmj, t, htF, hgtj, hsP⟩ := (hUMapChar n j s).mp hs
    have hmW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hmj
    have hqIn : ZFSet.pair (zfNat.{u} n) m ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hmW⟩
    have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
    have htAll : t ∈ ZFSet.sUnion (ran F) :=
      ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, htF⟩
    obtain ⟨et, _, Tt, _, rfl, hetInj, _, hPrt, _⟩ :=
      (mem_randomPoset_P hκM hωκ).mp (hPAllSub htAll)
    rw [hPullMapEq et Tt htAll] at hsP
    have hPTr := (rndPullbackTree_isPrunedTree hetInj heInj hPrt).1
    exact (hUMapChar n j _).mpr ⟨hS₀Pr.1.2 s hsS₀ len hlen hSub, m, hmj, ZFSet.pair et Tt, htF,
      hgtj, by rw [hPullMapEq et Tt htAll]; exact hPTr.2 s hsP len hlen hSub⟩
  have hUSub : ∀ n j : ℕ, apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ⊆ S₀ :=
    fun n j s hs => ((hUMapChar n j s).mp hs).1
  have hApprox : ∀ n : ℕ, ∀ ε : ℝ, 0 < ε →
      ∃ j : ℕ, rndMeas S₀ - ε < rndMeas (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) :=
    fun n _ hε => rnd_um_approx hκM hωκ hp₀ hCov₀ heFuns heInj hRan0 hFFuns hPAllSub hgInj
      hEachRan hPullMapEq hS₀M hS₀Pr hUMapFuns hUMapChar hUTree hFail n hε
  obtain ⟨jFun, hjFunO, Q₀, hQ₀M, hQ₀Tree, hQ₀Sub, hQ₀Meas, hQ₀SubU⟩ :=
    rnd_build_bounding_tree hS₀M hS₀Pr.1 hS₀Meas hUMapFuns hUTree hUSub hApprox
  let Q := rndPrune Q₀
  have hQM : Q ∈ M := rndPrune_mem hQ₀M
  have hQ₀Pos : 0 < rndMeas Q₀ := lt_of_lt_of_le (by positivity) hQ₀Meas
  have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hQ₀Tree hQ₀Pos
  have hQPos : 0 < rndMeas Q := by rw [rndMeas_rndPrune hQ₀Tree]; exact hQ₀Pos
  have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
    ⟨e, heFuns, Q, (TransitiveModel.mem_powersetIn hB).mpr ⟨hQM, hQPr.1.1⟩,
      rfl, heInj, fun x hx => hRan0 (hCov₀ hx), hQPr, hQPos⟩
  have hQLe : poset.Le (ZFSet.pair e Q) (ZFSet.pair e₀ T₀) :=
    (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRan0, fun s hs => hQ₀Sub (ZFSet.sep_subset hs)⟩
  refine ⟨ZFSet.pair e Q, hQP, hQLe, Or.inl ⟨jFun, hjFunO, fun nW hnW u huP huLe => ?_⟩⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  obtain ⟨_, hjFunFunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hjFunO
  obtain ⟨jn, hjnEq⟩ := mem_omega_iff.mp (apply_mem_codomain hjFunFunc (zfNat_mem_omega n))
  have hQSubUnj : Q ⊆ apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} jn)) := fun s hs => by
    have h1 := hQ₀SubU n (ZFSet.sep_subset hs)
    rwa [hjnEq] at h1
  let Pairs : Finset (Fin jn × Fin jn) := open Classical in
    Finset.univ.filter fun p : Fin jn × Fin jn =>
      ∃ t ∈ apply F (ZFSet.pair (zfNat.{u} n) (zfNat.{u} p.1.val)), apply g t = zfNat.{u} p.2.val
  let eqv := (Fintype.equivFin { p : Fin jn × Fin jn // p ∈ Pairs }).symm
  have hWit : ∀ idx : Fin (Fintype.card { p : Fin jn × Fin jn // p ∈ Pairs }),
      ∃ et Tt,
        ZFSet.pair et Tt ∈ apply F (ZFSet.pair (zfNat.{u} n) (zfNat.{u} (eqv idx).val.1.val)) ∧
        apply g (ZFSet.pair et Tt) = zfNat.{u} (eqv idx).val.2.val ∧
        ZFSet.pair et Tt ∈ poset.P ∧ ran et ⊆ ran e := by
    intro idx
    have hEx : ∃ t ∈ apply F (ZFSet.pair (zfNat.{u} n) (zfNat.{u} (eqv idx).val.1.val)),
        apply g t = zfNat.{u} (eqv idx).val.2.val := by
      open Classical in exact (Finset.mem_filter.mp (eqv idx).property).2
    obtain ⟨t, htF, hgt⟩ := hEx
    have hqIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} (eqv idx).val.1.val) ∈
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega _⟩
    have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
    have htAll : t ∈ ZFSet.sUnion (ran F) :=
      ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, htF⟩
    obtain ⟨et, Tt, rfl, hetRan⟩ := hEachRan t htAll
    exact ⟨et, Tt, htF, hgt, hPAllSub htAll, hetRan⟩
  let ei := fun idx => Classical.choose (hWit idx)
  let Ti := fun idx => Classical.choose (Classical.choose_spec (hWit idx))
  have hWitSpec := fun idx => Classical.choose_spec (Classical.choose_spec (hWit idx))
  have hQCov : ∀ s ∈ Q, ∃ idx, s ∈ rndPullbackTree (ei idx) e (Ti idx) := by
    intro s hsQ
    obtain ⟨_, mW, hmj, t, htF, hgtj, hsP⟩ := (hUMapChar n jn s).mp (hQSubUnj hsQ)
    obtain ⟨mv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega jn) hmj)
    have hmv : mv < jn := zfNat_mem_iff.mp hmj
    obtain ⟨kv, hkvEq⟩ :=
      mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega jn) hgtj)
    have hkv : kv < jn := zfNat_mem_iff.mp (hkvEq ▸ hgtj)
    let pr : Fin jn × Fin jn := (⟨mv, hmv⟩, ⟨kv, hkv⟩)
    have hprIn : pr ∈ Pairs := by
      open Classical in
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ pr, t, htF, hkvEq⟩
    let idx := eqv.symm ⟨pr, hprIn⟩
    have hEqIdx : (eqv idx).val = pr := by simp only [idx, Equiv.apply_symm_apply]
    have htAll : t ∈ ZFSet.sUnion (ran F) := by
      have hqIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} mv) ∈
          ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega mv⟩
      have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
      exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, htF⟩
    have hTAll' : ZFSet.pair (ei idx) (Ti idx) ∈ ZFSet.sUnion (ran F) := by
      have hqIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} (eqv idx).val.1.val) ∈
          ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega _⟩
      have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
      exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, (hWitSpec idx).1⟩
    have hTEq : t = ZFSet.pair (ei idx) (Ti idx) := by
      refine hgInj.apply_inj htAll hTAll' ?_
      have h2Eq : (eqv idx).val.2.val = kv := congrArg (fun x : Fin jn × Fin jn => x.2.val) hEqIdx
      rw [hkvEq, (hWitSpec idx).2.1, h2Eq]
    refine ⟨idx, ?_⟩
    rw [hTEq, hPullMapEq (ei idx) (Ti idx) hTAll'] at hsP
    exact hsP
  obtain ⟨idx, v, hvP, hvU, hvT⟩ := rnd_finite_union_compat hκM hωκ hQP huLe
    (fun i => (hWitSpec i).2.2.1) (fun i => (hWitSpec i).2.2.2) hQCov
  refine ⟨v, hvP, hvU, zfNat (eqv idx).val.1.val, zfNat_mem_omega _, zfNat jn, zfNat_mem_omega jn,
    hjnEq ▸ pair_apply_mem (isFunction_of_isFunc hjFunFunc)
      ((dom_eq_of_isFunc hjFunFunc).symm ▸ zfNat_mem_omega n),
    zfNat_mem_iff.mpr (eqv idx).val.1.isLt, ZFSet.pair (ei idx) (Ti idx), (hWitSpec idx).1, hvT⟩

/-- Every function `g : ω → ω` in the random-real generic extension `M[G]` is everywhere dominated
by a ground-model function `f ∈ omegaFunsIn M`. -/
theorem randomPoset_omega_omega_bounding (M : CTM.{u}) {κ : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    let MG := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier
    ∀ g ∈ omegaFunsIn MG, ∃ f ∈ omegaFunsIn M.carrier, EventuallyLe g f := by
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  dsimp only
  intro g hgMG
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem (M := M.carrier)
  have hWWM : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier :=
    TransitiveModel.prod_mem (M := M.carrier) hWM hWM
  have hgM : g ∈ MG := ((TransitiveModel.mem_funsIn (M := MG) TransitiveModel.omega_mem
    TransitiveModel.omega_mem).mp hgMG).1
  have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} g :=
    ((TransitiveModel.mem_funsIn (M := MG) TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mp hgMG).2
  obtain ⟨τ, hτM, hτName, hτVal⟩ := hgM
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset hWWM hτM hτName
  -- Define the dense set `D ∈ M.carrier`.
  let D := ZFSet.sep (fun q =>
    (∃ f ∈ omegaFunsIn M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ poset.P,
      ZFSet.pair u q ∈ poset.le → ∃ v ∈ poset.P, ZFSet.pair v u ∈ poset.le ∧
      ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair n k ∈ f ∧ m ∈ k ∧
      ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, pr = ZFSet.pair n m ∧
      ∃ A ∈ ran F, ZFSet.pair pr A ∈ F ∧ ∃ t ∈ A, ZFSet.pair v t ∈ poset.le) ∨
    (∃ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ∀ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, pr = ZFSet.pair n m →
      ∀ A ∈ ran F, ZFSet.pair pr A ∈ F → ∀ t ∈ A,
      ¬ ∃ v ∈ poset.P, ZFSet.pair v q ∈ poset.le ∧ ZFSet.pair v t ∈ poset.le)) poset.P
  have hDM : D ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hFM : F ∈ M.carrier :=
      ((TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns).1
    have hRanFM : ran F ∈ M.carrier := ran_mem hFM
    have hOFM : omegaFunsIn M.carrier ∈ M.carrier := TransitiveModel.funsIn_mem hWM hWM
    -- Params: [omegaFunsIn M, ω, P, le, WWProd, ranF, F] -> 1..7; q is 0.
    have hBranchA : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∀ n ∈ ρ 2, ∀ u ∈ ρ 3, ZFSet.pair u (ρ 0) ∈ ρ 4 →
          ∃ v ∈ ρ 3, ZFSet.pair v u ∈ ρ 4 ∧
          ∃ m ∈ ρ 2, ∃ k ∈ ρ 2, ZFSet.pair n k ∈ f ∧ m ∈ k ∧
          ∃ pr ∈ ρ 5, pr = ZFSet.pair n m ∧
          ∃ A ∈ ρ 6, ZFSet.pair pr A ∈ ρ 7 ∧ ∃ t ∈ A, ZFSet.pair v t ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.ball 3 (PureDelta0.ball 5
        ((PureDelta0.pair_mem 0 3 7).imp
          (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 8).and
            (PureDelta0.bex 6 (PureDelta0.bex 7 ((PureDelta0.pair_mem 4 0 5).and
              ((PureDelta0.mem 1 0).and
                (PureDelta0.bex 11 ((PureDelta0.isPair 5 2 0).and
                  (PureDelta0.bex 13 ((PureDelta0.pair_mem 1 0 15).and
                    (PureDelta0.bex 0 (PureDelta0.pair_mem 5 0 13)))))))))))))))
    have hBranchB : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 2, ∀ m ∈ ρ 2, ∀ pr ∈ ρ 5, pr = ZFSet.pair n m →
          ∀ A ∈ ρ 6, ZFSet.pair pr A ∈ ρ 7 → ∀ t ∈ A,
          ¬ ∃ v ∈ ρ 3, ZFSet.pair v (ρ 0) ∈ ρ 4 ∧ ZFSet.pair v t ∈ ρ 4) :=
      PureDelta0.bex 2 (PureDelta0.ball 3 (PureDelta0.ball 7
        ((PureDelta0.isPair 2 1 0).imp
          (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 11).imp
            (PureDelta0.ball 0
              (PureDelta0.bex 8 ((PureDelta0.pair_mem 0 6 10).and
                (PureDelta0.pair_mem 0 1 10))).not))))))
    have hD1 := (hBranchA.or hBranchB).toDefinable1 (M := M.carrier)
      [omegaFunsIn M.carrier, ZFSet.omega.{u}, poset.P, poset.le,
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ran F, F]
      (by simp [hOFM, hWM, poset.P_mem, poset.le_mem, hWWM, hRanFM, hFM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) poset.P_mem
  have hDDense : poset.IsDense D := by
    intro p₀ hp₀
    have : TransitiveModel M.carrier := M.model
    obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns
    obtain ⟨q, hqP, hqLe, hDisj⟩ := rnd_omega_omega_bounding_dense hκM hωκ hp₀ hFFuns
    refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, ?_⟩, hqLe⟩
    rcases hDisj with ⟨f, hfO, hfSpec⟩ | ⟨n, hnW, hNoC⟩
    · refine Or.inl ⟨f, hfO, fun n hnW u huP huLe => ?_⟩
      obtain ⟨v, hvP, hvU, m, hmW, k, hkW, hnk, hmk, t, htF, hvT⟩ := hfSpec n hnW u huP huLe
      have hprIn : ZFSet.pair n m ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
        ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩
      have hprF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hprIn)
      exact ⟨v, hvP, hvU, m, hmW, k, hkW, hnk, hmk, _, hprIn, rfl, _, mem_ran.mpr ⟨_, hprF⟩,
        hprF, t, htF, hvT⟩
    · refine Or.inr ⟨n, hnW, fun m hmW pr _ hpr A _ hprA t htA hCompat => ?_⟩
      subst hpr
      have hAEq : A = apply F (ZFSet.pair n m) :=
        (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hprA).symm
      exact hNoC m hmW t (hAEq ▸ htA) hCompat
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨hqP, (⟨f, hfO, hfSpec⟩ | ⟨n, hnW, hNoC⟩)⟩ := ZFSet.mem_sep.mp hqD
  · -- Branch (a): `f ∈ omegaFunsIn M.carrier` dominates `g` everywhere!
    have : TransitiveModel M.carrier := M.model
    obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns
    obtain ⟨_, hfFunc⟩ := (TransitiveModel.mem_funsIn hWM hWM).mp hfO
    refine ⟨f, hfO, ∅, ZFSet.omega_zero, fun n hnW _ => ?_⟩
    -- Build the dense set below `q` witnessing `∃ m < f(n), ∃ t ∈ F(n, m), v ≤ t`.
    let k := apply f n
    have hkW : k ∈ ZFSet.omega.{u} := apply_mem_codomain hfFunc hnW
    have hkM : k ∈ M.carrier := TransitiveModel.trans hWM hkW
    have hnM : n ∈ M.carrier := TransitiveModel.trans hWM hnW
    let En := ZFSet.sep (fun v =>
      (∃ m ∈ k, ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, pr = ZFSet.pair n m ∧
        ∃ A ∈ ran F, ZFSet.pair pr A ∈ F ∧ ∃ t ∈ A, ZFSet.pair v t ∈ poset.le) ∨
      ¬ ∃ w ∈ poset.P, ZFSet.pair w v ∈ poset.le ∧ ZFSet.pair w q ∈ poset.le) poset.P
    have hEnM : En ∈ M.carrier := by
      have hFM : F ∈ M.carrier :=
        ((TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns).1
      have hRanFM : ran F ∈ M.carrier := ran_mem hFM
      have hqM : q ∈ M.carrier := TransitiveModel.trans poset.P_mem hqP
      -- Params: [k, WWProd, n, ranF, F, le, P, q] -> 1..8; v is 0.
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ m ∈ ρ 1, ∃ pr ∈ ρ 2, pr = ZFSet.pair (ρ 3) m ∧
            ∃ A ∈ ρ 4, ZFSet.pair pr A ∈ ρ 5 ∧ ∃ t ∈ A, ZFSet.pair (ρ 0) t ∈ ρ 6) ∨
          ¬ ∃ w ∈ ρ 7, ZFSet.pair w (ρ 0) ∈ ρ 6 ∧ ZFSet.pair w (ρ 8) ∈ ρ 6) :=
        (PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 1 0).and
          (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and
            (PureDelta0.bex 0 (PureDelta0.pair_mem 4 0 10))))))).or
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.pair_mem 0 9 7))).not
      have hD1 := hRaw.toDefinable1 (M := M.carrier)
        [k, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, n, ran F, F, poset.le, poset.P, q]
        (by simp [hkM, hWWM, hnM, hRanFM, hFM, poset.le_mem, poset.P_mem, hqM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) poset.P_mem
    have hEnDense : poset.IsDense En := by
      intro u huP
      by_cases hC : poset.Compat u q
      · obtain ⟨w, hwP, hwU, hwQ⟩ := hC
        obtain ⟨v, hvP, hvW, m, _, k', _, hnk', hmk', pr, _, hpr, A, hAF, hprA, t, htA, hvT⟩ :=
          hfSpec n hnW w hwP hwQ
        have hkEq : k' = k := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hnk').symm
        subst hkEq
        exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, Or.inl ⟨m, hmk', pr,
          hpr.symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, isOrdinal_omega.isTransitive _ hkW hmk'⟩, hpr,
          A, hAF, hprA, t, htA, hvT⟩⟩, poset.le_trans hvW hwU⟩
      · exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr hC⟩, poset.le_refl u huP⟩
    obtain ⟨v, hvG, hvEn⟩ := hG.meets_dense En hEnM hEnDense
    obtain ⟨_, (⟨m, hmk, pr, _, hpr, A, _, hprA, t, htA, hvT⟩ | hIncomp)⟩ := ZFSet.mem_sep.mp hvEn
    · have htG : t ∈ G :=
        hG.upward hvG (ZFSet.pair_mem_prod.mp (poset.le_subset hvT)).2 hvT
      have hAEq : A = apply F (ZFSet.pair n m) :=
        (apply_eq_of_mem (isFunction_of_isFunc hFFunc) (hpr ▸ hprA)).symm
      have hmW := isOrdinal_omega.isTransitive _ hkW hmk
      have hnmG : ZFSet.pair n m ∈ g := by
        rw [← hτVal]
        exact (hFIff (ZFSet.pair n m) (ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩) G hG).mpr
          ⟨t, hAEq ▸ htA, htG⟩
      have hAppEq : apply g n = m := apply_eq_of_mem (isFunction_of_isFunc hgFunc) hnmG
      rw [hAppEq]
      exact fun x hx => (isOrdinal_omega.mem hkW).isTransitive _ hmk hx
    · exact (hIncomp (hG.toIsFilter.compat hvG hqG)).elim
  · -- Branch (b): contradiction since `(n, apply g n) ∈ g` has a witness `t ∈ G`.
    exfalso
    have : TransitiveModel M.carrier := M.model
    obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns
    have hng := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hnW)
    have hmW : apply g n ∈ ZFSet.omega.{u} := apply_mem_codomain hgFunc hnW
    have hprIn : ZFSet.pair n (apply g n) ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩
    obtain ⟨t, htF, htG⟩ := (hFIff _ hprIn G hG).mp (hτVal.symm ▸ hng)
    have hprF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hprIn)
    exact hNoC (apply g n) hmW _ hprIn rfl _ (mem_ran.mpr ⟨_, hprF⟩) hprF t htF
      (hG.toIsFilter.compat hqG htG)

/-- If `DominatingNumberEqAleph1In M` holds (for instance under `CHIn M`), then
`DominatingNumberEqAleph1In M[G]` holds in any generic extension by `randomPoset M κ`. -/
theorem randomPoset_preserves_dominatingNumberEqAleph1 (M : CTM.{u}) {κ : ZFSet.{u}}
    {G : Set ZFSet.{u}} (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G)
    (hD1 : DominatingNumberEqAleph1In M.carrier) :
    DominatingNumberEqAleph1In (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier := by
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  have hccc : HasCCC M.carrier poset := randomPoset_hasCCC (M := M.carrier) hκM hωκ
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  obtain ⟨𝒟, h𝒟M, ⟨e, heM, heInj⟩, h𝒟Sub, h𝒟Dom⟩ := hD1
  have hSubMG : M.carrier ⊆ MG := fun x hx => subset_genericExtension poset hG.one_mem hx
  refine ⟨𝒟, hSubMG h𝒟M, ⟨e, hSubMG heM, h1Eq ▸ heInj⟩, fun f hf => ?_, fun g hg => ?_⟩
  · have : TransitiveModel M.carrier := M.model
    have : TransitiveModel MG := (M.extend poset hG).model
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn (M := M.carrier) TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mp (h𝒟Sub hf)
    exact (TransitiveModel.mem_funsIn (M := MG) TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mpr ⟨hSubMG hfM, hfFunc⟩
  · obtain ⟨f₀, hf₀M, hgf₀⟩ := randomPoset_omega_omega_bounding M hκM hωκ hG g hg
    obtain ⟨f, hf𝒟, hf₀f⟩ := h𝒟Dom f₀ hf₀M
    obtain ⟨N₁, hN₁W, hLe₁⟩ := hgf₀
    obtain ⟨N₂, hN₂W, hLe₂⟩ := hf₀f
    obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN₁W
    obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₂W
    have hSubNat : ∀ a b : ℕ, a ≤ b → zfNat.{u} a ⊆ zfNat.{u} b := fun a b hab x hx => by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega a) hx)
      exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hx) hab)
    refine ⟨f, hf𝒟, zfNat (max n₁ n₂), zfNat_mem_omega (max n₁ n₂), fun n hnW hGe => ?_⟩
    have h1 := hLe₁ n hnW (fun x hx => hGe (hSubNat n₁ (max n₁ n₂) (le_max_left n₁ n₂) hx))
    have h2 := hLe₂ n hnW (fun x hx => hGe (hSubNat n₂ (max n₁ n₂) (le_max_right n₁ n₂) hx))
    exact fun x hx => h2 (h1 hx)

end RandomForcingTrees

end TopologyByExample.Forcing
