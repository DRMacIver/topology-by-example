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
public import TopologyByExample.Forcing.LeftSeparated.Limits
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# Amalgamation of isomorphic conditions

Let the common part of two conditions be an initial segment of both, let the rest of the first lie
below the rest of the second, and let the conditions be isomorphic over the common part. Then they
have a common extension. We can also arrange that in the extension a given basic set of the first
condition at a point outside the common part contains the corresponding basic set of the second. In
the second base this basic set must not contain limit ordinals.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Proves membership of the amalgamated graph `Br ∈ M`. -/
private lemma leftSep_amalgamate_mem {Dp Bp Dq Bq U0 V0 : ZFSet.{u}}
    (hDpM : Dp ∈ M) (hDqM : Dq ∈ M)
    (hBpM : Bp ∈ M) (hBqM : Bq ∈ M) (hU0M : U0 ∈ M) (hV0M : V0 ∈ M) :
    ZFSet.sep (fun pr => ∃ α ∈ Dp ∪ Dq, ∃ n ∈ ZFSet.omega,
      ∃ U ∈ TransitiveModel.powersetIn M (Dp ∪ Dq), pr = ZFSet.pair (ZFSet.pair α n) U ∧
      ((α ∈ Dp ∧ α ∈ Dq ∧ ∃ Up ∈ ran Bp, ZFSet.pair (ZFSet.pair α n) Up ∈ Bp ∧
          ∃ Uq ∈ ran Bq, ZFSet.pair (ZFSet.pair α n) Uq ∈ Bq ∧
          (∀ z ∈ U, z ∈ Up ∨ z ∈ Uq) ∧ (∀ z ∈ Up, z ∈ U) ∧ (∀ z ∈ Uq, z ∈ U)) ∨
       (α ∈ Dp ∧ α ∉ Dq ∧ ∃ Up ∈ ran Bp, ZFSet.pair (ZFSet.pair α n) Up ∈ Bp ∧
          (((∃ u ∈ U0, u = u) ∧ ∀ u ∈ U0, u ∈ Up) →
            (∀ z ∈ U, z ∈ Up ∨ z ∈ V0) ∧ (∀ z ∈ Up, z ∈ U) ∧ (∀ z ∈ V0, z ∈ U)) ∧
          (¬ ((∃ u ∈ U0, u = u) ∧ ∀ u ∈ U0, u ∈ Up) →
            (∀ z ∈ U, z ∈ Up) ∧ (∀ z ∈ Up, z ∈ U))) ∨
       (α ∉ Dp ∧ α ∈ Dq ∧ ∃ Uq ∈ ran Bq, ZFSet.pair (ZFSet.pair α n) Uq ∈ Bq ∧
          (∀ z ∈ U, z ∈ Uq) ∧ (∀ z ∈ Uq, z ∈ U))))
    (ZFSet.prod (ZFSet.prod (Dp ∪ Dq) ZFSet.omega) (TransitiveModel.powersetIn M (Dp ∪ Dq)))
      ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hDrM : Dp ∪ Dq ∈ M := TransitiveModel.union_mem hDpM hDqM
  have hPDrM := TransitiveModel.powersetIn_mem hDrM
  have hDisj1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 3 ∈ ρ 8 ∧ ρ 3 ∈ ρ 9 ∧ ∃ Up ∈ ran (ρ 10), ZFSet.pair (ρ 0) Up ∈ ρ 10 ∧
        ∃ Uq ∈ ran (ρ 11), ZFSet.pair (ρ 0) Uq ∈ ρ 11 ∧
        (∀ z ∈ ρ 1, z ∈ Up ∨ z ∈ Uq) ∧ (∀ z ∈ Up, z ∈ ρ 1) ∧ (∀ z ∈ Uq, z ∈ ρ 1)) :=
    (PureDelta0.mem 3 8).and ((PureDelta0.mem 3 9).and
      (PureDelta0.bex_ran 10 ((PureDelta0.pair_mem 1 0 11).and
        (PureDelta0.bex_ran 12 ((PureDelta0.pair_mem 2 0 13).and
          ((PureDelta0.ball 3 ((PureDelta0.mem 0 2).or (PureDelta0.mem 0 1))).and
          ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
            (PureDelta0.ball 0 (PureDelta0.mem 0 4)))))))))
  have hDisj2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 3 ∈ ρ 8 ∧ ρ 3 ∉ ρ 9 ∧ ∃ Up ∈ ran (ρ 10), ZFSet.pair (ρ 0) Up ∈ ρ 10 ∧
        (((∃ u ∈ ρ 12, u = u) ∧ ∀ u ∈ ρ 12, u ∈ Up) →
          (∀ z ∈ ρ 1, z ∈ Up ∨ z ∈ ρ 13) ∧ (∀ z ∈ Up, z ∈ ρ 1) ∧ (∀ z ∈ ρ 13, z ∈ ρ 1)) ∧
        (¬ ((∃ u ∈ ρ 12, u = u) ∧ ∀ u ∈ ρ 12, u ∈ Up) →
          (∀ z ∈ ρ 1, z ∈ Up) ∧ (∀ z ∈ Up, z ∈ ρ 1))) :=
    (PureDelta0.mem 3 8).and ((PureDelta0.mem 3 9).not.and
      (PureDelta0.bex_ran 10 ((PureDelta0.pair_mem 1 0 11).and
        ((((PureDelta0.bex 13 (PureDelta0.eq 0 0)).and
            (PureDelta0.ball 13 (PureDelta0.mem 0 1))).imp
          ((PureDelta0.ball 2 ((PureDelta0.mem 0 1).or (PureDelta0.mem 0 15))).and
          ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
            (PureDelta0.ball 14 (PureDelta0.mem 0 3))))).and
         (((PureDelta0.bex 13 (PureDelta0.eq 0 0)).and
            (PureDelta0.ball 13 (PureDelta0.mem 0 1))).not.imp
          ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and
            (PureDelta0.ball 0 (PureDelta0.mem 0 3))))))))
  have hDisj3 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 3 ∉ ρ 8 ∧ ρ 3 ∈ ρ 9 ∧ ∃ Uq ∈ ran (ρ 11), ZFSet.pair (ρ 0) Uq ∈ ρ 11 ∧
        (∀ z ∈ ρ 1, z ∈ Uq) ∧ (∀ z ∈ Uq, z ∈ ρ 1)) :=
    (PureDelta0.mem 3 8).not.and ((PureDelta0.mem 3 9).and
      (PureDelta0.bex_ran 11 ((PureDelta0.pair_mem 1 0 12).and
        ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and
          (PureDelta0.ball 0 (PureDelta0.mem 0 3))))))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ α ∈ ρ 1, ∃ n ∈ ρ 2, ∃ U ∈ ρ 3,
        ∃ p ∈ ρ 10, p = ZFSet.pair α n ∧ ρ 0 = ZFSet.pair p U ∧
        ((α ∈ ρ 4 ∧ α ∈ ρ 5 ∧ ∃ Up ∈ ran (ρ 6), ZFSet.pair p Up ∈ ρ 6 ∧
            ∃ Uq ∈ ran (ρ 7), ZFSet.pair p Uq ∈ ρ 7 ∧
            (∀ z ∈ U, z ∈ Up ∨ z ∈ Uq) ∧ (∀ z ∈ Up, z ∈ U) ∧ (∀ z ∈ Uq, z ∈ U)) ∨
         (α ∈ ρ 4 ∧ α ∉ ρ 5 ∧ ∃ Up ∈ ran (ρ 6), ZFSet.pair p Up ∈ ρ 6 ∧
            (((∃ u ∈ ρ 8, u = u) ∧ ∀ u ∈ ρ 8, u ∈ Up) →
              (∀ z ∈ U, z ∈ Up ∨ z ∈ ρ 9) ∧ (∀ z ∈ Up, z ∈ U) ∧ (∀ z ∈ ρ 9, z ∈ U)) ∧
            (¬ ((∃ u ∈ ρ 8, u = u) ∧ ∀ u ∈ ρ 8, u ∈ Up) →
              (∀ z ∈ U, z ∈ Up) ∧ (∀ z ∈ Up, z ∈ U))) ∨
         (α ∉ ρ 4 ∧ α ∈ ρ 5 ∧ ∃ Uq ∈ ran (ρ 7), ZFSet.pair p Uq ∈ ρ 7 ∧
            (∀ z ∈ U, z ∈ Uq) ∧ (∀ z ∈ Uq, z ∈ U)))) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 13
      ((PureDelta0.isPair 3 2 0).and ((PureDelta0.isPair 0 1 4).and
        (hDisj1.or (hDisj2.or hDisj3)))))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [Dp ∪ Dq, ZFSet.omega, TransitiveModel.powersetIn M (Dp ∪ Dq), Dp, Dq, Bp, Bq, U0, V0,
      ZFSet.prod (Dp ∪ Dq) ZFSet.omega]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hDrM
      · exact hW
      · exact hPDrM
      · exact hDpM
      · exact hDqM
      · exact hBpM
      · exact hBqM
      · exact hU0M
      · exact hV0M
      · exact TransitiveModel.prod_mem hDrM hW)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem (TransitiveModel.prod_mem hDrM hW) hPDrM)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun α => and_congr_right fun hα =>
    exists_congr fun n => and_congr_right fun hn =>
    exists_congr fun U => and_congr_right fun _ =>
    ⟨fun ⟨p, _, hp, h0, hBody⟩ => ⟨hp ▸ h0, hp ▸ hBody⟩,
     fun ⟨h0, hBody⟩ => ⟨ZFSet.pair α n, ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩, rfl, h0, hBody⟩⟩

