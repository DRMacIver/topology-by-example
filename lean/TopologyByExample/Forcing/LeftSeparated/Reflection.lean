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
public import TopologyByExample.Forcing.LeftSeparated.Amalgamation
public import TopologyByExample.Forcing.LeftSeparated.CodeDefinable
public import TopologyByExample.Forcing.LeftSeparated.Codes
public import TopologyByExample.Forcing.LeftSeparated.Isomorphism
public import TopologyByExample.Forcing.LeftSeparated.Limits
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# Reflecting conditions below an ordinal

Under GCH there are at most `ℵ₁` codes over each ordinal below `ω₂`. So for each definable property
there is an ordinal `γ < ω₂` such that every condition with the property and with a chosen point not
below `γ` has an isomorphic copy with the same property whose domain is contained in `γ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Union of `≤ ℵ₁`-many countable subsets of `ω₂^M` injects into `ω₁^M`. -/
private lemma hasInjectionIn_sUnion_cnt_of_reps {RepsIdx F : ZFSet.{u}}
    (hRepsM : RepsIdx ∈ M) (hFM : F ∈ M)
    (hFFunc : ZFSet.IsFunc RepsIdx (cntSubsetsIn M (aleph2In M)) F)
    (hRepsInj1 : HasInjectionIn M RepsIdx (aleph1In M)) :
    HasInjectionIn M (ZFSet.sUnion (ran F)) (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  have h1ProdW : HasInjectionIn M (ZFSet.prod (aleph1In M) ZFSet.omega) (aleph1In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem h1M hW) (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map h1M hW h1M h1M (hasInjectionIn_refl h1M)
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  obtain ⟨ι, hιM, hιInj⟩ := hRepsInj1
  have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (aleph2In M) :=
    (mem_cntSubsetsIn h2M).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim, isCountableIn_empty⟩
  let F1 := ZFSet.sep (fun pr =>
      (∃ ξ ∈ RepsIdx, ∃ ζ ∈ aleph1In M, ZFSet.pair ξ ζ ∈ ι ∧
        ∃ D ∈ cntSubsetsIn M (aleph2In M), ZFSet.pair ξ D ∈ F ∧ pr = ZFSet.pair ζ D) ∨
      (∃ ζ ∈ aleph1In M, (∀ ξ ∈ RepsIdx, ZFSet.pair ξ ζ ∉ ι) ∧ pr = ZFSet.pair ζ ∅))
    (ZFSet.prod (aleph1In M) (cntSubsetsIn M (aleph2In M)))
  have hF1M : F1 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ ξ ∈ ρ 1, ∃ ζ ∈ ρ 2, ZFSet.pair ξ ζ ∈ ρ 3 ∧
          ∃ D ∈ ρ 4, ZFSet.pair ξ D ∈ ρ 5 ∧ ρ 0 = ZFSet.pair ζ D) ∨
        (∃ ζ ∈ ρ 2, (∀ ξ ∈ ρ 1, ZFSet.pair ξ ζ ∉ ρ 3) ∧ ρ 0 = ZFSet.pair ζ (ρ 6))) :=
      (PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
        (PureDelta0.bex 6 ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.isPair 1 0 3)))))).or
      (PureDelta0.bex 2 ((PureDelta0.ball 2 (PureDelta0.pair_mem 0 1 5).not).and
        (PureDelta0.isPair 0 7 1)))
    have hD1 := hRaw.toDefinable1 (M := M)
      [RepsIdx, aleph1In M, ι, cntSubsetsIn M (aleph2In M), F, (∅ : ZFSet.{u})]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hRepsM
        · exact h1M
        · exact hιM
        · exact hCM
        · exact hFM
        · exact TransitiveModel.empty_mem M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M hCM)
  have hF1Func : ZFSet.IsFunc (aleph1In M) (cntSubsetsIn M (aleph2In M)) F1 :=
    ⟨ZFSet.sep_subset, fun ζ hζ => by
      by_cases hHit : ∃ ξ ∈ RepsIdx, ZFSet.pair ξ ζ ∈ ι
      · obtain ⟨ξ, hξR, hξι⟩ := hHit
        have hP := pair_apply_mem (isFunction_of_isFunc hFFunc) (dom_eq_of_isFunc hFFunc ▸ hξR)
        have hDC := apply_mem_codomain hFFunc hξR
        refine ⟨apply F ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hζ, hDC⟩,
          Or.inl ⟨ξ, hξR, ζ, hζ, hξι, _, hDC, hP, rfl⟩⟩, fun D' hD' => ?_⟩
        obtain ⟨_, ⟨ξ', hξ', _, _, hξ'ι, _, _, hP', hE⟩ | ⟨_, _, hNo, hE⟩⟩ := ZFSet.mem_sep.mp hD'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
          have hξEq := hιInj.2 ξ' hξ' ξ hξR ζ hζ hξ'ι hξι
          exact (isFunction_of_isFunc hFFunc).2 ξ D' _ (hξEq ▸ hP') hP
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hE; exact (hNo ξ hξR hξι).elim
      · push Not at hHit
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hζ, h0Cnt⟩,
          Or.inr ⟨ζ, hζ, hHit, rfl⟩⟩, fun D' hD' => ?_⟩
        obtain ⟨_, ⟨ξ', hξ', _, _, hξ'ι, _, _, _, hE⟩ | ⟨_, _, _, hE⟩⟩ := ZFSet.mem_sep.mp hD'
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hE; exact (hHit ξ' hξ' hξ'ι).elim
        · exact (ZFSet.pair_inj.mp hE).2⟩
  have hU0Eq : ZFSet.sUnion (ran F) = ZFSet.sUnion (ran F1) := by
    ext z; simp only [ZFSet.mem_sUnion, mem_ran]; constructor
    · rintro ⟨D, ⟨ξ, hξD⟩, hzD⟩
      have hξR := (ZFSet.pair_mem_prod.mp (hFFunc.1 hξD)).1
      have hDC := (ZFSet.pair_mem_prod.mp (hFFunc.1 hξD)).2
      have hζ1 := apply_mem_codomain hιInj.1 hξR
      have hιP := pair_apply_mem (isFunction_of_isFunc hιInj.1) (dom_eq_of_isFunc hιInj.1 ▸ hξR)
      exact ⟨D, ⟨apply ι ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hζ1, hDC⟩,
        Or.inl ⟨ξ, hξR, _, hζ1, hιP, D, hDC, hξD, rfl⟩⟩⟩, hzD⟩
    · rintro ⟨D, ⟨ζ, hζD⟩, hzD⟩
      obtain ⟨_, ⟨ξ, _, _, _, _, _, _, hξD, hE⟩ | ⟨_, _, _, hE⟩⟩ := ZFSet.mem_sep.mp hζD
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hE; exact ⟨D, ⟨ξ, hξD⟩, hzD⟩
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hE; exact (ZFSet.notMem_empty z hzD).elim
  have hAllCnt : ∀ ζ ∈ aleph1In M, IsCountableIn M (apply F1 ζ) := fun ζ hζ =>
    ((mem_cntSubsetsIn h2M).mp (apply_mem_codomain hF1Func hζ)).2.2
  rw [hU0Eq]
  exact hasInjectionIn_sUnion_of_indexed_countable h1M h1ProdW hF1M
    (isFunction_of_isFunc hF1Func) (dom_eq_of_isFunc hF1Func) hAllCnt

/-- Maps `ξ ∈ RepsIdx` to its canonical code, establishing `HasInjectionIn M RepsIdx (aleph1In M)`
under `GCHIn M`. -/
private lemma reps_hasInjectionIn_aleph1 (hGCH : GCHIn M) {d S θS W RepsIdx : ZFSet.{u}}
    (hd2 : d ∈ aleph2In M) (hSM : S ∈ M) (hθSOrd : ZFSet.IsOrdinal θS) (hWM : W ∈ M)
    (hRepsM : RepsIdx ∈ M) (hWFunc : ZFSet.IsFunc θS S W)
    (hUnpackS : ∀ x ∈ S, ∃ q β n, x = ZFSet.pair q (ZFSet.pair β n) ∧
      q ∈ (leftSepBasePoset M).P ∧ β ∈ aleph2In M ∧ n ∈ ZFSet.omega ∧
      ∃ Dq B1 B2, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d)
    (hRepsSub : ∀ ξ ∈ RepsIdx, ξ ∈ θS)
    (hRepsMin : ∀ ξ ∈ RepsIdx, ∀ ξ' ∈ ξ, ∀ x' ∈ S, ZFSet.pair ξ' x' ∈ W →
      ∀ x ∈ S, ZFSet.pair ξ x ∈ W →
      ∀ q' ∈ (leftSepBasePoset M).P, ∀ β' ∈ aleph2In M, ∀ n' ∈ ZFSet.omega,
        x' = ZFSet.pair q' (ZFSet.pair β' n') →
      ∀ q ∈ (leftSepBasePoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega,
        x = ZFSet.pair q (ZFSet.pair β n) →
      ¬ (n' = n ∧ LeftSepBaseIsomOver M d q' β' q β)) :
    HasInjectionIn M RepsIdx (aleph1In M) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPM : (leftSepBasePoset M).P ∈ M := (leftSepBasePoset M).P_mem
  have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  obtain ⟨hCSM', hCSInj⟩ := leftSepBaseCodeSpace_mem_and_size hGCH hd2
  have hCodeDef := definable_leftSepBaseHasCode hd2
  let codeMap := ZFSet.sep (fun pr => ∃ ξ ∈ RepsIdx, ∃ c ∈ leftSepBaseCodeSpace M d,
      pr = ZFSet.pair ξ c ∧ ∃ x ∈ S, ZFSet.pair ξ x ∈ W ∧
      ∃ p ∈ (leftSepBasePoset M).P, ∃ α ∈ aleph2In M, ∃ n ∈ ZFSet.omega,
        x = ZFSet.pair p (ZFSet.pair α n) ∧ LeftSepBaseHasCode M d p α n c)
    (ZFSet.prod RepsIdx (leftSepBaseCodeSpace M d))
  have hCodeMapM : codeMap ∈ M := by
    have hD := DefinablePred.bex_const hT hRepsM (DefinablePred.bex_const hT hCSM'
      ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hSM ((Delta0Pred.pair_mem_const hT hNe hWM 2 0).toDefinable.and
          (DefinablePred.bex_const hT hPM (DefinablePred.bex_const hT h2M
            (DefinablePred.bex_const hT hW
              ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
               (hCodeDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | 3 => 4 | n => n))))))))))
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem hRepsM hCSM')
  have hCodeInj : IsInjection RepsIdx (leftSepBaseCodeSpace M d) codeMap := by
    refine ⟨⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩, fun ξ1 hξ1 ξ2 hξ2 c _ h1 h2 => ?_⟩
    · have hξθ : ξ ∈ θS := hRepsSub ξ hξ
      have hP := pair_apply_mem (isFunction_of_isFunc hWFunc) (dom_eq_of_isFunc hWFunc ▸ hξθ)
      have hxS := apply_mem_codomain hWFunc hξθ
      obtain ⟨p, α, n, hxEq, hpP, hα2, hnW, D, B1, B2, hpEq, hαD, hαNd⟩ := hUnpackS _ hxS
      have hCond : IsLeftSepBaseCond M D B1 B2 := by
        obtain ⟨D', B1', B2', hE', hC'⟩ := mem_leftSepBasePoset_P.mp hpP
        obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans hE')
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2; exact hC'
      obtain ⟨c, hcIn, hcCode⟩ := exists_leftSepBase_code hd2 hCond hαD hαNd hnW
      rw [← hpEq] at hcCode
      refine ⟨c, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hcIn⟩, ξ, hξ, c, hcIn, rfl,
        apply W ξ, hxS, hP, p, hpP, α, hα2, n, hnW, hxEq, hcCode⟩, fun c' hc' => ?_⟩
      obtain ⟨_, _, _, _, _, hE, x', _, hP', p', _, α', _, n', _, hx'Eq, hc'Code⟩ :=
        ZFSet.mem_sep.mp hc'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
      have hxEq' : x' = apply W ξ := (isFunction_of_isFunc hWFunc).2 ξ x' _ hP' hP
      have hTri := hx'Eq.symm.trans (hxEq'.trans hxEq)
      obtain ⟨rfl, hTri2⟩ := ZFSet.pair_inj.mp hTri
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hTri2
      exact leftSepBaseHasCode_unique hc'Code hcCode
    · obtain ⟨_, _, _, c1, _, hE1, x1, hx1S, hP1, p1, hp1, α1, hα1, n1, hn1, hx1E, hC1⟩ :=
        ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, c2, _, hE2, x2, hx2S, hP2, p2, hp2, α2, hα2, n2, hn2, hx2E, hC2⟩ :=
        ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨rfl, hCE⟩ := ZFSet.pair_inj.mp hE2
      rw [← hCE] at hC2
      obtain ⟨hnEq, hIso⟩ := leftSepBaseIsomOver_of_same_code hC1 hC2
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθSOrd.mem (hRepsSub ξ1 hξ1))
          (hθSOrd.mem (hRepsSub ξ2 hξ2)) with hlt | hEq | hgt
      · exact (hRepsMin ξ2 hξ2 ξ1 hlt x1 hx1S hP1 x2 hx2S hP2
          p1 hp1 α1 hα1 n1 hn1 hx1E p2 hp2 α2 hα2 n2 hn2 hx2E ⟨hnEq, hIso⟩).elim
      · exact hEq
      · exact (hRepsMin ξ1 hξ1 ξ2 hgt x2 hx2S hP2 x1 hx1S hP1
          p2 hp2 α2 hα2 n2 hn2 hx2E p1 hp1 α1 hα1 n1 hn1 hx1E
          ⟨hnEq.symm, leftSepBaseIsomOver_symm hIso⟩).elim
  exact hasInjectionIn_trans hRepsM hCSM' h1M ⟨codeMap, hCodeMapM, hCodeInj⟩ hCSInj

/-- One step of the reflection, under `GCHIn M`: given `Definable3 M Pred` and `d ∈ ω₂^M`, there
exists `y ∈ ω₂^M` with `d ∈ y` such that every `(q, β, n)` with `q ∈ P`, `β ∈ Dom(q) \ d`, `n ∈ ω`,
`Pred q β n` is `LeftSepBaseIsomOver M d`-isomorphic to some `(p, α, n)` with `Pred p α n` and
`Dom(p) ⊆ y`. -/
private lemma exists_leftSepBase_reps_bound (hGCH : GCHIn M)
    {Pred : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hPred : Definable3 M Pred)
    {d : ZFSet.{u}} (hd2 : d ∈ aleph2In M) :
    ∃ y ∈ aleph2In M, d ∈ y ∧
      ∀ q ∈ (leftSepBasePoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega, Pred q β n →
        (∃ Dq B1 B2, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) →
        ∃ p ∈ (leftSepBasePoset M).P, ∃ α ∈ aleph2In M, Pred p α n ∧
          (∃ Dp B1 B2, p = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ Dp ⊆ y) ∧
          LeftSepBaseIsomOver M d p α q β := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hdM : d ∈ M := hT h2M hd2
  have hPM : (leftSepBasePoset M).P ∈ M := (leftSepBasePoset M).P_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  have hBM : leftSepBaseSpace M ∈ M := leftSepBaseSpace_mem
  -- 1. Form the set `S ∈ M` of all valid triples `(q, (β, n))`.
  let Amb := ZFSet.prod (leftSepBasePoset M).P (ZFSet.prod (aleph2In M) ZFSet.omega)
  have hAmbM : Amb ∈ M := TransitiveModel.prod_mem hPM (TransitiveModel.prod_mem h2M hW)
  let S := ZFSet.sep (fun x => ∃ q ∈ (leftSepBasePoset M).P, ∃ β ∈ aleph2In M, ∃ n ∈ ZFSet.omega,
      x = ZFSet.pair q (ZFSet.pair β n) ∧ Pred q β n ∧
      ∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M, ∃ B2 ∈ leftSepBaseSpace M,
        q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) Amb
  have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  have hSM : S ∈ M := by
    have hD := DefinablePred.bex_const hT hPM (DefinablePred.bex_const hT h2M
      (DefinablePred.bex_const hT hW
        ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
        ((hPred.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
        (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
          (DefinablePred.bex_const hT hBM
            ((hTriple.reindex (fun | 0 => 5 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
            (((PureDelta0.mem 4 2).toDefinablePred (M := M)).and
             (Delta0Pred.mem_const hdM 4).not.toDefinable)))))))))
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]) hAmbM
  -- 2. Well-order `S` via `TransitiveModel.choice hSM` → surjection `W : θS ↠ S`.
  obtain ⟨θS, hθSM, hθSOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hSM
  have hUnpackS : ∀ x ∈ S, ∃ q β n, x = ZFSet.pair q (ZFSet.pair β n) ∧
      q ∈ (leftSepBasePoset M).P ∧ β ∈ aleph2In M ∧ n ∈ ZFSet.omega ∧ Pred q β n ∧
      ∃ Dq B1 B2, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d := by
    intro x hx
    obtain ⟨_, q, hq, β, hβ, n, hn, rfl, hPr, Dq, _, B1, _, B2, _, hqE, hβD, hβNd⟩ :=
      ZFSet.mem_sep.mp hx
    exact ⟨q, β, n, rfl, hq, hβ, hn, hPr, Dq, B1, B2, hqE, hβD, hβNd⟩
  -- 3. Define `RepsIdx := { ξ ∈ θS | ∀ ξ' ∈ ξ, ¬ SameIso (W ξ') (W ξ) }`.
  have hIsoDef := definable_leftSepBaseIsomOver (M := M)
  let RepsIdx := ZFSet.sep (fun ξ => ∀ ξ' ∈ ξ, ∀ x' ∈ S, ZFSet.pair ξ' x' ∈ W →
      ∀ x ∈ S, ZFSet.pair ξ x ∈ W →
      ∀ q' ∈ (leftSepBasePoset M).P, ∀ β' ∈ aleph2In M, ∀ n' ∈ ZFSet.omega,
        x' = ZFSet.pair q' (ZFSet.pair β' n') →
      ∀ q ∈ (leftSepBasePoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega,
        x = ZFSet.pair q (ZFSet.pair β n) →
      ¬ (n' = n ∧ LeftSepBaseIsomOver M d q' β' q β)) θS
  have hRepsM : RepsIdx ∈ M := by
    -- Inside 9 binders `ξ'(8), x'(7), x(6), q'(5), β'(4), n'(3), q(2), β(1), n(0)` over `ξ(9)`:
    have hNeg := (((PureDelta0.eq 3 0).toDefinablePred (M := M)).and
      ((hIsoDef.reindex (fun | 0 => 0 | 1 => 6 | 2 => 5 | 3 => 3 | 4 => 2 | n => n)).spec hdM)).not
    have hInner := DefinablePred.all (((PureDelta0.mem 0 1).toDefinablePred (M := M)).imp
      (DefinablePred.ball_const hT hSM
        ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).toDefinable.imp
          (DefinablePred.ball_const hT hSM
            ((Delta0Pred.pair_mem_const hT hNe hWM 3 0).toDefinable.imp
              (DefinablePred.ball_const hT hPM (DefinablePred.ball_const hT h2M
                (DefinablePred.ball_const hT hW
                  ((hTriple.reindex (fun | 0 => 4 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).imp
                    (DefinablePred.ball_const hT hPM (DefinablePred.ball_const hT h2M
                      (DefinablePred.ball_const hT hW
                        ((hTriple.reindex (fun | 0 => 6 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).imp
                          hNeg)))))))))))))
    refine TransitiveModel.sep_mem_of_definable (hInner.of_iff fun ρ hρ => ?_) hθSM
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact forall_congr' fun ξ' => ⟨fun h hMem => h (hT (hρ 0) hMem) hMem, fun h _ hMem => h hMem⟩
  have hRepsInj1 : HasInjectionIn M RepsIdx (aleph1In M) :=
    reps_hasInjectionIn_aleph1 hGCH hd2 hSM hθSOrd hWM hRepsM hWFunc
      (fun x hx => by
        obtain ⟨q, β, n, h1, h2, h3, h4, _, h6⟩ := hUnpackS x hx
        exact ⟨q, β, n, h1, h2, h3, h4, h6⟩)
      (fun _ h => (ZFSet.mem_sep.mp h).1) (fun _ h => (ZFSet.mem_sep.mp h).2)
  -- 5. Bound `U := {d} ∪ ⋃_{ξ ∈ RepsIdx} Dom(W ξ)` below some `y ∈ ω₂^M`.
  -- Map `ξ ∈ RepsIdx` to `Dom(W ξ)` (`F : RepsIdx → cntSubsetsIn M ω₂^M`):
  let F := ZFSet.sep (fun pr => ∃ ξ ∈ RepsIdx, ∃ D ∈ cntSubsetsIn M (aleph2In M),
      pr = ZFSet.pair ξ D ∧ ∃ x ∈ S, ZFSet.pair ξ x ∈ W ∧
      ∃ p ∈ (leftSepBasePoset M).P, ∃ α ∈ aleph2In M, ∃ n ∈ ZFSet.omega,
        x = ZFSet.pair p (ZFSet.pair α n) ∧
        ∃ B1 ∈ leftSepBaseSpace M, ∃ B2 ∈ leftSepBaseSpace M,
          p = ZFSet.pair D (ZFSet.pair B1 B2))
    (ZFSet.prod RepsIdx (cntSubsetsIn M (aleph2In M)))
  have hFM : F ∈ M := by
    have hD := DefinablePred.bex_const hT hRepsM (DefinablePred.bex_const hT hCM
      ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hSM ((Delta0Pred.pair_mem_const hT hNe hWM 2 0).toDefinable.and
          (DefinablePred.bex_const hT hPM (DefinablePred.bex_const hT h2M
            (DefinablePred.bex_const hT hW
              ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
                (DefinablePred.bex_const hT hBM (DefinablePred.bex_const hT hBM
                  (hTriple.reindex (fun | 0 => 4 | 1 => 6 | 2 => 1 | 3 => 0 | n => n))))))))))))
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem hRepsM hCM)
  have hFFunc : ZFSet.IsFunc RepsIdx (cntSubsetsIn M (aleph2In M)) F :=
    ⟨ZFSet.sep_subset, fun ξ hξ => by
    have hξθ := (ZFSet.mem_sep.mp hξ).1
    have hP := pair_apply_mem (isFunction_of_isFunc hWFunc) (dom_eq_of_isFunc hWFunc ▸ hξθ)
    have hxS := apply_mem_codomain hWFunc hξθ
    obtain ⟨p, α, n, hxEq, hpP, hα2, hnW, _, D, B1, B2, hpEq, _, _⟩ := hUnpackS _ hxS
    obtain ⟨D', B1', B2', hE', hC'⟩ := mem_leftSepBasePoset_P.mp hpP
    obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans hE')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    refine ⟨D, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hC'.1⟩, ξ, hξ, D, hC'.1, rfl,
      _, hxS, hP, p, hpP, α, hα2, n, hnW, hxEq,
      B1, mem_leftSepBaseSpace_of_isLeftSepBase hC'.1 hC'.2.1 hC'.2.2.2.1,
      B2, mem_leftSepBaseSpace_of_isLeftSepBase hC'.1 hC'.2.2.1 hC'.2.2.2.2, hpEq⟩, fun D2 hD2 =>
        ?_⟩
    obtain ⟨_, _, _, _, _, hE, x', _, hP', p', _, α', _, n', _, hx'E, B1', _, B2', _, hp'E⟩ :=
      ZFSet.mem_sep.mp hD2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    have hxEq' : x' = apply W ξ := (isFunction_of_isFunc hWFunc).2 ξ x' _ hP' hP
    have hpEq' : p' = p := (ZFSet.pair_inj.mp (hx'E.symm.trans (hxEq'.trans hxEq))).1
    exact (ZFSet.pair_inj.mp (hp'E.symm.trans (hpEq' ▸ hpEq))).1⟩
  let U0 := ZFSet.sUnion (ran F)
  have hU0M : U0 ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  have hU0Inj1 : HasInjectionIn M U0 (aleph1In M) :=
    hasInjectionIn_sUnion_cnt_of_reps hRepsM hFM hFFunc hRepsInj1
  let U := {d} ∪ U0
  have hUM : U ∈ M := TransitiveModel.union_mem (TransitiveModel.singleton_mem hdM) hU0M
  have hUSub : U ⊆ aleph2In M := fun x hx => by
    rcases ZFSet.mem_union.mp hx with h1 | h2
    · rw [ZFSet.mem_singleton.mp h1]; exact hd2
    · obtain ⟨D, hDRan, hxD⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨ξ, hξD⟩ := mem_ran.mp hDRan
      exact ((mem_cntSubsetsIn h2M).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hξD)).2).2.1 hxD
  have hUInj1 : HasInjectionIn M U (aleph1In M) :=
    hasInjectionIn_union_of_card h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
      (TransitiveModel.singleton_mem hdM) hU0M
      (hasInjectionIn_trans (TransitiveModel.singleton_mem hdM) hW h1M (isCountableIn_singleton hdM)
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))) hU0Inj1
  obtain ⟨y, hy2, hyBound⟩ := exists_bound_of_aleph1_subset_aleph2 hUM hUSub hUInj1
  refine ⟨y, hy2, hyBound d (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl))), ?_⟩
  -- 6. Given any `(q, β, n)` in `S`, pick the least `ξ0 ∈ θS` equivalent to `(q, β, n)`.
  intro q hqP β hβ2 n hnW hPr ⟨Dq, B1q, B2q, hqEq, hβDq, hβNd⟩
  have hCondQ : IsLeftSepBaseCond M Dq B1q B2q := by
    obtain ⟨D', B1', B2', hE', hC'⟩ := mem_leftSepBasePoset_P.mp hqP
    obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hqEq.symm.trans hE')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2; exact hC'
  let x := ZFSet.pair q (ZFSet.pair β n)
  have hxS : x ∈ S := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨hqP, ZFSet.pair_mem_prod.mpr ⟨hβ2, hnW⟩⟩, q, hqP, β, hβ2, n, hnW, rfl, hPr,
    Dq, hCondQ.1, B1q, mem_leftSepBaseSpace_of_isLeftSepBase hCondQ.1 hCondQ.2.1 hCondQ.2.2.2.1,
    B2q, mem_leftSepBaseSpace_of_isLeftSepBase hCondQ.1 hCondQ.2.2.1 hCondQ.2.2.2.2,
    hqEq, hβDq, hβNd⟩
  let EqSet : Set Ordinal.{u} :=
    { γ | ∃ ξ ∈ θS, γ = ξ.rank ∧ ∃ p α, apply W ξ = ZFSet.pair p (ZFSet.pair α n) ∧
        LeftSepBaseIsomOver M d p α q β }
  have hEqNe : EqSet.Nonempty := by
    obtain ⟨ξ, hξθ, hξx⟩ := hWSurj x hxS
    refine ⟨ξ.rank, ξ, hξθ, rfl, q, β, apply_eq_of_mem (isFunction_of_isFunc hWFunc) hξx,
      leftSepBaseIsomOver_refl hqP ⟨Dq, B1q, B2q, hqEq, hβDq⟩⟩
  obtain ⟨ξ0, hξ0θ, hξ0Rank, p, α, hWξ0, hIso0⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) EqSet hEqNe
  have hξ0Reps : ξ0 ∈ RepsIdx := by
    refine ZFSet.mem_sep.mpr ⟨hξ0θ, fun ξ' hξ' x' hx'S hP' x0 hx0S hP0 p' _ α' _ n' _ hx'E
      p0 _ α0 _ n0 _ hx0E ⟨hnEq, hIso'⟩ => ?_⟩
    have hx0Eq : x0 = ZFSet.pair p (ZFSet.pair α n) :=
      (apply_eq_of_mem (isFunction_of_isFunc hWFunc) hP0).symm.trans hWξ0
    obtain ⟨rfl, hT2⟩ := ZFSet.pair_inj.mp (hx0E.symm.trans hx0Eq)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hT2
    subst hnEq
    have hξ'θ : ξ' ∈ θS := hθSOrd.isTransitive.mem_trans hξ' hξ0θ
    have hMemEq : ξ'.rank ∈ EqSet := ⟨ξ', hξ'θ, rfl, p', α',
      (apply_eq_of_mem (isFunction_of_isFunc hWFunc) hP').trans hx'E,
      leftSepBaseIsomOver_trans hIso' hIso0⟩
    have hLt : ξ'.rank < ξ0.rank := ZFSet.rank_lt_of_mem hξ'
    exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) EqSet hMemEq
      (hξ0Rank ▸ hLt)
  have hx0S := apply_mem_codomain hWFunc hξ0θ
  obtain ⟨p1, α1, n1, hx1E, hp1P, hα12, hn1W, hPr1, Dp, B1p, B2p, hp1Eq, _, _⟩ := hUnpackS _ hx0S
  obtain ⟨rfl, hT2⟩ := ZFSet.pair_inj.mp (hWξ0.symm.trans hx1E)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hT2
  have hDpRan : Dp ∈ ran F := by
    have hP0 := pair_apply_mem (isFunction_of_isFunc hWFunc) (dom_eq_of_isFunc hWFunc ▸ hξ0θ)
    obtain ⟨D', B1', B2', hE', hC'⟩ := mem_leftSepBasePoset_P.mp hp1P
    obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hp1Eq.symm.trans hE')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    exact mem_ran.mpr ⟨ξ0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ0Reps, hC'.1⟩,
      ξ0, hξ0Reps, Dp, hC'.1, rfl, apply W ξ0, hx0S, hP0, p, hp1P, α, hα12, n, hn1W, hx1E,
      B1p, mem_leftSepBaseSpace_of_isLeftSepBase hC'.1 hC'.2.1 hC'.2.2.2.1,
      B2p, mem_leftSepBaseSpace_of_isLeftSepBase hC'.1 hC'.2.2.1 hC'.2.2.2.2, hp1Eq⟩⟩
  refine ⟨p, hp1P, α, hα12, hPr1, ⟨Dp, B1p, B2p, hp1Eq, fun z hz =>
    hyBound z (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨Dp, hDpRan, hz⟩)))⟩, hIso0⟩

