/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Cardinals.SmallSubsets
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.SequenceNames
public import TopologyByExample.Forcing.Iteration.SmallFamilies
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Laver.AxiomA
public import TopologyByExample.Forcing.Laver.Fusion
public import TopologyByExample.Forcing.Laver.InitialSuccessors
public import TopologyByExample.Forcing.Laver.Trees
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.AlephTwoChain
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
public import TopologyByExample.Forcing.Sequence.Append
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.Iteration.SequenceIterands
import TopologyByExample.Forcing.MartinAxiom.Hechler
import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
import TopologyByExample.Forcing.MartinAxiom.Towers
import TopologyByExample.Forcing.MartinAxiom.Unions

/-!
# The Laver real dominates the ground model

The generic real of Laver forcing is a function from `ω` to `ω` which eventually dominates every
function from `ω` to `ω` of the ground model. So it does not belong to the ground model.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing

universe u

/-! ## The Laver real dominates the ground model -/

section

/-- `opairName one (check one n) (check one k)` mapped over `ω × ω` inside `M`. -/
theorem exists_omegaOpairNameMap {M : Set ZFSet.{u}} [TransitiveModel M]
    {one : ZFSet.{u}} (hone : one ∈ M) :
    ∃ Φ ∈ M, ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (ran Φ) Φ ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair n k) (opairName one (check one n) (check one k)) ∈ Φ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hW hW
  have hCk := definable2_check (M := M) hone
  have hUpairDef : DefinablePred M (fun ρ => ρ 0 = upairName one (ρ 1) (ρ 2)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 0, z = ZFSet.pair (ρ 1) (ρ 3) ∨ z = ZFSet.pair (ρ 2) (ρ 3)) ∧
        ZFSet.pair (ρ 1) (ρ 3) ∈ ρ 0 ∧ ZFSet.pair (ρ 2) (ρ 3) ∈ ρ 0) :=
      (PureDelta0.ball 0 ((PureDelta0.isPair 2 4 0).or (PureDelta0.isPair 3 4 0))).and
        ((PureDelta0.pair_mem 1 3 0).and (PureDelta0.pair_mem 2 3 0))
    refine ((hRaw.toDefinablePred.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec hone
      |>.of_iff fun ρ _ => ?_)
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => ?_, fun hEq => hEq ▸ ⟨?_, ?_, ?_⟩⟩
    · rw [upairName, ZFSet.mem_pair]
      exact ⟨h1 z, fun h => h.elim (· ▸ h2) (· ▸ h3)⟩
    · intro z hz; exact ZFSet.mem_pair.mp hz
    · exact ZFSet.mem_pair.mpr (Or.inl rfl)
    · exact ZFSet.mem_pair.mpr (Or.inr rfl)
  -- Under `ex` (`u₁ = env 1`, `u₂ = env 0`): `env 2 = ρ 0, env 3 = ρ 1, env 4 = ρ 2`.
  have hOpairDef : DefinablePred M (fun ρ => ρ 0 = opairName one (ρ 1) (ρ 2)) :=
    (DefinablePred.ex (DefinablePred.ex
      ((hUpairDef.reindex (fun | 0 => 1 | 1 => 3 | _ => 3)).and
        ((hUpairDef.reindex (fun | 0 => 0 | 1 => 3 | _ => 4)).and
          (hUpairDef.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)))))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact ⟨fun ⟨u₁, _, u₂, _, h1, h2, h3⟩ => h3.trans (by rw [h1, h2]; rfl),
        fun hEq => ⟨upairName one (ρ 1) (ρ 1), TransitiveModel.upair_mem
            (TransitiveModel.pair_mem (hρ 1) hone) (TransitiveModel.pair_mem (hρ 1) hone),
          upairName one (ρ 1) (ρ 2), TransitiveModel.upair_mem
            (TransitiveModel.pair_mem (hρ 1) hone) (TransitiveModel.pair_mem (hρ 2) hone),
          rfl, rfl, hEq⟩⟩
  let P (pr y : ZFSet.{u}) : Prop :=
    ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, pr = ZFSet.pair n k ∧
      y = opairName one (check one n) (check one k)
  -- Under `bex n`, `bex k`, `ex c1`, `ex c2`: `0=c2, 1=c1, 2=k, 3=n, 4=pr, 5=y`.
  have hPDef : Definable2 M P :=
    (DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hW
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (DefinablePred.ex (DefinablePred.ex
          ((hCk.reindex (fun | 0 => 3 | _ => 1)).and
            ((hCk.reindex (fun | 0 => 2 | _ => 0)).and
              (hOpairDef.reindex (fun | 0 => 5 | 1 => 1 | _ => 0))))))))).of_iff fun ρ _ => by
      simp only [P, Function.comp_apply, envCons_zero, envCons_succ]
      refine exists_congr fun n => and_congr_right fun hn => exists_congr fun k =>
        and_congr_right fun hk => and_congr_right fun _ =>
        ⟨fun ⟨c1, _, c2, _, h1, h2, h3⟩ => h3.trans (by rw [h1, h2]),
          fun hEq => ⟨check one n, check_mem hone (hTrans hW hn),
            check one k, check_mem hone (hTrans hW hk), rfl, rfl, hEq⟩⟩
  obtain ⟨S, hSM, hSMem⟩ := TransitiveModel.replacement_of_definable hPDef hWW fun pr hpr => by
    obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp hpr
    exact ⟨opairName one (check one n) (check one k),
      ⟨opairName_mem hone (check_mem hone (hTrans hW hn)) (check_mem hone (hTrans hW hk)),
        n, hn, k, hk, rfl, rfl⟩,
      fun y' ⟨_, n', _, k', _, hEq, hy'⟩ => by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hy'⟩
  let Φ := ZFSet.sep (fun z => ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
    ∃ y ∈ S, z = ZFSet.pair pr y ∧ P pr y)
    (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) S)
  have hΦM : Φ ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hWW (DefinablePred.bex_const hTrans hSM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hPDef.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hWW hSM)
  have hΦFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (ran Φ) Φ := by
    refine ⟨fun z hz => by
        obtain ⟨hPr, pr, hpr, y, _, rfl, _⟩ := ZFSet.mem_sep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hpr, mem_ran.mpr ⟨pr, hz⟩⟩,
      fun pr hpr => ?_⟩
    obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp hpr
    let y := opairName one (check one n) (check one k)
    have hyM : y ∈ M :=
      opairName_mem hone (check_mem hone (hTrans hW hn)) (check_mem hone (hTrans hW hk))
    have hyS : y ∈ S := (hSMem y).mpr ⟨hyM, ZFSet.pair n k, hpr, n, hn, k, hk, rfl, rfl⟩
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hyS⟩,
      ZFSet.pair n k, hpr, y, hyS, rfl, n, hn, k, hk, rfl, rfl⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, n', _, k', _, hEq', hy'Eq⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'; exact hy'Eq
  refine ⟨Φ, hΦM, hΦFunc, fun n hn k hk => ?_⟩
  have hpr : ZFSet.pair n k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
    ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩
  have hyM : opairName one (check one n) (check one k) ∈ M :=
    opairName_mem hone (check_mem hone (hTrans hW hn)) (check_mem hone (hTrans hW hk))
  have hyS : opairName one (check one n) (check one k) ∈ S :=
    (hSMem _).mpr ⟨hyM, ZFSet.pair n k, hpr, n, hn, k, hk, rfl, rfl⟩
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hyS⟩, ZFSet.pair n k, hpr, _, hyS, rfl,
    n, hn, k, hk, rfl, rfl⟩

