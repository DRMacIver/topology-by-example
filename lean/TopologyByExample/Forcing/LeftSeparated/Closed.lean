/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.HigherSouslin.Cardinals
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.Distributive
public import TopologyByExample.Forcing.HigherSouslin.GenericTree
public import TopologyByExample.Forcing.HigherSouslin.LowerBounds
public import TopologyByExample.Forcing.HigherSouslin.Model
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.PosetSize
public import TopologyByExample.Forcing.HigherSouslin.Sealing
public import TopologyByExample.Forcing.HigherSouslin.Sentence
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.HigherSouslin.SmallForcing
public import TopologyByExample.Forcing.HigherSouslin.Souslin
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# Unions of descending sequences

A descending sequence of conditions has its union as a lower bound, so the poset is countably
closed.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Countable Closure of `leftSepBasePoset M` -/

/-- The union of an `ω`-indexed family of countable sets in `M` is countable in `M`. -/
lemma isCountableIn_sUnion_omega {F : ZFSet.{u}} (hFM : F ∈ M)
    (hFFn : IsFunction F) (hFdom : dom F = ZFSet.omega)
    (hFCnt : ∀ n ∈ ZFSet.omega, IsCountableIn M (apply F n)) :
    IsCountableIn M (ZFSet.sUnion (ran F)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hUM : ZFSet.sUnion (ran F) ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  -- For each `n ∈ ω`, pick an injection `e_n : apply F n ↪ ω` using `TransitiveModel.choice`!
  let InjSet := ZFSet.sep (fun e => ∃ a ∈ ran F, IsInjection a ZFSet.omega e)
    (TransitiveModel.powersetIn M (ZFSet.prod (ZFSet.sUnion (ran F)) ZFSet.omega))
  have hInjSetM : InjSet ∈ M := by
    have hD : Definable1 M (fun e => ∃ a ∈ ran F, IsInjection a ZFSet.omega e) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a ∈ ran (ρ 1),
            (∀ z ∈ ρ 0, ∃ x ∈ a, ∃ y ∈ ρ 2, z = ZFSet.pair x y) ∧
            (∀ x ∈ a, ∃ y ∈ ρ 2, ZFSet.pair x y ∈ ρ 0 ∧
              ∀ y' ∈ ρ 2, ZFSet.pair x y' ∈ ρ 0 → y' = y) ∧
            (∀ x1 ∈ a, ∀ x2 ∈ a, ∀ y ∈ ρ 2,
              ZFSet.pair x1 y ∈ ρ 0 → ZFSet.pair x2 y ∈ ρ 0 → x1 = x2)) :=
        PureDelta0.bex_ran 1
          ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.bex 5 (PureDelta0.isPair 1 0 2)))).and
           ((PureDelta0.ball 0 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 3).and
              (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.eq 0 1)))))).and
            (PureDelta0.ball 0 (PureDelta0.ball 1 (PureDelta0.ball 5
              ((PureDelta0.pair_mem 2 0 4).imp
                ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.eq 2 1))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [F, ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      refine hD1.of_iff fun ρ _ => ?_
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        IsInjection, ZFSet.IsFunc]
      refine exists_congr fun a => and_congr_right fun _ => ?_
      constructor
      · rintro ⟨h1, h2, h3⟩
        refine ⟨⟨fun z hz => let ⟨x, hx, y, hy, hE⟩ := h1 z hz
            hE ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, fun x hx => ?_⟩, h3⟩
        obtain ⟨y, hy, hxy, hu⟩ := h2 x hx
        exact ⟨y, hxy, fun y' hy' => hu y' (by
          obtain ⟨_, _, _, hy', hE⟩ := h1 _ hy'
          exact (ZFSet.pair_inj.mp hE).2 ▸ hy') hy'⟩
      · rintro ⟨⟨h1, h2⟩, h3⟩
        refine ⟨fun z hz => ZFSet.mem_prod.mp (h1 hz), fun x hx => ?_, h3⟩
        obtain ⟨y, hxy, hu⟩ := h2 x hx
        exact ⟨y, (ZFSet.pair_mem_prod.mp (h1 hxy)).2, hxy, fun y' _ hy' => hu y' hy'⟩
    exact TransitiveModel.sep_mem_of_definable hD
      (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hUM hW))
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hInjSetM
  have hExInj : ∀ n ∈ ZFSet.omega, ∃ e ∈ InjSet, IsInjection (apply F n) ZFSet.omega e := by
    intro n hnW
    obtain ⟨e, heM, heInj⟩ := hFCnt n hnW
    have haRan : apply F n ∈ ran F :=
      mem_ran.mpr ⟨n, pair_apply_mem hFFn (hFdom ▸ hnW)⟩
    have heSub : e ⊆ ZFSet.prod (ZFSet.sUnion (ran F)) ZFSet.omega := fun z hz => by
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (heInj.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨apply F n, haRan, hx⟩, hy⟩
    exact ⟨e, ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem hUM hW)).mpr ⟨heM, heSub⟩, apply F n, haRan, heInj⟩, heInj⟩
  -- Map `x ∈ ⋃ ran F` to `(n, e_n(x)) ∈ ω × ω` where `n` is least with `x ∈ apply F n`!
  let Φ := ZFSet.sep (fun pr => ∃ x ∈ ZFSet.sUnion (ran F),
      ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, pr = ZFSet.pair x (ZFSet.pair n k) ∧
        (∃ a ∈ ran F, ZFSet.pair n a ∈ F ∧ x ∈ a ∧
          (∀ n' ∈ n, ∀ a' ∈ ran F, ZFSet.pair n' a' ∈ F → x ∉ a') ∧
          ∃ ι ∈ θ, ∃ e ∈ InjSet, ZFSet.pair ι e ∈ W ∧ IsInjection a ZFSet.omega e ∧
            (∀ ι' ∈ ι, ∀ e' ∈ InjSet, ZFSet.pair ι' e' ∈ W → ¬ IsInjection a ZFSet.omega e') ∧
            ZFSet.pair x k ∈ e))
    (ZFSet.prod (ZFSet.sUnion (ran F)) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hΦM : Φ ∈ M := by
    have hInj2 : Definable2 M (fun a e => IsInjection a ZFSet.omega e) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ z ∈ ρ 1, ∃ x ∈ ρ 0, ∃ y ∈ ρ 2, z = ZFSet.pair x y) ∧
          (∀ x ∈ ρ 0, ∃ y ∈ ρ 2, ZFSet.pair x y ∈ ρ 1 ∧
            ∀ y' ∈ ρ 2, ZFSet.pair x y' ∈ ρ 1 → y' = y) ∧
          (∀ x1 ∈ ρ 0, ∀ x2 ∈ ρ 0, ∀ y ∈ ρ 2,
            ZFSet.pair x1 y ∈ ρ 1 → ZFSet.pair x2 y ∈ ρ 1 → x1 = x2)) :=
        (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.bex 4 (PureDelta0.isPair 1 0 2)))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 3).and
          (PureDelta0.ball 4 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.eq 0 1)))))).and
         (PureDelta0.ball 0 (PureDelta0.ball 1 (PureDelta0.ball 4
           ((PureDelta0.pair_mem 2 0 4).imp ((PureDelta0.pair_mem 1 0 4).imp
             (PureDelta0.eq 2 1)))))))
      have hD2 := hRaw.toDefinable2 (M := M) [ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hW)
      refine hD2.of_iff fun ρ _ => ?_
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, IsInjection,
        ZFSet.IsFunc]
      constructor
      · rintro ⟨h1, h2, h3⟩
        refine ⟨⟨fun z hz => let ⟨x, hx, y, hy, hE⟩ := h1 z hz
            hE ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, fun x hx => ?_⟩, h3⟩
        obtain ⟨y, hy, hxy, hu⟩ := h2 x hx
        exact ⟨y, hxy, fun y' hy' => hu y' (by
          obtain ⟨_, _, _, hy', hE⟩ := h1 _ hy'
          exact (ZFSet.pair_inj.mp hE).2 ▸ hy') hy'⟩
      · rintro ⟨⟨h1, h2⟩, h3⟩
        refine ⟨fun z hz => ZFSet.mem_prod.mp (h1 hz), fun x hx => ?_, h3⟩
        obtain ⟨y, hxy, hu⟩ := h2 x hx
        exact ⟨y, (ZFSet.pair_mem_prod.mp (h1 hxy)).2, hxy, fun y' _ hy' => hu y' hy'⟩
    have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
      (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
        (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
          fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
    have hD1 : Definable1 M (fun pr => ∃ x ∈ ZFSet.sUnion (ran F),
        ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, pr = ZFSet.pair x (ZFSet.pair n k) ∧
          (∃ a ∈ ran F, ZFSet.pair n a ∈ F ∧ x ∈ a ∧
            (∀ n' ∈ n, ∀ a' ∈ ran F, ZFSet.pair n' a' ∈ F → x ∉ a') ∧
            ∃ ι ∈ θ, ∃ e ∈ InjSet, ZFSet.pair ι e ∈ W ∧ IsInjection a ZFSet.omega e ∧
              (∀ ι' ∈ ι, ∀ e' ∈ InjSet, ZFSet.pair ι' e' ∈ W → ¬ IsInjection a ZFSet.omega e') ∧
              ZFSet.pair x k ∈ e)) :=
      (DefinablePred.bex_const hT hUM (DefinablePred.bex_const hT hW (DefinablePred.bex_const hT hW
        ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
          (DefinablePred.bex_const hT (ran_mem hFM)
            ((Delta0Pred.pair_mem_const hT hNe hFM 2 0).toDefinable.and
              ((Delta0Pred.mem hNe 3 0).toDefinable.and
                ((DefinablePred.ball hT 2 (DefinablePred.ball_const hT (ran_mem hFM)
                  ((Delta0Pred.pair_mem_const hT hNe hFM 1 0).toDefinable.imp
                    (Delta0Pred.mem hNe 5 0).toDefinable.not))).and
                  (DefinablePred.bex_const hT hθM (DefinablePred.bex_const hT hInjSetM
                    ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).toDefinable.and
                      ((hInj2.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                        ((DefinablePred.ball hT 1 (DefinablePred.ball_const hT hInjSetM
                          ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).toDefinable.imp
                            (hInj2.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not))).and
                          (Delta0Pred.pair_mem hT hNe 5 3 0).toDefinable))))))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1
      (TransitiveModel.prod_mem hUM (TransitiveModel.prod_mem hW hW))
  have hΦInj : IsInjection (ZFSet.sUnion (ran F)) (ZFSet.prod ZFSet.omega ZFSet.omega) Φ := by
    refine ⟨⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x1 _ x2 _ nk _ h1 h2 => ?_⟩
    · obtain ⟨a₀, ha₀Ran, hxa₀⟩ := ZFSet.mem_sUnion.mp hx
      obtain ⟨n₀, hn₀a₀⟩ := mem_ran.mp ha₀Ran
      have hn₀W : n₀ ∈ ZFSet.omega := hFdom ▸ mem_dom.mpr ⟨a₀, hn₀a₀⟩
      let Sn : Set ZFSet.{u} := {n | n ∈ ZFSet.omega ∧ ∃ a ∈ ran F, ZFSet.pair n a ∈ F ∧ x ∈ a}
      have hSnNe : Sn.Nonempty := ⟨n₀, hn₀W, a₀, ha₀Ran, hn₀a₀, hxa₀⟩
      let n := ZFSet.mem_wf.min Sn hSnNe
      obtain ⟨hnW, a, haRan, hna, hxa⟩ := ZFSet.mem_wf.min_mem Sn hSnNe
      have hMinN : ∀ n' ∈ n, ∀ a' ∈ ran F, ZFSet.pair n' a' ∈ F → x ∉ a' :=
        fun n' hn' a' ha' hn'a' hxa' =>
          ZFSet.mem_wf.not_lt_min Sn ⟨isOrdinal_omega.isTransitive _ hnW hn', a', ha', hn'a',
            hxa'⟩ hn'
      have haEq : a = apply F n := (apply_eq_of_mem hFFn hna).symm
      obtain ⟨e₀, he₀In, he₀Inj⟩ := hExInj n hnW
      obtain ⟨ι₀, hι₀θ, hι₀W⟩ := hWSurj e₀ he₀In
      let Sι : Set ZFSet.{u} :=
        {ι | ι ∈ θ ∧ ∃ e ∈ InjSet, ZFSet.pair ι e ∈ W ∧ IsInjection a ZFSet.omega e}
      have hSιNe : Sι.Nonempty := ⟨ι₀, hι₀θ, e₀, he₀In, hι₀W, haEq.symm ▸ he₀Inj⟩
      let ι := ZFSet.mem_wf.min Sι hSιNe
      obtain ⟨hιθ, e, heIn, hιW, heInj⟩ := ZFSet.mem_wf.min_mem Sι hSιNe
      have hMinι : ∀ ι' ∈ ι, ∀ e' ∈ InjSet, ZFSet.pair ι' e' ∈ W → ¬ IsInjection a ZFSet.omega e' :=
        fun ι' hι' e' he' hW' hI' =>
          ZFSet.mem_wf.not_lt_min Sι ⟨hθOrd.isTransitive _ hιθ hι', e', he', hW', hI'⟩ hι'
      obtain ⟨k, hxk, hku⟩ := heInj.1.2 x hxa
      have hkW := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxk)).2
      refine ⟨ZFSet.pair n k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hx, ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩⟩, x, hx, n, hnW, k, hkW, rfl,
        a, haRan, hna, hxa, hMinN, ι, hιθ, e, heIn, hιW, heInj, hMinι, hxk⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, n', hn'W, k', _, hEq, a', ha'Ran, hn'a', hxa', hMinN',
        ι', hι'θ, e', he'In, hι'W, he'Inj, hMinι', hxk'⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hnEq : n' = n := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn'W)
          (isOrdinal_omega.mem hnW) with
          hlt | heq | hgt
        · exact (hMinN n' hlt a' ha'Ran hn'a' hxa').elim
        · exact heq
        · exact (hMinN' n hgt a haRan hna hxa).elim
      subst hnEq
      have ha'Eq : a' = a := hFFn.2 n a' a hn'a' hna
      subst ha'Eq
      have hιEq : ι' = ι := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι'θ)
          (hθOrd.mem hιθ) with hlt | heq | hgt
        · exact (hMinι ι' hlt e' he'In hι'W he'Inj).elim
        · exact heq
        · exact (hMinι' ι hgt e heIn hιW heInj).elim
      have he'Eq : e' = e := (isFunction_of_isFunc hWFunc).2 ι' e' e hι'W (hιEq ▸ hιW)
      rw [hku k' (he'Eq ▸ hxk')]
    · obtain ⟨_, _, _, n1, _, k1, _, hE1, a1, _, hn1a1, hx1a1, _,
        ι1, hι1θ, e1, he1In, hι1W, he1Inj, hM1, hx1k1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, n2, _, k2, _, hE2, a2, _, hn2a2, hx2a2, _,
        ι2, hι2θ, e2, he2In, hι2W, he2Inj, hM2, hx2k2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, hnk1⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨rfl, hnk2⟩ := ZFSet.pair_inj.mp hE2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hnk1.symm.trans hnk2)
      have haEq : a1 = a2 := hFFn.2 n1 a1 a2 hn1a1 hn2a2
      subst haEq
      have hιEq : ι1 = ι2 := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι1θ)
          (hθOrd.mem hι2θ) with hlt | heq | hgt
        · exact (hM2 ι1 hlt e1 he1In hι1W he1Inj).elim
        · exact heq
        · exact (hM1 ι2 hgt e2 he2In hι2W he2Inj).elim
      have heEq : e1 = e2 := (isFunction_of_isFunc hWFunc).2 ι1 e1 e2 hι1W (hιEq ▸ hι2W)
      subst heEq
      exact he1Inj.2 x1 hx1a1 x2 hx2a2 k1 (ZFSet.pair_mem_prod.mp (he1Inj.1.1 hx1k1)).2 hx1k1 hx2k2
  exact hasInjectionIn_trans hUM (TransitiveModel.prod_mem hW hW) hW ⟨Φ, hΦM, hΦInj⟩
    (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) (fun _ h => h))

/-- Constructs the union base function `B ∈ M` on `D = ⋃ D_k`. -/
private lemma leftSep_union_mk {E Dseq Bseq : ZFSet.{u}} (hDM : Dseq ∈ M) (hBM : Bseq ∈ M)
    (hDFn : IsFunction Dseq) (hDdom : dom Dseq = ZFSet.omega)
    (hBFn : IsFunction Bseq) (hBdom : dom Bseq = ZFSet.omega)
    (hDCnt : ∀ k ∈ ZFSet.omega, apply Dseq k ∈ cntSubsetsIn M (aleph2In M))
    (hBase : ∀ k ∈ ZFSet.omega, IsLeftSepBase M E (apply Dseq k) (apply Bseq k)) :
    let D := ZFSet.sUnion (ran Dseq)
    ∃ B ∈ M, ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D) B ∧
      (∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∀ z,
        z ∈ apply B (ZFSet.pair α n) ↔
          ∃ k ∈ ZFSet.omega, α ∈ apply Dseq k ∧ z ∈ apply (apply Bseq k) (ZFSet.pair α n)) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let D := ZFSet.sUnion (ran Dseq)
  have hDMem : D ∈ M := TransitiveModel.sUnion_mem (ran_mem hDM)
  have hSubD : ∀ k ∈ ZFSet.omega, apply Dseq k ⊆ D := fun k hk x hx =>
    ZFSet.mem_sUnion.mpr ⟨apply Dseq k, mem_ran.mpr ⟨k, pair_apply_mem hDFn (hDdom ▸ hk)⟩, hx⟩
  let B := ZFSet.sep (fun pr => ∃ p ∈ ZFSet.prod D ZFSet.omega,
      ∃ U ∈ TransitiveModel.powersetIn M D,
      pr = ZFSet.pair p U ∧
      (∀ z ∈ U, ∃ k ∈ ZFSet.omega, ∃ Bk ∈ ran Bseq, ZFSet.pair k Bk ∈ Bseq ∧
        ∃ Uk ∈ ran Bk, ZFSet.pair p Uk ∈ Bk ∧ z ∈ Uk) ∧
      (∀ z ∈ D, (∃ k ∈ ZFSet.omega, ∃ Bk ∈ ran Bseq, ZFSet.pair k Bk ∈ Bseq ∧
        ∃ Uk ∈ ran Bk, ZFSet.pair p Uk ∈ Bk ∧ z ∈ Uk) → z ∈ U))
    (ZFSet.prod (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D))
  have hPowDM := TransitiveModel.powersetIn_mem hDMem
  have hBMem : B ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ U ∈ ρ 2, ρ 0 = ZFSet.pair p U ∧
          (∀ z ∈ U, ∃ k ∈ ρ 3, ∃ Bk ∈ ran (ρ 4), ZFSet.pair k Bk ∈ ρ 4 ∧
            ∃ Uk ∈ ran Bk, ZFSet.pair p Uk ∈ Bk ∧ z ∈ Uk) ∧
          (∀ z ∈ ρ 5, (∃ k ∈ ρ 3, ∃ Bk ∈ ran (ρ 4), ZFSet.pair k Bk ∈ ρ 4 ∧
            ∃ Uk ∈ ran Bk, ZFSet.pair p Uk ∈ Bk ∧ z ∈ Uk) → z ∈ U)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex_ran 8
            ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.bex_ran 0
              ((PureDelta0.pair_mem 5 0 1).and (PureDelta0.mem 3 0))))))).and
         (PureDelta0.ball 7 ((PureDelta0.bex 6 (PureDelta0.bex_ran 8
            ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.bex_ran 0
              ((PureDelta0.pair_mem 5 0 1).and (PureDelta0.mem 3 0)))))).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.prod D ZFSet.omega, TransitiveModel.powersetIn M D, ZFSet.omega, Bseq, D]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.prod_mem hDMem hW
        · exact hPowDM
        · exact hW
        · exact hBM
        · exact hDMem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hDMem hW) hPowDM)
  have hBFunc : ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D) B := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    have hpM := hT (TransitiveModel.prod_mem hDMem hW) hp
    let U := ZFSet.sep (fun z => ∃ k ∈ ZFSet.omega, ∃ Bk ∈ ran Bseq, ZFSet.pair k Bk ∈ Bseq ∧
        ∃ Uk ∈ ran Bk, ZFSet.pair p Uk ∈ Bk ∧ z ∈ Uk) D
    have hUM : U ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ k ∈ ρ 1, ∃ Bk ∈ ran (ρ 2), ZFSet.pair k Bk ∈ ρ 2 ∧
            ∃ Uk ∈ ran Bk, ZFSet.pair (ρ 3) Uk ∈ Bk ∧ ρ 0 ∈ Uk) :=
        PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 6 0 1).and (PureDelta0.mem 3 0)))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, Bseq, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        hDMem
    have hUPow : U ∈ TransitiveModel.powersetIn M D :=
      (TransitiveModel.mem_powersetIn hDMem).mpr ⟨hUM, ZFSet.sep_subset⟩
    refine ⟨U, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hUPow⟩,
      p, hp, U, hUPow, rfl, fun z hz => (ZFSet.mem_sep.mp hz).2,
      fun z hzD hEx => ZFSet.mem_sep.mpr ⟨hzD, hEx⟩⟩, fun U' hU' => ?_⟩
    obtain ⟨_, _, _, _, hU'Pow, hEq, hF, hB'⟩ := ZFSet.mem_sep.mp hU'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hU'Sub := ((TransitiveModel.mem_powersetIn hDMem).mp hU'Pow).2
    ext z; rw [ZFSet.mem_sep]
    exact ⟨fun hz => ⟨hU'Sub hz, hF z hz⟩, fun ⟨hzD, hEx⟩ => hB' z hzD hEx⟩
  refine ⟨B, hBMem, hBFunc, fun α hαD n hnW z => ?_⟩
  have hp := ZFSet.pair_mem_prod.mpr ⟨hαD, hnW⟩
  have hPairB := pair_apply_mem (isFunction_of_isFunc hBFunc) (dom_eq_of_isFunc hBFunc ▸ hp)
  obtain ⟨_, _, _, _, _, hEq, hF, hB'⟩ := ZFSet.mem_sep.mp hPairB
  obtain ⟨rfl, hUEq⟩ := ZFSet.pair_inj.mp hEq
  rw [← hUEq] at hF hB'
  constructor
  · intro hz
    obtain ⟨k, hkW, Bk, _, hkBk, Uk, _, hpUk, hzUk⟩ := hF z hz
    have hBkEq : Bk = apply Bseq k := (apply_eq_of_mem hBFn hkBk).symm
    subst hBkEq
    have hBaseK := hBase k hkW
    have hαDk : α ∈ apply Dseq k :=
      (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hBaseK.1.1 hpUk)).1).1
    have hUkEq : Uk = apply (apply Bseq k) (ZFSet.pair α n) :=
      (apply_eq_of_mem (isFunction_of_isFunc hBaseK.1) hpUk).symm
    exact ⟨k, hkW, hαDk, hUkEq ▸ hzUk⟩
  · rintro ⟨k, hkW, hαDk, hzUk⟩
    have hBaseK := hBase k hkW
    have hDkM := ((mem_cntSubsetsIn h2M).mp (hDCnt k hkW)).1
    have hPairBk := pair_apply_mem hBFn (hBdom ▸ hkW)
    have hpK := ZFSet.pair_mem_prod.mpr ⟨hαDk, hnW⟩
    have hpUk := pair_apply_mem (isFunction_of_isFunc hBaseK.1) (dom_eq_of_isFunc hBaseK.1 ▸ hpK)
    have hzDk : z ∈ apply Dseq k :=
      ((TransitiveModel.mem_powersetIn hDkM).mp
        (ZFSet.pair_mem_prod.mp (hBaseK.1.1 hpUk)).2).2 hzUk
    exact hB' z (hSubD k hkW hzDk) ⟨k, hkW, apply Bseq k, mem_ran.mpr ⟨k, hPairBk⟩, hPairBk,
      apply (apply Bseq k) (ZFSet.pair α n), mem_ran.mpr ⟨_, hpUk⟩, hpUk, hzUk⟩

