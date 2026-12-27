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
public import TopologyByExample.Forcing.LeftSeparated.Isomorphism
public import TopologyByExample.Forcing.LeftSeparated.Limits
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# Codes of conditions

Collapsing the domain above `d` to an ordinal gives a code for a condition with a chosen point.
Conditions with the same code are isomorphic over `d`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Pushes any base `B : (D × ω) → 𝒫^M(D)` forward along a bijection `ψ : D ↔ C` where `C ⊆ S` is
countable. -/
private lemma push_leftSepBase_base_along_bij {D C S ψ B : ZFSet.{u}}
    (hDM : D ∈ M) (hCM : C ∈ M) (hSM : S ∈ M) (hψM : ψ ∈ M) (hBM : B ∈ M)
    (hCSubS : C ⊆ S) (hCCnt : IsCountableIn M C)
    (hψBij : IsBijection D C ψ)
    (hBFunc : ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D) B) :
    ∃ Bc ∈ cntSubsetsIn M (ZFSet.prod (ZFSet.prod S ZFSet.omega) (cntSubsetsIn M S)),
      ZFSet.IsFunc (ZFSet.prod C ZFSet.omega) (TransitiveModel.powersetIn M C) Bc ∧
      ∀ x ∈ D, ∀ k ∈ ZFSet.omega, ∀ z ∈ D,
        z ∈ apply B (ZFSet.pair x k) ↔ apply ψ z ∈ apply Bc (ZFSet.pair (apply ψ x) k) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPCM := TransitiveModel.powersetIn_mem hCM
  have hψFunc := hψBij.1.1
  let Bc := ZFSet.sep (fun pr => ∃ a ∈ C, ∃ k ∈ ZFSet.omega,
      ∃ V ∈ TransitiveModel.powersetIn M C,
      pr = ZFSet.pair (ZFSet.pair a k) V ∧
      ∃ x ∈ D, ZFSet.pair x a ∈ ψ ∧ ∃ U ∈ ran B, ZFSet.pair (ZFSet.pair x k) U ∈ B ∧
      (∀ w ∈ V, ∃ z ∈ U, ZFSet.pair z w ∈ ψ) ∧
      (∀ z ∈ U, ∀ w ∈ C, ZFSet.pair z w ∈ ψ → w ∈ V))
    (ZFSet.prod (ZFSet.prod C ZFSet.omega) (TransitiveModel.powersetIn M C))
  have hBcM : Bc ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 1, ∃ k ∈ ρ 2, ∃ V ∈ ρ 3,
          (∃ p1 ∈ ρ 7, p1 = ZFSet.pair a k ∧ ρ 0 = ZFSet.pair p1 V) ∧
          ∃ x ∈ ρ 4, ZFSet.pair x a ∈ ρ 5 ∧
          ∃ p2 ∈ ρ 8, p2 = ZFSet.pair x k ∧ ∃ U ∈ ran (ρ 6), ZFSet.pair p2 U ∈ ρ 6 ∧
          (∀ w ∈ V, ∃ z ∈ U, ZFSet.pair z w ∈ ρ 5) ∧
          (∀ z ∈ U, ∀ w ∈ ρ 1, ZFSet.pair z w ∈ ρ 5 → w ∈ V)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.bex 10 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4))).and
        (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 3 9).and
          (PureDelta0.bex 12 ((PureDelta0.isPair 1 3 0).and
            (PureDelta0.bex_ran 11 ((PureDelta0.pair_mem 1 0 12).and
              ((PureDelta0.ball 3 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 13))).and
               (PureDelta0.ball 0 (PureDelta0.ball 8
                 ((PureDelta0.pair_mem 1 0 13).imp (PureDelta0.mem 0 5))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [C, ZFSet.omega, TransitiveModel.powersetIn M C, D, ψ, B,
        ZFSet.prod C ZFSet.omega, ZFSet.prod D ZFSet.omega] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hCM
      · exact hW
      · exact hPCM
      · exact hDM
      · exact hψM
      · exact hBM
      · exact TransitiveModel.prod_mem hCM hW
      · exact TransitiveModel.prod_mem hDM hW)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hCM hW) hPCM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun a => and_congr_right fun ha =>
      exists_congr fun k => and_congr_right fun hk =>
      exists_congr fun V => and_congr_right fun _ => ?_
    have hP1 : (∃ p1 ∈ ZFSet.prod C ZFSet.omega, p1 = ZFSet.pair a k ∧ ρ 0 = ZFSet.pair p1 V) ↔
        ρ 0 = ZFSet.pair (ZFSet.pair a k) V :=
      ⟨fun ⟨p1, _, hp, h0⟩ => hp ▸ h0, fun h0 =>
        ⟨ZFSet.pair a k, ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩, rfl, h0⟩⟩
    rw [hP1]
    refine and_congr_right fun _ => exists_congr fun x => and_congr_right fun hx =>
      and_congr_right fun _ =>
      ⟨fun ⟨p2, _, hp, U, hU, hPU, h1, h2⟩ => ⟨U, hU, hp ▸ hPU, h1, h2⟩,
       fun ⟨U, hU, hPU, h1, h2⟩ =>
        ⟨ZFSet.pair x k, ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩, rfl, U, hU, hPU, h1, h2⟩⟩
  have hBcFunc : ZFSet.IsFunc (ZFSet.prod C ZFSet.omega) (TransitiveModel.powersetIn M C) Bc := by
    refine ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩
    obtain ⟨a, ha, k, hk, rfl⟩ := ZFSet.mem_prod.mp hpr
    obtain ⟨x, hx, hxa⟩ := hψBij.2.2 a ha
    have hU := pair_apply_mem (isFunction_of_isFunc hBFunc)
      (dom_eq_of_isFunc hBFunc ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩)
    have hUM := ((TransitiveModel.mem_powersetIn hDM).mp
      (apply_mem_codomain hBFunc (ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩))).1
    let V := ZFSet.sep (fun w => ∃ z ∈ apply B (ZFSet.pair x k), ZFSet.pair z w ∈ ψ) C
    have hVM : V ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ z ∈ ρ 1, ZFSet.pair z (ρ 0) ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
      have hD1 := hRaw.toDefinable1 (M := M) [apply B (ZFSet.pair x k), ψ] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        hCM
    have hVPow : V ∈ TransitiveModel.powersetIn M C :=
      (TransitiveModel.mem_powersetIn hCM).mpr ⟨hVM, ZFSet.sep_subset⟩
    refine ⟨V, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hVPow⟩,
      a, ha, k, hk, V, hVPow, rfl, x, hx, hxa, _, mem_ran.mpr ⟨_, hU⟩, hU,
      fun w hw => (ZFSet.mem_sep.mp hw).2,
      fun z hz w hw hzw => ZFSet.mem_sep.mpr ⟨hw, z, hz, hzw⟩⟩, fun V' hV' => ?_⟩
    obtain ⟨_, a', _, k', _, V1, hV1Pow, hEq, x', hx', hx'a, U', _, hU', hF, hB'⟩ :=
      ZFSet.mem_sep.mp hV'
    obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
    have hxEq : x' = x := hψBij.1.2 x' hx' x hx a ha hx'a hxa
    rw [hxEq] at hU'
    have hUEq : U' = apply B (ZFSet.pair x k) := (isFunction_of_isFunc hBFunc).2 _ U' _ hU' hU
    rw [hUEq] at hF hB'
    have hV1Sub := ((TransitiveModel.mem_powersetIn hCM).mp hV1Pow).2
    ext w; rw [ZFSet.mem_sep]
    exact ⟨fun hw => ⟨hV1Sub hw, hF w hw⟩, fun ⟨hwC, z, hz, hzw⟩ => hB' z hz w hwC hzw⟩
  have hBcCnt :
      Bc ∈ cntSubsetsIn M (ZFSet.prod (ZFSet.prod S ZFSet.omega) (cntSubsetsIn M S)) := by
    have hAM := TransitiveModel.prod_mem (TransitiveModel.prod_mem hSM hW) (cntSubsetsIn_mem hSM)
    refine (mem_cntSubsetsIn hAM).mpr ⟨hBcM, fun pr hpr => ?_, ?_⟩
    · obtain ⟨p1, hp1, V, hV, rfl⟩ := ZFSet.mem_prod.mp (hBcFunc.1 hpr)
      obtain ⟨a, ha, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp1
      obtain ⟨hVM, hVSub⟩ := (TransitiveModel.mem_powersetIn hCM).mp hV
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hCSubS ha, hk⟩,
        (mem_cntSubsetsIn hSM).mpr ⟨hVM, fun z hz => hCSubS (hVSub hz),
          isCountableIn_of_subset hVM hCM hVSub hCCnt⟩⟩
    · have hCWM := TransitiveModel.prod_mem hCM hW
      have hCWCnt : IsCountableIn M (ZFSet.prod C ZFSet.omega) :=
        hasInjectionIn_trans hCWM (TransitiveModel.prod_mem hW hW) hW
          (hasInjectionIn_prod_map hCM hW hW hW hCCnt (hasInjectionIn_refl hW))
          hasInjectionIn_omega_prod_omega
      let proj := ZFSet.sep (fun q => ∃ p1 ∈ ZFSet.prod C ZFSet.omega,
          ∃ V ∈ TransitiveModel.powersetIn M C, ZFSet.pair p1 V ∈ Bc ∧
          q = ZFSet.pair (ZFSet.pair p1 V) p1) (ZFSet.prod Bc (ZFSet.prod C ZFSet.omega))
      have hProjM : proj ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ p1 ∈ ρ 1, ∃ V ∈ ρ 2, ∃ pr ∈ ρ 3, pr = ZFSet.pair p1 V ∧ ρ 0 = ZFSet.pair pr p1) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
            ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 0 2 3))))
        have hD1 := hRaw.toDefinable1 (M := M)
          [ZFSet.prod C ZFSet.omega, TransitiveModel.powersetIn M C, Bc] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl <;> assumption)
        refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
          (TransitiveModel.prod_mem hBcM hCWM)
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun p1 => and_congr_right fun _ => exists_congr fun V =>
          and_congr_right fun _ => ⟨fun ⟨pr, hpr, hE, h0⟩ => ⟨hE ▸ hpr, hE ▸ h0⟩,
            fun ⟨hpr, h0⟩ => ⟨ZFSet.pair p1 V, hpr, rfl, h0⟩⟩
      have hProjInj : IsInjection Bc (ZFSet.prod C ZFSet.omega) proj :=
        ⟨⟨ZFSet.sep_subset, fun pr hpr => by
          obtain ⟨p1, hp1, V, hV, rfl⟩ := ZFSet.mem_prod.mp (hBcFunc.1 hpr)
          refine ⟨p1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hp1⟩,
            p1, hp1, V, hV, hpr, rfl⟩, fun p' hp' => ?_⟩
          obtain ⟨_, p2, _, V2, _, _, hE⟩ := ZFSet.mem_sep.mp hp'
          obtain ⟨hPr, rfl⟩ := ZFSet.pair_inj.mp hE
          exact (ZFSet.pair_inj.mp hPr).1.symm⟩,
         fun pr1 _ pr2 _ p1 _ h1 h2 => by
          obtain ⟨_, a1, _, V1, _, hIn1, hE1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨_, a2, _, V2, _, hIn2, hE2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
          rw [(isFunction_of_isFunc hBcFunc).2 p1 V1 V2 hIn1 hIn2]⟩
      exact isCountableIn_of_hasInjectionIn hBcM hCWM ⟨proj, hProjM, hProjInj⟩ hCWCnt
  refine ⟨Bc, hBcCnt, hBcFunc, fun x hx k hk z hz => ?_⟩
  have hxa := pair_apply_mem (isFunction_of_isFunc hψFunc) (dom_eq_of_isFunc hψFunc ▸ hx)
  have hzw := pair_apply_mem (isFunction_of_isFunc hψFunc) (dom_eq_of_isFunc hψFunc ▸ hz)
  have hP := pair_apply_mem (isFunction_of_isFunc hBcFunc)
    (dom_eq_of_isFunc hBcFunc ▸ ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hψFunc hx, hk⟩)
  obtain ⟨_, _, _, _, _, V, _, hEq, x', hx', hx'a, U, _, hU, hF, hB'⟩ := ZFSet.mem_sep.mp hP
  obtain ⟨hPr, hVEq⟩ := ZFSet.pair_inj.mp hEq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
  have hxEq : x' = x := hψBij.1.2 x' hx' x hx _ (apply_mem_codomain hψFunc hx) hx'a hxa
  rw [hxEq] at hU
  have hUEq : U = apply B (ZFSet.pair x k) :=
    (apply_eq_of_mem (isFunction_of_isFunc hBFunc) hU).symm
  rw [hUEq, ← hVEq] at hF hB'
  constructor
  · intro hzU; exact hB' z hzU _ (apply_mem_codomain hψFunc hz) hzw
  · intro hwV
    obtain ⟨z', hz'U, hz'w⟩ := hF _ hwV
    have hz'D := ((TransitiveModel.mem_powersetIn hDM).mp
      (apply_mem_codomain hBFunc (ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩))).2 hz'U
    have hEqZ : z' = z := hψBij.1.2 z' hz'D z hz _ (apply_mem_codomain hψFunc hz) hz'w hzw
    exact hEqZ ▸ hz'U