/-- Canonical `laverPoset M`-name for the generic Laver real `ω → ω` (union of stems of trees in
the generic filter `G`). -/
noncomputable def laverRealName (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  let Φ := (exists_omegaOpairNameMap (M := M)
    (finSeqs_mem_of_mem TransitiveModel.omega_mem)).choose
  ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    ∃ T ∈ laverP M,
      pr = ZFSet.pair (opairName (finSeqs ZFSet.omega.{u})
        (check (finSeqs ZFSet.omega.{u}) n) (check (finSeqs ZFSet.omega.{u}) k)) T ∧
      ∃ s ∈ T, IsLaverStem T s ∧ ZFSet.pair n k ∈ s)
    (ZFSet.prod (ran Φ) (laverP M))

theorem laverRealName_mem (M : Set ZFSet.{u}) [TransitiveModel M] : laverRealName M ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hSpec := (exists_omegaOpairNameMap (M := M) hFS).choose_spec
  set Φ := (exists_omegaOpairNameMap (M := M) hFS).choose
  obtain ⟨hΦM, hΦFunc, hΦApp⟩ := hSpec
  have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ n ∈ ρ 1, ∃ k ∈ ρ 1, ∃ T ∈ ρ 2, ∃ c ∈ ρ 4,
        (∃ nk ∈ ρ 5, nk = ZFSet.pair n k ∧ ZFSet.pair nk c ∈ ρ 3) ∧
        ρ 0 = ZFSet.pair c T ∧
        ∃ s ∈ T, (s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
          (∀ t ∈ T, s ⊆ t → ∀ N ∈ ρ 1, ∃ m ∈ ρ 1, N ∈ m ∧
            ∃ u ∈ T, ∃ d ∈ ρ 1, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
              (∀ x ∈ u, x = ZFSet.pair d m ∨ x ∈ t) ∧ ZFSet.pair d m ∈ u ∧ t ⊆ u)) ∧
          ZFSet.pair n k ∈ s) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 7
      ((PureDelta0.bex 9 ((PureDelta0.isPair 4 3 0).and (PureDelta0.pair_mem 0 1 8))).and
        ((PureDelta0.isPair 0 1 4).and
          (PureDelta0.bex 1 ((pureDelta0_isLaverStem 6 2 0).and
            (PureDelta0.pair_mem 4 3 0))))))))
  have hD1 := hRaw2.toDefinable1 (M := M)
    [ZFSet.omega.{u}, laverP M, Φ, ran Φ, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}]
    fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hW
      · exact laverP_mem
      · exact hΦM
      · exact ran_mem hΦM
      · exact TransitiveModel.prod_mem hW hW
  unfold laverRealName
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem (ran_mem hΦM) laverP_mem)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun n => and_congr_right fun hn => exists_congr fun k =>
    and_congr_right fun hk => exists_congr fun T => and_congr_right fun hT => ?_
  have hTSub := (mem_laverP.mp hT).2.1
  constructor
  · rintro ⟨c, _, ⟨nk, _, rfl, hnk⟩, hpr, s, hsT, hSt, hMem⟩
    have hcEq : c = opairName (finSeqs ZFSet.omega.{u})
        (check (finSeqs ZFSet.omega.{u}) n) (check (finSeqs ZFSet.omega.{u}) k) :=
      (isFunction_of_isFunc hΦFunc).2 _ c _ hnk (hΦApp n hn k hk)
    exact ⟨hcEq ▸ hpr, s, hsT, (isLaverStem_iff_pureDelta0 hTSub).mp hSt, hMem⟩
  · rintro ⟨hpr, s, hsT, hSt, hMem⟩
    have hPair := hΦApp n hn k hk
    exact ⟨_, mem_ran.mpr ⟨_, hPair⟩, ⟨ZFSet.pair n k, ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩,
      rfl, hPair⟩, hpr, s, hsT, (isLaverStem_iff_pureDelta0 hTSub).mpr hSt, hMem⟩