/-- There is a function `Br ∈ M` on `(Dp ∪ Dq) × ω` with `Br(α, n) = Bp(α, n) ∪ Bq(α, n)` for
`α ∈ Dp ∩ Dq` and `Br(α, n) = Bq(α, n)` for `α ∈ Dq \ Dp`. For `α ∈ Dp \ Dq` the set `Br(α, n)` is
`Bp(α, n) ∪ V0` if `∅ ≠ U0 ⊆ Bp(α, n)`, and `Bp(α, n)` otherwise. -/
private lemma leftSep_amalgamate_mk {E Dp Bp Dq Bq U0 V0 : ZFSet.{u}}
    (hDp : Dp ∈ cntSubsetsIn M (aleph2In M)) (hDq : Dq ∈ cntSubsetsIn M (aleph2In M))
    (hBpM : Bp ∈ M) (hBqM : Bq ∈ M) (hU0M : U0 ∈ M) (hV0M : V0 ∈ M)
    (hBaseP : IsLeftSepBase M E Dp Bp) (hBaseQ : IsLeftSepBase M E Dq Bq)
    (hV0Sub : V0 ⊆ Dq) :
    ∃ Br ∈ M, ZFSet.IsFunc (ZFSet.prod (Dp ∪ Dq) ZFSet.omega)
        (TransitiveModel.powersetIn M (Dp ∪ Dq)) Br ∧
      (∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega,
        apply Br (ZFSet.pair α n) = apply Bp (ZFSet.pair α n) ∪ apply Bq (ZFSet.pair α n)) ∧
      (∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega, ∀ z,
        z ∈ apply Br (ZFSet.pair α n) ↔
          z ∈ apply Bp (ZFSet.pair α n) ∨
            (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n) ∧ z ∈ V0)) ∧
      (∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega,
        apply Br (ZFSet.pair α n) = apply Bq (ZFSet.pair α n)) := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨hDpM, _, _⟩ := (mem_cntSubsetsIn h2M).mp hDp
  obtain ⟨hDqM, _, _⟩ := (mem_cntSubsetsIn h2M).mp hDq
  have hDrM : Dp ∪ Dq ∈ M := TransitiveModel.union_mem hDpM hDqM
  let Br := ZFSet.sep (fun pr => ∃ α ∈ Dp ∪ Dq, ∃ n ∈ ZFSet.omega,
      ∃ U ∈ TransitiveModel.powersetIn M (Dp ∪ Dq), pr = ZFSet.pair (ZFSet.pair α n) U ∧
      ((α ∈ Dp ∧ α ∈ Dq ∧ ∃ Up ∈ ran Bp, ZFSet.pair (ZFSet.pair α n) Up ∈ Bp ∧
          ∃ Uq ∈ ran Bq, ZFSet.pair (ZFSet.pair α n) Uq ∈ Bq ∧
          (∀ z ∈ U, z ∈ Up ∨ z ∈ Uq) ∧ (∀ z ∈ Up, z ∈ U) ∧ (∀ z ∈ Uq, z ∈ U)) ∨
       (α ∈ Dp ∧ α ∉ Dq ∧ ∃ Up ∈ ran Bp, ZFSet.pair (ZFSet.pair α n) Up ∈ Bp ∧
          (((∃ u ∈ U0, u = u) ∧ ∀ u ∈ U0, u ∈ Up) →
            (∀ z ∈ U, z ∈ Up ∨ z ∈ V0) ∧ (∀ z ∈ Up, z ∈ U) ∧ (∀ z ∈ V0, z ∈ U)) ∧
          (¬ ((∃ u ∈ U0, u = u) ∧ ∀ u ∈ U0, u ∈ Up) →
            (∀ z ∈ U, z ∈ Up) ∧ (∀ z ∈ Up, z ∈ U))) ∨
       (α ∉ Dp ∧ α ∈ Dq ∧ ∃ Uq ∈ ran Bq, ZFSet.pair (ZFSet.pair α n) Uq ∈ Bq ∧
          (∀ z ∈ U, z ∈ Uq) ∧ (∀ z ∈ Uq, z ∈ U))))
    (ZFSet.prod (ZFSet.prod (Dp ∪ Dq) ZFSet.omega) (TransitiveModel.powersetIn M (Dp ∪ Dq)))
  have hBrM : Br ∈ M := leftSep_amalgamate_mem hDpM hDqM hBpM hBqM hU0M hV0M
  have hSubP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega,
      apply Bp (ZFSet.pair α n) ∈ M ∧ apply Bp (ZFSet.pair α n) ⊆ Dp := fun α hα n hn =>
    (TransitiveModel.mem_powersetIn hDpM).mp
      (apply_mem_codomain hBaseP.1 (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))
  have hSubQ : ∀ α ∈ Dq, ∀ n ∈ ZFSet.omega,
      apply Bq (ZFSet.pair α n) ∈ M ∧ apply Bq (ZFSet.pair α n) ⊆ Dq := fun α hα n hn =>
    (TransitiveModel.mem_powersetIn hDqM).mp
      (apply_mem_codomain hBaseQ.1 (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))
  have hNeIff : (∃ u ∈ U0, u = u) ↔ U0 ≠ ∅ :=
    ⟨fun ⟨u, hu, _⟩ h0 => ZFSet.notMem_empty u (h0 ▸ hu), fun hne => by
      by_contra h; push Not at h; apply hne; ext u
      simp only [ZFSet.notMem_empty, iff_false]; exact fun hu => h u hu rfl⟩
  have hBrFunc : ZFSet.IsFunc (ZFSet.prod (Dp ∪ Dq) ZFSet.omega)
      (TransitiveModel.powersetIn M (Dp ∪ Dq)) Br := by
    refine ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩
    obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hpr
    by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
    · have hPp := pair_apply_mem (isFunction_of_isFunc hBaseP.1)
        (dom_eq_of_isFunc hBaseP.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hαP, hn⟩)
      have hPq := pair_apply_mem (isFunction_of_isFunc hBaseQ.1)
        (dom_eq_of_isFunc hBaseQ.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hαQ, hn⟩)
      have hU := (TransitiveModel.mem_powersetIn hDrM).mpr
        ⟨TransitiveModel.union_mem (hSubP α hαP n hn).1 (hSubQ α hαQ n hn).1,
          fun z hz => (ZFSet.mem_union.mp hz).elim
            (fun h => ZFSet.mem_union.mpr (Or.inl ((hSubP α hαP n hn).2 h)))
            (fun h => ZFSet.mem_union.mpr (Or.inr ((hSubQ α hαQ n hn).2 h)))⟩
      refine ⟨apply Bp (ZFSet.pair α n) ∪ apply Bq (ZFSet.pair α n),
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hU⟩, α, hα, n, hn, _, hU, rfl,
          Or.inl ⟨hαP, hαQ, _, mem_ran.mpr ⟨_, hPp⟩, hPp, _, mem_ran.mpr ⟨_, hPq⟩, hPq,
            fun z hz => ZFSet.mem_union.mp hz,
            fun z hz => ZFSet.mem_union.mpr (Or.inl hz),
            fun z hz => ZFSet.mem_union.mpr (Or.inr hz)⟩⟩, fun U' hU' => ?_⟩
      obtain ⟨_, α', _, n', _, U1, _, hEq, hC⟩ := ZFSet.mem_sep.mp hU'
      obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      rcases hC with ⟨_, _, Up, _, hUp, Uq, _, hUq, hF, h1, h2⟩ | ⟨_, hNQ, _⟩ | ⟨hNP, _⟩
      · have hE1 := (isFunction_of_isFunc hBaseP.1).2 _ Up _ hUp hPp
        have hE2 := (isFunction_of_isFunc hBaseQ.1).2 _ Uq _ hUq hPq
        rw [hE1] at hF h1
        rw [hE2] at hF h2
        ext z; rw [ZFSet.mem_union]
        exact ⟨hF z, fun h => h.elim (h1 z) (h2 z)⟩
      · exact (hNQ hαQ).elim
      · exact (hNP hαP).elim
    · have hPp := pair_apply_mem (isFunction_of_isFunc hBaseP.1)
        (dom_eq_of_isFunc hBaseP.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hαP, hn⟩)
      by_cases hTrig : (∃ u ∈ U0, u = u) ∧ ∀ u ∈ U0, u ∈ apply Bp (ZFSet.pair α n)
      · have hU := (TransitiveModel.mem_powersetIn hDrM).mpr
          ⟨TransitiveModel.union_mem (hSubP α hαP n hn).1 hV0M,
            fun z hz => (ZFSet.mem_union.mp hz).elim
              (fun h => ZFSet.mem_union.mpr (Or.inl ((hSubP α hαP n hn).2 h)))
              (fun h => ZFSet.mem_union.mpr (Or.inr (hV0Sub h)))⟩
        refine ⟨apply Bp (ZFSet.pair α n) ∪ V0,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hU⟩, α, hα, n, hn, _, hU, rfl,
            Or.inr (Or.inl ⟨hαP, hαQ, _, mem_ran.mpr ⟨_, hPp⟩, hPp,
              fun _ => ⟨fun z hz => ZFSet.mem_union.mp hz,
                fun z hz => ZFSet.mem_union.mpr (Or.inl hz),
                fun z hz => ZFSet.mem_union.mpr (Or.inr hz)⟩,
              fun hN => (hN hTrig).elim⟩)⟩, fun U' hU' => ?_⟩
        obtain ⟨_, α', _, n', _, U1, _, hEq, hC⟩ := ZFSet.mem_sep.mp hU'
        obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        rcases hC with ⟨_, hQ, _⟩ | ⟨_, _, Up, _, hUp, hYes, _⟩ | ⟨hNP, _⟩
        · exact (hαQ hQ).elim
        · have hE1 := (isFunction_of_isFunc hBaseP.1).2 _ Up _ hUp hPp
          rw [hE1] at hYes
          obtain ⟨hF, h1, h2⟩ := hYes hTrig
          ext z; rw [ZFSet.mem_union]
          exact ⟨hF z, fun h => h.elim (h1 z) (h2 z)⟩
        · exact (hNP hαP).elim
      · have hU := (TransitiveModel.mem_powersetIn hDrM).mpr
          ⟨(hSubP α hαP n hn).1, fun z hz => ZFSet.mem_union.mpr (Or.inl ((hSubP α hαP n hn).2 hz))⟩
        refine ⟨apply Bp (ZFSet.pair α n),
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hU⟩, α, hα, n, hn, _, hU, rfl,
            Or.inr (Or.inl ⟨hαP, hαQ, _, mem_ran.mpr ⟨_, hPp⟩, hPp,
              fun hY => (hTrig hY).elim, fun _ => ⟨fun _ h => h, fun _ h => h⟩⟩)⟩, fun U' hU' => ?_⟩
        obtain ⟨_, α', _, n', _, U1, _, hEq, hC⟩ := ZFSet.mem_sep.mp hU'
        obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        rcases hC with ⟨_, hQ, _⟩ | ⟨_, _, Up, _, hUp, _, hNo⟩ | ⟨hNP, _⟩
        · exact (hαQ hQ).elim
        · have hE1 := (isFunction_of_isFunc hBaseP.1).2 _ Up _ hUp hPp
          rw [hE1] at hNo
          obtain ⟨hF, hB⟩ := hNo hTrig
          ext z; exact ⟨hF z, hB z⟩
        · exact (hNP hαP).elim
    · have hPq := pair_apply_mem (isFunction_of_isFunc hBaseQ.1)
        (dom_eq_of_isFunc hBaseQ.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hαQ, hn⟩)
      have hU := (TransitiveModel.mem_powersetIn hDrM).mpr
        ⟨(hSubQ α hαQ n hn).1, fun z hz => ZFSet.mem_union.mpr (Or.inr ((hSubQ α hαQ n hn).2 hz))⟩
      refine ⟨apply Bq (ZFSet.pair α n),
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hU⟩, α, hα, n, hn, _, hU, rfl,
          Or.inr (Or.inr ⟨hαP, hαQ, _, mem_ran.mpr ⟨_, hPq⟩, hPq,
            fun _ h => h, fun _ h => h⟩)⟩, fun U' hU' => ?_⟩
      obtain ⟨_, α', _, n', _, U1, _, hEq, hC⟩ := ZFSet.mem_sep.mp hU'
      obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      rcases hC with ⟨hP', _⟩ | ⟨hP', _⟩ | ⟨_, _, Uq, _, hUq, hF, hB⟩
      · exact (hαP hP').elim
      · exact (hαP hP').elim
      · have hE2 := (isFunction_of_isFunc hBaseQ.1).2 _ Uq _ hUq hPq
        rw [hE2] at hF hB
        ext z; exact ⟨hF z, hB z⟩
    · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim
  refine ⟨Br, hBrM, hBrFunc, ?_, ?_, ?_⟩
  · intro α hαP hαQ n hn
    have hP := pair_apply_mem (isFunction_of_isFunc hBrFunc)
      (dom_eq_of_isFunc hBrFunc ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inl hαP), hn⟩)
    obtain ⟨_, _, _, _, _, U, _, hEq, hC⟩ := ZFSet.mem_sep.mp hP
    obtain ⟨hPr, hUEq⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
    rcases hC with ⟨_, _, Up, _, hUp, Uq, _, hUq, hF, h1, h2⟩ | ⟨_, hNQ, _⟩ | ⟨hNP, _⟩
    · rw [← apply_eq_of_mem (isFunction_of_isFunc hBaseP.1) hUp] at hF h1
      rw [← apply_eq_of_mem (isFunction_of_isFunc hBaseQ.1) hUq] at hF h2
      rw [← hUEq] at hF h1 h2
      ext z; rw [ZFSet.mem_union]; exact ⟨hF z, fun h => h.elim (h1 z) (h2 z)⟩
    · exact (hNQ hαQ).elim
    · exact (hNP hαP).elim
  · intro α hαP hαQ n hn z
    have hP := pair_apply_mem (isFunction_of_isFunc hBrFunc)
      (dom_eq_of_isFunc hBrFunc ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inl hαP), hn⟩)
    obtain ⟨_, _, _, _, _, U, _, hEq, hC⟩ := ZFSet.mem_sep.mp hP
    obtain ⟨hPr, hUEq⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
    rcases hC with ⟨_, hQ, _⟩ | ⟨_, _, Up, _, hUp, hYes, hNo⟩ | ⟨hNP, _⟩
    · exact (hαQ hQ).elim
    · rw [← apply_eq_of_mem (isFunction_of_isFunc hBaseP.1) hUp, ← hUEq] at hYes hNo
      by_cases hTrig : (∃ u ∈ U0, u = u) ∧ ∀ u ∈ U0, u ∈ apply Bp (ZFSet.pair α n)
      · obtain ⟨hF, h1, h2⟩ := hYes hTrig
        exact ⟨fun hz => (hF z hz).imp_right fun hzV => ⟨hNeIff.mp hTrig.1, hTrig.2, hzV⟩,
          fun h => h.elim (h1 z) (fun ⟨_, _, hzV⟩ => h2 z hzV)⟩
      · obtain ⟨hF, hB⟩ := hNo hTrig
        exact ⟨fun hz => Or.inl (hF z hz), fun h => h.elim (hB z) fun ⟨hNe, hSub, _⟩ =>
          (hTrig ⟨hNeIff.mpr hNe, hSub⟩).elim⟩
    · exact (hNP hαP).elim
  · intro α hαQ hαP n hn
    have hP := pair_apply_mem (isFunction_of_isFunc hBrFunc)
      (dom_eq_of_isFunc hBrFunc ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inr hαQ), hn⟩)
    obtain ⟨_, _, _, _, _, U, _, hEq, hC⟩ := ZFSet.mem_sep.mp hP
    obtain ⟨hPr, hUEq⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
    rcases hC with ⟨hP', _⟩ | ⟨hP', _⟩ | ⟨_, _, Uq, _, hUq, hF, hB⟩
    · exact (hαP hP').elim
    · exact (hαP hP').elim
    · rw [← apply_eq_of_mem (isFunction_of_isFunc hBaseQ.1) hUq, ← hUEq] at hF hB
      ext z; exact ⟨hF z, hB z⟩

/-- Inclusion and disjointness preservation from `(Dp, Bp)` to `(Dp ∪ Dq, Br)`. -/
private lemma leftSep_amalgamate_pres {Dp Bp Dq Bq Br φ U0 V0 : ZFSet.{u}}
    (hSubP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, apply Bp (ZFSet.pair α n) ⊆ Dp)
    (hSubQ : ∀ α ∈ Dq, ∀ n ∈ ZFSet.omega, apply Bq (ZFSet.pair α n) ⊆ Dq)
    (hBaseP1 : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, α ∈ apply Bp (ZFSet.pair α n))
    (hφFix : ∀ r ∈ Dp, r ∈ Dq → apply φ r = r)
    (hTailP : ∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega, ∀ z ∈ apply Bp (ZFSet.pair α n), z ∉ Dq)
    (hAgreeR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega, ∀ r ∈ Dp, r ∈ Dq →
      (r ∈ apply Bp (ZFSet.pair α n) ↔ r ∈ apply Bq (ZFSet.pair α n)))
    (hV0DisjP : ∀ z ∈ V0, z ∉ Dp)
    (hSubV0 : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega,
      U0 ⊆ apply Bp (ZFSet.pair α n) → V0 ⊆ apply Bq (ZFSet.pair (apply φ α) n))
    (hDisjV0 : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega,
      (∀ z ∈ U0, z ∉ apply Bp (ZFSet.pair α n)) →
      ∀ z ∈ V0, z ∉ apply Bq (ZFSet.pair (apply φ α) n))
    (hIncIso : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) ↔
      apply Bq (ZFSet.pair (apply φ β) m) ⊆ apply Bq (ZFSet.pair (apply φ α) n))
    (hDisjIso : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ ↔
      apply Bq (ZFSet.pair (apply φ β) m) ∩ apply Bq (ZFSet.pair (apply φ α) n) = ∅)
    (hBrR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega,
      apply Br (ZFSet.pair α n) = apply Bp (ZFSet.pair α n) ∪ apply Bq (ZFSet.pair α n))
    (hBrP : ∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega, ∀ z,
      z ∈ apply Br (ZFSet.pair α n) ↔
        z ∈ apply Bp (ZFSet.pair α n) ∨
          (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n) ∧ z ∈ V0)) :
    (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) →
      apply Br (ZFSet.pair β m) ⊆ apply Br (ZFSet.pair α n)) ∧
    (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ →
      apply Br (ZFSet.pair β m) ∩ apply Br (ZFSet.pair α n) = ∅) := by
  constructor
  · intro α hαP n hn β hβP m hm hInc z hz
    by_cases hαQ : α ∈ Dq <;> by_cases hβQ : β ∈ Dq
    · rw [hBrR β hβP hβQ m hm, ZFSet.mem_union] at hz
      rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]
      rcases hz with h1 | h2
      · exact Or.inl (hInc h1)
      · have hIncQ := (hIncIso α hαP n hn β hβP m hm).mp hInc
        rw [hφFix β hβP hβQ, hφFix α hαP hαQ] at hIncQ
        exact Or.inr (hIncQ h2)
    · rw [hBrP β hβP hβQ m hm] at hz
      rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]
      rcases hz with h1 | ⟨_, hSub, hzV⟩
      · exact Or.inl (hInc h1)
      · have hVSub := hSubV0 α hαP n hn (fun u hu => hInc (hSub hu))
        rw [hφFix α hαP hαQ] at hVSub
        exact Or.inr (hVSub hzV)
    · exact (hTailP α hαP hαQ n hn β (hInc (hBaseP1 β hβP m hm)) hβQ).elim
    · rw [hBrP β hβP hβQ m hm] at hz
      rw [hBrP α hαP hαQ n hn]
      rcases hz with h1 | ⟨hNe, hSub, hzV⟩
      · exact Or.inl (hInc h1)
      · exact Or.inr ⟨hNe, fun u hu => hInc (hSub hu), hzV⟩
  · intro α hαP n hn β hβP m hm hDisj
    have hDpt : ∀ z, z ∈ apply Bp (ZFSet.pair β m) → z ∈ apply Bp (ZFSet.pair α n) → False :=
      fun z h1 h2 => ZFSet.notMem_empty z (hDisj ▸ ZFSet.mem_inter.mpr ⟨h1, h2⟩)
    ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hz1 hz2
    by_cases hαQ : α ∈ Dq <;> by_cases hβQ : β ∈ Dq
    · rw [hBrR β hβP hβQ m hm, ZFSet.mem_union] at hz1
      rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hz2
      have hDisjQ := (hDisjIso α hαP n hn β hβP m hm).mp hDisj
      rw [hφFix β hβP hβQ, hφFix α hαP hαQ] at hDisjQ
      rcases hz1 with h1 | h1 <;> rcases hz2 with h2 | h2
      · exact hDpt z h1 h2
      · exact hDpt z h1
          ((hAgreeR α hαP hαQ n hn z (hSubP β hβP m hm h1) (hSubQ α hαQ n hn h2)).mpr h2)
      · exact hDpt z
          ((hAgreeR β hβP hβQ m hm z (hSubP α hαP n hn h2) (hSubQ β hβQ m hm h1)).mpr h1) h2
      · exact ZFSet.notMem_empty z (hDisjQ ▸ ZFSet.mem_inter.mpr ⟨h1, h2⟩)
    · rw [hBrP β hβP hβQ m hm] at hz1
      rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hz2
      rcases hz1 with h1 | ⟨_, hSub, hzV⟩ <;> rcases hz2 with h2 | h2
      · exact hDpt z h1 h2
      · exact hTailP β hβP hβQ m hm z h1 (hSubQ α hαQ n hn h2)
      · exact hV0DisjP z hzV (hSubP α hαP n hn h2)
      · have hDV := hDisjV0 α hαP n hn (fun u hu hIn => hDpt u (hSub hu) hIn)
        rw [hφFix α hαP hαQ] at hDV
        exact hDV z hzV h2
    · rw [hBrR β hβP hβQ m hm, ZFSet.mem_union] at hz1
      rw [hBrP α hαP hαQ n hn] at hz2
      rcases hz1 with h1 | h1 <;> rcases hz2 with h2 | ⟨_, hSub, hzV⟩
      · exact hDpt z h1 h2
      · exact hV0DisjP z hzV (hSubP β hβP m hm h1)
      · exact hTailP α hαP hαQ n hn z h2 (hSubQ β hβQ m hm h1)
      · have hDV := hDisjV0 β hβP m hm (fun u hu hIn => hDpt u hIn (hSub hu))
        rw [hφFix β hβP hβQ] at hDV
        exact hDV z hzV h1
    · rw [hBrP β hβP hβQ m hm] at hz1
      rw [hBrP α hαP hαQ n hn] at hz2
      rcases hz1 with h1 | ⟨hNe, hSub1, hzV⟩ <;> rcases hz2 with h2 | ⟨_, hSub2, hzV2⟩
      · exact hDpt z h1 h2
      · exact hV0DisjP z hzV2 (hSubP β hβP m hm h1)
      · exact hV0DisjP z hzV (hSubP α hαP n hn h2)
      · have hEx : ∃ u, u ∈ U0 := by
          by_contra h; push Not at h; apply hNe; ext u
          simp only [ZFSet.notMem_empty, iff_false]; exact h u
        obtain ⟨u, hu⟩ := hEx
        exact hDpt u (hSub1 hu) (hSub2 hu)