/-- Every `(p, α, n)` with `p = (D, (B1, B2)) ∈ P`, `α ∈ D \ d`, `n ∈ ω` has a canonical code
`c ∈ leftSepBaseCodeSpace M d`. -/
lemma exists_leftSepBase_code {d D B1 B2 α n : ZFSet.{u}} (hd2 : d ∈ aleph2In M)
    (hCond : IsLeftSepBaseCond M D B1 B2) (hαD : α ∈ D) (hαNd : α ∉ d) (hnW : n ∈ ZFSet.omega) :
    ∃ c ∈ leftSepBaseCodeSpace M d,
      LeftSepBaseHasCode M d (ZFSet.pair D (ZFSet.pair B1 B2)) α n c := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hdM : d ∈ M := hT h2M hd2
  have h0M : zfNat.{u} 0 ∈ M := hT hW (zfNat_mem_omega 0)
  have h1NatM : zfNat.{u} 1 ∈ M := hT hW (zfNat_mem_omega 1)
  have h2NatM : zfNat.{u} 2 ∈ M := hT hW (zfNat_mem_omega 2)
  obtain ⟨hDM, hDSub, hDCnt⟩ := (mem_cntSubsetsIn h2M).mp hCond.1
  let R := D ∩ d
  have hRM : R ∈ M := TransitiveModel.inter_mem hDM hdM
  have hRCnt : R ∈ cntSubsetsIn M d := (mem_cntSubsetsIn hdM).mpr
    ⟨hRM, fun _ h => (ZFSet.mem_inter.mp h).2,
      isCountableIn_of_subset hRM hDM (fun _ h => (ZFSet.mem_inter.mp h).1) hDCnt⟩
  let T := ZFSet.sep (fun x => x ∉ d) D
  have hTM : T ∈ M := by
    have hD1 := (PureDelta0.mem 0 1).not.toDefinable1 (M := M) [d] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hdM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hDM
  have hTOrd : ∀ x ∈ T, ZFSet.IsOrdinal x := fun x hx =>
    isOrdinal_aleph2In.mem (hDSub (ZFSet.mem_sep.mp hx).1)
  obtain ⟨hθM, g, hgM, hgBij, hgApp⟩ := ordCollapse_graph_mem hTM hTOrd
  let θ := ordType T
  have hθOrd : ZFSet.IsOrdinal θ := isOrdinal_ordType hTOrd
  have hTCnt : IsCountableIn M T := isCountableIn_of_subset hTM hDM ZFSet.sep_subset hDCnt
  have hθCnt : IsCountableIn M θ :=
    isCountableIn_of_hasSurjectionIn hθM hTM ⟨g, hgM, hgBij.2⟩ hTCnt
  have hθ1 : θ ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hθOrd (isOrdinal_aleph1In (M := M)) with hlt | hEq | hgt
    · exact hlt
    · have hC : HasInjectionIn M (aleph1In M) ZFSet.omega := hEq ▸ hθCnt
      exact (not_hasInjectionIn_cardSuccIn (M := M) hW hC).elim
    · exact (not_hasInjectionIn_cardSuccIn (M := M) hW
        (hasInjectionIn_trans h1M hθM hW
          (hasInjectionIn_of_subset h1M (hθOrd.isTransitive _ hgt)) hθCnt)).elim
  have hαT : α ∈ T := ZFSet.mem_sep.mpr ⟨hαD, hαNd⟩
  let αc := ordCollapse T α
  have hαcθ : αc ∈ θ := mem_ordType.mpr ⟨α, hαT, rfl⟩
  have hαc1 : αc ∈ aleph1In M := isOrdinal_aleph1In.isTransitive.mem_trans hαcθ hθ1
  -- Build `C := (R × {0}) ∪ (θ × {1}) ⊆ S := (d ∪ ω₁) × 2` and `ψ : D ↔ C` in `M`!
  let S := ZFSet.prod (d ∪ aleph1In M) (zfNat.{u} 2)
  have hSM : S ∈ M := TransitiveModel.prod_mem (TransitiveModel.union_mem hdM h1M) h2NatM
  let C := ZFSet.prod R {zfNat.{u} 0} ∪ ZFSet.prod θ {zfNat.{u} 1}
  have hCM : C ∈ M := TransitiveModel.union_mem
    (TransitiveModel.prod_mem hRM (TransitiveModel.singleton_mem h0M))
    (TransitiveModel.prod_mem hθM (TransitiveModel.singleton_mem h1NatM))
  have hCSubS : C ⊆ S := fun z hz => by
    rcases ZFSet.mem_union.mp hz with h1 | h2
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp h1
      rw [ZFSet.mem_singleton.mp hb]
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_inter.mp ha).2),
        (zfNat_mem_iff (m := 0) (n := 2)).mpr (by omega)⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp h2
      rw [ZFSet.mem_singleton.mp hb]
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inr
        (isOrdinal_aleph1In.isTransitive.mem_trans ha hθ1)),
        (zfNat_mem_iff (m := 1) (n := 2)).mpr (by omega)⟩
  let ψ := ZFSet.sep (fun pr =>
      (∃ r ∈ R, pr = ZFSet.pair r (ZFSet.pair r (zfNat.{u} 0))) ∨
      (∃ x ∈ T, ∃ ξ ∈ θ, ZFSet.pair x ξ ∈ g ∧ pr = ZFSet.pair x (ZFSet.pair ξ (zfNat.{u} 1))))
    (ZFSet.prod D C)
  have hψM : ψ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ r ∈ ρ 1, ∃ q ∈ ρ 6, q = ZFSet.pair r (ρ 4) ∧ ρ 0 = ZFSet.pair r q) ∨
        (∃ x ∈ ρ 2, ∃ ξ ∈ ρ 3, ZFSet.pair x ξ ∈ ρ 7 ∧
          ∃ q ∈ ρ 6, q = ZFSet.pair ξ (ρ 5) ∧ ρ 0 = ZFSet.pair x q)) :=
      (PureDelta0.bex 1 (PureDelta0.bex 7
        ((PureDelta0.isPair 1 6 0).and (PureDelta0.isPair 1 0 2)))).or
      (PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 9).and
        (PureDelta0.bex 8 ((PureDelta0.isPair 1 8 0).and (PureDelta0.isPair 2 0 3))))))
    have hD1 := hRaw.toDefinable1 (M := M) [R, T, θ, zfNat.{u} 0, zfNat.{u} 1, C, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hDM hCM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine or_congr (exists_congr fun r => and_congr_right fun hr =>
      ⟨fun ⟨q, _, hq, h0⟩ => hq ▸ h0, fun h0 =>
        ⟨ZFSet.pair r (zfNat 0), ZFSet.mem_union.mpr (Or.inl (ZFSet.pair_mem_prod.mpr
          ⟨hr, ZFSet.mem_singleton.mpr rfl⟩)), rfl, h0⟩⟩)
      (exists_congr fun x => and_congr_right fun _ => exists_congr fun ξ =>
        and_congr_right fun hξ => and_congr_right fun _ =>
        ⟨fun ⟨q, _, hq, h0⟩ => hq ▸ h0, fun h0 =>
          ⟨ZFSet.pair ξ (zfNat 1), ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr
            ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩)), rfl, h0⟩⟩)
  have hψFunc : ZFSet.IsFunc D C ψ := ⟨ZFSet.sep_subset, fun x hx => by
    by_cases hxd : x ∈ d
    · have hxR : x ∈ R := ZFSet.mem_inter.mpr ⟨hx, hxd⟩
      have hqC : ZFSet.pair x (zfNat 0) ∈ C :=
        ZFSet.mem_union.mpr (Or.inl (ZFSet.pair_mem_prod.mpr ⟨hxR, ZFSet.mem_singleton.mpr rfl⟩))
      refine ⟨ZFSet.pair x (zfNat 0), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hqC⟩,
        Or.inl ⟨x, hxR, rfl⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, ⟨r, _, hE⟩ | ⟨x', hx'T, _, _, _, hE⟩⟩ := ZFSet.mem_sep.mp hy
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; rfl
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hE; exact ((ZFSet.mem_sep.mp hx'T).2 hxd).elim
    · have hxT : x ∈ T := ZFSet.mem_sep.mpr ⟨hx, hxd⟩
      have hP := pair_apply_mem (isFunction_of_isFunc hgBij.1.1) (dom_eq_of_isFunc hgBij.1.1 ▸ hxT)
      have hξθ := apply_mem_codomain hgBij.1.1 hxT
      have hqC : ZFSet.pair (apply g x) (zfNat 1) ∈ C :=
        ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr ⟨hξθ, ZFSet.mem_singleton.mpr rfl⟩))
      refine ⟨ZFSet.pair (apply g x) (zfNat 1), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx,
        hqC⟩,
        Or.inr ⟨x, hxT, _, hξθ, hP, rfl⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, ⟨r, hrR, hE⟩ | ⟨x', _, ξ', _, hP', hE⟩⟩ := ZFSet.mem_sep.mp hy
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hE; exact (hxd (ZFSet.mem_inter.mp hrR).2).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
        rw [(isFunction_of_isFunc hgBij.1.1).2 x ξ' _ hP' hP]⟩
  have hψR : ∀ r ∈ R, apply ψ r = ZFSet.pair r (zfNat 0) := fun r hr =>
    apply_eq_of_mem (isFunction_of_isFunc hψFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_inter.mp hr).1,
        ZFSet.mem_union.mpr (Or.inl (ZFSet.pair_mem_prod.mpr ⟨hr, ZFSet.mem_singleton.mpr rfl⟩))⟩,
        Or.inl ⟨r, hr, rfl⟩⟩)
  have hψT : ∀ x ∈ T, apply ψ x = ZFSet.pair (ordCollapse T x) (zfNat 1) := fun x hx => by
    have hP := pair_apply_mem (isFunction_of_isFunc hgBij.1.1) (dom_eq_of_isFunc hgBij.1.1 ▸ hx)
    rw [hgApp x hx] at hP
    have hξθ : ordCollapse T x ∈ θ := mem_ordType.mpr ⟨x, hx, rfl⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hψFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hx).1,
        ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr ⟨hξθ, ZFSet.mem_singleton.mpr rfl⟩))⟩,
        Or.inr ⟨x, hx, _, hξθ, hP, rfl⟩⟩)
  have h01Ne : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by have := zfNat_injective h; omega
  have hψBij : IsBijection D C ψ :=
    ⟨⟨hψFunc, fun x1 hx1 x2 hx2 z _ h1 h2 => by
      have hEq : apply ψ x1 = apply ψ x2 :=
        (apply_eq_of_mem (isFunction_of_isFunc hψFunc) h1).trans
          (apply_eq_of_mem (isFunction_of_isFunc hψFunc) h2).symm
      by_cases h1d : x1 ∈ d <;> by_cases h2d : x2 ∈ d
      · rw [hψR x1 (ZFSet.mem_inter.mpr ⟨hx1, h1d⟩), hψR x2 (ZFSet.mem_inter.mpr ⟨hx2, h2d⟩)] at hEq
        exact (ZFSet.pair_inj.mp hEq).1
      · rw [hψR x1 (ZFSet.mem_inter.mpr ⟨hx1, h1d⟩), hψT x2 (ZFSet.mem_sep.mpr ⟨hx2, h2d⟩)] at hEq
        exact (h01Ne (ZFSet.pair_inj.mp hEq).2).elim
      · rw [hψT x1 (ZFSet.mem_sep.mpr ⟨hx1, h1d⟩), hψR x2 (ZFSet.mem_inter.mpr ⟨hx2, h2d⟩)] at hEq
        exact (h01Ne (ZFSet.pair_inj.mp hEq).2.symm).elim
      · have hx1T : x1 ∈ T := ZFSet.mem_sep.mpr ⟨hx1, h1d⟩
        have hx2T : x2 ∈ T := ZFSet.mem_sep.mpr ⟨hx2, h2d⟩
        rw [hψT x1 hx1T, hψT x2 hx2T] at hEq
        exact ordCollapse_inj_of_ordinals hTOrd hx1T hx2T (ZFSet.pair_inj.mp hEq).1⟩,
     ⟨hψFunc, fun z hz => by
      rcases ZFSet.mem_union.mp hz with h1 | h2
      · obtain ⟨r, hr, b, hb, rfl⟩ := ZFSet.mem_prod.mp h1
        rw [ZFSet.mem_singleton.mp hb]
        exact ⟨r, (ZFSet.mem_inter.mp hr).1, hψR r hr ▸
          pair_apply_mem (isFunction_of_isFunc hψFunc)
            (dom_eq_of_isFunc hψFunc ▸ (ZFSet.mem_inter.mp hr).1)⟩
      · obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp h2
        rw [ZFSet.mem_singleton.mp hb]
        obtain ⟨x, hxT, hEq⟩ := mem_ordType.mp hξ
        exact ⟨x, (ZFSet.mem_sep.mp hxT).1, hEq ▸ hψT x hxT ▸
          pair_apply_mem (isFunction_of_isFunc hψFunc)
            (dom_eq_of_isFunc hψFunc ▸ (ZFSet.mem_sep.mp hxT).1)⟩⟩⟩
  have hCCnt : IsCountableIn M C := isCountableIn_of_hasSurjectionIn hCM hDM ⟨ψ, hψM, hψBij.2⟩ hDCnt
  obtain ⟨B1c, hB1cIn, hB1cFunc, hB1cIso⟩ :=
    push_leftSepBase_base_along_bij hDM hCM hSM hψM hCond.2.1 hCSubS hCCnt hψBij hCond.2.2.2.1.1
  obtain ⟨B2c, hB2cIn, hB2cFunc, hB2cIso⟩ :=
    push_leftSepBase_base_along_bij hDM hCM hSM hψM hCond.2.2.1 hCSubS hCCnt hψBij hCond.2.2.2.2.1
  let Ec := ZFSet.sep (fun z => ∃ x ∈ D, x ∈ limitOrdsOmega2 M ∧ ZFSet.pair x z ∈ ψ) C
  have hEcM : Ec ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, x ∈ ρ 2 ∧ ZFSet.pair x (ρ 0) ∈ ρ 3) :=
      PureDelta0.bex 1 ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 0 1 4))
    have hD1 := hRaw.toDefinable1 (M := M) [D, limitOrdsOmega2 M, ψ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hDM
      · exact limitOrdsOmega2_mem
      · exact hψM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hCM
  have hEcIn : Ec ∈ cntSubsetsIn M S := (mem_cntSubsetsIn hSM).mpr
    ⟨hEcM, fun z hz => hCSubS (ZFSet.mem_sep.mp hz).1,
      isCountableIn_of_subset hEcM hCM ZFSet.sep_subset hCCnt⟩
  let c := ZFSet.pair R (ZFSet.pair θ (ZFSet.pair B1c (ZFSet.pair B2c
    (ZFSet.pair Ec (ZFSet.pair αc n)))))
  have hcIn : c ∈ leftSepBaseCodeSpace M d := ZFSet.pair_mem_prod.mpr ⟨hRCnt,
    ZFSet.pair_mem_prod.mpr ⟨hθ1, ZFSet.pair_mem_prod.mpr ⟨hB1cIn,
      ZFSet.pair_mem_prod.mpr ⟨hB2cIn, ZFSet.pair_mem_prod.mpr ⟨hEcIn,
        ZFSet.pair_mem_prod.mpr ⟨hαc1, hnW⟩⟩⟩⟩⟩⟩
  refine ⟨c, hcIn, D, B1, B2, rfl, hCond, hαD, hαNd, hnW, R, θ, B1c, B2c, Ec, αc, rfl, hcIn, rfl,
    ψ, hψM, hψBij, hψR, fun x hx hxd =>
      ⟨ordCollapse T x, mem_ordType.mpr ⟨x, ZFSet.mem_sep.mpr ⟨hx, hxd⟩, rfl⟩,
      hψT x (ZFSet.mem_sep.mpr ⟨hx, hxd⟩)⟩,
    fun x hx hxd y hy hyd ξ1 _ ξ2 _ h1 h2 => by
      rw [hψT x (ZFSet.mem_sep.mpr ⟨hx, hxd⟩)] at h1
      rw [hψT y (ZFSet.mem_sep.mpr ⟨hy, hyd⟩)] at h2
      rw [← (ZFSet.pair_inj.mp h1).1, ← (ZFSet.pair_inj.mp h2).1]
      exact (ordCollapse_mem_iff_of_ordinals hTOrd (ZFSet.mem_sep.mpr ⟨hx, hxd⟩)
        (ZFSet.mem_sep.mpr ⟨hy, hyd⟩)).symm,
    hψT α hαT, fun z => by
      rw [ZFSet.mem_sep]; constructor
      · rintro ⟨_, x, hxD, hxE, hxz⟩
        exact ⟨x, hxD, hxE, (apply_eq_of_mem (isFunction_of_isFunc hψFunc) hxz).symm⟩
      · rintro ⟨x, hxD, hxE, rfl⟩
        exact ⟨apply_mem_codomain hψFunc hxD, x, hxD, hxE,
          pair_apply_mem (isFunction_of_isFunc hψFunc) (dom_eq_of_isFunc hψFunc ▸ hxD)⟩,
    hB1cFunc, hB1cIso, hB2cFunc, hB2cIso⟩

/-- Uniqueness of the canonical code of `(p, α, n)` over `d`. -/
lemma leftSepBaseHasCode_unique {d p α n c1 c2 : ZFSet.{u}}
    (h1 : LeftSepBaseHasCode M d p α n c1) (h2 : LeftSepBaseHasCode M d p α n c2) : c1 = c2 := by
  obtain ⟨D, B1, B2, rfl, hCond, _, _, _, R1, θ1, B1c1, B2c1, Ec1, αc1, rfl, hc1In, hR1,
    ψ1, hψ1M, hBij1, hFix1, hTail1, hOrd1, hα1, hEc1, hF1a, hIso1a, hF1b, hIso1b⟩ := h1
  obtain ⟨D', B1', B2', hEqP, _, _, _, _, R2, θ2, B1c2, B2c2, Ec2, αc2, rfl, hc2In, hR2,
    ψ2, hψ2M, hBij2, hFix2, hTail2, hOrd2, hα2, hEc2, hF2a, hIso2a, hF2b, hIso2b⟩ := h2
  obtain ⟨rfl, hEqB⟩ := ZFSet.pair_inj.mp hEqP
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqB
  have hREq : R1 = R2 := hR1.trans hR2.symm
  subst hREq
  have hθ1Ord : ZFSet.IsOrdinal θ1 :=
    isOrdinal_aleph1In.mem (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hc1In).2).1
  have hθ2Ord : ZFSet.IsOrdinal θ2 :=
    isOrdinal_aleph1In.mem (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hc2In).2).1
  obtain ⟨hDM, hDSub, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hCond.1
  let T := ZFSet.sep (fun x => x ∉ d) D
  have hTOrd : ∀ x ∈ T, ZFSet.IsOrdinal x := fun x hx =>
    isOrdinal_aleph2In.mem (hDSub (ZFSet.mem_sep.mp hx).1)
  have h01Ne : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by have := zfNat_injective h; omega
  -- Extract the order-isomorphisms `g1 : T ↔ θ1` and `g2 : T ↔ θ2` from `ψ1, ψ2`!
  let g1 := ZFSet.sep (fun pr => ∃ x ∈ T, ∃ ξ ∈ θ1,
      ZFSet.pair x (ZFSet.pair ξ (zfNat.{u} 1)) ∈ ψ1 ∧ pr = ZFSet.pair x ξ) (ZFSet.prod T θ1)
  let g2 := ZFSet.sep (fun pr => ∃ x ∈ T, ∃ ξ ∈ θ2,
      ZFSet.pair x (ZFSet.pair ξ (zfNat.{u} 1)) ∈ ψ2 ∧ pr = ZFSet.pair x ξ) (ZFSet.prod T θ2)
  have hMkG : ∀ {θ ψ : ZFSet.{u}},
      let C := ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ {zfNat.{u} 1}
      IsBijection D C ψ →
      (∀ r ∈ R1, apply ψ r = ZFSet.pair r (zfNat.{u} 0)) →
      (∀ x ∈ D, x ∉ d → ∃ ξ ∈ θ, apply ψ x = ZFSet.pair ξ (zfNat.{u} 1)) →
      (∀ x ∈ D, x ∉ d → ∀ y ∈ D, y ∉ d → ∀ ξ1 ∈ θ, ∀ ξ2 ∈ θ,
        apply ψ x = ZFSet.pair ξ1 (zfNat.{u} 1) →
        apply ψ y = ZFSet.pair ξ2 (zfNat.{u} 1) → (x ∈ y ↔ ξ1 ∈ ξ2)) →
      let g := ZFSet.sep (fun pr => ∃ x ∈ T, ∃ ξ ∈ θ,
        ZFSet.pair x (ZFSet.pair ξ (zfNat.{u} 1)) ∈ ψ ∧ pr = ZFSet.pair x ξ) (ZFSet.prod T θ)
      IsBijection T θ g ∧
        (∀ x ∈ T, apply ψ x = ZFSet.pair (apply g x) (zfNat.{u} 1)) ∧
        (∀ a ∈ T, ∀ b ∈ T, a ∈ b ↔ apply g a ∈ apply g b) := by
    intro θ ψ C hBij hFix hTail hOrd g
    have hGF : ZFSet.IsFunc T θ g := ⟨ZFSet.sep_subset, fun x hxT => by
      obtain ⟨hxD, hxd⟩ := ZFSet.mem_sep.mp hxT
      obtain ⟨ξ, hξ, hEq⟩ := hTail x hxD hxd
      have hP : ZFSet.pair x (ZFSet.pair ξ (zfNat 1)) ∈ ψ := hEq ▸
        pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hxD)
      refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxT, hξ⟩, x, hxT, ξ, hξ, hP, rfl⟩,
        fun ξ' hξ' => ?_⟩
      obtain ⟨_, x', _, ξ1, _, hP', hE⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
      exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hBij.1.1).2 x _ _ hP' hP)).1⟩
    have hGApp : ∀ x ∈ T, apply ψ x = ZFSet.pair (apply g x) (zfNat 1) := fun x hxT => by
      obtain ⟨hxD, hxd⟩ := ZFSet.mem_sep.mp hxT
      obtain ⟨ξ, hξ, hEq⟩ := hTail x hxD hxd
      have hP : ZFSet.pair x (ZFSet.pair ξ (zfNat 1)) ∈ ψ := hEq ▸
        pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hxD)
      have hEqG : apply g x = ξ := apply_eq_of_mem (isFunction_of_isFunc hGF)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxT, hξ⟩, x, hxT, ξ, hξ, hP, rfl⟩)
      rw [hEqG]; exact hEq
    refine ⟨⟨⟨hGF, fun x1 hx1 x2 hx2 ξ hξ hP1 hP2 => by
      obtain ⟨_, _, _, _, _, h1', hE1⟩ := ZFSet.mem_sep.mp hP1
      obtain ⟨_, _, _, _, _, h2', hE2⟩ := ZFSet.mem_sep.mp hP2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      exact hBij.1.2 x1 (ZFSet.mem_sep.mp hx1).1 x2 (ZFSet.mem_sep.mp hx2).1 _
        (ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩)))
        h1' h2'⟩,
      ⟨hGF, fun ξ hξ => by
        obtain ⟨x, hxD, hxP⟩ := hBij.2.2 (ZFSet.pair ξ (zfNat 1))
          (ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩)))
        have hxd : x ∉ d := fun hIn => by
          have hR := hFix x (hR1 ▸ ZFSet.mem_inter.mpr ⟨hxD, hIn⟩)
          have hEq := hR.symm.trans (apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxP)
          exact h01Ne (ZFSet.pair_inj.mp hEq).2
        have hxT : x ∈ T := ZFSet.mem_sep.mpr ⟨hxD, hxd⟩
        exact ⟨x, hxT, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxT, hξ⟩, x, hxT, ξ, hξ, hxP,
          rfl⟩⟩⟩⟩,
      hGApp, fun a ha b hb => hOrd a (ZFSet.mem_sep.mp ha).1 (ZFSet.mem_sep.mp ha).2
        b (ZFSet.mem_sep.mp hb).1 (ZFSet.mem_sep.mp hb).2
        (apply g a) (apply_mem_codomain hGF ha) (apply g b) (apply_mem_codomain hGF hb)
        (hGApp a ha) (hGApp b hb)⟩
  obtain ⟨hg1Bij, hg1App, hg1Ord⟩ := hMkG hBij1 hFix1 hTail1 hOrd1
  obtain ⟨hg2Bij, hg2App, hg2Ord⟩ := hMkG hBij2 hFix2 hTail2 hOrd2
  obtain ⟨hθEq, hgEq⟩ := ordIso_unique hTOrd hθ1Ord hθ2Ord hg1Bij hg2Bij hg1Ord hg2Ord
  subst hθEq
  have hψEq : ∀ x ∈ D, apply ψ1 x = apply ψ2 x := fun x hxD => by
    by_cases hxd : x ∈ d
    · have hxR : x ∈ R1 := hR1 ▸ ZFSet.mem_inter.mpr ⟨hxD, hxd⟩
      rw [hFix1 x hxR, hFix2 x hxR]
    · have hxT : x ∈ T := ZFSet.mem_sep.mpr ⟨hxD, hxd⟩
      rw [hg1App x hxT, hg2App x hxT, hgEq x hxT]
  have hαcEq : αc1 = αc2 :=
    (ZFSet.pair_inj.mp (hα1.symm.trans ((hψEq α (by assumption)).trans hα2))).1
  have hEcEq : Ec1 = Ec2 := by
    ext z; rw [hEc1 z, hEc2 z]
    exact exists_congr fun x => and_congr_right fun hxD => and_congr_right fun _ =>
      by rw [hψEq x hxD]
  have hCM : ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1} ∈ M := by
    have hEq : ran ψ1 = ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1} := by
      ext z; rw [mem_ran]; constructor
      · rintro ⟨x, hxz⟩; exact (ZFSet.pair_mem_prod.mp (hBij1.1.1.1 hxz)).2
      · intro hz; obtain ⟨x, _, hxz⟩ := hBij1.2.2 z hz; exact ⟨x, hxz⟩
    exact hEq ▸ ran_mem hψ1M
  have hEqBase : ∀ {Bc1 Bc2 B : ZFSet.{u}},
      ZFSet.IsFunc (ZFSet.prod (ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1})
        ZFSet.omega) (TransitiveModel.powersetIn M
        (ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1})) Bc1 →
      ZFSet.IsFunc (ZFSet.prod (ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1})
        ZFSet.omega) (TransitiveModel.powersetIn M
        (ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1})) Bc2 →
      (∀ x ∈ D, ∀ k ∈ ZFSet.omega, ∀ z ∈ D,
        z ∈ apply B (ZFSet.pair x k) ↔ apply ψ1 z ∈ apply Bc1 (ZFSet.pair (apply ψ1 x) k)) →
      (∀ x ∈ D, ∀ k ∈ ZFSet.omega, ∀ z ∈ D,
        z ∈ apply B (ZFSet.pair x k) ↔ apply ψ2 z ∈ apply Bc2 (ZFSet.pair (apply ψ2 x) k)) →
      Bc1 = Bc2 := by
    intro Bc1 Bc2 B hF1 hF2 hI1 hI2
    have hVal : ∀ p ∈ ZFSet.prod (ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1})
        ZFSet.omega, apply Bc1 p = apply Bc2 p := by
      intro p hp
      obtain ⟨a, ha, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨x, hxD, hxa⟩ := hBij1.2.2 a ha
      have haEq : a = apply ψ1 x := (apply_eq_of_mem (isFunction_of_isFunc hBij1.1.1) hxa).symm
      ext w; constructor <;> intro hw
      · have hwC := ((TransitiveModel.mem_powersetIn hCM).mp (apply_mem_codomain hF1 hp)).2 hw
        obtain ⟨z, hzD, hzw⟩ := hBij1.2.2 w hwC
        have hwEq : w = apply ψ1 z := (apply_eq_of_mem (isFunction_of_isFunc hBij1.1.1) hzw).symm
        rw [haEq, hwEq] at hw ⊢
        rw [hψEq x hxD, hψEq z hzD]
        exact (hI2 x hxD k hk z hzD).mp ((hI1 x hxD k hk z hzD).mpr hw)
      · have hwC := ((TransitiveModel.mem_powersetIn hCM).mp (apply_mem_codomain hF2 hp)).2 hw
        obtain ⟨z, hzD, hzw⟩ := hBij1.2.2 w hwC
        have hwEq : w = apply ψ1 z := (apply_eq_of_mem (isFunction_of_isFunc hBij1.1.1) hzw).symm
        rw [haEq, hwEq] at hw ⊢
        rw [hψEq x hxD, hψEq z hzD] at hw
        exact (hI1 x hxD k hk z hzD).mp ((hI2 x hxD k hk z hzD).mpr hw)
    ext pr; constructor <;> intro hpr
    · obtain ⟨p, hp, V, _, rfl⟩ := ZFSet.mem_prod.mp (hF1.1 hpr)
      have hVEq := apply_eq_of_mem (isFunction_of_isFunc hF1) hpr
      rw [← hVEq, hVal p hp]
      exact pair_apply_mem (isFunction_of_isFunc hF2) (dom_eq_of_isFunc hF2 ▸ hp)
    · obtain ⟨p, hp, V, _, rfl⟩ := ZFSet.mem_prod.mp (hF2.1 hpr)
      have hVEq := apply_eq_of_mem (isFunction_of_isFunc hF2) hpr
      rw [← hVEq, ← hVal p hp]
      exact pair_apply_mem (isFunction_of_isFunc hF1) (dom_eq_of_isFunc hF1 ▸ hp)
  rw [hαcEq, hEcEq, hEqBase hF1a hF2a hIso1a hIso2a, hEqBase hF1b hF2b hIso1b hIso2b]