/-- Definability of the one-step closure predicate. -/
private lemma reflection_step_def {Pred : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hPred : Definable3 M Pred) :
    Definable3 M (fun i r y =>
      ∀ j ∈ i, ∀ d ∈ ran r, ZFSet.pair j d ∈ r →
        d ∈ y ∧
        ∀ q ∈ (leftSepBasePoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega, Pred q β n →
          (∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M,
            ∃ B2 ∈ leftSepBaseSpace M, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) →
          ∃ p ∈ (leftSepBasePoset M).P, ∃ α ∈ aleph2In M, Pred p α n ∧
            (∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M,
              ∃ B2 ∈ leftSepBaseSpace M,
              p = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ ∀ z ∈ Dp, z ∈ y) ∧
            LeftSepBaseIsomOver M d p α q β) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPM : (leftSepBasePoset M).P ∈ M := (leftSepBasePoset M).P_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  have hBM : leftSepBaseSpace M ∈ M := leftSepBaseSpace_mem
  have hIsoDef := definable_leftSepBaseIsomOver (M := M)
  have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  have hPSubY : DefinablePred M (fun ρ => ∃ Dp ∈ cntSubsetsIn M (aleph2In M),
      ∃ B1 ∈ leftSepBaseSpace M, ∃ B2 ∈ leftSepBaseSpace M,
      ρ 0 = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ ∀ z ∈ Dp, z ∈ ρ 1) :=
    (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
      (DefinablePred.bex_const hT hBM
        ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
         ((PureDelta0.ball 2 (PureDelta0.mem 0 5)).toDefinablePred (M := M)))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hQOutD : DefinablePred M (fun ρ => ∃ Dq ∈ cntSubsetsIn M (aleph2In M),
      ∃ B1 ∈ leftSepBaseSpace M, ∃ B2 ∈ leftSepBaseSpace M,
      ρ 0 = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ ρ 1 ∈ Dq ∧ ρ 1 ∉ ρ 2) :=
    (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
      (DefinablePred.bex_const hT hBM
        ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
        (((PureDelta0.mem 4 2).toDefinablePred (M := M)).and
         ((PureDelta0.mem 4 5).not.toDefinablePred (M := M))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hExP := DefinablePred.bex_const hT hPM (DefinablePred.bex_const hT h2M
    ((hPred.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).and
    ((hPSubY.reindex (fun | 0 => 1 | 1 => 9 | n => n)).and
     (hIsoDef.reindex (fun | 0 => 5 | 1 => 1 | 2 => 0 | 3 => 4 | 4 => 3 | n => n)))))
  have hAllQ := DefinablePred.ball_const hT hPM (DefinablePred.ball_const hT h2M
    (DefinablePred.ball_const hT hW
      ((hPred.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).imp
        ((hQOutD.reindex (fun | 0 => 2 | 1 => 1 | 2 => 3 | n => n)).imp hExP))))
  have hOuter := DefinablePred.all (((PureDelta0.mem 0 1).toDefinablePred (M := M)).imp
    (DefinablePred.all ((Delta0Pred.pair_mem hT hNe 1 0 3).toDefinable.imp
      (((PureDelta0.mem 0 4).toDefinablePred (M := M)).and hAllQ))))
  refine hOuter.of_iff fun ρ hρ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine forall_congr' fun j => ⟨fun h hj d _ hjd =>
    h (hT (hρ 0) hj) hj d (hT (ran_mem (hρ 1)) (mem_ran.mpr ⟨j, hjd⟩)) hjd,
    fun h _ hj d _ hjd => h hj d (mem_ran.mpr ⟨j, hjd⟩) hjd⟩

/-- Builds a strictly increasing `ω₁^M`-chain `γ : ω₁^M → ω₂^M` in `M` closed under
`LeftSepBaseIsomOver`-reflection for `Pred`. -/
private lemma exists_leftSepBase_reflection_seq (hGCH : GCHIn M)
    {Pred : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hPred : Definable3 M Pred) :
    ∃ γ ∈ M, ZFSet.IsFunc (aleph1In M) (aleph2In M) γ ∧
      ∀ i ∈ aleph1In M, ∀ j ∈ i, ∀ d ∈ ran (restrict γ i), ZFSet.pair j d ∈ restrict γ i →
        d ∈ apply γ i ∧
        ∀ q ∈ (leftSepBasePoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega, Pred q β n →
          (∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M,
            ∃ B2 ∈ leftSepBaseSpace M, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) →
          ∃ p ∈ (leftSepBasePoset M).P, ∃ α ∈ aleph2In M, Pred p α n ∧
            (∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M,
              ∃ B2 ∈ leftSepBaseSpace M,
              p = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ ∀ z ∈ Dp, z ∈ apply γ i) ∧
            LeftSepBaseIsomOver M d p α q β := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPM : (leftSepBasePoset M).P ∈ M := (leftSepBasePoset M).P_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  have hBM : leftSepBaseSpace M ∈ M := leftSepBaseSpace_mem
  have hIsoDef := definable_leftSepBaseIsomOver (M := M)
  have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  let StepClose : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun i r y =>
    ∀ j ∈ i, ∀ d ∈ ran r, ZFSet.pair j d ∈ r →
      d ∈ y ∧
      ∀ q ∈ (leftSepBasePoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega, Pred q β n →
        (∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M, ∃ B2 ∈ leftSepBaseSpace M,
          q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) →
        ∃ p ∈ (leftSepBasePoset M).P, ∃ α ∈ aleph2In M, Pred p α n ∧
          (∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M, ∃ B2 ∈ leftSepBaseSpace M,
            p = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ ∀ z ∈ Dp, z ∈ y) ∧
          LeftSepBaseIsomOver M d p α q β
  have hStepDef : Definable3 M StepClose := reflection_step_def hPred
  have hStepEx : ∀ i ∈ aleph1In M, ∀ r ∈ M, ZFSet.IsFunc i (aleph2In M) r →
      (∀ j ∈ i, StepClose j (restrict r j) (apply r j)) → ∃ y ∈ aleph2In M, StepClose i r y := by
    intro i hi1 r hrM hrFunc _
    have hCloseOne : ∀ d ∈ aleph2In M, ∃ y ∈ aleph2In M, d ∈ y ∧
        ∀ q ∈ (leftSepBasePoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega, Pred q β n →
          (∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M,
            ∃ B2 ∈ leftSepBaseSpace M, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) →
          ∃ p ∈ (leftSepBasePoset M).P, ∃ α ∈ aleph2In M, Pred p α n ∧
            (∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M,
              ∃ B2 ∈ leftSepBaseSpace M, p = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ ∀ z ∈ Dp, z ∈ y) ∧
            LeftSepBaseIsomOver M d p α q β := by
      intro d hd2
      obtain ⟨y, hy2, hdy, hAll⟩ := exists_leftSepBase_reps_bound hGCH hPred hd2
      refine ⟨y, hy2, hdy, fun q hq β hβ n hn hPr ⟨Dq, _, B1, _, B2, _, hqE, hβD, hβNd⟩ => ?_⟩
      obtain ⟨p, hp, α, hα, hPrP, ⟨Dp, B1p, B2p, hpE, hDpY⟩, hIso⟩ :=
        hAll q hq β hβ n hn hPr ⟨Dq, B1, B2, hqE, hβD, hβNd⟩
      obtain ⟨D', B1', B2', hE', hC'⟩ := mem_leftSepBasePoset_P.mp hp
      obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hpE.symm.trans hE')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      exact ⟨p, hp, α, hα, hPrP, ⟨Dp, hC'.1,
        B1p, mem_leftSepBaseSpace_of_isLeftSepBase hC'.1 hC'.2.1 hC'.2.2.2.1,
        B2p, mem_leftSepBaseSpace_of_isLeftSepBase hC'.1 hC'.2.2.1 hC'.2.2.2.2,
        hpE, fun z hz => hDpY hz⟩, hIso⟩
    let CloseRel := ZFSet.sep (fun pr => ∃ j ∈ i, ∃ y ∈ aleph2In M, pr = ZFSet.pair j y ∧
        ∀ d ∈ ran r, ZFSet.pair j d ∈ r →
          d ∈ y ∧
          ∀ q ∈ (leftSepBasePoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega, Pred q β n →
            (∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M,
              ∃ B2 ∈ leftSepBaseSpace M, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) →
            ∃ p ∈ (leftSepBasePoset M).P, ∃ α ∈ aleph2In M, Pred p α n ∧
              (∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M,
                ∃ B2 ∈ leftSepBaseSpace M,
                p = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ ∀ z ∈ Dp, z ∈ y) ∧
              LeftSepBaseIsomOver M d p α q β) (ZFSet.prod i (aleph2In M))
    have hCRelM : CloseRel ∈ M := by
      have hiM : i ∈ M := hT h1M hi1
      have hSingle : DefinablePred M (fun ρ =>
          ∀ d ∈ ran r, ZFSet.pair (ρ 0) d ∈ r →
            d ∈ ρ 1 ∧
            ∀ q ∈ (leftSepBasePoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega, Pred q β n →
              (∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M,
                ∃ B2 ∈ leftSepBaseSpace M, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) →
              ∃ p ∈ (leftSepBasePoset M).P, ∃ α ∈ aleph2In M, Pred p α n ∧
                (∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M,
                  ∃ B2 ∈ leftSepBaseSpace M,
                  p = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ ∀ z ∈ Dp, z ∈ ρ 1) ∧
                LeftSepBaseIsomOver M d p α q β) := by
        have hIsSing : DefinablePred M (fun ρ => ρ 0 = {ρ 1}) :=
          (((PureDelta0.ball 0 (PureDelta0.eq 0 2)).and (PureDelta0.mem 1 0)).toDefinablePred
            (M := M)).of_iff fun ρ _ => by
            constructor
            · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_singleton]
              exact ⟨h1 z, fun e => e ▸ h2⟩
            · intro h; rw [h]
              exact ⟨fun z hz => ZFSet.mem_singleton.mp hz, ZFSet.mem_singleton.mpr rfl⟩
        have hSing : DefinablePred M (fun ρ => StepClose {ρ 0} r (ρ 1)) :=
          (DefinablePred.ex ((hIsSing.and
            ((hStepDef.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | n => n)).spec hrM)))).of_iff
            fun ρ hρ => by
              simp only [Function.comp_apply, envCons_zero, envCons_succ]
              exact ⟨fun ⟨s, _, hs, hSt⟩ => hs ▸ hSt,
                fun hSt => ⟨{ρ 0}, TransitiveModel.singleton_mem (hρ 0), rfl, hSt⟩⟩
        exact hSing.of_iff fun ρ _ => by
          simp only [StepClose, ZFSet.mem_singleton, forall_eq]
      have hD := DefinablePred.bex_const hT hiM (DefinablePred.bex_const hT h2M
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          (hSingle.reindex (fun | 0 => 1 | 1 => 0 | n => n))))
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ])
        (TransitiveModel.prod_mem hiM h2M)
    let f := ZFSet.sep (fun pr => ∃ j ∈ i, ∃ y ∈ aleph2In M, pr = ZFSet.pair j y ∧
        ZFSet.pair j y ∈ CloseRel ∧ ∀ y' ∈ y,
          ZFSet.pair j y' ∉ CloseRel) (ZFSet.prod i (aleph2In M))
    have hfM : f ∈ M := by
      have hiM : i ∈ M := hT h1M hi1
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ j ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair j y ∧ ZFSet.pair j y ∈ ρ 3 ∧
            ∀ y' ∈ y, ZFSet.pair j y' ∉ ρ 3) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 6).not))))
      have hD1 := hRaw.toDefinable1 (M := M) [i, aleph2In M, CloseRel] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hiM h2M)
    have hfFunc : ZFSet.IsFunc i (aleph2In M) f := ⟨ZFSet.sep_subset, fun j hj => by
      let YSet : Set Ordinal.{u} := { γ | ∃ y ∈ aleph2In M, γ = y.rank ∧ ZFSet.pair j y ∈ CloseRel }
      have hYNe : YSet.Nonempty := by
        obtain ⟨y, hy2, hdy, hAll⟩ := hCloseOne (apply r j) (apply_mem_codomain hrFunc hj)
        refine ⟨y.rank, y, hy2, rfl, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hy2⟩,
          j, hj, y, hy2, rfl, fun d _ hjd => ?_⟩⟩
        rw [← apply_eq_of_mem (isFunction_of_isFunc hrFunc) hjd]
        exact ⟨hdy, hAll⟩
      obtain ⟨y0, hy02, hy0R, hy0In⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) YSet hYNe
      have hMin : ∀ y' ∈ y0, ZFSet.pair j y' ∉ CloseRel := fun y' hy' hIn =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) YSet
          ⟨y', isOrdinal_aleph2In.isTransitive.mem_trans hy' hy02, rfl, hIn⟩
          (hy0R ▸ ZFSet.rank_lt_of_mem hy')
      refine ⟨y0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hy02⟩, j, hj, y0, hy02, rfl,
        hy0In, hMin⟩, fun y1 hy1 => ?_⟩
      obtain ⟨_, _, _, _, hy12, hE, hy1In, hy1Min⟩ := ZFSet.mem_sep.mp hy1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hy12)
          (isOrdinal_aleph2In.mem hy02) with hlt | hEq | hgt
      · exact (hMin y1 hlt hy1In).elim
      · exact hEq
      · exact (hy1Min y0 hgt hy0In).elim⟩
    have hReg := isRegularCardinalIn_cardSuccIn (M := M) h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)
    have hi2 : i ∈ aleph2In M := isOrdinal_aleph2In.isTransitive.mem_trans hi1
      (mem_cardSuccIn_of_isOrdinal h1M isOrdinal_aleph1In)
    obtain ⟨y, hy2, hyBound⟩ := hReg.1.2.2 i hi2 f hfM hfFunc
    refine ⟨y, hy2, fun j hj d _ hjd => ?_⟩
    have hP := pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hj)
    have hInCR : ZFSet.pair j (apply f j) ∈ CloseRel := by
      obtain ⟨_, _, _, _, _, hE, hCR, _⟩ := ZFSet.mem_sep.mp hP
      obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hE; exact hY ▸ hCR
    have hfjLt : apply f j ∈ y := hyBound j hj
    obtain ⟨_, _, _, _, _, hE, hBody⟩ := ZFSet.mem_sep.mp hInCR
    obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨hdLt, hAll⟩ := hBody d (mem_ran.mpr ⟨j, hjd⟩) hjd
    refine ⟨(isOrdinal_aleph2In.mem hy2).isTransitive.mem_trans (hY ▸ hdLt) hfjLt,
      fun q hq β hβ n hn hPr hOut => ?_⟩
    obtain ⟨p, hp, α, hα, hPrP, ⟨Dp, hDp, B1p, hB1p, B2p, hB2p, hpE, hDpSub⟩, hIso⟩ :=
      hAll q hq β hβ n hn hPr hOut
    exact ⟨p, hp, α, hα, hPrP, ⟨Dp, hDp, B1p, hB1p, B2p, hB2p, hpE, fun z hz =>
      (isOrdinal_aleph2In.mem hy2).isTransitive.mem_trans (hY ▸ hDpSub z hz) hfjLt⟩, hIso⟩
  obtain ⟨γ, hγFuns, hγStep⟩ := exists_ord_seq_of_step h1M isOrdinal_aleph1In h2M
    (omega_subset_alephNatIn 2 ZFSet.omega_zero) hStepDef hStepEx
  obtain ⟨hγM, hγFunc⟩ := (TransitiveModel.mem_funsIn h1M h2M).mp hγFuns
  exact ⟨γ, hγM, hγFunc, hγStep⟩