/-- Every point outside a basic set of `Br` has a basic set disjoint from it. -/
private lemma leftSep_amalgamate_closed {E Dp Bp Dq Bq Br φ U0 V0 : ZFSet.{u}}
    (hBaseP : IsLeftSepBase M E Dp Bp) (hBaseQ : IsLeftSepBase M E Dq Bq)
    (hSubP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, apply Bp (ZFSet.pair α n) ⊆ Dp)
    (hφMemQ : ∀ x ∈ Dp, apply φ x ∈ Dq)
    (hTailQ : ∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega, ∀ z ∈ apply Bq (ZFSet.pair α n), z ∉ Dp)
    (hAvoidU0 : ∀ α ∈ Dp, ∃ n ∈ ZFSet.omega, ¬ (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n)))
    (hTarget : (U0 = ∅ ∧ V0 = ∅) ∨
      ∃ β0 ∈ Dp, β0 ∉ Dq ∧ ∃ m0 ∈ ZFSet.omega,
        U0 = apply Bp (ZFSet.pair β0 m0) ∧ V0 = apply Bq (ZFSet.pair (apply φ β0) m0) ∧
        ∀ z ∈ U0, z ∉ E)
    (hBrR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega,
      apply Br (ZFSet.pair α n) = apply Bp (ZFSet.pair α n) ∪ apply Bq (ZFSet.pair α n))
    (hBrP : ∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega, ∀ z,
      z ∈ apply Br (ZFSet.pair α n) ↔
        z ∈ apply Bp (ZFSet.pair α n) ∨
          (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n) ∧ z ∈ V0))
    (hBrQ : ∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega,
      apply Br (ZFSet.pair α n) = apply Bq (ZFSet.pair α n))
    (hPresDisjP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ →
      apply Br (ZFSet.pair β m) ∩ apply Br (ZFSet.pair α n) = ∅)
    {α n β : ZFSet.{u}} (hα : α ∈ Dp ∪ Dq) (hn : n ∈ ZFSet.omega)
    (hβD : β ∈ Dp ∪ Dq) (hβNot : β ∉ apply Br (ZFSet.pair α n)) :
    ∃ m ∈ ZFSet.omega, apply Br (ZFSet.pair β m) ∩ apply Br (ZFSet.pair α n) = ∅ := by
  by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
  · by_cases hβP : β ∈ Dp
    · have hNotP : β ∉ apply Bp (ZFSet.pair α n) := fun h =>
        hβNot (by rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]; exact Or.inl h)
      obtain ⟨m, hm, hD⟩ := hBaseP.2.2.2.2.2.2.1 α hαP n hn β hβP hNotP
      exact ⟨m, hm, hPresDisjP α hαP n hn β hβP m hm hD⟩
    · have hβQ : β ∈ Dq := (ZFSet.mem_union.mp hβD).elim (fun h => (hβP h).elim) id
      have hNotQ : β ∉ apply Bq (ZFSet.pair α n) := fun h =>
        hβNot (by rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]; exact Or.inr h)
      obtain ⟨m, hm, hD⟩ := hBaseQ.2.2.2.2.2.2.1 α hαQ n hn β hβQ hNotQ
      refine ⟨m, hm, ?_⟩
      ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      intro hz1 hz2
      rw [hBrQ β hβQ hβP m hm] at hz1
      rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hz2
      rcases hz2 with h1 | h2
      · exact hTailQ β hβQ hβP m hm z hz1 (hSubP α hαP n hn h1)
      · exact ZFSet.notMem_empty z (hD ▸ ZFSet.mem_inter.mpr ⟨hz1, h2⟩)
  · by_cases hβP : β ∈ Dp
    · have hNotP : β ∉ apply Bp (ZFSet.pair α n) := fun h =>
        hβNot ((hBrP α hαP hαQ n hn β).mpr (Or.inl h))
      obtain ⟨m, hm, hD⟩ := hBaseP.2.2.2.2.2.2.1 α hαP n hn β hβP hNotP
      exact ⟨m, hm, hPresDisjP α hαP n hn β hβP m hm hD⟩
    · have hβQ : β ∈ Dq := (ZFSet.mem_union.mp hβD).elim (fun h => (hβP h).elim) id
      by_cases hTrig : U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n)
      · rcases hTarget with ⟨h0, _⟩ | ⟨β0, hβ0P, _, m0, hm0, rfl, rfl, _⟩
        · exact (hTrig.1 h0).elim
        · have hNotV : β ∉ apply Bq (ZFSet.pair (apply φ β0) m0) := fun h =>
            hβNot ((hBrP α hαP hαQ n hn β).mpr (Or.inr ⟨hTrig.1, hTrig.2, h⟩))
          obtain ⟨m, hm, hD⟩ :=
            hBaseQ.2.2.2.2.2.2.1 (apply φ β0) (hφMemQ β0 hβ0P) m0 hm0 β hβQ hNotV
          refine ⟨m, hm, ?_⟩
          ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
          intro hz1 hz2
          rw [hBrQ β hβQ hβP m hm] at hz1
          rcases (hBrP α hαP hαQ n hn z).mp hz2 with h1 | ⟨_, _, h2⟩
          · exact hTailQ β hβQ hβP m hm z hz1 (hSubP α hαP n hn h1)
          · exact ZFSet.notMem_empty z (hD ▸ ZFSet.mem_inter.mpr ⟨hz1, h2⟩)
      · refine ⟨∅, ZFSet.omega_zero, ?_⟩
        ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
        intro hz1 hz2
        rw [hBrQ β hβQ hβP ∅ ZFSet.omega_zero] at hz1
        rcases (hBrP α hαP hαQ n hn z).mp hz2 with h1 | ⟨hNe, hSub, _⟩
        · exact hTailQ β hβQ hβP ∅ ZFSet.omega_zero z hz1 (hSubP α hαP n hn h1)
        · exact hTrig ⟨hNe, hSub⟩
  · by_cases hβQ : β ∈ Dq
    · have hNotQ : β ∉ apply Bq (ZFSet.pair α n) := by rwa [hBrQ α hαQ hαP n hn] at hβNot
      obtain ⟨m, hm, hD⟩ := hBaseQ.2.2.2.2.2.2.1 α hαQ n hn β hβQ hNotQ
      refine ⟨m, hm, ?_⟩
      ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      intro hz1 hz2
      rw [hBrQ α hαQ hαP n hn] at hz2
      by_cases hβP : β ∈ Dp
      · rw [hBrR β hβP hβQ m hm, ZFSet.mem_union] at hz1
        rcases hz1 with h1 | h2
        · exact hTailQ α hαQ hαP n hn z hz2 (hSubP β hβP m hm h1)
        · exact ZFSet.notMem_empty z (hD ▸ ZFSet.mem_inter.mpr ⟨h2, hz2⟩)
      · rw [hBrQ β hβQ hβP m hm] at hz1
        exact ZFSet.notMem_empty z (hD ▸ ZFSet.mem_inter.mpr ⟨hz1, hz2⟩)
    · have hβP : β ∈ Dp := (ZFSet.mem_union.mp hβD).elim id (fun h => (hβQ h).elim)
      obtain ⟨m, hm, hAv⟩ := hAvoidU0 β hβP
      refine ⟨m, hm, ?_⟩
      ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      intro hz1 hz2
      rw [hBrQ α hαQ hαP n hn] at hz2
      rcases (hBrP β hβP hβQ m hm z).mp hz1 with h1 | ⟨hNe, hSub, _⟩
      · exact hTailQ α hαQ hαP n hn z hz2 (hSubP β hβP m hm h1)
      · exact hAv ⟨hNe, hSub⟩
  · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim

/-- For two distinct points some basic set of `Br` at the first does not contain the second, and
every point of a basic set of `Br` has a basic set inside it. -/
private lemma leftSep_amalgamate_open_t2 {E Dp Bp Dq Bq Br φ U0 V0 : ZFSet.{u}}
    (hBaseP : IsLeftSepBase M E Dp Bp) (hBaseQ : IsLeftSepBase M E Dq Bq)
    (hSubP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, apply Bp (ZFSet.pair α n) ⊆ Dp)
    (hSubQ : ∀ α ∈ Dq, ∀ n ∈ ZFSet.omega, apply Bq (ZFSet.pair α n) ⊆ Dq)
    (hφMemQ : ∀ x ∈ Dp, apply φ x ∈ Dq)
    (hAgreeR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega, ∀ r ∈ Dp, r ∈ Dq →
      (r ∈ apply Bp (ZFSet.pair α n) ↔ r ∈ apply Bq (ZFSet.pair α n)))
    (hTailQ : ∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega, ∀ z ∈ apply Bq (ZFSet.pair α n), z ∉ Dp)
    (hV0SubQ : V0 ⊆ Dq) (hV0DisjP : ∀ z ∈ V0, z ∉ Dp)
    (hAvoidU0 : ∀ α ∈ Dp, ∃ n ∈ ZFSet.omega, ¬ (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n)))
    (hTarget : (U0 = ∅ ∧ V0 = ∅) ∨
      ∃ β0 ∈ Dp, β0 ∉ Dq ∧ ∃ m0 ∈ ZFSet.omega,
        U0 = apply Bp (ZFSet.pair β0 m0) ∧ V0 = apply Bq (ZFSet.pair (apply φ β0) m0) ∧
        ∀ z ∈ U0, z ∉ E)
    (hBrR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega,
      apply Br (ZFSet.pair α n) = apply Bp (ZFSet.pair α n) ∪ apply Bq (ZFSet.pair α n))
    (hBrP : ∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega, ∀ z,
      z ∈ apply Br (ZFSet.pair α n) ↔
        z ∈ apply Bp (ZFSet.pair α n) ∨
          (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n) ∧ z ∈ V0))
    (hBrQ : ∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega,
      apply Br (ZFSet.pair α n) = apply Bq (ZFSet.pair α n))
    (hPresIncP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) →
      apply Br (ZFSet.pair β m) ⊆ apply Br (ZFSet.pair α n)) :
    (∀ α ∈ Dp ∪ Dq, ∀ β ∈ Dp ∪ Dq, α ≠ β →
      ∃ n ∈ ZFSet.omega, β ∉ apply Br (ZFSet.pair α n)) ∧
    (∀ α ∈ Dp ∪ Dq, ∀ n ∈ ZFSet.omega, ∀ β ∈ apply Br (ZFSet.pair α n),
      ∃ m ∈ ZFSet.omega, apply Br (ZFSet.pair β m) ⊆ apply Br (ZFSet.pair α n)) := by
  constructor
  · intro α hα β hβ hne
    by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
    · by_cases hβP : β ∈ Dp
      · obtain ⟨n, hn, hN⟩ := hBaseP.2.2.2.2.1 α hαP β hβP hne
        refine ⟨n, hn, fun hIn => ?_⟩
        rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hIn
        rcases hIn with h1 | h2
        · exact hN h1
        · exact hN ((hAgreeR α hαP hαQ n hn β hβP (hSubQ α hαQ n hn h2)).mpr h2)
      · have hβQ : β ∈ Dq := (ZFSet.mem_union.mp hβ).elim (fun h => (hβP h).elim) id
        obtain ⟨n, hn, hN⟩ := hBaseQ.2.2.2.2.1 α hαQ β hβQ hne
        refine ⟨n, hn, fun hIn => ?_⟩
        rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hIn
        rcases hIn with h1 | h2
        · exact hβP (hSubP α hαP n hn h1)
        · exact hN h2
    · by_cases hβP : β ∈ Dp
      · obtain ⟨n, hn, hN⟩ := hBaseP.2.2.2.2.1 α hαP β hβP hne
        refine ⟨n, hn, fun hIn => ?_⟩
        rcases (hBrP α hαP hαQ n hn β).mp hIn with h1 | ⟨_, _, hV⟩
        · exact hN h1
        · exact hV0DisjP β hV hβP
      · obtain ⟨n, hn, hAv⟩ := hAvoidU0 α hαP
        refine ⟨n, hn, fun hIn => ?_⟩
        rcases (hBrP α hαP hαQ n hn β).mp hIn with h1 | ⟨hNe, hSub, _⟩
        · exact hβP (hSubP α hαP n hn h1)
        · exact hAv ⟨hNe, hSub⟩
    · by_cases hβQ : β ∈ Dq
      · obtain ⟨n, hn, hN⟩ := hBaseQ.2.2.2.2.1 α hαQ β hβQ hne
        exact ⟨n, hn, by rw [hBrQ α hαQ hαP n hn]; exact hN⟩
      · exact ⟨∅, ZFSet.omega_zero, fun hIn => by
          rw [hBrQ α hαQ hαP ∅ ZFSet.omega_zero] at hIn
          exact hβQ (hSubQ α hαQ ∅ ZFSet.omega_zero hIn)⟩
    · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim
  · intro α hα n hn β hβU
    by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
    · rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hβU
      rcases hβU with h1 | h2
      · obtain ⟨m, hm, hInc⟩ := hBaseP.2.2.2.2.2.1 α hαP n hn β h1
        exact ⟨m, hm, hPresIncP α hαP n hn β (hSubP α hαP n hn h1) m hm hInc⟩
      · by_cases hβP : β ∈ Dp
        · have h1 := (hAgreeR α hαP hαQ n hn β hβP (hSubQ α hαQ n hn h2)).mpr h2
          obtain ⟨m, hm, hInc⟩ := hBaseP.2.2.2.2.2.1 α hαP n hn β h1
          exact ⟨m, hm, hPresIncP α hαP n hn β hβP m hm hInc⟩
        · obtain ⟨m, hm, hInc⟩ := hBaseQ.2.2.2.2.2.1 α hαQ n hn β h2
          refine ⟨m, hm, fun z hz => ?_⟩
          rw [hBrQ β (hSubQ α hαQ n hn h2) hβP m hm] at hz
          rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]
          exact Or.inr (hInc hz)
    · rcases (hBrP α hαP hαQ n hn β).mp hβU with h1 | ⟨hNe, hSub, hβV⟩
      · obtain ⟨m, hm, hInc⟩ := hBaseP.2.2.2.2.2.1 α hαP n hn β h1
        exact ⟨m, hm, hPresIncP α hαP n hn β (hSubP α hαP n hn h1) m hm hInc⟩
      · rcases hTarget with ⟨h0, _⟩ | ⟨β0, hβ0P, _, m0, hm0, rfl, rfl, _⟩
        · exact (hNe h0).elim
        · obtain ⟨m, hm, hInc⟩ :=
            hBaseQ.2.2.2.2.2.1 (apply φ β0) (hφMemQ β0 hβ0P) m0 hm0 β hβV
          refine ⟨m, hm, fun z hz => ?_⟩
          rw [hBrQ β (hV0SubQ hβV) (hV0DisjP β hβV) m hm] at hz
          exact (hBrP α hαP hαQ n hn z).mpr (Or.inr ⟨hNe, hSub, hInc hz⟩)
    · rw [hBrQ α hαQ hαP n hn] at hβU
      obtain ⟨m, hm, hInc⟩ := hBaseQ.2.2.2.2.2.1 α hαQ n hn β hβU
      refine ⟨m, hm, fun z hz => ?_⟩
      rw [hBrQ β (hSubQ α hαQ n hn hβU) (hTailQ α hαQ hαP n hn β hβU) m hm] at hz
      rw [hBrQ α hαQ hαP n hn]; exact hInc hz
    · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim

/-- Verifies `LeftSepLe Dp Bp (Dp ∪ Dq) Br` and `LeftSepLe Dq Bq (Dp ∪ Dq) Br`. -/
private lemma leftSep_amalgamate_le {E Dp Bp Dq Bq Br φ U0 V0 : ZFSet.{u}}
    (hBaseQ : IsLeftSepBase M E Dq Bq)
    (hSubP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, apply Bp (ZFSet.pair α n) ⊆ Dp)
    (hSubQ : ∀ α ∈ Dq, ∀ n ∈ ZFSet.omega, apply Bq (ZFSet.pair α n) ⊆ Dq)
    (hφFix : ∀ r ∈ Dp, r ∈ Dq → apply φ r = r)
    (hAgreeR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega, ∀ r ∈ Dp, r ∈ Dq →
      (r ∈ apply Bp (ZFSet.pair α n) ↔ r ∈ apply Bq (ZFSet.pair α n)))
    (hTailQ : ∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega, ∀ z ∈ apply Bq (ZFSet.pair α n), z ∉ Dp)
    (hV0DisjP : ∀ z ∈ V0, z ∉ Dp)
    (hIncIso : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) ↔
      apply Bq (ZFSet.pair (apply φ β) m) ⊆ apply Bq (ZFSet.pair (apply φ α) n))
    (hDisjIso : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ ↔
      apply Bq (ZFSet.pair (apply φ β) m) ∩ apply Bq (ZFSet.pair (apply φ α) n) = ∅)
    (hBrR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega,
      apply Br (ZFSet.pair α n) = apply Bp (ZFSet.pair α n) ∪ apply Bq (ZFSet.pair α n))
    (hBrP : ∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega, ∀ z,
      z ∈ apply Br (ZFSet.pair α n) ↔
        z ∈ apply Bp (ZFSet.pair α n) ∨
          (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n) ∧ z ∈ V0))
    (hBrQ : ∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega,
      apply Br (ZFSet.pair α n) = apply Bq (ZFSet.pair α n))
    (hPresIncP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) →
      apply Br (ZFSet.pair β m) ⊆ apply Br (ZFSet.pair α n))
    (hPresDisjP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ →
      apply Br (ZFSet.pair β m) ∩ apply Br (ZFSet.pair α n) = ∅) :
    LeftSepLe Dp Bp (Dp ∪ Dq) Br ∧ LeftSepLe Dq Bq (Dp ∪ Dq) Br := by
  constructor
  · refine ⟨fun x hx => ZFSet.mem_union.mpr (Or.inl hx), fun α hαP n hn => ?_,
      hPresIncP, hPresDisjP⟩
    ext z; rw [ZFSet.mem_inter]
    by_cases hαQ : α ∈ Dq
    · rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]
      exact ⟨fun ⟨h, hzP⟩ => h.elim id
          (fun h2 => (hAgreeR α hαP hαQ n hn z hzP (hSubQ α hαQ n hn h2)).mpr h2),
        fun hz => ⟨Or.inl hz, hSubP α hαP n hn hz⟩⟩
    · rw [hBrP α hαP hαQ n hn]
      exact ⟨fun ⟨h, hzP⟩ => h.elim id (fun ⟨_, _, hV⟩ => (hV0DisjP z hV hzP).elim),
        fun hz => ⟨Or.inl hz, hSubP α hαP n hn hz⟩⟩
  · refine ⟨fun x hx => ZFSet.mem_union.mpr (Or.inr hx), fun α hαQ n hn => ?_,
      fun α hαQ n hn β hβQ m hm hInc => ?_, fun α hαQ n hn β hβQ m hm hDisj => ?_⟩
    · ext z; rw [ZFSet.mem_inter]
      by_cases hαP : α ∈ Dp
      · rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]
        exact ⟨fun ⟨h, hzQ⟩ => h.elim
            (fun h1 => (hAgreeR α hαP hαQ n hn z (hSubP α hαP n hn h1) hzQ).mp h1) id,
          fun hz => ⟨Or.inr hz, hSubQ α hαQ n hn hz⟩⟩
      · rw [hBrQ α hαQ hαP n hn]
        exact ⟨And.left, fun hz => ⟨hz, hSubQ α hαQ n hn hz⟩⟩
    · by_cases hαP : α ∈ Dp <;> by_cases hβP : β ∈ Dp
      · have hIncP : apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) :=
          (hIncIso α hαP n hn β hβP m hm).mpr (by rwa [hφFix β hβP hβQ, hφFix α hαP hαQ])
        exact hPresIncP α hαP n hn β hβP m hm hIncP
      · intro z hz
        rw [hBrQ β hβQ hβP m hm] at hz
        rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]
        exact Or.inr (hInc hz)
      · exact (hTailQ α hαQ hαP n hn β (hInc (hBaseQ.2.1 β hβQ m hm)) hβP).elim
      · rw [hBrQ β hβQ hβP m hm, hBrQ α hαQ hαP n hn]; exact hInc
    · by_cases hαP : α ∈ Dp <;> by_cases hβP : β ∈ Dp
      · have hDisjP : apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ :=
          (hDisjIso α hαP n hn β hβP m hm).mpr (by rwa [hφFix β hβP hβQ, hφFix α hαP hαQ])
        exact hPresDisjP α hαP n hn β hβP m hm hDisjP
      · ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
        intro hz1 hz2
        rw [hBrQ β hβQ hβP m hm] at hz1
        rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hz2
        rcases hz2 with h1 | h2
        · exact hTailQ β hβQ hβP m hm z hz1 (hSubP α hαP n hn h1)
        · exact ZFSet.notMem_empty z (hDisj ▸ ZFSet.mem_inter.mpr ⟨hz1, h2⟩)
      · ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
        intro hz1 hz2
        rw [hBrR β hβP hβQ m hm, ZFSet.mem_union] at hz1
        rw [hBrQ α hαQ hαP n hn] at hz2
        rcases hz1 with h1 | h2
        · exact hTailQ α hαQ hαP n hn z hz2 (hSubP β hβP m hm h1)
        · exact ZFSet.notMem_empty z (hDisj ▸ ZFSet.mem_inter.mpr ⟨h2, hz2⟩)
      · rw [hBrQ β hβQ hβP m hm, hBrQ α hαQ hαP n hn]; exact hDisj