/-- The union of a descending sequence of left-separated bases: given `D_k, B_k` (`k ∈ ω`) in `M`
with `IsLeftSepBase M E D_k B_k` and `LeftSepLe D_k B_k D_{k+1} B_{k+1}`, their union `(D, B)`
satisfies `IsLeftSepBase M E D B` and `LeftSepLe D_k B_k D B` for all `k ∈ ω`. -/
private lemma leftSep_union {E Dseq Bseq : ZFSet.{u}} (hDM : Dseq ∈ M) (hBM : Bseq ∈ M)
    (hDFn : IsFunction Dseq) (hDdom : dom Dseq = ZFSet.omega)
    (hBFn : IsFunction Bseq) (hBdom : dom Bseq = ZFSet.omega)
    (hDCnt : ∀ k ∈ ZFSet.omega, apply Dseq k ∈ cntSubsetsIn M (aleph2In M))
    (hBase : ∀ k ∈ ZFSet.omega, IsLeftSepBase M E (apply Dseq k) (apply Bseq k))
    (hStep : ∀ k ∈ ZFSet.omega,
      LeftSepLe (apply Dseq k) (apply Bseq k) (apply Dseq (zfSucc k)) (apply Bseq (zfSucc k))) :
    let D := ZFSet.sUnion (ran Dseq)
    D ∈ cntSubsetsIn M (aleph2In M) ∧ ∃ B ∈ M, IsLeftSepBase M E D B ∧
      ∀ k ∈ ZFSet.omega, LeftSepLe (apply Dseq k) (apply Bseq k) D B := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let D := ZFSet.sUnion (ran Dseq)
  have hDMem : D ∈ M := TransitiveModel.sUnion_mem (ran_mem hDM)
  have hDSub2 : D ⊆ aleph2In M := fun x hx => by
    obtain ⟨a, haRan, hxa⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨k, hka⟩ := mem_ran.mp haRan
    have hkW : k ∈ ZFSet.omega := hDdom ▸ mem_dom.mpr ⟨a, hka⟩
    have haEq : a = apply Dseq k := (apply_eq_of_mem hDFn hka).symm
    exact ((mem_cntSubsetsIn h2M).mp (hDCnt k hkW)).2.1 (haEq ▸ hxa)
  have hDCntU : IsCountableIn M D :=
    isCountableIn_sUnion_omega hDM hDFn hDdom fun k hk =>
      ((mem_cntSubsetsIn h2M).mp (hDCnt k hk)).2.2
  have hDCntIn : D ∈ cntSubsetsIn M (aleph2In M) :=
    (mem_cntSubsetsIn h2M).mpr ⟨hDMem, hDSub2, hDCntU⟩
  have hLeNat : ∀ j k : ℕ, j ≤ k →
      LeftSepLe (apply Dseq (zfNat j)) (apply Bseq (zfNat j))
        (apply Dseq (zfNat k)) (apply Bseq (zfNat k)) := by
    intro j k hjk
    induction hjk with
    | refl =>
      exact leftSepLe_refl (hBase _ (zfNat_mem_omega j))
        ((mem_cntSubsetsIn h2M).mp (hDCnt _ (zfNat_mem_omega j))).1
    | @step m _ ih => exact leftSepLe_trans (hStep (zfNat m) (zfNat_mem_omega m)) ih
  have hLeOrd : ∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, (j = k ∨ j ∈ k) →
      LeftSepLe (apply Dseq j) (apply Bseq j) (apply Dseq k) (apply Bseq k) := by
    intro j hj k hk hjk
    obtain ⟨nj, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨nk, rfl⟩ := mem_omega_iff.mp hk
    refine hLeNat nj nk ?_
    rcases hjk with hEq | hlt
    · exact (zfNat_injective hEq).le
    · have hLtNat : ∀ a b : ℕ, zfNat.{u} a ∈ zfNat.{u} b → a < b := by
        intro a b; induction b with
        | zero => intro h; exact (ZFSet.notMem_empty _ h).elim
        | succ b ih =>
          intro h
          rcases mem_zfSucc.mp h with heq | hmem
          · rw [zfNat_injective heq]; exact Nat.lt_succ_self b
          · exact Nat.lt_succ_of_lt (ih hmem)
      exact (hLtNat nj nk hlt).le
  have hSubD : ∀ k ∈ ZFSet.omega, apply Dseq k ⊆ D := fun k hk x hx =>
    ZFSet.mem_sUnion.mpr ⟨apply Dseq k, mem_ran.mpr ⟨k, pair_apply_mem hDFn (hDdom ▸ hk)⟩, hx⟩
  obtain ⟨B, hBMem, hBFunc, hMemB⟩ := leftSep_union_mk hDM hBM hDFn hDdom hBFn hBdom hDCnt hBase
  -- Helper: given `k1, k2 ∈ ω`, there is `m ∈ ω` with `k1 ≤ m` and `k2 ≤ m`!
  have hMaxW : ∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega,
      ∃ m ∈ ZFSet.omega, (j = m ∨ j ∈ m) ∧ (k = m ∨ k ∈ m) := by
    intro j hj k hk
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hj) (isOrdinal_omega.mem hk) with
      hlt | rfl | hgt
    · exact ⟨k, hk, Or.inr hlt, Or.inl rfl⟩
    · exact ⟨j, hj, Or.inl rfl, Or.inl rfl⟩
    · exact ⟨j, hj, Or.inl rfl, Or.inr hgt⟩
  -- Prove `LeftSepLe D_k B_k D B` for all `k ∈ ω` first (it makes `IsLeftSepBase` 1-liners)!
  have hLeAll : ∀ k ∈ ZFSet.omega, LeftSepLe (apply Dseq k) (apply Bseq k) D B := by
    intro k hkW
    refine ⟨hSubD k hkW, fun α hαk n hnW => ?_, fun α hαk n hnW β hβk m hmW hInc => ?_,
      fun α hαk n hnW β hβk m hmW hDisj => ?_⟩
    · ext z; rw [ZFSet.mem_inter, hMemB α (hSubD k hkW hαk) n hnW z]; constructor
      · rintro ⟨⟨j, hjW, hαj, hzj⟩, hzk⟩
        obtain ⟨r, hrW, hjr, hkr⟩ := hMaxW j hjW k hkW
        have hLe1 := hLeOrd j hjW r hrW hjr
        have hLe2 := hLeOrd k hkW r hrW hkr
        have hzr : z ∈ apply (apply Bseq r) (ZFSet.pair α n) := by
          have hT1 := hLe1.2.1 α hαj n hnW
          have : z ∈ apply (apply Bseq r) (ZFSet.pair α n) ∩ apply Dseq j := hT1.symm ▸ hzj
          exact (ZFSet.mem_inter.mp this).1
        rw [← hLe2.2.1 α hαk n hnW]
        exact ZFSet.mem_inter.mpr ⟨hzr, hzk⟩
      · intro hzk
        have hDkM := ((mem_cntSubsetsIn h2M).mp (hDCnt k hkW)).1
        have hzDk : z ∈ apply Dseq k := ((TransitiveModel.mem_powersetIn hDkM).mp
          (apply_mem_codomain (hBase k hkW).1 (ZFSet.pair_mem_prod.mpr ⟨hαk, hnW⟩))).2 hzk
        exact ⟨⟨k, hkW, hαk, hzk⟩, hzDk⟩
    · intro z hz
      obtain ⟨j, hjW, hβj, hzj⟩ := (hMemB β (hSubD k hkW hβk) m hmW z).mp hz
      obtain ⟨r, hrW, hjr, hkr⟩ := hMaxW j hjW k hkW
      have hLe1 := hLeOrd j hjW r hrW hjr
      have hLe2 := hLeOrd k hkW r hrW hkr
      have hzr : z ∈ apply (apply Bseq r) (ZFSet.pair β m) := by
        have : z ∈ apply (apply Bseq r) (ZFSet.pair β m) ∩ apply Dseq j :=
          (hLe1.2.1 β hβj m hmW).symm ▸ hzj
        exact (ZFSet.mem_inter.mp this).1
      exact (hMemB α (hSubD k hkW hαk) n hnW z).mpr
        ⟨r, hrW, hLe2.1 hαk, hLe2.2.2.1 α hαk n hnW β hβk m hmW hInc hzr⟩
    · ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      intro hzβ hzα
      obtain ⟨j1, hj1, hβj1, hzj1⟩ := (hMemB β (hSubD k hkW hβk) m hmW z).mp hzβ
      obtain ⟨j2, hj2, hαj2, hzj2⟩ := (hMemB α (hSubD k hkW hαk) n hnW z).mp hzα
      obtain ⟨r1, hr1, hj1r, hj2r⟩ := hMaxW j1 hj1 j2 hj2
      obtain ⟨r, hrW, hr1r, hkr⟩ := hMaxW r1 hr1 k hkW
      have hLe1 := leftSepLe_trans (hLeOrd r1 hr1 r hrW hr1r) (hLeOrd j1 hj1 r1 hr1 hj1r)
      have hLe2 := leftSepLe_trans (hLeOrd r1 hr1 r hrW hr1r) (hLeOrd j2 hj2 r1 hr1 hj2r)
      have hLeK := hLeOrd k hkW r hrW hkr
      have hz1 : z ∈ apply (apply Bseq r) (ZFSet.pair β m) :=
        (ZFSet.mem_inter.mp ((hLe1.2.1 β hβj1 m hmW).symm ▸ hzj1)).1
      have hz2 : z ∈ apply (apply Bseq r) (ZFSet.pair α n) :=
        (ZFSet.mem_inter.mp ((hLe2.2.1 α hαj2 n hnW).symm ▸ hzj2)).1
      exact ZFSet.notMem_empty z
        (hLeK.2.2.2 α hαk n hnW β hβk m hmW hDisj ▸ ZFSet.mem_inter.mpr ⟨hz1, hz2⟩)
  have hPickK : ∀ α ∈ D, ∃ k ∈ ZFSet.omega, α ∈ apply Dseq k := fun α hα => by
    obtain ⟨a, haRan, hαa⟩ := ZFSet.mem_sUnion.mp hα
    obtain ⟨k, hka⟩ := mem_ran.mp haRan
    exact ⟨k, hDdom ▸ mem_dom.mpr ⟨a, hka⟩, (apply_eq_of_mem hDFn hka).symm ▸ hαa⟩
  refine ⟨hDCntIn, B, hBMem, ⟨hBFunc, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, hLeAll⟩
  · intro α hα n hn
    obtain ⟨k, hkW, hαk⟩ := hPickK α hα
    exact (hMemB α hα n hn α).mpr ⟨k, hkW, hαk, (hBase k hkW).2.1 α hαk n hn⟩
  · intro α hα n hn β hβ
    obtain ⟨k, hkW, hαk, hβk⟩ := (hMemB α hα n hn β).mp hβ
    exact (hBase k hkW).2.2.1 α hαk n hn β hβk
  · intro α hα n hn
    obtain ⟨k, hkW, hαk⟩ := hPickK α hα
    obtain ⟨hSub, z, hz1, hz2⟩ := (hBase k hkW).2.2.2.1 α hαk n hn
    refine ⟨(hLeAll k hkW).2.2.1 α hαk n hn α hαk (zfSucc n) (zfSucc_mem_omega hn) hSub,
      z, (hMemB α hα n hn z).mpr ⟨k, hkW, hαk, hz1⟩, fun hzIn => ?_⟩
    have hDkM := ((mem_cntSubsetsIn h2M).mp (hDCnt k hkW)).1
    have hzDk : z ∈ apply Dseq k := ((TransitiveModel.mem_powersetIn hDkM).mp
      (apply_mem_codomain (hBase k hkW).1 (ZFSet.pair_mem_prod.mpr ⟨hαk, hn⟩))).2 hz1
    exact hz2 ((hLeAll k hkW).2.1 α hαk (zfSucc n) (zfSucc_mem_omega hn) ▸
      ZFSet.mem_inter.mpr ⟨hzIn, hzDk⟩)
  · intro α hα β hβ hne
    obtain ⟨k1, hk1, hα1⟩ := hPickK α hα
    obtain ⟨k2, hk2, hβ2⟩ := hPickK β hβ
    obtain ⟨k, hkW, h1k, h2k⟩ := hMaxW k1 hk1 k2 hk2
    have hαk := (hLeOrd k1 hk1 k hkW h1k).1 hα1
    have hβk := (hLeOrd k2 hk2 k hkW h2k).1 hβ2
    obtain ⟨n, hnW, hNot⟩ := (hBase k hkW).2.2.2.2.1 α hαk β hβk hne
    exact ⟨n, hnW, fun hIn =>
      hNot ((hLeAll k hkW).2.1 α hαk n hnW ▸ ZFSet.mem_inter.mpr ⟨hIn, hβk⟩)⟩
  · intro α hα n hn β hβU
    obtain ⟨k1, hk1, hα1, hβ1⟩ := (hMemB α hα n hn β).mp hβU
    obtain ⟨m, hmW, hSub⟩ := (hBase k1 hk1).2.2.2.2.2.1 α hα1 n hn β hβ1
    have hD1M := ((mem_cntSubsetsIn h2M).mp (hDCnt k1 hk1)).1
    have hβD1 : β ∈ apply Dseq k1 := ((TransitiveModel.mem_powersetIn hD1M).mp
      (apply_mem_codomain (hBase k1 hk1).1 (ZFSet.pair_mem_prod.mpr ⟨hα1, hn⟩))).2 hβ1
    exact ⟨m, hmW, (hLeAll k1 hk1).2.2.1 α hα1 n hn β hβD1 m hmW hSub⟩
  · intro α hα n hn β hβD hβNot
    obtain ⟨k1, hk1, hα1⟩ := hPickK α hα
    obtain ⟨k2, hk2, hβ2⟩ := hPickK β hβD
    obtain ⟨k, hkW, h1k, h2k⟩ := hMaxW k1 hk1 k2 hk2
    have hαk := (hLeOrd k1 hk1 k hkW h1k).1 hα1
    have hβk := (hLeOrd k2 hk2 k hkW h2k).1 hβ2
    have hNotK : β ∉ apply (apply Bseq k) (ZFSet.pair α n) :=
      fun h => hβNot ((hMemB α hα n hn β).mpr ⟨k, hkW, hαk, h⟩)
    obtain ⟨m, hmW, hDisj⟩ := (hBase k hkW).2.2.2.2.2.2.1 α hαk n hn β hβk hNotK
    exact ⟨m, hmW, (hLeAll k hkW).2.2.2 α hαk n hn β hβk m hmW hDisj⟩
  · intro α hα n hn β hβU hβE
    obtain ⟨k, hkW, hαk, hβk⟩ := (hMemB α hα n hn β).mp hβU
    exact (hBase k hkW).2.2.2.2.2.2.2 α hαk n hn β hβk hβE