/-- Two triples `(p1, α1, n1)` and `(p2, α2, n2)` sharing the same canonical code `c` over `d`
have `n1 = n2` and `LeftSepBaseIsomOver M d p1 α1 p2 α2`. -/
lemma leftSepBaseIsomOver_of_same_code {d p1 α1 n1 p2 α2 n2 c : ZFSet.{u}}
    (h1 : LeftSepBaseHasCode M d p1 α1 n1 c) (h2 : LeftSepBaseHasCode M d p2 α2 n2 c) :
    n1 = n2 ∧ LeftSepBaseIsomOver M d p1 α1 p2 α2 := by
  obtain ⟨D1, B1a, B1b, rfl, hC1, hα1D, _, _, R1, θ1, B1c, B2c, Ec, αc, rfl, _, hR1,
    ψ1, hψ1M, hBij1, hFix1, _, _, hα1, hEc1, _, hIso1a, _, hIso1b⟩ := h1
  obtain ⟨D2, B2a, B2b, rfl, hC2, hα2D, _, _, R2, θ2, B1c', B2c', Ec', αc', hEqC, _, hR2,
    ψ2, hψ2M, hBij2, hFix2, _, _, hα2, hEc2, _, hIso2a, _, hIso2b⟩ := h2
  obtain ⟨rfl, hE1⟩ := ZFSet.pair_inj.mp hEqC
  obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp hE1
  obtain ⟨rfl, hE3⟩ := ZFSet.pair_inj.mp hE2
  obtain ⟨rfl, hE4⟩ := ZFSet.pair_inj.mp hE3
  obtain ⟨rfl, hE5⟩ := ZFSet.pair_inj.mp hE4
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE5
  obtain ⟨hD1M, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hC1.1
  obtain ⟨hD2M, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hC2.1
  let C := ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1}
  have hCM : C ∈ M := by
    have hRan := ran_mem hψ1M
    have hEq : ran ψ1 = C := by
      ext z; rw [mem_ran]; constructor
      · rintro ⟨x, hxz⟩; exact (ZFSet.pair_mem_prod.mp (hBij1.1.1.1 hxz)).2
      · intro hz; obtain ⟨x, _, hxz⟩ := hBij1.2.2 z hz; exact ⟨x, hxz⟩
    exact hEq ▸ hRan
  let φ := ZFSet.sep (fun pr => ∃ x ∈ D1, ∃ y ∈ D2, ∃ z ∈ C,
      ZFSet.pair x z ∈ ψ1 ∧ ZFSet.pair y z ∈ ψ2 ∧ pr = ZFSet.pair x y) (ZFSet.prod D1 D2)
  have hφM : φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ z ∈ ρ 3,
          ZFSet.pair x z ∈ ρ 4 ∧ ZFSet.pair y z ∈ ρ 5 ∧ ρ 0 = ZFSet.pair x y) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.pair_mem 2 0 7).and ((PureDelta0.pair_mem 1 0 8).and
          (PureDelta0.isPair 2 1 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [D1, D2, C, ψ1, ψ2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hD1M hD2M)
  have hφFunc : ZFSet.IsFunc D1 D2 φ := ⟨ZFSet.sep_subset, fun x hx => by
    have h1P := pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸ hx)
    have hzC := apply_mem_codomain hBij1.1.1 hx
    obtain ⟨y, hy, hyz⟩ := hBij2.2.2 _ hzC
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, x, hx, y, hy, _, hzC, h1P, hyz,
      rfl⟩,
      fun y' hy' => ?_⟩
    obtain ⟨_, _, _, y1, hy1, z1, _, h1', h2', hE⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    have hzEq : z1 = apply ψ1 x := (isFunction_of_isFunc hBij1.1.1).2 x z1 _ h1' h1P
    rw [hzEq] at h2'
    exact hBij2.1.2 y' hy1 y hy _ hzC h2' hyz⟩
  have hψ2φ : ∀ x ∈ D1, apply ψ2 (apply φ x) = apply ψ1 x := fun x hx => by
    have hP := pair_apply_mem (isFunction_of_isFunc hφFunc) (dom_eq_of_isFunc hφFunc ▸ hx)
    obtain ⟨_, _, _, _, _, z, _, h1', h2', hE⟩ := ZFSet.mem_sep.mp hP
    obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hE
    rw [hY, apply_eq_of_mem (isFunction_of_isFunc hBij2.1.1) h2',
      apply_eq_of_mem (isFunction_of_isFunc hBij1.1.1) h1']
  have hφBij : IsBijection D1 D2 φ :=
    ⟨⟨hφFunc, fun x1 hx1 x2 hx2 y hy h1' h2' => by
      have hEq : apply ψ1 x1 = apply ψ1 x2 := by
        rw [← hψ2φ x1 hx1, ← hψ2φ x2 hx2, apply_eq_of_mem (isFunction_of_isFunc hφFunc) h1',
          apply_eq_of_mem (isFunction_of_isFunc hφFunc) h2']
      exact hBij1.1.2 x1 hx1 x2 hx2 _ (apply_mem_codomain hBij1.1.1 hx1)
        (pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸ hx1))
        (hEq ▸ pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸ hx2))⟩,
     ⟨hφFunc, fun y hy => by
      have hzC := apply_mem_codomain hBij2.1.1 hy
      obtain ⟨x, hx, hxz⟩ := hBij1.2.2 _ hzC
      exact ⟨x, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, x, hx, y, hy, _, hzC, hxz,
        pair_apply_mem (isFunction_of_isFunc hBij2.1.1) (dom_eq_of_isFunc hBij2.1.1 ▸ hy), rfl⟩⟩⟩⟩
  refine ⟨rfl, D1, B1a, B1b, rfl, hC1, D2, B2a, B2b, rfl, hC2, φ, hφM, hφBij,
    fun r hr hd => by
      have hrR : r ∈ R1 := hR1 ▸ ZFSet.mem_inter.mpr ⟨hr, hd⟩
      have hrD2 : r ∈ D2 := (ZFSet.mem_inter.mp (hR2 ▸ hrR)).1
      refine ⟨hrD2, hBij2.1.2 (apply φ r) (apply_mem_codomain hφFunc hr) r hrD2 _
        (apply_mem_codomain hBij1.1.1 hr) ?_ ?_⟩
      · rw [← hψ2φ r hr]
        exact pair_apply_mem (isFunction_of_isFunc hBij2.1.1)
          (dom_eq_of_isFunc hBij2.1.1 ▸ apply_mem_codomain hφFunc hr)
      · rw [hFix1 r hrR, ← hFix2 r hrR]
        exact pair_apply_mem (isFunction_of_isFunc hBij2.1.1) (dom_eq_of_isFunc hBij2.1.1 ▸ hrD2),
    fun r hr hd => (ZFSet.mem_inter.mp (hR1 ▸ (hR2 ▸ ZFSet.mem_inter.mpr ⟨hr, hd⟩))).1,
    fun x hx => by
      have h1E : x ∈ limitOrdsOmega2 M ↔ apply ψ1 x ∈ Ec := ⟨fun h => (hEc1 _).mpr ⟨x, hx, h, rfl⟩,
        fun h => by
          obtain ⟨x', hx', hx'E, hEq⟩ := (hEc1 _).mp h
          have hxx' := hBij1.1.2 x hx x' hx' _ (apply_mem_codomain hBij1.1.1 hx)
            (pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸ hx))
            (hEq ▸ pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸
              hx'))
          exact hxx' ▸ hx'E⟩
      have h2E : apply φ x ∈ limitOrdsOmega2 M ↔ apply ψ2 (apply φ x) ∈ Ec :=
        ⟨fun h => (hEc2 _).mpr ⟨apply φ x, apply_mem_codomain hφFunc hx, h, rfl⟩,
         fun h => by
          obtain ⟨y', hy', hy'E, hEq⟩ := (hEc2 _).mp h
          have hyy' := hBij2.1.2 (apply φ x) (apply_mem_codomain hφFunc hx) y' hy' _
            (apply_mem_codomain hBij2.1.1 (apply_mem_codomain hφFunc hx))
            (pair_apply_mem (isFunction_of_isFunc hBij2.1.1)
              (dom_eq_of_isFunc hBij2.1.1 ▸ apply_mem_codomain hφFunc hx))
            (hEq ▸ pair_apply_mem (isFunction_of_isFunc hBij2.1.1) (dom_eq_of_isFunc hBij2.1.1 ▸
              hy'))
          exact hyy' ▸ hy'E⟩
      rw [h1E, h2E, hψ2φ x hx],
    fun x hx k hk z hz => by
      rw [hIso1a x hx k hk z hz,
        hIso2a _ (apply_mem_codomain hφFunc hx) k hk _ (apply_mem_codomain hφFunc hz),
        hψ2φ x hx, hψ2φ z hz],
    fun x hx k hk z hz => by
      rw [hIso1b x hx k hk z hz,
        hIso2b _ (apply_mem_codomain hφFunc hx) k hk _ (apply_mem_codomain hφFunc hz),
        hψ2φ x hx, hψ2φ z hz],
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1D, hα2D⟩, α1, hα1D, α2, hα2D,
      ZFSet.pair αc (zfNat 1), hα1 ▸ apply_mem_codomain hBij1.1.1 hα1D,
      hα1 ▸ pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸ hα1D),
      hα2 ▸ pair_apply_mem (isFunction_of_isFunc hBij2.1.1) (dom_eq_of_isFunc hBij2.1.1 ▸ hα2D),
        rfl⟩⟩

end

end TopologyByExample.Forcing