/-- Amalgamation of two left-separated bases. Let `(Dp, Bp)` and `(Dq, Bq)` be isomorphic bases
whose common part `R = Dp ∩ Dq` is an initial segment of both, with `R < Dp \ R < Dq \ R`. Let
`U0 = V0 = ∅`, or let `U0 = Bp(β₀, m₀)` and `V0 = Bq(φ(β₀), m₀)` with `β₀ ∈ Dp \ R` and
`U0 ∩ E = ∅`. Then there is a left-separated base `Br ∈ M` on `Dp ∪ Dq` which extends `Bp` and `Bq`,
such that `V0 ⊆ Br(α, n)` whenever `α ∈ Dp \ R` and `∅ ≠ U0 ⊆ Bp(α, n)`. -/
private lemma leftSep_amalgamate {E Dp Bp Dq Bq φ U0 V0 : ZFSet.{u}}
    (hDp : Dp ∈ cntSubsetsIn M (aleph2In M)) (hDq : Dq ∈ cntSubsetsIn M (aleph2In M))
    (hBpM : Bp ∈ M) (hBqM : Bq ∈ M) (hU0M : U0 ∈ M) (hV0M : V0 ∈ M)
    (hBaseP : IsLeftSepBase M E Dp Bp) (hBaseQ : IsLeftSepBase M E Dq Bq)
    (hInitP : ∀ r ∈ Dp, r ∈ Dq → ∀ x ∈ Dp, x ∉ Dq → r ∈ x)
    (hInitQ : ∀ r ∈ Dp, r ∈ Dq → ∀ y ∈ Dq, y ∉ Dp → r ∈ y)
    (hOrder : ∀ x ∈ Dp, x ∉ Dq → ∀ y ∈ Dq, y ∉ Dp → x ∈ y)
    (hφBij : IsBijection Dp Dq φ)
    (hφFix : ∀ r ∈ Dp, r ∈ Dq → apply φ r = r)
    (hφE : ∀ x ∈ Dp, x ∈ E ↔ apply φ x ∈ E)
    (hφB : ∀ x ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ z ∈ Dp,
      z ∈ apply Bp (ZFSet.pair x n) ↔ apply φ z ∈ apply Bq (ZFSet.pair (apply φ x) n))
    (hTarget : (U0 = ∅ ∧ V0 = ∅) ∨
      ∃ β0 ∈ Dp, β0 ∉ Dq ∧ ∃ m0 ∈ ZFSet.omega,
        U0 = apply Bp (ZFSet.pair β0 m0) ∧ V0 = apply Bq (ZFSet.pair (apply φ β0) m0) ∧
        ∀ z ∈ U0, z ∉ E) :
    ∃ Br ∈ M, IsLeftSepBase M E (Dp ∪ Dq) Br ∧
      LeftSepLe Dp Bp (Dp ∪ Dq) Br ∧ LeftSepLe Dq Bq (Dp ∪ Dq) Br ∧
      (∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega,
        U0 ≠ ∅ → U0 ⊆ apply Bp (ZFSet.pair α n) → V0 ⊆ apply Br (ZFSet.pair α n)) := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨hDpM, hDpSub, _⟩ := (mem_cntSubsetsIn h2M).mp hDp
  obtain ⟨hDqM, hDqSub, _⟩ := (mem_cntSubsetsIn h2M).mp hDq
  have hSubP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, apply Bp (ZFSet.pair α n) ⊆ Dp := fun α hα n hn =>
    ((TransitiveModel.mem_powersetIn hDpM).mp
      (apply_mem_codomain hBaseP.1 (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))).2
  have hSubQ : ∀ α ∈ Dq, ∀ n ∈ ZFSet.omega, apply Bq (ZFSet.pair α n) ⊆ Dq := fun α hα n hn =>
    ((TransitiveModel.mem_powersetIn hDqM).mp
      (apply_mem_codomain hBaseQ.1 (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))).2
  have hφMemQ : ∀ x ∈ Dp, apply φ x ∈ Dq := fun x hx => apply_mem_codomain hφBij.1.1 hx
  have hφInj : ∀ x1 ∈ Dp, ∀ x2 ∈ Dp, apply φ x1 = apply φ x2 → x1 = x2 := fun x1 h1 x2 h2 hEq =>
    hφBij.1.2 x1 h1 x2 h2 (apply φ x1) (hφMemQ x1 h1)
      (pair_apply_mem (isFunction_of_isFunc hφBij.1.1) (dom_eq_of_isFunc hφBij.1.1 ▸ h1))
      (hEq ▸ pair_apply_mem (isFunction_of_isFunc hφBij.1.1) (dom_eq_of_isFunc hφBij.1.1 ▸ h2))
  have hφSurj : ∀ y ∈ Dq, ∃ x ∈ Dp, apply φ x = y := fun y hy => by
    obtain ⟨x, hx, hxy⟩ := hφBij.2.2 y hy
    exact ⟨x, hx, apply_eq_of_mem (isFunction_of_isFunc hφBij.1.1) hxy⟩
  have hTailP : ∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega, ∀ z ∈ apply Bp (ZFSet.pair α n), z ∉ Dq := by
    intro α hαP hαNQ n hn z hz hzQ
    rcases hBaseP.2.2.1 α hαP n hn z hz with rfl | hlt
    · exact hαNQ hzQ
    · have hlt2 := hInitP z (hSubP α hαP n hn hz) hzQ α hαP hαNQ
      exact ZFSet.mem_irrefl α
        ((isOrdinal_aleph2In.mem (hDpSub hαP)).isTransitive.mem_trans hlt hlt2)
  have hTailQ : ∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega, ∀ z ∈ apply Bq (ZFSet.pair α n), z ∉ Dp := by
    intro α hαQ hαNP n hn z hz hzP
    rcases hBaseQ.2.2.1 α hαQ n hn z hz with rfl | hlt
    · exact hαNP hzP
    · have hlt2 := hInitQ z hzP (hSubQ α hαQ n hn hz) α hαQ hαNP
      exact ZFSet.mem_irrefl α
        ((isOrdinal_aleph2In.mem (hDqSub hαQ)).isTransitive.mem_trans hlt hlt2)
  have hAgreeR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega, ∀ r ∈ Dp, r ∈ Dq →
      (r ∈ apply Bp (ZFSet.pair α n) ↔ r ∈ apply Bq (ZFSet.pair α n)) := by
    intro α hαP hαQ n hn r hrP hrQ
    have h := hφB α hαP n hn r hrP
    rwa [hφFix r hrP hrQ, hφFix α hαP hαQ] at h
  have hU0V0Props : U0 ⊆ Dp ∧ V0 ⊆ Dq ∧ (∀ z ∈ V0, z ∉ Dp) ∧ (∀ z ∈ V0, z ∉ E) ∧
      (∀ x ∈ Dp, x ∈ U0 ↔ apply φ x ∈ V0) := by
    rcases hTarget with ⟨rfl, rfl⟩ | ⟨β0, hβ0P, hβ0NQ, m0, hm0, rfl, rfl, hU0E⟩
    · exact ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ _ => ⟨fun h => (ZFSet.notMem_empty _ h).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩⟩
    · have hφβ0Q : apply φ β0 ∈ Dq := hφMemQ β0 hβ0P
      have hφβ0NP : apply φ β0 ∉ Dp := fun hInP =>
        hβ0NQ (by
          have hEq := hφInj β0 hβ0P (apply φ β0) hInP (hφFix _ hInP hφβ0Q).symm
          exact hEq ▸ hφβ0Q)
      refine ⟨hSubP β0 hβ0P m0 hm0, hSubQ _ hφβ0Q m0 hm0,
        hTailQ _ hφβ0Q hφβ0NP m0 hm0, fun z hz hzE => ?_, hφB β0 hβ0P m0 hm0⟩
      obtain ⟨x, hxP, rfl⟩ := hφSurj z (hSubQ _ hφβ0Q m0 hm0 hz)
      exact hU0E x ((hφB β0 hβ0P m0 hm0 x hxP).mpr hz) ((hφE x hxP).mpr hzE)
  obtain ⟨_, hV0SubQ, hV0DisjP, hV0E, hU0V0Iso⟩ := hU0V0Props
  have hAvoidU0 : ∀ α ∈ Dp, ∃ n ∈ ZFSet.omega, ¬ (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n)) := by
    intro α hαP
    rcases hTarget with ⟨rfl, rfl⟩ | ⟨β0, hβ0P, _, m0, hm0, rfl, _, _⟩
    · exact ⟨∅, ZFSet.omega_zero, fun ⟨hNe, _⟩ => hNe rfl⟩
    · obtain ⟨_, γ0, hγ0U, hγ0Not⟩ := hBaseP.2.2.2.1 β0 hβ0P m0 hm0
      have hγ0Ne : γ0 ≠ β0 := fun hEq =>
        hγ0Not (hEq ▸ hBaseP.2.1 β0 hβ0P (zfSucc m0) (zfSucc_mem_omega hm0))
      have hγ0P : γ0 ∈ Dp := hSubP β0 hβ0P m0 hm0 hγ0U
      by_cases hαβ : α = β0
      · obtain ⟨n, hn, hNot⟩ := hBaseP.2.2.2.2.1 α hαP γ0 hγ0P (hαβ ▸ hγ0Ne.symm)
        exact ⟨n, hn, fun ⟨_, hSub⟩ => hNot (hSub hγ0U)⟩
      · obtain ⟨n, hn, hNot⟩ := hBaseP.2.2.2.2.1 α hαP β0 hβ0P hαβ
        exact ⟨n, hn, fun ⟨_, hSub⟩ => hNot (hSub (hBaseP.2.1 β0 hβ0P m0 hm0))⟩
  obtain ⟨Br, hBrM, hBrFunc, hBrR, hBrP, hBrQ⟩ :=
    leftSep_amalgamate_mk hDp hDq hBpM hBqM hU0M hV0M hBaseP hBaseQ hV0SubQ
  have hSubV0 : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega,
      U0 ⊆ apply Bp (ZFSet.pair α n) → V0 ⊆ apply Bq (ZFSet.pair (apply φ α) n) := by
    intro α hαP n hn hSub z hz
    obtain ⟨x, hxP, rfl⟩ := hφSurj z (hV0SubQ hz)
    exact (hφB α hαP n hn x hxP).mp (hSub ((hU0V0Iso x hxP).mpr hz))
  have hDisjV0 : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega,
      (∀ z ∈ U0, z ∉ apply Bp (ZFSet.pair α n)) →
      ∀ z ∈ V0, z ∉ apply Bq (ZFSet.pair (apply φ α) n) := by
    intro α hαP n hn hD z hz hzQ
    obtain ⟨x, hxP, rfl⟩ := hφSurj z (hV0SubQ hz)
    exact hD x ((hU0V0Iso x hxP).mpr hz) ((hφB α hαP n hn x hxP).mpr hzQ)
  have hIncIso : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) ↔
      apply Bq (ZFSet.pair (apply φ β) m) ⊆ apply Bq (ZFSet.pair (apply φ α) n) := by
    intro α hαP n hn β hβP m hm
    constructor
    · intro h z hz
      obtain ⟨x, hxP, rfl⟩ := hφSurj z (hSubQ _ (hφMemQ β hβP) m hm hz)
      exact (hφB α hαP n hn x hxP).mp (h ((hφB β hβP m hm x hxP).mpr hz))
    · intro h z hz
      exact (hφB α hαP n hn z (hSubP β hβP m hm hz)).mpr
        (h ((hφB β hβP m hm z (hSubP β hβP m hm hz)).mp hz))
  have hDisjIso : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ ↔
      apply Bq (ZFSet.pair (apply φ β) m) ∩ apply Bq (ZFSet.pair (apply φ α) n) = ∅ := by
    intro α hαP n hn β hβP m hm
    constructor
    · intro h; ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      intro hz1 hz2
      obtain ⟨x, hxP, rfl⟩ := hφSurj z (hSubQ _ (hφMemQ β hβP) m hm hz1)
      exact ZFSet.notMem_empty x (h ▸ ZFSet.mem_inter.mpr
        ⟨(hφB β hβP m hm x hxP).mpr hz1, (hφB α hαP n hn x hxP).mpr hz2⟩)
    · intro h; ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      intro hz1 hz2
      have hzP := hSubP β hβP m hm hz1
      exact ZFSet.notMem_empty (apply φ z) (h ▸ ZFSet.mem_inter.mpr
        ⟨(hφB β hβP m hm z hzP).mp hz1, (hφB α hαP n hn z hzP).mp hz2⟩)
  obtain ⟨hPresIncP, hPresDisjP⟩ := leftSep_amalgamate_pres hSubP hSubQ hBaseP.2.1 hφFix hTailP
    hAgreeR hV0DisjP hSubV0 hDisjV0 hIncIso hDisjIso hBrR hBrP
  obtain ⟨hBrT2, hBrOpen⟩ := leftSep_amalgamate_open_t2 hBaseP hBaseQ hSubP hSubQ hφMemQ
    hAgreeR hTailQ hV0SubQ hV0DisjP hAvoidU0 hTarget hBrR hBrP hBrQ hPresIncP
  refine ⟨Br, hBrM, ⟨hBrFunc, ?_, ?_, ?_, hBrT2, hBrOpen, ?_, ?_⟩, ?_, ?_, ?_⟩
  · intro α hα n hn
    by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
    · rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]; exact Or.inl (hBaseP.2.1 α hαP n hn)
    · rw [hBrP α hαP hαQ n hn]; exact Or.inl (hBaseP.2.1 α hαP n hn)
    · rw [hBrQ α hαQ hαP n hn]; exact hBaseQ.2.1 α hαQ n hn
    · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim
  · intro α hα n hn β hβ
    by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
    · rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hβ
      exact hβ.elim (hBaseP.2.2.1 α hαP n hn β) (hBaseQ.2.2.1 α hαQ n hn β)
    · rw [hBrP α hαP hαQ n hn] at hβ
      rcases hβ with h1 | ⟨_, _, hβV⟩
      · exact hBaseP.2.2.1 α hαP n hn β h1
      · exact Or.inr (hOrder α hαP hαQ β (hV0SubQ hβV) (hV0DisjP β hβV))
    · rw [hBrQ α hαQ hαP n hn] at hβ; exact hBaseQ.2.2.1 α hαQ n hn β hβ
    · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim
  · intro α hα n hn
    by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
    · obtain ⟨hInc, z, hz1, hz2⟩ := hBaseP.2.2.2.1 α hαP n hn
      refine ⟨hPresIncP α hαP n hn α hαP (zfSucc n) (zfSucc_mem_omega hn) hInc, z,
        by rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]; exact Or.inl hz1, fun hIn => ?_⟩
      rw [hBrR α hαP hαQ _ (zfSucc_mem_omega hn), ZFSet.mem_union] at hIn
      rcases hIn with h1 | h2
      · exact hz2 h1
      · exact hz2 ((hAgreeR α hαP hαQ _ (zfSucc_mem_omega hn) z (hSubP α hαP n hn hz1)
          (hSubQ α hαQ _ (zfSucc_mem_omega hn) h2)).mpr h2)
    · obtain ⟨hInc, z, hz1, hz2⟩ := hBaseP.2.2.2.1 α hαP n hn
      refine ⟨hPresIncP α hαP n hn α hαP (zfSucc n) (zfSucc_mem_omega hn) hInc, z,
        (hBrP α hαP hαQ n hn z).mpr (Or.inl hz1), fun hIn => ?_⟩
      rcases (hBrP α hαP hαQ _ (zfSucc_mem_omega hn) z).mp hIn with h1 | ⟨_, _, hzV⟩
      · exact hz2 h1
      · exact hV0DisjP z hzV (hSubP α hαP n hn hz1)
    · rw [hBrQ α hαQ hαP n hn, hBrQ α hαQ hαP _ (zfSucc_mem_omega hn)]
      exact hBaseQ.2.2.2.1 α hαQ n hn
    · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim
  · intro α hα n hn β hβD hβNot
    exact leftSep_amalgamate_closed hBaseP hBaseQ hSubP hφMemQ hTailQ hAvoidU0 hTarget
      hBrR hBrP hBrQ hPresDisjP hα hn hβD hβNot
  · intro α hα n hn β hβU hβE
    by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
    · rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hβU
      exact hβU.elim (fun h => hBaseP.2.2.2.2.2.2.2 α hαP n hn β h hβE)
        (fun h => hBaseQ.2.2.2.2.2.2.2 α hαQ n hn β h hβE)
    · rcases (hBrP α hαP hαQ n hn β).mp hβU with h1 | ⟨_, _, hβV⟩
      · exact hBaseP.2.2.2.2.2.2.2 α hαP n hn β h1 hβE
      · exact (hV0E β hβV hβE).elim
    · rw [hBrQ α hαQ hαP n hn] at hβU
      exact hBaseQ.2.2.2.2.2.2.2 α hαQ n hn β hβU hβE
    · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim
  · exact (leftSep_amalgamate_le hBaseQ hSubP hSubQ hφFix hAgreeR hTailQ hV0DisjP hIncIso hDisjIso
      hBrR hBrP hBrQ hPresIncP hPresDisjP).1
  · exact (leftSep_amalgamate_le hBaseQ hSubP hSubQ hφFix hAgreeR hTailQ hV0DisjP hIncIso hDisjIso
      hBrR hBrP hBrQ hPresIncP hPresDisjP).2
  · intro α hαP hαQ n hn hNe hSub z hzV
    exact (hBrP α hαP hαQ n hn z).mpr (Or.inr ⟨hNe, hSub, hzV⟩)