/-- Any countable subset `Rstar ⊆ ⋃_{i < ω₁} γ(i)` is bounded inside `apply γ i` for some `i ∈
ω₁^M`. -/
private lemma reflection_chain_bound_root {γ Rstar : ZFSet.{u}}
    (hγM : γ ∈ M) (hγFunc : ZFSet.IsFunc (aleph1In M) (aleph2In M) γ)
    (hγMono : ∀ i1 ∈ aleph1In M, ∀ i2 ∈ aleph1In M, i1 ∈ i2 → apply γ i1 ∈ apply γ i2)
    (hRstarM : Rstar ∈ M) (hRstarSub : Rstar ⊆ ZFSet.sUnion (ran γ))
    (hRstarCnt : IsCountableIn M Rstar) :
    ∃ i ∈ aleph1In M, ∀ z ∈ Rstar, z ∈ apply γ i := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let idxF := ZFSet.sep (fun pr => ∃ z ∈ Rstar, ∃ j ∈ aleph1In M, pr = ZFSet.pair z j ∧
      (∀ d ∈ ran γ, ZFSet.pair j d ∈ γ → z ∈ d) ∧
      ∀ j' ∈ j, ∀ d' ∈ ran γ, ZFSet.pair j' d' ∈ γ → z ∉ d') (ZFSet.prod Rstar (aleph1In M))
  have hIdxM : idxF ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ j ∈ ρ 2, ρ 0 = ZFSet.pair z j ∧
          (∀ d ∈ ran (ρ 3), ZFSet.pair j d ∈ ρ 3 → z ∈ d) ∧
          ∀ j' ∈ j, ∀ d' ∈ ran (ρ 3), ZFSet.pair j' d' ∈ ρ 3 → z ∉ d') :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.mem 2 0))).and
         (PureDelta0.ball 0 (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 1 0 7).imp
           (PureDelta0.mem 3 0).not))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Rstar, aleph1In M, γ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hRstarM h1M)
  have hIdxFunc : ZFSet.IsFunc Rstar (aleph1In M) idxF := ⟨ZFSet.sep_subset, fun z hz => by
    let JSet : Set Ordinal.{u} := { α | ∃ j ∈ aleph1In M, α = j.rank ∧ z ∈ apply γ j }
    have hJNe : JSet.Nonempty := by
      obtain ⟨d, hdRan, hzd⟩ := ZFSet.mem_sUnion.mp (hRstarSub hz)
      obtain ⟨j, hjd⟩ := mem_ran.mp hdRan
      have hj1 := (ZFSet.pair_mem_prod.mp (hγFunc.1 hjd)).1
      exact ⟨j.rank, j, hj1, rfl, (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hjd).symm ▸ hzd⟩
    obtain ⟨j0, hj01, hj0R, hzj0⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) JSet hJNe
    refine ⟨j0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hj01⟩, z, hz, j0, hj01, rfl,
      fun d _ hjd => (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hjd) ▸ hzj0,
      fun j' hj' d' _ hj'd hIn =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) JSet
          ⟨j', isOrdinal_aleph1In.isTransitive.mem_trans hj' hj01, rfl,
            (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hj'd).symm ▸ hIn⟩
          (hj0R ▸ ZFSet.rank_lt_of_mem hj')⟩, fun j1 hj1 => ?_⟩
    obtain ⟨_, _, _, _, hj11, hE, hIn1, hMin1⟩ := ZFSet.mem_sep.mp hj1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    have hP0 := pair_apply_mem (isFunction_of_isFunc hγFunc) (dom_eq_of_isFunc hγFunc ▸ hj01)
    have hP1 := pair_apply_mem (isFunction_of_isFunc hγFunc) (dom_eq_of_isFunc hγFunc ▸ hj11)
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hj11)
        (isOrdinal_aleph1In.mem hj01) with hlt | hEq | hgt
    · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) JSet
        ⟨j1, hj11, rfl, hIn1 _ (mem_ran.mpr ⟨j1, hP1⟩) hP1⟩ (hj0R ▸ ZFSet.rank_lt_of_mem hlt)).elim
    · exact hEq
    · exact (hMin1 j0 hgt _ (mem_ran.mpr ⟨j0, hP0⟩) hP0 hzj0).elim⟩
  by_cases hR0 : Rstar = ∅
  · exact ⟨∅, omega_subset_alephNatIn 1 ZFSet.omega_zero,
      fun z hz => (ZFSet.notMem_empty z (hR0 ▸ hz)).elim⟩
  · have hNeR : ∃ z0, z0 ∈ Rstar := by
      by_contra h; push Not at h; apply hR0; ext z
      simp only [ZFSet.notMem_empty, iff_false]; exact h z
    obtain ⟨z0, hz0⟩ := hNeR
    obtain ⟨g, hgM, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hRstarM hW hz0 hRstarCnt
    let comp := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega, ∃ j ∈ aleph1In M, pr = ZFSet.pair k j ∧
        ∃ z ∈ Rstar, ZFSet.pair k z ∈ g ∧
          ZFSet.pair z j ∈ idxF) (ZFSet.prod ZFSet.omega (aleph1In M))
    have hCompM : comp ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ k ∈ ρ 1, ∃ j ∈ ρ 2, ρ 0 = ZFSet.pair k j ∧
            ∃ z ∈ ρ 3, ZFSet.pair k z ∈ ρ 4 ∧ ZFSet.pair z j ∈ ρ 5) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 0 1 8)))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, aleph1In M, Rstar, g, idxF] (fun z hz =>
        by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hW h1M)
    have hCompF : ZFSet.IsFunc ZFSet.omega (aleph1In M) comp := ⟨ZFSet.sep_subset, fun k hk => by
      have hP1 := pair_apply_mem (isFunction_of_isFunc hgSurj.1) (dom_eq_of_isFunc hgSurj.1 ▸ hk)
      have hzR := apply_mem_codomain hgSurj.1 hk
      have hP2 := pair_apply_mem (isFunction_of_isFunc hIdxFunc) (dom_eq_of_isFunc hIdxFunc ▸ hzR)
      have hj1 := apply_mem_codomain hIdxFunc hzR
      refine ⟨apply idxF (apply g k), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hj1⟩,
        k, hk, _, hj1, rfl, _, hzR, hP1, hP2⟩, fun j' hj' => ?_⟩
      obtain ⟨_, _, _, _, _, hE, z', _, h1', h2'⟩ := ZFSet.mem_sep.mp hj'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
      have hzEq := (isFunction_of_isFunc hgSurj.1).2 k z' _ h1' hP1
      exact (isFunction_of_isFunc hIdxFunc).2 (apply g k) j' _ (hzEq ▸ h2') hP2⟩
    have hReg1 := isRegularCardinalIn_cardSuccIn (M := M) hW (isCardinalIn_alephNatIn 0) (fun _ h =>
      h)
    obtain ⟨i, hi1, hiB⟩ := hReg1.1.2.2 ZFSet.omega hReg1.2 comp hCompM hCompF
    refine ⟨i, hi1, fun z hz => ?_⟩
    obtain ⟨k, hkW, hkz⟩ := hgSurj.2 z hz
    have hP2 := pair_apply_mem (isFunction_of_isFunc hIdxFunc) (dom_eq_of_isFunc hIdxFunc ▸ hz)
    have hj1 := apply_mem_codomain hIdxFunc hz
    have hCompEq : apply comp k = apply idxF z :=
      apply_eq_of_mem (isFunction_of_isFunc hCompF) (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hkW, hj1⟩, k, hkW, _, hj1, rfl, z, hz, hkz, hP2⟩)
    have hjLt : apply idxF z ∈ i := hCompEq ▸ hiB k hkW
    have hInGam : z ∈ apply γ (apply idxF z) := by
      obtain ⟨_, _, _, _, _, hE, hIn, _⟩ := ZFSet.mem_sep.mp hP2
      obtain ⟨rfl, hJ⟩ := ZFSet.pair_inj.mp hE
      have hPg := pair_apply_mem (isFunction_of_isFunc hγFunc) (dom_eq_of_isFunc hγFunc ▸ hj1)
      exact hIn _ (mem_ran.mpr ⟨_, hPg⟩) (hJ.symm ▸ hPg)
    exact (isOrdinal_aleph2In.mem (apply_mem_codomain hγFunc hi1)).isTransitive.mem_trans
      hInGam (hγMono (apply idxF z) hj1 i hi1 hjLt)