theorem isName_laverRealName (M : Set ZFSet.{u}) [TransitiveModel M] :
    IsName (laverPoset M).P (laverRealName M) := by
  rw [isName_iff]; intro pr hpr
  unfold laverRealName at hpr
  obtain ⟨_, n, _, k, _, T, hT, rfl, _⟩ := ZFSet.mem_sep.mp hpr
  exact ⟨_, T, rfl, hT, isName_opairName (laverPoset M).one_mem_P
    (isName_check (laverPoset M).one_mem_P n) (isName_check (laverPoset M).one_mem_P k)⟩

theorem mem_val_laverRealName {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverPoset M) G) {x : ZFSet.{u}} :
    x ∈ val G (laverRealName M) ↔
      ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, x = ZFSet.pair n k ∧
        ∃ T ∈ G, ∃ s ∈ T, IsLaverStem T s ∧ ZFSet.pair n k ∈ s := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hSpec := (exists_omegaOpairNameMap (M := M) hFS).choose_spec
  have hOneG : finSeqs ZFSet.omega.{u} ∈ G := hG.one_mem
  rw [mem_val]
  constructor
  · rintro ⟨σ, T, hMem, hTG, rfl⟩
    unfold laverRealName at hMem
    obtain ⟨_, n, hn, k, hk, T', _, hEq, s, hsT, hSt, hnk⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    refine ⟨n, hn, k, hk, ?_, T, hTG, s, hsT, hSt, hnk⟩
    rw [val_opairName hOneG, val_check hOneG, val_check hOneG]
  · rintro ⟨n, hn, k, hk, rfl, T, hTG, s, hsT, hSt, hnk⟩
    have hTP : T ∈ laverP M := hG.subset hTG
    refine ⟨opairName (finSeqs ZFSet.omega.{u}) (check (finSeqs ZFSet.omega.{u}) n)
        (check (finSeqs ZFSet.omega.{u}) k), T, ?_, hTG, ?_⟩
    · unfold laverRealName
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨mem_ran.mpr ⟨_, hSpec.2.2 n hn k hk⟩, hTP⟩,
        n, hn, k, hk, T, hTP, rfl, s, hsT, hSt, hnk⟩
    · rw [val_opairName hOneG, val_check hOneG, val_check hOneG]