/-- The poset `leftSepBasePoset M` is countably closed. -/
theorem leftSepBasePoset_countablyClosed : IsCountablyClosedIn M (leftSepBasePoset M) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem aleph2In_mem
  have hBM : leftSepBaseSpace M ∈ M := leftSepBaseSpace_mem
  intro f hfFuns hDesc
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW (leftSepBasePoset M).P_mem).mp hfFuns
  -- Extract the 3 coordinate `ω`-sequences `Dseq, B1seq, B2seq ∈ M`!
  let Dseq := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega, ∃ D ∈ cntSubsetsIn M (aleph2In M),
      pr = ZFSet.pair k D ∧ ∃ B1 ∈ leftSepBaseSpace M, ∃ B2 ∈ leftSepBaseSpace M,
        ZFSet.pair k (ZFSet.pair D (ZFSet.pair B1 B2)) ∈ f)
    (ZFSet.prod ZFSet.omega (cntSubsetsIn M (aleph2In M)))
  let B1seq := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega, ∃ B1 ∈ leftSepBaseSpace M,
      pr = ZFSet.pair k B1 ∧ ∃ D ∈ cntSubsetsIn M (aleph2In M), ∃ B2 ∈ leftSepBaseSpace M,
        ZFSet.pair k (ZFSet.pair D (ZFSet.pair B1 B2)) ∈ f)
    (ZFSet.prod ZFSet.omega (leftSepBaseSpace M))
  let B2seq := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega, ∃ B2 ∈ leftSepBaseSpace M,
      pr = ZFSet.pair k B2 ∧ ∃ D ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M,
        ZFSet.pair k (ZFSet.pair D (ZFSet.pair B1 B2)) ∈ f)
    (ZFSet.prod ZFSet.omega (leftSepBaseSpace M))
  have hQuad : DefinablePred M
      (fun ρ => ZFSet.pair (ρ 0) (ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) ∈ f) :=
    (DefinablePred.ex (DefinablePred.ex (((Delta0Pred.isPair hT hNe 4 5 0).and
      ((Delta0Pred.isPair hT hNe 3 0 1).and
        (Delta0Pred.pair_mem_const hT hNe hfM 2 1))).toDefinable))).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr1, _, pr2, _, h1, h2, h3⟩ => by rw [← h1, ← h2]; exact h3,
        fun h => ⟨ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3)),
          TransitiveModel.pair_mem (hρ 1) (TransitiveModel.pair_mem (hρ 2) (hρ 3)),
          ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, rfl, h⟩⟩
  have hDM : Dseq ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hT hW (DefinablePred.bex_const hT hCM
      ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hBM (DefinablePred.bex_const hT hBM
          (hQuad.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hW hCM)
  have hB1M : B1seq ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hT hW (DefinablePred.bex_const hT hBM
      ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
          (hQuad.reindex (fun | 0 => 3 | 1 => 1 | 2 => 2 | 3 => 0 | n => n))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hW hBM)
  have hB2M : B2seq ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hT hW (DefinablePred.bex_const hT hBM
      ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
          (hQuad.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | 3 => 2 | n => n))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hW hBM)
  have hUnpack : ∀ k ∈ ZFSet.omega, ∃ D B1 B2,
      apply f k = ZFSet.pair D (ZFSet.pair B1 B2) ∧ IsLeftSepBaseCond M D B1 B2 := fun k hk =>
    mem_leftSepBasePoset_P.mp (apply_mem_codomain hfFunc hk)
  have hDFunc : ZFSet.IsFunc ZFSet.omega (cntSubsetsIn M (aleph2In M)) Dseq := by
    refine ⟨ZFSet.sep_subset, fun k hk => ?_⟩
    obtain ⟨D, B1, B2, hEq, hC⟩ := hUnpack k hk
    have hMem : ZFSet.pair k (ZFSet.pair D (ZFSet.pair B1 B2)) ∈ f :=
      hEq ▸ pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hk)
    refine ⟨D, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hC.1⟩, k, hk, D, hC.1, rfl,
      B1, mem_leftSepBaseSpace_of_isLeftSepBase hC.1 hC.2.1 hC.2.2.2.1,
      B2, mem_leftSepBaseSpace_of_isLeftSepBase hC.1 hC.2.2.1 hC.2.2.2.2, hMem⟩, fun D' hD' => ?_⟩
    obtain ⟨_, _, _, _, _, hE', B1', _, B2', _, hM'⟩ := ZFSet.mem_sep.mp hD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE'
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hfFunc).2 k _ _ hM' hMem)).1
  have hB1Func : ZFSet.IsFunc ZFSet.omega (leftSepBaseSpace M) B1seq := by
    refine ⟨ZFSet.sep_subset, fun k hk => ?_⟩
    obtain ⟨D, B1, B2, hEq, hC⟩ := hUnpack k hk
    have hMem : ZFSet.pair k (ZFSet.pair D (ZFSet.pair B1 B2)) ∈ f :=
      hEq ▸ pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hk)
    have hB1In := mem_leftSepBaseSpace_of_isLeftSepBase hC.1 hC.2.1 hC.2.2.2.1
    refine ⟨B1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hB1In⟩, k, hk, B1, hB1In, rfl,
      D, hC.1, B2, mem_leftSepBaseSpace_of_isLeftSepBase hC.1 hC.2.2.1 hC.2.2.2.2, hMem⟩,
      fun B1' hB1' => ?_⟩
    obtain ⟨_, _, _, _, _, hE', D', _, B2', _, hM'⟩ := ZFSet.mem_sep.mp hB1'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE'
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp
      ((isFunction_of_isFunc hfFunc).2 k _ _ hM' hMem)).2).1
  have hB2Func : ZFSet.IsFunc ZFSet.omega (leftSepBaseSpace M) B2seq := by
    refine ⟨ZFSet.sep_subset, fun k hk => ?_⟩
    obtain ⟨D, B1, B2, hEq, hC⟩ := hUnpack k hk
    have hMem : ZFSet.pair k (ZFSet.pair D (ZFSet.pair B1 B2)) ∈ f :=
      hEq ▸ pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hk)
    have hB2In := mem_leftSepBaseSpace_of_isLeftSepBase hC.1 hC.2.2.1 hC.2.2.2.2
    refine ⟨B2, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hB2In⟩, k, hk, B2, hB2In, rfl,
      D, hC.1, B1, mem_leftSepBaseSpace_of_isLeftSepBase hC.1 hC.2.1 hC.2.2.2.1, hMem⟩,
      fun B2' hB2' => ?_⟩
    obtain ⟨_, _, _, _, _, hE', D', _, B1', _, hM'⟩ := ZFSet.mem_sep.mp hB2'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE'
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp
      ((isFunction_of_isFunc hfFunc).2 k _ _ hM' hMem)).2).2
  have hAppEq : ∀ k ∈ ZFSet.omega,
      apply f k = ZFSet.pair (apply Dseq k) (ZFSet.pair (apply B1seq k) (apply B2seq k)) ∧
      IsLeftSepBaseCond M (apply Dseq k) (apply B1seq k) (apply B2seq k) := by
    intro k hk
    obtain ⟨D, B1, B2, hEq, hC⟩ := hUnpack k hk
    have hMem : ZFSet.pair k (ZFSet.pair D (ZFSet.pair B1 B2)) ∈ f :=
      hEq ▸ pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hk)
    have hB1In := mem_leftSepBaseSpace_of_isLeftSepBase hC.1 hC.2.1 hC.2.2.2.1
    have hB2In := mem_leftSepBaseSpace_of_isLeftSepBase hC.1 hC.2.2.1 hC.2.2.2.2
    have hDApp : apply Dseq k = D := apply_eq_of_mem (isFunction_of_isFunc hDFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hC.1⟩, k, hk, D, hC.1, rfl,
        B1, hB1In, B2, hB2In, hMem⟩)
    have hB1App : apply B1seq k = B1 := apply_eq_of_mem (isFunction_of_isFunc hB1Func)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hB1In⟩, k, hk, B1, hB1In, rfl,
        D, hC.1, B2, hB2In, hMem⟩)
    have hB2App : apply B2seq k = B2 := apply_eq_of_mem (isFunction_of_isFunc hB2Func)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hB2In⟩, k, hk, B2, hB2In, rfl,
        D, hC.1, B1, hB1In, hMem⟩)
    rw [hDApp, hB1App, hB2App]; exact ⟨hEq, hC⟩
  have hStepLe : ∀ k ∈ ZFSet.omega,
      LeftSepLe (apply Dseq k) (apply B1seq k) (apply Dseq (zfSucc k)) (apply B1seq (zfSucc k)) ∧
      LeftSepLe (apply Dseq k) (apply B2seq k) (apply Dseq (zfSucc k)) (apply B2seq (zfSucc k)) :=
        by
    intro k hk
    have hD := hDesc k hk
    change (leftSepBasePoset M).Le (apply f (zfSucc k)) (apply f k) at hD
    rw [(hAppEq (zfSucc k) (zfSucc_mem_omega hk)).1, (hAppEq k hk).1, le_leftSepBasePoset_iff] at hD
    exact ⟨hD.2.2.1, hD.2.2.2⟩
  obtain ⟨hDCntU, B1, hB1Mem, hB1Base, hB1Le⟩ := leftSep_union hDM hB1M
    (isFunction_of_isFunc hDFunc) (dom_eq_of_isFunc hDFunc)
    (isFunction_of_isFunc hB1Func) (dom_eq_of_isFunc hB1Func)
    (fun k hk => (hAppEq k hk).2.1) (fun k hk => (hAppEq k hk).2.2.2.2.1)
    (fun k hk => (hStepLe k hk).1)
  obtain ⟨_, B2, hB2Mem, hB2Base, hB2Le⟩ := leftSep_union hDM hB2M
    (isFunction_of_isFunc hDFunc) (dom_eq_of_isFunc hDFunc)
    (isFunction_of_isFunc hB2Func) (dom_eq_of_isFunc hB2Func)
    (fun k hk => (hAppEq k hk).2.1) (fun k hk => (hAppEq k hk).2.2.2.2.2)
    (fun k hk => (hStepLe k hk).2)
  have hCondU : IsLeftSepBaseCond M (ZFSet.sUnion (ran Dseq)) B1 B2 :=
    ⟨hDCntU, hB1Mem, hB2Mem, hB1Base, hB2Base⟩
  refine ⟨ZFSet.pair (ZFSet.sUnion (ran Dseq)) (ZFSet.pair B1 B2),
    mem_leftSepBasePoset_P.mpr ⟨_, _, _, rfl, hCondU⟩, fun k hk => ?_⟩
  rw [(hAppEq k hk).1, le_leftSepBasePoset_iff]
  exact ⟨(hAppEq k hk).2, hCondU, hB1Le k hk, hB2Le k hk⟩

end

end TopologyByExample.Forcing