/-- Reflection under `GCHIn M`: for each `Definable3 M Pred` there is a `γStar ∈ ω₂^M` such that
every `(q, β, n)` with `q = (Dq, (Bq1, Bq2)) ∈ P`, `β ∈ Dq \ γStar`, `n ∈ ω` and `Pred q β n` has an
isomorphic copy `(p, α, n)` with `p = (Dp, (Bp1, Bp2)) ∈ P`, `Dp ⊆ γStar` and `Pred p α n`. The
isomorphism `φ ∈ M` fixes the common points of the domains, which lie below all other points of
both, preserves limit ordinals and both bases, and maps `α ∈ Dp \ Dq` to `β`. These are the
hypotheses of `leftSepBase_amalgamate`. -/
lemma exists_leftSepBase_reflection_chain (hGCH : GCHIn M)
    {Pred : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hPred : Definable3 M Pred) :
    ∃ γStar ∈ aleph2In M,
      ∀ Dq Bq1 Bq2 β n,
        let q := ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)
        IsLeftSepBaseCond M Dq Bq1 Bq2 → β ∈ Dq → β ∉ γStar → n ∈ ZFSet.omega → Pred q β n →
        ∃ Dp Bp1 Bp2 α φ,
          let p := ZFSet.pair Dp (ZFSet.pair Bp1 Bp2)
          IsLeftSepBaseCond M Dp Bp1 Bp2 ∧ Dp ⊆ γStar ∧ Pred p α n ∧ α ∈ Dp ∧ α ∉ Dq ∧
          φ ∈ M ∧ IsBijection Dp Dq φ ∧
          (∀ r ∈ Dp, r ∈ Dq → ∀ x ∈ Dp, x ∉ Dq → r ∈ x) ∧
          (∀ r ∈ Dp, r ∈ Dq → ∀ y ∈ Dq, y ∉ Dp → r ∈ y) ∧
          (∀ x ∈ Dp, x ∉ Dq → ∀ y ∈ Dq, y ∉ Dp → x ∈ y) ∧
          (∀ r ∈ Dp, r ∈ Dq → apply φ r = r) ∧
          (∀ x ∈ Dp, x ∈ limitOrdsOmega2 M ↔ apply φ x ∈ limitOrdsOmega2 M) ∧
          (∀ x ∈ Dp, ∀ k ∈ ZFSet.omega, ∀ z ∈ Dp,
            z ∈ apply Bp1 (ZFSet.pair x k) ↔ apply φ z ∈ apply Bq1 (ZFSet.pair (apply φ x) k)) ∧
          (∀ x ∈ Dp, ∀ k ∈ ZFSet.omega, ∀ z ∈ Dp,
            z ∈ apply Bp2 (ZFSet.pair x k) ↔ apply φ z ∈ apply Bq2 (ZFSet.pair (apply φ x) k)) ∧
          apply φ α = β := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨γ, hγM, hγFunc, hγStep⟩ := exists_leftSepBase_reflection_seq hGCH hPred
  -- `γ` is strictly increasing on `ω₁^M`.
  have hγMono : ∀ i1 ∈ aleph1In M, ∀ i2 ∈ aleph1In M, i1 ∈ i2 → apply γ i1 ∈ apply γ i2 := by
    intro i1 hi1 i2 hi2 h12
    have hP := pair_apply_mem (isFunction_of_isFunc hγFunc) (dom_eq_of_isFunc hγFunc ▸ hi1)
    have hRes : ZFSet.pair i1 (apply γ i1) ∈ restrict γ i2 := pair_mem_restrict.mpr ⟨hP, h12⟩
    exact (hγStep i2 hi2 i1 h12 (apply γ i1) (mem_ran.mpr ⟨i1, hRes⟩) hRes).1
  -- `γStar := sUnion (ran γ) ∈ ω₂^M`.
  let γStar := ZFSet.sUnion (ran γ)
  have hReg2 := isRegularCardinalIn_cardSuccIn (M := M) h1M isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)
  obtain ⟨b, hb2, hbBound⟩ := hReg2.1.2.2 (aleph1In M)
    (mem_cardSuccIn_of_isOrdinal h1M isOrdinal_aleph1In) γ hγM hγFunc
  have hγStarSub : γStar ⊆ b := fun z hz => by
    obtain ⟨d, hdRan, hzd⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨i, hid⟩ := mem_ran.mp hdRan
    have hi1 : i ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hγFunc.1 hid)).1
    have hdLt : d ∈ b := (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hid) ▸ hbBound i hi1
    exact (isOrdinal_aleph2In.mem hb2).isTransitive.mem_trans hzd hdLt
  have hγStarOrd : ZFSet.IsOrdinal γStar := isOrdinal_sUnion (fun d hd => by
    obtain ⟨i, hid⟩ := mem_ran.mp hd
    exact isOrdinal_aleph2In.mem (ZFSet.pair_mem_prod.mp (hγFunc.1 hid)).2)
  have hγStar2 : γStar ∈ aleph2In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hγStarOrd
      (isOrdinal_aleph2In.mem hb2) with hlt | hEq | hgt
    · exact isOrdinal_aleph2In.isTransitive.mem_trans hlt hb2
    · exact hEq ▸ hb2
    · exact (ZFSet.mem_irrefl b (hγStarSub hgt)).elim
  have hγInStar : ∀ i ∈ aleph1In M, apply γ i ∈ γStar := fun i hi => by
    have hsi : zfSucc i ∈ aleph1In M :=
      zfSucc_mem_of_isCard h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hi
    exact ZFSet.mem_sUnion.mpr ⟨apply γ (zfSucc i), mem_ran.mpr ⟨zfSucc i,
      pair_apply_mem (isFunction_of_isFunc hγFunc) (dom_eq_of_isFunc hγFunc ▸ hsi)⟩,
      hγMono i hi (zfSucc i) hsi (mem_zfSucc_self i)⟩
  -- Prove reflection at `γStar`.
  refine ⟨γStar, hγStar2, fun Dq Bq1 Bq2 β n hCondQ hβDq hβNStar hnW hPrQ => ?_⟩
  -- `Dq ∩ γStar` is countable, so `∃ i ∈ ω₁^M, Dq ∩ γStar ⊆ apply γ i`.
  obtain ⟨hDqM, hDqSub, hDqCnt⟩ := (mem_cntSubsetsIn h2M).mp hCondQ.1
  have hγStarM : γStar ∈ M := hT h2M hγStar2
  let Rstar := Dq ∩ γStar
  have hRstarM : Rstar ∈ M := TransitiveModel.inter_mem hDqM hγStarM
  have hRstarCnt : IsCountableIn M Rstar :=
    isCountableIn_of_subset hRstarM hDqM (fun _ h => (ZFSet.mem_inter.mp h).1) hDqCnt
  have hExI : ∃ i ∈ aleph1In M, ∀ z ∈ Rstar, z ∈ apply γ i :=
    reflection_chain_bound_root hγM hγFunc hγMono hRstarM
      (fun _ h => (ZFSet.mem_inter.mp h).2) hRstarCnt
  obtain ⟨i, hi1, hSubI⟩ := hExI
  have hsi1 : zfSucc i ∈ aleph1In M :=
    zfSucc_mem_of_isCard h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hi1
  have hPgi := pair_apply_mem (isFunction_of_isFunc hγFunc) (dom_eq_of_isFunc hγFunc ▸ hi1)
  have hRes := pair_mem_restrict.mpr ⟨hPgi, mem_zfSucc_self i⟩
  have hStepI :=
    (hγStep (zfSucc i) hsi1 i (mem_zfSucc_self i) (apply γ i) (mem_ran.mpr ⟨i, hRes⟩) hRes).2
  have hβNgi : β ∉ apply γ i := fun hIn =>
    hβNStar (hγStarOrd.isTransitive.mem_trans hIn (hγInStar i hi1))
  have hqP : ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) ∈ (leftSepBasePoset M).P :=
    mem_leftSepBasePoset_P.mpr ⟨Dq, Bq1, Bq2, rfl, hCondQ⟩
  obtain ⟨p, hpP, α, hα2, hPrP, ⟨Dp, hDp, Bp1, hBp1, Bp2, hBp2, hpEq, hDpSub⟩, hIso⟩ :=
    hStepI (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) hqP β (hDqSub hβDq) n hnW hPrQ
      ⟨Dq, hCondQ.1, Bq1, mem_leftSepBaseSpace_of_isLeftSepBase hCondQ.1 hCondQ.2.1 hCondQ.2.2.2.1,
        Bq2, mem_leftSepBaseSpace_of_isLeftSepBase hCondQ.1 hCondQ.2.2.1 hCondQ.2.2.2.2,
        rfl, hβDq, hβNgi⟩
  obtain ⟨Dp', Bp1', Bp2', hE1, hCondP, Dq', Bq1', Bq2', hE2, _, φ, hφM, hφBij,
    hFix1, hFix2, hφE, hφB1, hφB2, hαβ⟩ := hIso
  obtain ⟨rfl, hE1b⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans hE1)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1b
  obtain ⟨rfl, hE2b⟩ := ZFSet.pair_inj.mp hE2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2b
  have hDpSubStar : Dp ⊆ γStar := fun z hz =>
    hγStarOrd.isTransitive.mem_trans (hDpSub z hz) (hγInStar (zfSucc i) hsi1)
  have hInterEq : ∀ r, r ∈ Dp ∧ r ∈ Dq ↔ r ∈ Dp ∧ r ∈ apply γ i := fun r =>
    ⟨fun ⟨h1, h2⟩ => ⟨h1, hSubI r (ZFSet.mem_inter.mpr ⟨h2, hDpSubStar h1⟩)⟩,
     fun ⟨h1, h2⟩ => ⟨h1, (hFix1 r h1 h2).1⟩⟩
  have hOrdRel : ∀ {a b : ZFSet.{u}}, a ∈ aleph2In M → b ∈ aleph2In M →
      ∀ γ0 ∈ aleph2In M, a ∈ γ0 → b ∉ γ0 → a ∈ b := by
    intro a b ha hb γ0 hγ0 ha0 hb0
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem ha)
        (isOrdinal_aleph2In.mem hb) with hlt | rfl | hgt
    · exact hlt
    · exact (hb0 ha0).elim
    · exact (hb0 ((isOrdinal_aleph2In.mem hγ0).isTransitive.mem_trans hgt ha0)).elim
  have hDpSub2 := ((mem_cntSubsetsIn h2M).mp hCondP.1).2.1
  have hαDp : α ∈ Dp := (ZFSet.pair_mem_prod.mp (hφBij.1.1.1 hαβ)).1
  have hαApp : apply φ α = β := apply_eq_of_mem (isFunction_of_isFunc hφBij.1.1) hαβ
  have hαNDq : α ∉ Dq := fun hInQ => by
    have hαgi := ((hInterEq α).mp ⟨hαDp, hInQ⟩).2
    have hEq := (hFix1 α hαDp hαgi).2.symm.trans hαApp
    exact hβNgi (hEq ▸ hαgi)
  refine ⟨Dp, Bp1, Bp2, α, φ, hCondP, hDpSubStar, hpEq ▸ hPrP, hαDp, hαNDq, hφM, hφBij,
    fun r hrP hrQ x hxP hxNQ => hOrdRel (hDpSub2 hrP) (hDpSub2 hxP) (apply γ i)
      (apply_mem_codomain hγFunc hi1) ((hInterEq r).mp ⟨hrP, hrQ⟩).2
      (fun h => hxNQ ((hInterEq x).mpr ⟨hxP, h⟩).2),
    fun r hrP hrQ y hyQ hyNP => hOrdRel (hDpSub2 hrP) (hDqSub hyQ) (apply γ i)
      (apply_mem_codomain hγFunc hi1) ((hInterEq r).mp ⟨hrP, hrQ⟩).2
      (fun h => hyNP (hFix2 y hyQ h)),
    fun x hxP hxNQ y hyQ hyNP => hOrdRel (hDpSub2 hxP) (hDqSub hyQ) γStar hγStar2
      (hDpSubStar hxP) (fun h => hyNP (hFix2 y hyQ (hSubI y (ZFSet.mem_inter.mpr ⟨hyQ, h⟩)))),
    fun r hrP hrQ => (hFix1 r hrP ((hInterEq r).mp ⟨hrP, hrQ⟩).2).2,
    hφE, hφB1, hφB2, hαApp⟩

end

end TopologyByExample.Forcing