/-- In any Laver tree `T` with stem `s`, for any `n : ℕ` there is a node `t ∈ T` extending `s`
with `zfNat n ∈ dom t`. -/
private theorem laver_exists_ext_length {M : Set ZFSet.{u}}
    {T s : ZFSet.{u}} (hT : IsLaverTree M T) (hs : IsLaverStem T s) (n : ℕ) :
    ∃ t ∈ T, s ⊆ t ∧ zfNat.{u} n ∈ dom t := by
  induction n with
  | zero =>
    by_cases h0 : (∅ : ZFSet.{u}) ∈ dom s
    · exact ⟨s, hs.1, fun _ h => h, h0⟩
    · obtain ⟨k, hkW, _, hsn⟩ := hs.2.2 s hs.1 (fun _ h => h) ∅ ZFSet.omega_zero
      refine ⟨snoc s k, hsn, subset_snoc s k, ?_⟩
      rw [dom_snoc (hT.2.1 hs.1) hkW]
      have hd0 : dom s = ∅ := by
        rcases ZFSet.eq_empty_or_nonempty (dom s) with hEq | ⟨z, hz⟩
        · exact hEq
        · have hO := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 hs.1))
          rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hO with h | h | h
          · exact (h0 h).elim
          · exact (ZFSet.notMem_empty z (h ▸ hz)).elim
          · exact (ZFSet.notMem_empty _ h).elim
      rw [hd0]; exact ZFSet.mem_insert _ _
  | succ m ih =>
    obtain ⟨t, htT, hst, hm⟩ := ih
    by_cases hS : zfNat.{u} (m + 1) ∈ dom t
    · exact ⟨t, htT, hst, hS⟩
    · obtain ⟨k, hkW, _, hsn⟩ := hs.2.2 t htT hst ∅ ZFSet.omega_zero
      refine ⟨snoc t k, hsn, fun z hz => subset_snoc t k (hst hz), ?_⟩
      rw [dom_snoc (hT.2.1 htT) hkW]
      have hOt := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 htT))
      have hOm1 := isOrdinal_omega.mem (zfNat_mem_omega (m + 1))
      rcases hOm1.mem_trichotomous hOt with hlt | heq | hgt
      · exact (hS hlt).elim
      · rw [← heq]; exact ZFSet.mem_insert _ _
      · rcases ZFSet.mem_insert_iff.mp hgt with hEq | hlt
        · exact (ZFSet.mem_irrefl _ (hEq ▸ hm)).elim
        · exact (ZFSet.mem_irrefl _ (hOt.isTransitive _ hm hlt)).elim