/-- Isomorphic conditions `(Dp, (Bp1, Bp2))` and `(Dq, (Bq1, Bq2))` of `leftSepBasePoset M` have a
common extension with domain `Dp ∪ Dq`. The sets `(U1, V1)` for the first base and `(U2, V2)` for
the second are chosen independently, as in `leftSep_amalgamate`. -/
lemma leftSepBase_amalgamate {Dp Bp1 Bp2 Dq Bq1 Bq2 φ U1 V1 U2 V2 : ZFSet.{u}}
    (hCondP : IsLeftSepBaseCond M Dp Bp1 Bp2) (hCondQ : IsLeftSepBaseCond M Dq Bq1 Bq2)
    (hU1M : U1 ∈ M) (hV1M : V1 ∈ M) (hU2M : U2 ∈ M) (hV2M : V2 ∈ M)
    (hInitP : ∀ r ∈ Dp, r ∈ Dq → ∀ x ∈ Dp, x ∉ Dq → r ∈ x)
    (hInitQ : ∀ r ∈ Dp, r ∈ Dq → ∀ y ∈ Dq, y ∉ Dp → r ∈ y)
    (hOrder : ∀ x ∈ Dp, x ∉ Dq → ∀ y ∈ Dq, y ∉ Dp → x ∈ y)
    (hφBij : IsBijection Dp Dq φ)
    (hφFix : ∀ r ∈ Dp, r ∈ Dq → apply φ r = r)
    (hφE : ∀ x ∈ Dp, x ∈ limitOrdsOmega2 M ↔ apply φ x ∈ limitOrdsOmega2 M)
    (hφB1 : ∀ x ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ z ∈ Dp,
      z ∈ apply Bp1 (ZFSet.pair x n) ↔ apply φ z ∈ apply Bq1 (ZFSet.pair (apply φ x) n))
    (hφB2 : ∀ x ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ z ∈ Dp,
      z ∈ apply Bp2 (ZFSet.pair x n) ↔ apply φ z ∈ apply Bq2 (ZFSet.pair (apply φ x) n))
    (hT1 : (U1 = ∅ ∧ V1 = ∅) ∨
      ∃ β0 ∈ Dp, β0 ∉ Dq ∧ ∃ m0 ∈ ZFSet.omega,
        U1 = apply Bp1 (ZFSet.pair β0 m0) ∧ V1 = apply Bq1 (ZFSet.pair (apply φ β0) m0))
    (hT2 : (U2 = ∅ ∧ V2 = ∅) ∨
      ∃ β0 ∈ Dp, β0 ∉ Dq ∧ ∃ m0 ∈ ZFSet.omega,
        U2 = apply Bp2 (ZFSet.pair β0 m0) ∧ V2 = apply Bq2 (ZFSet.pair (apply φ β0) m0) ∧
        ∀ z ∈ U2, z ∉ limitOrdsOmega2 M) :
    ∃ Br1 Br2,
      let r := ZFSet.pair (Dp ∪ Dq) (ZFSet.pair Br1 Br2)
      r ∈ (leftSepBasePoset M).P ∧
      (leftSepBasePoset M).Le r (ZFSet.pair Dp (ZFSet.pair Bp1 Bp2)) ∧
      (leftSepBasePoset M).Le r (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) ∧
      (∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega,
        U1 ≠ ∅ → U1 ⊆ apply Bp1 (ZFSet.pair α n) → V1 ⊆ apply Br1 (ZFSet.pair α n)) ∧
      (∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega,
        U2 ≠ ∅ → U2 ⊆ apply Bp2 (ZFSet.pair α n) → V2 ⊆ apply Br2 (ZFSet.pair α n)) := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨hDpM, hDpSub, hDpCnt⟩ := (mem_cntSubsetsIn h2M).mp hCondP.1
  obtain ⟨hDqM, hDqSub, hDqCnt⟩ := (mem_cntSubsetsIn h2M).mp hCondQ.1
  have hDrCnt : Dp ∪ Dq ∈ cntSubsetsIn M (aleph2In M) :=
    (mem_cntSubsetsIn h2M).mpr ⟨TransitiveModel.union_mem hDpM hDqM,
      fun x hx => (ZFSet.mem_union.mp hx).elim (fun h => hDpSub h) (fun h => hDqSub h),
      isCountableIn_union hDpM hDqM hDpCnt hDqCnt⟩
  have hT1' : (U1 = ∅ ∧ V1 = ∅) ∨
      ∃ β0 ∈ Dp, β0 ∉ Dq ∧ ∃ m0 ∈ ZFSet.omega,
        U1 = apply Bp1 (ZFSet.pair β0 m0) ∧ V1 = apply Bq1 (ZFSet.pair (apply φ β0) m0) ∧
        ∀ z ∈ U1, z ∉ (∅ : ZFSet.{u}) :=
    hT1.imp_right fun ⟨β0, h1, h2, m0, h3, h4, h5⟩ =>
      ⟨β0, h1, h2, m0, h3, h4, h5, fun z _ => ZFSet.notMem_empty z⟩
  obtain ⟨Br1, hBr1M, hBase1, hLe1P, hLe1Q, hInc1⟩ := leftSep_amalgamate hCondP.1 hCondQ.1
    hCondP.2.1 hCondQ.2.1 hU1M hV1M hCondP.2.2.2.1 hCondQ.2.2.2.1
    hInitP hInitQ hOrder hφBij hφFix
    (fun _ _ => ⟨fun h => (ZFSet.notMem_empty _ h).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
    hφB1 hT1'
  obtain ⟨Br2, hBr2M, hBase2, hLe2P, hLe2Q, hInc2⟩ := leftSep_amalgamate hCondP.1 hCondQ.1
    hCondP.2.2.1 hCondQ.2.2.1 hU2M hV2M hCondP.2.2.2.2 hCondQ.2.2.2.2
    hInitP hInitQ hOrder hφBij hφFix hφE hφB2 hT2
  have hCondR : IsLeftSepBaseCond M (Dp ∪ Dq) Br1 Br2 := ⟨hDrCnt, hBr1M, hBr2M, hBase1, hBase2⟩
  refine ⟨Br1, Br2, mem_leftSepBasePoset_P.mpr ⟨_, _, _, rfl, hCondR⟩, ?_, ?_, hInc1, hInc2⟩
  · rw [le_leftSepBasePoset_iff]; exact ⟨hCondP, hCondR, hLe1P, hLe2P⟩
  · rw [le_leftSepBasePoset_iff]; exact ⟨hCondQ, hCondR, hLe1Q, hLe2Q⟩

end

end TopologyByExample.Forcing