/-- The generic Laver real belongs to `omegaFunsIn M[G]`. -/
theorem laverReal_mem_omegaFunsIn (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverPoset M.carrier) G) :
    let MG := (M.extend (laverPoset M.carrier) hG).carrier
    haveI : TransitiveModel MG := (M.extend (laverPoset M.carrier) hG).model
    val G (laverRealName M.carrier) ∈ omegaFunsIn MG := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend (laverPoset M.carrier) hG).carrier
  have : TransitiveModel MG := (M.extend (laverPoset M.carrier) hG).model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hValMG : val G (laverRealName M.carrier) ∈ MG :=
    ⟨laverRealName M.carrier, laverRealName_mem M.carrier, isName_laverRealName M.carrier, rfl⟩
  refine mem_omegaFunsIn.mpr ⟨hValMG, fun x hx => ?_, fun n hn => ?_⟩
  · obtain ⟨n, hn, k, hk, rfl, _⟩ := (mem_val_laverRealName hG).mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩
  · -- Density for domain containing `n`:
    let Dn := ZFSet.sep (fun T => ∃ s ∈ T, IsLaverStem T s ∧ n ∈ dom s) (laverP M.carrier)
    have hnM : n ∈ M.carrier := TransitiveModel.trans hW hn
    have hDnM : Dn ∈ M.carrier := by
      have hRaw' : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ρ 0 ⊆ ρ 3 ∧ ∃ s ∈ ρ 0, (s ∈ ρ 0 ∧ (∀ t ∈ ρ 0, t ⊆ s ∨ s ⊆ t) ∧
            (∀ t ∈ ρ 0, s ⊆ t → ∀ N ∈ ρ 1, ∃ m ∈ ρ 1, N ∈ m ∧
              ∃ u ∈ ρ 0, ∃ d ∈ ρ 1, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                (∀ x ∈ u, x = ZFSet.pair d m ∨ x ∈ t) ∧ ZFSet.pair d m ∈ u ∧ t ⊆ u)) ∧
            ρ 2 ∈ dom s) :=
        (PureDelta0.subset 0 3).and (PureDelta0.bex 0
          ((pureDelta0_isLaverStem 2 1 0).and (PureDelta0.mem_dom 3 0)))
      have hD1' := hRaw'.toDefinable1 (M := M.carrier)
        [ZFSet.omega.{u}, n, finSeqs ZFSet.omega.{u}] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hW
          · exact hnM
          · exact finSeqs_mem_of_mem hW
      have hEq : Dn = ZFSet.sep (fun T => T ⊆ finSeqs ZFSet.omega.{u} ∧
          ∃ s ∈ T, IsLaverStem T s ∧ n ∈ dom s) (laverP M.carrier) := ZFSet.ext fun T => by
        simp only [Dn, ZFSet.mem_sep]
        exact ⟨fun ⟨hT, h⟩ => ⟨hT, (mem_laverP.mp hT).2.1, h⟩, fun ⟨hT, _, h⟩ => ⟨hT, h⟩⟩
      rw [hEq]
      exact TransitiveModel.sep_mem_of_definable (hD1'.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]
        exact and_congr_right fun hSub => exists_congr fun s => and_congr_right fun _ =>
          and_congr (isLaverStem_iff_pureDelta0 hSub) Iff.rfl) laverP_mem
    have hDnDense : (laverPoset M.carrier).IsDense Dn := fun T hTP => by
      have hT := mem_laverP.mp hTP
      obtain ⟨s, hs⟩ := hT.2.2.2
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨t, htT, hst, hmt⟩ := laver_exists_ext_length hT hs m
      obtain ⟨hSubT, hSubSt⟩ := isLaverTree_laverSubtree hT hs htT hst
      exact ⟨subtreeAt T t, ZFSet.mem_sep.mpr ⟨mem_laverP.mpr hSubT, t, hSubSt.1, hSubSt, hmt⟩,
        laverPoset_le_iff.mpr ⟨hSubT, hT, subtreeAt_subset⟩⟩
    obtain ⟨T, hTG, hTDn⟩ := hG.meets_dense Dn hDnM hDnDense
    obtain ⟨hTP, s, hsT, hSt, hns⟩ := ZFSet.mem_sep.mp hTDn
    have hsFin := (mem_laverP.mp hTP).2.1 hsT
    have hkW : apply s n ∈ ZFSet.omega.{u} := finSeqs_apply_mem_omega hsFin hns
    refine ⟨apply s n, (mem_val_laverRealName hG).mpr ⟨n, hn, apply s n, hkW, rfl, T, hTG, s, hsT,
      hSt, pair_apply_mem (finSeqs_isFunction hsFin) hns⟩, fun k' hk' => ?_⟩
    obtain ⟨n', _, k'', _, hEq, T', hT'G, s', hs'T', hSt', hnk'⟩ :=
      (mem_val_laverRealName hG).mp hk'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨T₃, hT₃G, h31, h32⟩ := hG.directed hTG hT'G
    have hT₃ := mem_laverP.mp (hG.subset hT₃G)
    obtain ⟨s₃, hSt₃⟩ := hT₃.2.2.2
    have hs13 :=
      hSt₃.subset_of_tree_subset (mem_laverP.mp hTP).2.1 (laverPoset_le_iff.mp h31).2.2 hSt
    have hs23 := hSt₃.subset_of_tree_subset (mem_laverP.mp (hG.subset hT'G)).2.1
      (laverPoset_le_iff.mp h32).2.2 hSt'
    exact (finSeqs_isFunction (hT₃.2.1 hSt₃.1)).2 n k' (apply s n)
      (hs23 hnk') (hs13 (pair_apply_mem (finSeqs_isFunction hsFin) hns))

/-- The generic Laver real eventually dominates every ground-model function `f ∈ omegaFunsIn M`.
-/
theorem laverReal_dominates_ground (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverPoset M.carrier) G) {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn M.carrier) :
    EventuallyLe f (val G (laverRealName M.carrier)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  obtain ⟨hfM, hfFunc⟩ := mem_omegaFunsIn.mp hf
  -- Dense set `Df` of Laver trees whose nodes above the stem dominate `f`.
  let DomAbove (T s : ZFSet.{u}) : Prop :=
    ∀ t ∈ T, s ⊆ t → ∀ m ∈ dom t, dom s ⊆ m →
      ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair m y ∈ f →
        ∀ z ∈ ZFSet.omega.{u}, ZFSet.pair m z ∈ t → y ⊆ z
  let Df := ZFSet.sep (fun T => T ⊆ finSeqs ZFSet.omega.{u} ∧
    ∃ s ∈ T, IsLaverStem T s ∧ DomAbove T s) (laverP M.carrier)
  have hDfM : Df ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=T, 1=ω, 2=finSeqs ω, 3=f`
        ρ 0 ⊆ ρ 2 ∧ ∃ s ∈ ρ 0,
          (s ∈ ρ 0 ∧ (∀ t ∈ ρ 0, t ⊆ s ∨ s ⊆ t) ∧
            (∀ t ∈ ρ 0, s ⊆ t → ∀ N ∈ ρ 1, ∃ m ∈ ρ 1, N ∈ m ∧
              ∃ u ∈ ρ 0, ∃ d ∈ ρ 1, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                (∀ x ∈ u, x = ZFSet.pair d m ∨ x ∈ t) ∧ ZFSet.pair d m ∈ u ∧ t ⊆ u)) ∧
          ∀ t ∈ ρ 0, s ⊆ t → ∀ m ∈ dom t, (∀ a ∈ dom s, a ∈ m) →
            ∀ y ∈ ρ 1, ZFSet.pair m y ∈ ρ 3 → ∀ z ∈ ρ 1, ZFSet.pair m z ∈ t → y ⊆ z) :=
      (PureDelta0.subset 0 2).and (PureDelta0.bex 0 ((pureDelta0_isLaverStem 2 1 0).and
        (PureDelta0.ball 1 ((PureDelta0.subset 1 0).imp (PureDelta0.ball_dom 0
          ((PureDelta0.ball_dom 2 (PureDelta0.mem 0 1)).imp
            (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 7).imp
              (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.subset 1 0)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}, f]
      fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [DomAbove, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]
      exact and_congr_right fun hSub => exists_congr fun s => and_congr_right fun _ =>
        and_congr (isLaverStem_iff_pureDelta0 hSub) Iff.rfl) laverP_mem
  have hDfDense : (laverPoset M.carrier).IsDense Df := fun T hTP => by
    have hT := mem_laverP.mp hTP
    obtain ⟨s, hs⟩ := hT.2.2.2
    have hdsM : dom s ∈ M.carrier := hTrans hW (finSeqs_dom_mem_omega (hT.2.1 hs.1))
    let T' := ZFSet.sep (fun t => ∀ m ∈ dom t, dom s ⊆ m →
      ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair m y ∈ f →
        ∀ z ∈ ZFSet.omega.{u}, ZFSet.pair m z ∈ t → y ⊆ z) T
    have hT'M : T' ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=t, 1=dom s, 2=ω, 3=f`
          ∀ m ∈ dom (ρ 0), ρ 1 ⊆ m →
            ∀ y ∈ ρ 2, ZFSet.pair m y ∈ ρ 3 → ∀ z ∈ ρ 2, ZFSet.pair m z ∈ ρ 0 → y ⊆ z) :=
        PureDelta0.ball_dom 0 ((PureDelta0.subset 2 0).imp (PureDelta0.ball 3
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.ball 4
            ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.subset 1 0))))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [dom s, ZFSet.omega.{u}, f] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hT.1
    have hsT' : s ∈ T' := ZFSet.mem_sep.mpr ⟨hs.1, fun m hm hds =>
      (ZFSet.mem_irrefl m (hds hm)).elim⟩
    have hSt' : IsLaverStem T' s := by
      refine ⟨hsT', fun t ht => hs.2.1 t (ZFSet.mem_sep.mp ht).1, fun t ht hst N hNW => ?_⟩
      obtain ⟨htT, htDom⟩ := ZFSet.mem_sep.mp ht
      have htFin := hT.2.1 htT
      have hdtW : dom t ∈ ZFSet.omega.{u} := finSeqs_dom_mem_omega htFin
      have hftW : apply f (dom t) ∈ ZFSet.omega.{u} := apply_mem_codomain hfFunc hdtW
      let M₀ := N ∪ apply f (dom t)
      have hM₀W : M₀ ∈ ZFSet.omega.{u} := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hNW)
            (isOrdinal_omega.mem hftW) with h | h | h
        · have : M₀ = apply f (dom t) := ZFSet.ext fun x => ⟨fun hx => (ZFSet.mem_union.mp hx).elim
            (fun h1 => (isOrdinal_omega.mem hftW).isTransitive _ h h1) id,
            fun h1 => ZFSet.mem_union.mpr (Or.inr h1)⟩
          rwa [this]
        · have : M₀ = N := ZFSet.ext fun x => by simp [M₀, h, ZFSet.mem_union]
          rwa [this]
        · have : M₀ = N := ZFSet.ext fun x => ⟨fun hx => (ZFSet.mem_union.mp hx).elim id
            (fun h1 => (isOrdinal_omega.mem hNW).isTransitive _ h h1),
            fun h1 => ZFSet.mem_union.mpr (Or.inl h1)⟩
          rwa [this]
      obtain ⟨k, hkW, hM₀k, hsnT⟩ := hs.2.2 t htT hst M₀ hM₀W
      have hNk : N ∈ k := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hNW)
            (isOrdinal_omega.mem hM₀W) with h | h | h
        · exact (isOrdinal_omega.mem hkW).isTransitive _ hM₀k h
        · exact h ▸ hM₀k
        · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inl h) : M₀ ∈ M₀)).elim
      have hfSubk : apply f (dom t) ⊆ k := fun x hx =>
        (isOrdinal_omega.mem hkW).isTransitive _ hM₀k (ZFSet.mem_union.mpr (Or.inr hx))
      refine ⟨k, hkW, hNk, ZFSet.mem_sep.mpr ⟨hsnT, fun m hm hds y hyW hmy z hzW hmz => ?_⟩⟩
      rw [dom_snoc htFin hkW] at hm
      rcases ZFSet.mem_insert_iff.mp hm with rfl | hmt
      · have hyEq : y = apply f (dom t) := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hmy).symm
        have hzEq : z = k := by
          rcases mem_snoc.mp hmz with hEq | hzt
          · exact (ZFSet.pair_inj.mp hEq).2
          · exact (ZFSet.mem_irrefl (dom t) (mem_dom.mpr ⟨z, hzt⟩)).elim
        rw [hyEq, hzEq]; exact hfSubk
      · have hzt : ZFSet.pair m z ∈ t := by
          rcases mem_snoc.mp hmz with hEq | hzt
          · exact (ZFSet.mem_irrefl (dom t) ((ZFSet.pair_inj.mp hEq).1 ▸ hmt)).elim
          · exact hzt
        exact htDom m hmt hds y hyW hmy z hzW hzt
    have hT'Tree : IsLaverTree M.carrier T' := by
      refine ⟨hT'M, fun _ ht => hT.2.1 (ZFSet.mem_sep.mp ht).1, fun t ht m hm => ?_, s, hSt'⟩
      obtain ⟨htT, htDom⟩ := ZFSet.mem_sep.mp ht
      refine ZFSet.mem_sep.mpr ⟨hT.2.2.1 t htT m hm, fun m' hm' hds y hyW hmy z hzW hmz => ?_⟩
      obtain ⟨hmt, _⟩ := mem_restrict.mp hmz
      exact htDom m' (mem_dom.mpr ⟨z, hmt⟩) hds y hyW hmy z hzW hmt
    exact ⟨T', ZFSet.mem_sep.mpr ⟨mem_laverP.mpr hT'Tree, hT'Tree.2.1, s, hsT', hSt',
      fun t ht _ => (ZFSet.mem_sep.mp ht).2⟩, laverPoset_le_iff.mpr ⟨hT'Tree, hT, ZFSet.sep_subset⟩⟩
  obtain ⟨T, hTG, hTDf⟩ := hG.meets_dense Df hDfM hDfDense
  obtain ⟨hTP, _, s, hsT, hSt, hDomAbove⟩ := ZFSet.mem_sep.mp hTDf
  have hT := mem_laverP.mp hTP
  let MG := (M.extend (laverPoset M.carrier) hG).carrier
  have : TransitiveModel MG := (M.extend (laverPoset M.carrier) hG).model
  have hLFunc := (mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn M hG)).2
  refine ⟨dom s, finSeqs_dom_mem_omega (hT.2.1 hsT), fun n hn hds => ?_⟩
  have hnl := pair_apply_mem (isFunction_of_isFunc hLFunc) (dom_eq_of_isFunc hLFunc ▸ hn)
  obtain ⟨n', _, k, hkW, hEq, T₁, hT₁G, s₁, hs₁T₁, hSt₁, hnk⟩ := (mem_val_laverRealName hG).mp hnl
  obtain ⟨rfl, hkEq⟩ := ZFSet.pair_inj.mp hEq
  obtain ⟨T₂, hT₂G, h20, h21⟩ := hG.directed hTG hT₁G
  have hT₂ := mem_laverP.mp (hG.subset hT₂G)
  obtain ⟨s₂, hSt₂⟩ := hT₂.2.2.2
  have hs2Sub := (laverPoset_le_iff.mp h20).2.2
  have hss₂ := hSt₂.subset_of_tree_subset hT.2.1 hs2Sub hSt
  have hs₁s₂ := hSt₂.subset_of_tree_subset (mem_laverP.mp (hG.subset hT₁G)).2.1
    (laverPoset_le_iff.mp h21).2.2 hSt₁
  rw [hkEq]
  exact hDomAbove s₂ (hs2Sub hSt₂.1) hss₂ n (mem_dom.mpr ⟨k, hs₁s₂ hnk⟩) hds
    (apply f n) (apply_mem_codomain hfFunc hn)
    (pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hn))
    k hkW (hs₁s₂ hnk)

/-- A generic Laver real does not belong to the ground model `M`. -/
theorem laverReal_not_mem_ground (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverPoset M.carrier) G) :
    val G (laverRealName M.carrier) ∉ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  let g := val G (laverRealName M.carrier)
  intro hgM
  let MG := (M.extend (laverPoset M.carrier) hG).carrier
  have : TransitiveModel MG := (M.extend (laverPoset M.carrier) hG).model
  have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} g :=
    (mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn M hG)).2
  -- Define `f(n) := insert (g n) (g n) ∈ omegaFunsIn M`.
  let f := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u},
    ∃ z ∈ ZFSet.omega.{u}, ZFSet.pair n y ∈ g ∧ z = insert y y ∧ pr = ZFSet.pair n z)
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hfM : f ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ y ∈ ρ 1, ∃ z ∈ ρ 1, ZFSet.pair n y ∈ ρ 2 ∧
          (∀ x ∈ z, x = y ∨ x ∈ y) ∧ y ∈ z ∧ y ⊆ z ∧ ρ 0 = ZFSet.pair n z) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 3
        ((PureDelta0.pair_mem 2 1 5).and
          ((PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).and
            ((PureDelta0.mem 1 0).and ((PureDelta0.subset 1 0).and
              (PureDelta0.isPair 2 0 3)))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [ZFSet.omega.{u}, g] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hW hW)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun _ => exists_congr fun y =>
      and_congr_right fun _ => exists_congr fun z => and_congr_right fun _ =>
      and_congr_right fun _ => ?_
    constructor
    · rintro ⟨h1, h2, h3, h4⟩
      exact ⟨ZFSet.ext fun x => by
        rw [ZFSet.mem_insert_iff]; exact ⟨h1 x, fun h => h.elim (· ▸ h2) (fun hx => h3 hx)⟩, h4⟩
    · rintro ⟨rfl, h4⟩
      exact ⟨fun x hx => ZFSet.mem_insert_iff.mp hx, ZFSet.mem_insert _ _,
        fun _ hx => ZFSet.mem_insert_of_mem _ hx, h4⟩
  have hfFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} f := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    have hyW : apply g n ∈ ZFSet.omega.{u} := apply_mem_codomain hgFunc hn
    have hny : ZFSet.pair n (apply g n) ∈ g :=
      pair_apply_mem (isFunction_of_isFunc hgFunc) (dom_eq_of_isFunc hgFunc ▸ hn)
    refine ⟨insert (apply g n) (apply g n), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.omega_succ hyW⟩,
        n, hn, apply g n, hyW, insert (apply g n) (apply g n), ZFSet.omega_succ hyW,
        hny, rfl, rfl⟩, fun z' hz' => ?_⟩
    obtain ⟨_, n', _, y', _, z'', _, hn'y', rfl, hEq⟩ := ZFSet.mem_sep.mp hz'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [(isFunction_of_isFunc hgFunc).2 n y' (apply g n) hn'y' hny]
  obtain ⟨N, hNW, hDom⟩ := laverReal_dominates_ground M hG (mem_omegaFunsIn.mpr ⟨hfM, hfFunc⟩)
  have hAppf : apply f N = insert (apply g N) (apply g N) := apply_eq_of_mem
    (isFunction_of_isFunc hfFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hNW, ZFSet.omega_succ (apply_mem_codomain hgFunc hNW)⟩,
        N, hNW, apply g N, apply_mem_codomain hgFunc hNW, insert (apply g N) (apply g N),
        ZFSet.omega_succ (apply_mem_codomain hgFunc hNW),
        pair_apply_mem (isFunction_of_isFunc hgFunc) (dom_eq_of_isFunc hgFunc ▸ hNW), rfl, rfl⟩)
  have hSub := hDom N hNW (fun _ h => h)
  rw [hAppf] at hSub
  exact ZFSet.mem_irrefl (apply g N) (hSub (ZFSet.mem_insert _ _))

end

end TopologyByExample.Forcing
