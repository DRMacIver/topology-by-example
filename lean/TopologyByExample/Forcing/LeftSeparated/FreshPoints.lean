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
public import TopologyByExample.Forcing.LeftSeparated.Blocks
public import TopologyByExample.Forcing.LeftSeparated.Limits
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# Conditions with a prescribed point

Every condition extends to one whose domain contains a given ordinal below `ω₂`. The new points form
a copy of the finite sequences of natural numbers.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Disjoint union of two countable left-separated bases on disjoint domains `D1, D2 ⊆ ω₂^M`. -/
private lemma leftSep_disjoint_union {E D1 B1 D2 B2 : ZFSet.{u}}
    (hD1 : D1 ∈ cntSubsetsIn M (aleph2In M)) (hD2 : D2 ∈ cntSubsetsIn M (aleph2In M))
    (hB1M : B1 ∈ M) (hB2M : B2 ∈ M) (hDisj : D1 ∩ D2 = ∅)
    (hBase1 : IsLeftSepBase M E D1 B1) (hBase2 : IsLeftSepBase M E D2 B2) :
    D1 ∪ D2 ∈ cntSubsetsIn M (aleph2In M) ∧ B1 ∪ B2 ∈ M ∧
      IsLeftSepBase M E (D1 ∪ D2) (B1 ∪ B2) ∧ LeftSepLe D1 B1 (D1 ∪ D2) (B1 ∪ B2) := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨hD1M, hD1Sub, hD1Cnt⟩ := (mem_cntSubsetsIn h2M).mp hD1
  obtain ⟨hD2M, hD2Sub, hD2Cnt⟩ := (mem_cntSubsetsIn h2M).mp hD2
  have hDM : D1 ∪ D2 ∈ M := TransitiveModel.union_mem hD1M hD2M
  have hBM : B1 ∪ B2 ∈ M := TransitiveModel.union_mem hB1M hB2M
  have hDCnt : D1 ∪ D2 ∈ cntSubsetsIn M (aleph2In M) := by
    refine (mem_cntSubsetsIn h2M).mpr ⟨hDM, fun x hx => ?_, ?_⟩
    · rcases ZFSet.mem_union.mp hx with h | h
      · exact hD1Sub h
      · exact hD2Sub h
    · exact isCountableIn_union hD1M hD2M hD1Cnt hD2Cnt
  have hDisjPt : ∀ x, x ∈ D1 → x ∈ D2 → False := fun x h1 h2 =>
    ZFSet.notMem_empty x (hDisj ▸ ZFSet.mem_inter.mpr ⟨h1, h2⟩)
  have hBFunc : ZFSet.IsFunc (ZFSet.prod (D1 ∪ D2) ZFSet.omega)
      (TransitiveModel.powersetIn M (D1 ∪ D2)) (B1 ∪ B2) := by
    refine ⟨fun pr hpr => ?_, fun x hx => ?_⟩
    · rcases ZFSet.mem_union.mp hpr with h1 | h2
      · obtain ⟨p, hp, U, hU, rfl⟩ := ZFSet.mem_prod.mp (hBase1.1.1 h1)
        obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hp
        obtain ⟨hUM, hUSub⟩ := (TransitiveModel.mem_powersetIn hD1M).mp hU
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_union.mpr (Or.inl hα), hn⟩,
          (TransitiveModel.mem_powersetIn hDM).mpr
            ⟨hUM, fun z hz => ZFSet.mem_union.mpr (Or.inl (hUSub hz))⟩⟩
      · obtain ⟨p, hp, U, hU, rfl⟩ := ZFSet.mem_prod.mp (hBase2.1.1 h2)
        obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hp
        obtain ⟨hUM, hUSub⟩ := (TransitiveModel.mem_powersetIn hD2M).mp hU
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_union.mpr (Or.inr hα), hn⟩,
          (TransitiveModel.mem_powersetIn hDM).mpr
            ⟨hUM, fun z hz => ZFSet.mem_union.mpr (Or.inr (hUSub hz))⟩⟩
    · obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
      rcases ZFSet.mem_union.mp hα with hα1 | hα2
      · obtain ⟨U, hU, hUniq⟩ := hBase1.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hα1, hn⟩)
        refine ⟨U, ZFSet.mem_union.mpr (Or.inl hU), fun U' hU' => ?_⟩
        rcases ZFSet.mem_union.mp hU' with h1 | h2
        · exact hUniq U' h1
        · exact (hDisjPt α hα1
            (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hBase2.1.1 h2)).1).1).elim
      · obtain ⟨U, hU, hUniq⟩ := hBase2.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hα2, hn⟩)
        refine ⟨U, ZFSet.mem_union.mpr (Or.inr hU), fun U' hU' => ?_⟩
        rcases ZFSet.mem_union.mp hU' with h1 | h2
        · exact (hDisjPt α
            (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hBase1.1.1 h1)).1).1 hα2).elim
        · exact hUniq U' h2
  have hApp1 : ∀ α ∈ D1, ∀ n ∈ ZFSet.omega,
      apply (B1 ∪ B2) (ZFSet.pair α n) = apply B1 (ZFSet.pair α n) := fun α hα n hn =>
    apply_eq_of_mem (isFunction_of_isFunc hBFunc) (ZFSet.mem_union.mpr (Or.inl
      (pair_apply_mem (isFunction_of_isFunc hBase1.1)
        (dom_eq_of_isFunc hBase1.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))))
  have hApp2 : ∀ α ∈ D2, ∀ n ∈ ZFSet.omega,
      apply (B1 ∪ B2) (ZFSet.pair α n) = apply B2 (ZFSet.pair α n) := fun α hα n hn =>
    apply_eq_of_mem (isFunction_of_isFunc hBFunc) (ZFSet.mem_union.mpr (Or.inr
      (pair_apply_mem (isFunction_of_isFunc hBase2.1)
        (dom_eq_of_isFunc hBase2.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))))
  have hSub1 : ∀ α ∈ D1, ∀ n ∈ ZFSet.omega, apply B1 (ZFSet.pair α n) ⊆ D1 := fun α hα n hn =>
    ((TransitiveModel.mem_powersetIn hD1M).mp
      (apply_mem_codomain hBase1.1 (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))).2
  have hSub2 : ∀ α ∈ D2, ∀ n ∈ ZFSet.omega, apply B2 (ZFSet.pair α n) ⊆ D2 := fun α hα n hn =>
    ((TransitiveModel.mem_powersetIn hD2M).mp
      (apply_mem_codomain hBase2.1 (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))).2
  refine ⟨hDCnt, hBM, ⟨hBFunc, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · intro α hα n hn
    rcases ZFSet.mem_union.mp hα with h1 | h2
    · rw [hApp1 α h1 n hn]; exact hBase1.2.1 α h1 n hn
    · rw [hApp2 α h2 n hn]; exact hBase2.2.1 α h2 n hn
  · intro α hα n hn β hβ
    rcases ZFSet.mem_union.mp hα with h1 | h2
    · rw [hApp1 α h1 n hn] at hβ; exact hBase1.2.2.1 α h1 n hn β hβ
    · rw [hApp2 α h2 n hn] at hβ; exact hBase2.2.2.1 α h2 n hn β hβ
  · intro α hα n hn
    rcases ZFSet.mem_union.mp hα with h1 | h2
    · rw [hApp1 α h1 n hn, hApp1 α h1 _ (zfSucc_mem_omega hn)]
      exact hBase1.2.2.2.1 α h1 n hn
    · rw [hApp2 α h2 n hn, hApp2 α h2 _ (zfSucc_mem_omega hn)]
      exact hBase2.2.2.2.1 α h2 n hn
  · intro α hα β hβ hne
    rcases ZFSet.mem_union.mp hα with hα1 | hα2 <;> rcases ZFSet.mem_union.mp hβ with hβ1 | hβ2
    · obtain ⟨n, hn, hN⟩ := hBase1.2.2.2.2.1 α hα1 β hβ1 hne
      exact ⟨n, hn, by rw [hApp1 α hα1 n hn]; exact hN⟩
    · refine ⟨∅, ZFSet.omega_zero, fun hIn => ?_⟩
      rw [hApp1 α hα1 ∅ ZFSet.omega_zero] at hIn
      exact hDisjPt β (hSub1 α hα1 ∅ ZFSet.omega_zero hIn) hβ2
    · refine ⟨∅, ZFSet.omega_zero, fun hIn => ?_⟩
      rw [hApp2 α hα2 ∅ ZFSet.omega_zero] at hIn
      exact hDisjPt β hβ1 (hSub2 α hα2 ∅ ZFSet.omega_zero hIn)
    · obtain ⟨n, hn, hN⟩ := hBase2.2.2.2.2.1 α hα2 β hβ2 hne
      exact ⟨n, hn, by rw [hApp2 α hα2 n hn]; exact hN⟩
  · intro α hα n hn β hβ
    rcases ZFSet.mem_union.mp hα with hα1 | hα2
    · rw [hApp1 α hα1 n hn] at hβ
      have hβ1 := hSub1 α hα1 n hn hβ
      obtain ⟨m, hm, hS⟩ := hBase1.2.2.2.2.2.1 α hα1 n hn β hβ
      exact ⟨m, hm, by rw [hApp1 β hβ1 m hm, hApp1 α hα1 n hn]; exact hS⟩
    · rw [hApp2 α hα2 n hn] at hβ
      have hβ2 := hSub2 α hα2 n hn hβ
      obtain ⟨m, hm, hS⟩ := hBase2.2.2.2.2.2.1 α hα2 n hn β hβ
      exact ⟨m, hm, by rw [hApp2 β hβ2 m hm, hApp2 α hα2 n hn]; exact hS⟩
  · intro α hα n hn β hβ hβNot
    rcases ZFSet.mem_union.mp hα with hα1 | hα2 <;> rcases ZFSet.mem_union.mp hβ with hβ1 | hβ2
    · rw [hApp1 α hα1 n hn] at hβNot
      obtain ⟨m, hm, hD⟩ := hBase1.2.2.2.2.2.2.1 α hα1 n hn β hβ1 hβNot
      exact ⟨m, hm, by rw [hApp1 β hβ1 m hm, hApp1 α hα1 n hn]; exact hD⟩
    · refine ⟨∅, ZFSet.omega_zero, ?_⟩
      rw [hApp2 β hβ2 ∅ ZFSet.omega_zero, hApp1 α hα1 n hn]
      ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      exact fun hz2 hz1 => hDisjPt z (hSub1 α hα1 n hn hz1) (hSub2 β hβ2 ∅ ZFSet.omega_zero hz2)
    · refine ⟨∅, ZFSet.omega_zero, ?_⟩
      rw [hApp1 β hβ1 ∅ ZFSet.omega_zero, hApp2 α hα2 n hn]
      ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      exact fun hz1 hz2 => hDisjPt z (hSub1 β hβ1 ∅ ZFSet.omega_zero hz1) (hSub2 α hα2 n hn hz2)
    · rw [hApp2 α hα2 n hn] at hβNot
      obtain ⟨m, hm, hD⟩ := hBase2.2.2.2.2.2.2.1 α hα2 n hn β hβ2 hβNot
      exact ⟨m, hm, by rw [hApp2 β hβ2 m hm, hApp2 α hα2 n hn]; exact hD⟩
  · intro α hα n hn β hβ hβE
    rcases ZFSet.mem_union.mp hα with hα1 | hα2
    · rw [hApp1 α hα1 n hn] at hβ; exact hBase1.2.2.2.2.2.2.2 α hα1 n hn β hβ hβE
    · rw [hApp2 α hα2 n hn] at hβ; exact hBase2.2.2.2.2.2.2.2 α hα2 n hn β hβ hβE
  · refine ⟨fun x hx => ZFSet.mem_union.mpr (Or.inl hx), fun α hα n hn => ?_,
      fun α hα n hn β hβ m hm hInc => ?_, fun α hα n hn β hβ m hm hD => ?_⟩
    · rw [hApp1 α hα n hn]
      ext z; rw [ZFSet.mem_inter]
      exact ⟨And.left, fun hz => ⟨hz, hSub1 α hα n hn hz⟩⟩
    · rw [hApp1 β hβ m hm, hApp1 α hα n hn]; exact hInc
    · rw [hApp1 β hβ m hm, hApp1 α hα n hn]; exact hD

/-- Proves membership of the embedding graph `ι ∈ M`. -/
private lemma fresh_leftSep_embed_mem {γ h Blk : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M) (hhM : h ∈ M) (hBlkM : Blk ∈ M) :
    ZFSet.sep (fun pr => ∃ s ∈ finSeqs ZFSet.omega,
      (s = ∅ ∧ pr = ZFSet.pair s γ) ∨
      (s ≠ ∅ ∧ ∃ L ∈ ZFSet.omega, L = dom s ∧ ∃ k ∈ ZFSet.omega, ZFSet.pair s k ∈ h ∧
        ∃ b ∈ ran Blk, ZFSet.pair L b ∈ Blk ∧ ∃ y ∈ aleph2In M, ZFSet.pair k y ∈ b ∧
          pr = ZFSet.pair s y))
    (ZFSet.prod (finSeqs ZFSet.omega) (aleph2In M)) ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ s ∈ ρ 1,
        ((∀ z ∈ s, z ≠ z) ∧ ρ 0 = ZFSet.pair s (ρ 2)) ∨
        ((∃ z ∈ s, z = z) ∧ ∃ L ∈ ρ 3, (∀ x ∈ L, ∃ v ∈ ran s, ZFSet.pair x v ∈ s) ∧
          (∀ x ∈ dom s, x ∈ L) ∧ ∃ k ∈ ρ 3, ZFSet.pair s k ∈ ρ 4 ∧
          ∃ b ∈ ran (ρ 5), ZFSet.pair L b ∈ ρ 5 ∧ ∃ y ∈ ρ 6, ZFSet.pair k y ∈ b ∧
            ρ 0 = ZFSet.pair s y)) :=
    PureDelta0.bex 1
      (((PureDelta0.ball 0 (PureDelta0.eq 0 0).not).and (PureDelta0.isPair 0 3 1)).or
      ((PureDelta0.bex 0 (PureDelta0.eq 0 0)).and
        (PureDelta0.bex 4
          ((PureDelta0.ball 0 (PureDelta0.bex_ran 2 (PureDelta0.pair_mem 1 0 3))).and
          ((PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)).and
            (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
              (PureDelta0.bex_ran 8 ((PureDelta0.pair_mem 2 0 9).and
                (PureDelta0.bex 10 ((PureDelta0.pair_mem 2 0 1).and
                  (PureDelta0.isPair 4 0 5))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, γ, ZFSet.omega, h, Blk, aleph2In M]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hFM
      · exact hT h2M hγ
      · exact hW
      · exact hhM
      · exact hBlkM
      · exact h2M)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem hFM h2M)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun s => and_congr_right fun _ => or_congr ?_ ?_
  · refine and_congr_left fun _ => ⟨fun h0 => by
      ext z; simp only [ZFSet.notMem_empty, iff_false]; exact fun hz => h0 z hz rfl,
      fun h0 z hz => (ZFSet.notMem_empty z (h0 ▸ hz)).elim⟩
  · refine and_congr ⟨fun ⟨z, hz, _⟩ h0 => ZFSet.notMem_empty z (h0 ▸ hz), fun hne => by
      by_contra h; push Not at h; apply hne; ext z
      simp only [ZFSet.notMem_empty, iff_false]; exact fun hz => h z hz⟩ ?_
    refine exists_congr fun L => and_congr_right fun _ => ?_
    have hDomEq : ((∀ x ∈ L, ∃ v ∈ ran s, ZFSet.pair x v ∈ s) ∧ ∀ x ∈ dom s, x ∈ L) ↔
        L = dom s := by
      constructor
      · rintro ⟨h1, h2⟩; ext x
        exact ⟨fun hx => let ⟨v, _, hxv⟩ := h1 x hx; mem_dom.mpr ⟨v, hxv⟩, h2 x⟩
      · rintro rfl
        exact ⟨fun x hx => let ⟨v, hxv⟩ := mem_dom.mp hx; ⟨v, mem_ran.mpr ⟨x, hxv⟩, hxv⟩,
          fun _ h => h⟩
    rw [← and_assoc, hDomEq]

/-- Builds an order-respecting embedding `ι : finSeqs ω ↪ ω₂^M` with `ι(∅) = γ`, range disjoint
from `Dp`, and all nonempty images outside `limitOrdsOmega2 M`. -/
private lemma fresh_leftSep_embed {Dp γ : ZFSet.{u}}
    (hDp : Dp ∈ cntSubsetsIn M (aleph2In M)) (hγ : γ ∈ aleph2In M) (hγNot : γ ∉ Dp) :
    ∃ ι ∈ M, ZFSet.IsFunc (finSeqs ZFSet.omega) (aleph2In M) ι ∧
      apply ι ∅ = γ ∧
      (∀ s1 ∈ finSeqs ZFSet.omega, ∀ s2 ∈ finSeqs ZFSet.omega,
        apply ι s1 = apply ι s2 → s1 = s2) ∧
      (∀ s1 ∈ finSeqs ZFSet.omega, ∀ s2 ∈ finSeqs ZFSet.omega,
        dom s1 ∈ dom s2 → apply ι s1 ∈ apply ι s2) ∧
      ran ι ∈ cntSubsetsIn M (aleph2In M) ∧ γ ∈ ran ι ∧ Dp ∩ ran ι = ∅ ∧
      (∀ t ∈ finSeqs ZFSet.omega, t ≠ ∅ → apply ι t ∉ limitOrdsOmega2 M) := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  obtain ⟨hDpM, hDpSub, hDpCnt⟩ := (mem_cntSubsetsIn h2M).mp hDp
  have hS : insert γ Dp ∈ cntSubsetsIn M (aleph2In M) := by
    have hEqIns : insert γ Dp = {γ} ∪ Dp := by
      ext z; simp only [ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_singleton]
    have hInsM : insert γ Dp ∈ M := hEqIns ▸
      TransitiveModel.union_mem (TransitiveModel.singleton_mem (hT h2M hγ)) hDpM
    refine (mem_cntSubsetsIn h2M).mpr ⟨hInsM, fun x hx => ?_, ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxD
      · exact hγ
      · exact hDpSub hxD
    · rw [hEqIns]
      exact isCountableIn_union (TransitiveModel.singleton_mem (hT h2M hγ)) hDpM
        (isCountableIn_singleton (hT h2M hγ)) hDpCnt
  obtain ⟨Blk, hBlkFuns, hBlkSucc, hBlkGt, hBlkMonoK, hBlkMonoL⟩ := exists_succ_blocks_above hS
  obtain ⟨hBlkM, hBlkFunc⟩ :=
    (TransitiveModel.mem_funsIn hW (TransitiveModel.funsIn_mem hW h2M)).mp hBlkFuns
  obtain ⟨h, hhM, hhInj⟩ :=
    hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ hx => hx) hFM
  let ι := ZFSet.sep (fun pr => ∃ s ∈ finSeqs ZFSet.omega,
      (s = ∅ ∧ pr = ZFSet.pair s γ) ∨
      (s ≠ ∅ ∧ ∃ L ∈ ZFSet.omega, L = dom s ∧ ∃ k ∈ ZFSet.omega, ZFSet.pair s k ∈ h ∧
        ∃ b ∈ ran Blk, ZFSet.pair L b ∈ Blk ∧ ∃ y ∈ aleph2In M, ZFSet.pair k y ∈ b ∧
          pr = ZFSet.pair s y))
    (ZFSet.prod (finSeqs ZFSet.omega) (aleph2In M))
  have hιM : ι ∈ M := fresh_leftSep_embed_mem hγ hhM hBlkM
  have hDomFin : ∀ s ∈ finSeqs ZFSet.omega,
      dom s ∈ ZFSet.omega ∧ ZFSet.IsFunc (dom s) ZFSet.omega s := by
    intro s hs; obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
    rw [dom_eq_of_isFunc hsF]; exact ⟨hnW, hsF⟩
  have hιFunc : ZFSet.IsFunc (finSeqs ZFSet.omega) (aleph2In M) ι := by
    refine ⟨ZFSet.sep_subset, fun s hs => ?_⟩
    by_cases hs0 : s = ∅
    · refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hγ⟩,
        s, hs, Or.inl ⟨hs0, rfl⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, s', _, ⟨_, hEq⟩ | ⟨hne, _, _, _, _, _, _, _, _, _, _, _, _, hEq⟩⟩ :=
        ZFSet.mem_sep.mp hy
      · exact (ZFSet.pair_inj.mp hEq).2
      · exact (hne ((ZFSet.pair_inj.mp hEq).1.symm.trans hs0)).elim
    · have hLW := (hDomFin s hs).1
      have hkP := pair_apply_mem (isFunction_of_isFunc hhInj.1) (dom_eq_of_isFunc hhInj.1 ▸ hs)
      have hkW := apply_mem_codomain hhInj.1 hs
      have hBlkP := pair_apply_mem (isFunction_of_isFunc hBlkFunc) (dom_eq_of_isFunc hBlkFunc ▸ hLW)
      have hbF := ((TransitiveModel.mem_funsIn hW h2M).mp (apply_mem_codomain hBlkFunc hLW)).2
      have hyP := pair_apply_mem (isFunction_of_isFunc hbF) (dom_eq_of_isFunc hbF ▸ hkW)
      have hy2 := apply_mem_codomain hbF hkW
      refine ⟨apply (apply Blk (dom s)) (apply h s), ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hy2⟩, s, hs, Or.inr ⟨hs0, dom s, hLW, rfl,
          apply h s, hkW, hkP, apply Blk (dom s), mem_ran.mpr ⟨_, hBlkP⟩, hBlkP,
          _, hy2, hyP, rfl⟩⟩, fun y' hy' => ?_⟩
      obtain ⟨_, s', _, ⟨hs'0, hEq⟩ | ⟨_, L', _, hL', k', _, hk', b', _, hb', y1, _, hy1, hEq⟩⟩ :=
        ZFSet.mem_sep.mp hy'
      · exact (hs0 ((ZFSet.pair_inj.mp hEq).1.trans hs'0)).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        subst hL'
        have hkEq : k' = apply h s := (isFunction_of_isFunc hhInj.1).2 s k' _ hk' hkP
        subst hkEq
        have hbEq : b' = apply Blk (dom s) :=
          (isFunction_of_isFunc hBlkFunc).2 (dom s) b' _ hb' hBlkP
        subst hbEq
        exact (isFunction_of_isFunc hbF).2 (apply h s) y' _ hy1 hyP
  have hι0 : apply ι ∅ = γ := by
    have h0FS : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr
      ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hιFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0FS, hγ⟩, ∅, h0FS, Or.inl ⟨rfl, rfl⟩⟩)
  have hιNe : ∀ s ∈ finSeqs ZFSet.omega, s ≠ ∅ →
      apply ι s = apply (apply Blk (dom s)) (apply h s) := by
    intro s hs hs0
    have hLW := (hDomFin s hs).1
    have hkP := pair_apply_mem (isFunction_of_isFunc hhInj.1) (dom_eq_of_isFunc hhInj.1 ▸ hs)
    have hkW := apply_mem_codomain hhInj.1 hs
    have hBlkP := pair_apply_mem (isFunction_of_isFunc hBlkFunc) (dom_eq_of_isFunc hBlkFunc ▸ hLW)
    have hbF := ((TransitiveModel.mem_funsIn hW h2M).mp (apply_mem_codomain hBlkFunc hLW)).2
    have hyP := pair_apply_mem (isFunction_of_isFunc hbF) (dom_eq_of_isFunc hbF ▸ hkW)
    exact apply_eq_of_mem (isFunction_of_isFunc hιFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, apply_mem_codomain hbF hkW⟩, s, hs,
        Or.inr ⟨hs0, dom s, hLW, rfl, apply h s, hkW, hkP,
          apply Blk (dom s), mem_ran.mpr ⟨_, hBlkP⟩, hBlkP, _,
          apply_mem_codomain hbF hkW, hyP, rfl⟩⟩)
  have hιInj : ∀ s1 ∈ finSeqs ZFSet.omega, ∀ s2 ∈ finSeqs ZFSet.omega,
      apply ι s1 = apply ι s2 → s1 = s2 := by
    intro s1 hs1 s2 hs2 hEq
    by_cases h1 : s1 = ∅ <;> by_cases h2 : s2 = ∅
    · rw [h1, h2]
    · rw [h1, hι0, hιNe s2 hs2 h2] at hEq
      have hGt := hBlkGt (dom s2) (hDomFin s2 hs2).1 γ (ZFSet.mem_insert_iff.mpr (Or.inl rfl))
        (apply h s2) (apply_mem_codomain hhInj.1 hs2)
      exact (ZFSet.mem_irrefl γ (hEq ▸ hGt)).elim
    · rw [h2, hι0, hιNe s1 hs1 h1] at hEq
      have hGt := hBlkGt (dom s1) (hDomFin s1 hs1).1 γ (ZFSet.mem_insert_iff.mpr (Or.inl rfl))
        (apply h s1) (apply_mem_codomain hhInj.1 hs1)
      exact (ZFSet.mem_irrefl γ (hEq.symm ▸ hGt)).elim
    · rw [hιNe s1 hs1 h1, hιNe s2 hs2 h2] at hEq
      have hL1 := (hDomFin s1 hs1).1; have hL2 := (hDomFin s2 hs2).1
      have hk1 := apply_mem_codomain hhInj.1 hs1; have hk2 := apply_mem_codomain hhInj.1 hs2
      have hLEq : dom s1 = dom s2 := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hL1)
            (isOrdinal_omega.mem hL2) with hlt | heq | hgt
        · exact (ZFSet.mem_irrefl _ (hEq ▸ hBlkMonoL _ hL1 _ hL2 hlt _ hk1 _ hk2)).elim
        · exact heq
        · exact (ZFSet.mem_irrefl _ (hEq.symm ▸ hBlkMonoL _ hL2 _ hL1 hgt _ hk2 _ hk1)).elim
      rw [hLEq] at hEq
      have hkEq : apply h s1 = apply h s2 := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hk1)
            (isOrdinal_omega.mem hk2) with hlt | heq | hgt
        · exact (ZFSet.mem_irrefl _ (hEq ▸ hBlkMonoK _ hL2 _ hk1 _ hk2 hlt)).elim
        · exact heq
        · exact (ZFSet.mem_irrefl _ (hEq.symm ▸ hBlkMonoK _ hL2 _ hk2 _ hk1 hgt)).elim
      exact hhInj.2 s1 hs1 s2 hs2 (apply h s1) hk1
        (pair_apply_mem (isFunction_of_isFunc hhInj.1) (dom_eq_of_isFunc hhInj.1 ▸ hs1))
        (hkEq ▸ pair_apply_mem (isFunction_of_isFunc hhInj.1) (dom_eq_of_isFunc hhInj.1 ▸ hs2))
  have hιDomMono : ∀ s1 ∈ finSeqs ZFSet.omega, ∀ s2 ∈ finSeqs ZFSet.omega,
      dom s1 ∈ dom s2 → apply ι s1 ∈ apply ι s2 := by
    intro s1 hs1 s2 hs2 hlt
    have hs2Ne : s2 ≠ ∅ := fun h0 => by
      have : dom s2 = ∅ := by ext x; simp only [h0, mem_dom, ZFSet.notMem_empty, exists_const]
      exact ZFSet.notMem_empty (dom s1) (this ▸ hlt)
    by_cases hs10 : s1 = ∅
    · rw [hs10, hι0, hιNe s2 hs2 hs2Ne]
      exact hBlkGt _ (hDomFin s2 hs2).1 γ (ZFSet.mem_insert_iff.mpr (Or.inl rfl))
        _ (apply_mem_codomain hhInj.1 hs2)
    · rw [hιNe s1 hs1 hs10, hιNe s2 hs2 hs2Ne]
      exact hBlkMonoL _ (hDomFin s1 hs1).1 _ (hDomFin s2 hs2).1 hlt
        _ (apply_mem_codomain hhInj.1 hs1) _ (apply_mem_codomain hhInj.1 hs2)
  let D2 := ran ι
  have hD2M : D2 ∈ M := ran_mem hιM
  have hD2Sub : D2 ⊆ aleph2In M := fun y hy => by
    obtain ⟨s, hsy⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hιFunc.1 hsy)).2
  have hD2Cnt : D2 ∈ cntSubsetsIn M (aleph2In M) := by
    refine (mem_cntSubsetsIn h2M).mpr ⟨hD2M, hD2Sub, ?_⟩
    have hιSurj : IsSurjection (finSeqs ZFSet.omega) D2 ι :=
      ⟨⟨fun pr hpr => let ⟨s, hs, y, _, hEq⟩ := ZFSet.mem_prod.mp (hιFunc.1 hpr);
          hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, hEq ▸ hpr⟩⟩, hιFunc.2⟩,
        fun y hy => let ⟨s, hsy⟩ := mem_ran.mp hy;
          ⟨s, (ZFSet.pair_mem_prod.mp (hιFunc.1 hsy)).1, hsy⟩⟩
    exact isCountableIn_of_hasSurjectionIn hD2M hFM ⟨ι, hιM, hιSurj⟩
      (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ hx => hx) hFM)
  have hγD2 : γ ∈ D2 := by
    have h0FS : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr
      ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    exact mem_ran.mpr ⟨∅, hι0 ▸ pair_apply_mem (isFunction_of_isFunc hιFunc)
      (dom_eq_of_isFunc hιFunc ▸ h0FS)⟩
  have hDisjD : Dp ∩ D2 = ∅ := by
    ext x; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hxDp hxD2
    obtain ⟨s, hsx⟩ := mem_ran.mp hxD2
    have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsx)).1
    have hxEq : x = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsx).symm
    by_cases hs0 : s = ∅
    · rw [hxEq, hs0, hι0] at hxDp; exact hγNot hxDp
    · have hGt := hBlkGt _ (hDomFin s hs).1 x (ZFSet.mem_insert_iff.mpr (Or.inr hxDp))
        _ (apply_mem_codomain hhInj.1 hs)
      rw [← hιNe s hs hs0, ← hxEq] at hGt
      exact ZFSet.mem_irrefl x hGt
  refine ⟨ι, hιM, hιFunc, hι0, hιInj, hιDomMono, hD2Cnt, hγD2, hDisjD, fun t ht htNe hLim => ?_⟩
  obtain ⟨δ, _, hSucc⟩ := hBlkSucc _ (hDomFin t ht).1 _ (apply_mem_codomain hhInj.1 ht)
  exact zfSucc_notMem_limitOrdsOmega2 δ (((hιNe t ht htNe).trans hSucc) ▸ hLim)

/-- Transports the `ω^{<ω}` neighborhood base along `ι`. -/
private lemma fresh_leftSep_base_mk {ι : ZFSet.{u}} (hιM : ι ∈ M)
    (hιFunc : ZFSet.IsFunc (finSeqs ZFSet.omega) (aleph2In M) ι)
    (hιInj : ∀ s1 ∈ finSeqs ZFSet.omega, ∀ s2 ∈ finSeqs ZFSet.omega,
      apply ι s1 = apply ι s2 → s1 = s2) :
    let D2 := ran ι
    ∃ B2 ∈ M, ZFSet.IsFunc (ZFSet.prod D2 ZFSet.omega) (TransitiveModel.powersetIn M D2) B2 ∧
      (∀ s ∈ finSeqs ZFSet.omega, ∀ n ∈ ZFSet.omega, ∀ y,
        y ∈ apply B2 (ZFSet.pair (apply ι s) n) ↔
          y = apply ι s ∨ ∃ t ∈ finSeqs ZFSet.omega, y = apply ι t ∧ (∀ p ∈ s, p ∈ t) ∧
            ∃ k ∈ ZFSet.omega, (n = k ∨ n ∈ k) ∧ ZFSet.pair (dom s) k ∈ t) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  let D2 := ran ι
  have hD2M : D2 ∈ M := ran_mem hιM
  have hDomFin : ∀ s ∈ finSeqs ZFSet.omega,
      dom s ∈ ZFSet.omega ∧ ZFSet.IsFunc (dom s) ZFSet.omega s := by
    intro s hs; obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
    rw [dom_eq_of_isFunc hsF]; exact ⟨hnW, hsF⟩
  let B2 := ZFSet.sep (fun pr => ∃ α ∈ D2, ∃ n ∈ ZFSet.omega,
      ∃ U ∈ TransitiveModel.powersetIn M D2,
      pr = ZFSet.pair (ZFSet.pair α n) U ∧
      ∃ s ∈ finSeqs ZFSet.omega, ZFSet.pair s α ∈ ι ∧
      (∀ y ∈ U, y = α ∨ ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair t y ∈ ι ∧ (∀ p ∈ s, p ∈ t) ∧
        ∃ L ∈ ZFSet.omega, L = dom s ∧ ∃ k ∈ ZFSet.omega, (n = k ∨ n ∈ k) ∧ ZFSet.pair L k ∈ t) ∧
      (α ∈ U ∧ ∀ t ∈ finSeqs ZFSet.omega, ∀ y ∈ D2, ZFSet.pair t y ∈ ι → (∀ p ∈ s, p ∈ t) →
        ∀ L ∈ ZFSet.omega, L = dom s → ∀ k ∈ ZFSet.omega, (n = k ∨ n ∈ k) →
          ZFSet.pair L k ∈ t → y ∈ U))
    (ZFSet.prod (ZFSet.prod D2 ZFSet.omega) (TransitiveModel.powersetIn M D2))
  have hB2M : B2 ∈ M := by
    have hPD2M := TransitiveModel.powersetIn_mem hD2M
    have hRaw1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ y ∈ ρ 1, y = ρ 3 ∨ ∃ t ∈ ρ 8, ZFSet.pair t y ∈ ρ 9 ∧ (∀ q ∈ ρ 0, q ∈ t) ∧
          ∃ L ∈ ρ 6, (∀ x ∈ L, ∃ v ∈ ran (ρ 0), ZFSet.pair x v ∈ ρ 0) ∧ (∀ x ∈ dom (ρ 0), x ∈ L) ∧
          ∃ k ∈ ρ 6, (ρ 2 = k ∨ ρ 2 ∈ k) ∧ ZFSet.pair L k ∈ t) :=
      PureDelta0.ball 1 ((PureDelta0.eq 0 4).or
        (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 1 11).and
          ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and
            (PureDelta0.bex 8
              ((PureDelta0.ball 0 (PureDelta0.bex_ran 4 (PureDelta0.pair_mem 1 0 5))).and
              ((PureDelta0.ball_dom 3 (PureDelta0.mem 0 1)).and
                (PureDelta0.bex 9 (((PureDelta0.eq 6 0).or (PureDelta0.mem 6 0)).and
                  (PureDelta0.pair_mem 1 0 2))))))))))
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 3 ∈ ρ 1 ∧ ∀ t ∈ ρ 8, ∀ y ∈ ρ 5, ZFSet.pair t y ∈ ρ 9 → (∀ q ∈ ρ 0, q ∈ t) →
          ∀ L ∈ ρ 6, (∀ x ∈ L, ∃ v ∈ ran (ρ 0), ZFSet.pair x v ∈ ρ 0) →
            (∀ x ∈ dom (ρ 0), x ∈ L) →
          ∀ k ∈ ρ 6, (ρ 2 = k ∨ ρ 2 ∈ k) → ZFSet.pair L k ∈ t → y ∈ ρ 1) :=
      (PureDelta0.mem 3 1).and
        (PureDelta0.ball 8 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 11).imp
          ((PureDelta0.ball 2 (PureDelta0.mem 0 2)).imp
            (PureDelta0.ball 8
              ((PureDelta0.ball 0 (PureDelta0.bex_ran 4 (PureDelta0.pair_mem 1 0 5))).imp
              ((PureDelta0.ball_dom 3 (PureDelta0.mem 0 1)).imp
                (PureDelta0.ball 9 (((PureDelta0.eq 6 0).or (PureDelta0.mem 6 0)).imp
                  ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 2 5)))))))))))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ n ∈ ρ 2, ∃ U ∈ ρ 3,
          (∃ p ∈ ρ 6, p = ZFSet.pair α n ∧ ρ 0 = ZFSet.pair p U) ∧
          ∃ s ∈ ρ 4, ZFSet.pair s α ∈ ρ 5 ∧
          (∀ y ∈ U, y = α ∨ ∃ t ∈ ρ 4, ZFSet.pair t y ∈ ρ 5 ∧ (∀ q ∈ s, q ∈ t) ∧
            ∃ L ∈ ρ 2, (∀ x ∈ L, ∃ v ∈ ran s, ZFSet.pair x v ∈ s) ∧ (∀ x ∈ dom s, x ∈ L) ∧
            ∃ k ∈ ρ 2, (n = k ∨ n ∈ k) ∧ ZFSet.pair L k ∈ t) ∧
          (α ∈ U ∧ ∀ t ∈ ρ 4, ∀ y ∈ ρ 1, ZFSet.pair t y ∈ ρ 5 → (∀ q ∈ s, q ∈ t) →
            ∀ L ∈ ρ 2, (∀ x ∈ L, ∃ v ∈ ran s, ZFSet.pair x v ∈ s) → (∀ x ∈ dom s, x ∈ L) →
            ∀ k ∈ ρ 2, (n = k ∨ n ∈ k) → ZFSet.pair L k ∈ t → y ∈ U)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.bex 9 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4))).and
        (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 3 9).and (hRaw1.and hRaw2))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [D2, ZFSet.omega, TransitiveModel.powersetIn M D2, finSeqs ZFSet.omega, ι,
        ZFSet.prod D2 ZFSet.omega]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hD2M
        · exact hW
        · exact hPD2M
        · exact hFM
        · exact hιM
        · exact TransitiveModel.prod_mem hD2M hW)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hD2M hW) hPD2M)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun α => and_congr_right fun hα =>
      exists_congr fun n => and_congr_right fun hn =>
      exists_congr fun U => and_congr_right fun _ => ?_
    have hPEq : (∃ p ∈ ZFSet.prod D2 ZFSet.omega, p = ZFSet.pair α n ∧ ρ 0 = ZFSet.pair p U) ↔
        ρ 0 = ZFSet.pair (ZFSet.pair α n) U :=
      ⟨fun ⟨p, _, hp, h0⟩ => hp ▸ h0, fun h0 =>
        ⟨ZFSet.pair α n, ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩, rfl, h0⟩⟩
    rw [hPEq]
    refine and_congr_right fun _ => exists_congr fun s => and_congr_right fun _ =>
      and_congr_right fun _ => ?_
    have hDomEq : ∀ L, ((∀ x ∈ L, ∃ v ∈ ran s, ZFSet.pair x v ∈ s) ∧ ∀ x ∈ dom s, x ∈ L) ↔
        L = dom s := fun L => by
      constructor
      · rintro ⟨h1, h2⟩; ext x
        exact ⟨fun hx => let ⟨v, _, hxv⟩ := h1 x hx; mem_dom.mpr ⟨v, hxv⟩, h2 x⟩
      · rintro rfl
        exact ⟨fun x hx => let ⟨v, hxv⟩ := mem_dom.mp hx; ⟨v, mem_ran.mpr ⟨x, hxv⟩, hxv⟩,
          fun _ h => h⟩
    refine and_congr (forall_congr' fun y => imp_congr_right fun _ =>
      or_congr_right (exists_congr fun t => and_congr_right fun _ => and_congr_right fun _ =>
        and_congr_right fun _ => exists_congr fun L => and_congr_right fun _ => by
          rw [← and_assoc, hDomEq L]))
      (and_congr_right fun _ => forall_congr' fun t => imp_congr_right fun _ =>
        forall_congr' fun y => imp_congr_right fun _ => imp_congr_right fun _ =>
        imp_congr_right fun _ => forall_congr' fun L => imp_congr_right fun _ => by
          rw [← and_imp, hDomEq L])
  have hB2Func : ZFSet.IsFunc (ZFSet.prod D2 ZFSet.omega) (TransitiveModel.powersetIn M D2) B2 := by
    refine ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩
    obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hpr
    obtain ⟨s, hsα⟩ := mem_ran.mp hα
    have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
    let U := ZFSet.sep (fun y => y = α ∨ ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair t y ∈ ι ∧
        (∀ p ∈ s, p ∈ t) ∧ ∃ k ∈ ZFSet.omega, (n = k ∨ n ∈ k) ∧ ZFSet.pair (dom s) k ∈ t) D2
    have hUM : U ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ρ 0 = ρ 1 ∨ ∃ t ∈ ρ 2, ZFSet.pair t (ρ 0) ∈ ρ 3 ∧ (∀ p ∈ ρ 4, p ∈ t) ∧
            ∃ k ∈ ρ 5, (ρ 6 = k ∨ ρ 6 ∈ k) ∧ ZFSet.pair (ρ 7) k ∈ t) :=
        (PureDelta0.eq 0 1).or (PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and
          ((PureDelta0.ball 5 (PureDelta0.mem 0 1)).and
            (PureDelta0.bex 6 (((PureDelta0.eq 8 0).or (PureDelta0.mem 8 0)).and
              (PureDelta0.pair_mem 9 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [α, finSeqs ZFSet.omega, ι, s, ZFSet.omega, n, dom s]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hT hD2M hα
          · exact hFM
          · exact hιM
          · exact hT hFM hs
          · exact hW
          · exact hT hW hn
          · exact hT hW (hDomFin s hs).1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        hD2M
    have hUPow : U ∈ TransitiveModel.powersetIn M D2 :=
      (TransitiveModel.mem_powersetIn hD2M).mpr ⟨hUM, ZFSet.sep_subset⟩
    refine ⟨U, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hUPow⟩,
      α, hα, n, hn, U, hUPow, rfl, s, hs, hsα,
      fun y hy => by
        rcases (ZFSet.mem_sep.mp hy).2 with rfl | ⟨t, ht, hty, hst, k, hk, hnk, hLk⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨t, ht, hty, hst, dom s, (hDomFin s hs).1, rfl, k, hk, hnk, hLk⟩,
      ZFSet.mem_sep.mpr ⟨hα, Or.inl rfl⟩, fun t ht y hyD hty hst L _ hL k hk hnk hLk =>
        ZFSet.mem_sep.mpr ⟨hyD, Or.inr ⟨t, ht, hty, hst, k, hk, hnk, hL ▸ hLk⟩⟩⟩, fun U' hU' => ?_⟩
    obtain ⟨_, α', _, n', _, U1, hU1Pow, hEq, s', hs', hs'α, hF, hαU1, hB⟩ := ZFSet.mem_sep.mp hU'
    obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
    have hsEq : s' = s := hιInj s' hs' s hs
      ((apply_eq_of_mem (isFunction_of_isFunc hιFunc) hs'α).trans
        (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm)
    rw [hsEq] at hF hB
    have hU1Sub := ((TransitiveModel.mem_powersetIn hD2M).mp hU1Pow).2
    ext y; rw [ZFSet.mem_sep]
    constructor
    · intro hy
      refine ⟨hU1Sub hy, ?_⟩
      rcases hF y hy with rfl | ⟨t, ht, hty, hst, L, _, hL, k, hk, hnk, hLk⟩
      · exact Or.inl rfl
      · exact Or.inr ⟨t, ht, hty, hst, k, hk, hnk, hL ▸ hLk⟩
    · rintro ⟨hyD, rfl | ⟨t, ht, hty, hst, k, hk, hnk, hLk⟩⟩
      · exact hαU1
      · exact hB t ht y hyD hty hst (dom s) (hDomFin s hs).1 rfl k hk hnk hLk
  refine ⟨B2, hB2M, hB2Func, fun s hs n hn y => ?_⟩
  have hαP := pair_apply_mem (isFunction_of_isFunc hιFunc) (dom_eq_of_isFunc hιFunc ▸ hs)
  have hαD : apply ι s ∈ D2 := mem_ran.mpr ⟨s, hαP⟩
  have hBP := pair_apply_mem (isFunction_of_isFunc hB2Func)
    (dom_eq_of_isFunc hB2Func ▸ ZFSet.pair_mem_prod.mpr ⟨hαD, hn⟩)
  obtain ⟨_, _, _, _, _, U, _, hEq, s', hs', hs'α, hF, hαU, hB⟩ := ZFSet.mem_sep.mp hBP
  obtain ⟨hP, hUEq⟩ := ZFSet.pair_inj.mp hEq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
  rw [← hUEq] at hF hαU hB
  have hsEq : s' = s := hιInj s' hs' s hs (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hs'α)
  rw [hsEq] at hF hB
  constructor
  · intro hy
    rcases hF y hy with rfl | ⟨t, ht, hty, hst, L, _, hL, k, hk, hnk, hLk⟩
    · exact Or.inl rfl
    · exact Or.inr ⟨t, ht, (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hty).symm,
        hst, k, hk, hnk, hL ▸ hLk⟩
  · rintro (rfl | ⟨t, ht, rfl, hst, k, hk, hnk, hLk⟩)
    · exact hαU
    · have htP := pair_apply_mem (isFunction_of_isFunc hιFunc) (dom_eq_of_isFunc hιFunc ▸ ht)
      exact hB t ht _ (mem_ran.mpr ⟨t, htP⟩) htP hst (dom s) (hDomFin s hs).1 rfl k hk hnk hLk

/-- Closedness of basic neighborhoods in `B2`. -/
private lemma fresh_leftSep_closed {ι B2 : ZFSet.{u}}
    (hιFunc : ZFSet.IsFunc (finSeqs ZFSet.omega) (aleph2In M) ι)
    (hιInj : ∀ s1 ∈ finSeqs ZFSet.omega, ∀ s2 ∈ finSeqs ZFSet.omega,
      apply ι s1 = apply ι s2 → s1 = s2)
    (hMemB2 : ∀ s ∈ finSeqs ZFSet.omega, ∀ n ∈ ZFSet.omega, ∀ y,
      y ∈ apply B2 (ZFSet.pair (apply ι s) n) ↔
        y = apply ι s ∨ ∃ t ∈ finSeqs ZFSet.omega, y = apply ι t ∧ (∀ p ∈ s, p ∈ t) ∧
          ∃ k ∈ ZFSet.omega, (n = k ∨ n ∈ k) ∧ ZFSet.pair (dom s) k ∈ t)
    {α n β : ZFSet.{u}} (hα : α ∈ ran ι) (hn : n ∈ ZFSet.omega)
    (hβD : β ∈ ran ι) (hβNot : β ∉ apply B2 (ZFSet.pair α n)) :
    ∃ m ∈ ZFSet.omega, apply B2 (ZFSet.pair β m) ∩ apply B2 (ZFSet.pair α n) = ∅ := by
  have hDomFin : ∀ s ∈ finSeqs ZFSet.omega,
      dom s ∈ ZFSet.omega ∧ ZFSet.IsFunc (dom s) ZFSet.omega s := by
    intro s hs; obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
    rw [dom_eq_of_isFunc hsF]; exact ⟨hnW, hsF⟩
  obtain ⟨s, hsα⟩ := mem_ran.mp hα
  obtain ⟨t, htβ⟩ := mem_ran.mp hβD
  have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
  have ht := (ZFSet.pair_mem_prod.mp (hιFunc.1 htβ)).1
  have hαEq : α = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm
  have hβEq : β = apply ι t := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) htβ).symm
  rw [hαEq, hβEq] at hβNot ⊢
  by_cases hPrefix : (∀ p ∈ t, p ∈ s) ∧ dom t ∈ dom s
  · have hkW := apply_mem_codomain (hDomFin s hs).2 hPrefix.2
    refine ⟨zfSucc (apply s (dom t)), zfSucc_mem_omega hkW, ?_⟩
    ext y; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hy1 hy2
    rw [hMemB2 t ht _ (zfSucc_mem_omega hkW)] at hy1
    rw [hMemB2 s hs n hn] at hy2
    have hStPair := pair_apply_mem (isFunction_of_isFunc (hDomFin s hs).2)
      (dom_eq_of_isFunc (hDomFin s hs).2 ▸ hPrefix.2)
    rcases hy1 with rfl | ⟨w, hw, rfl, _, k, hk, hnk, hLk⟩
    · rcases hy2 with hEq | ⟨w, hw, hEq, hsw, _, _, _, _⟩
      · have hts := hιInj t ht s hs hEq
        exact ZFSet.mem_irrefl (dom t) (hts ▸ hPrefix.2)
      · have htw := hιInj t ht w hw hEq
        have hMemW := hsw _ hStPair
        rw [← htw] at hMemW
        exact ZFSet.mem_irrefl (dom t) (mem_dom.mpr ⟨_, hMemW⟩)
    · rcases hy2 with hEq | ⟨w', hw', hEq, hsw', _, _, _, _⟩
      · have hws := hιInj w hw s hs hEq; rw [hws] at hLk
        have hkEq : k = apply s (dom t) :=
          (apply_eq_of_mem (isFunction_of_isFunc (hDomFin s hs).2) hLk).symm
        rw [← hkEq] at hnk
        rcases hnk with hE | hlt
        · have hSelf : k ∈ zfSucc k := mem_zfSucc_self k
          rw [hE] at hSelf; exact ZFSet.mem_irrefl k hSelf
        · exact ZFSet.mem_irrefl k ((isOrdinal_omega.mem hk).isTransitive.mem_trans
            (mem_zfSucc_self k) hlt)
      · have hww := hιInj w hw w' hw' hEq; rw [← hww] at hsw'
        have hkEq : k = apply s (dom t) :=
          (isFunction_of_isFunc (hDomFin w hw).2).2 (dom t) k _ hLk (hsw' _ hStPair)
        rw [← hkEq] at hnk
        rcases hnk with hE | hlt
        · have hSelf : k ∈ zfSucc k := mem_zfSucc_self k
          rw [hE] at hSelf; exact ZFSet.mem_irrefl k hSelf
        · exact ZFSet.mem_irrefl k ((isOrdinal_omega.mem hk).isTransitive.mem_trans
            (mem_zfSucc_self k) hlt)
  · refine ⟨∅, ZFSet.omega_zero, ?_⟩
    ext y; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hy1 hy2
    rw [hMemB2 t ht ∅ ZFSet.omega_zero] at hy1
    rw [hMemB2 s hs n hn] at hy2
    have hY1 : ∃ w ∈ finSeqs ZFSet.omega, y = apply ι w ∧ ∀ p ∈ t, p ∈ w := by
      rcases hy1 with rfl | ⟨w, hw, rfl, htw, _⟩
      · exact ⟨t, ht, rfl, fun _ h => h⟩
      · exact ⟨w, hw, rfl, htw⟩
    obtain ⟨w, hw, rfl, htw⟩ := hY1
    have hDt := (hDomFin t ht).1; have hDs := (hDomFin s hs).1
    rcases hy2 with hEq | ⟨w', hw', hEq, hsw', k, hk, hnk, hLk⟩
    · have hws := hιInj w hw s hs hEq; rw [hws] at htw
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hDt)
          (isOrdinal_omega.mem hDs) with hlt | hEqD | hgt
      · exact hPrefix ⟨htw, hlt⟩
      · have hts : t = s := by
          ext p; constructor
          · exact htw p
          · intro hp
            obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp ((hDomFin s hs).2.1 hp)
            have hiT : i ∈ dom t := hEqD.symm ▸ hi
            have hP := pair_apply_mem (isFunction_of_isFunc (hDomFin t ht).2) hiT
            exact ((isFunction_of_isFunc (hDomFin s hs).2).2 i v _ hp (htw _ hP)) ▸ hP
        exact hβNot ((hMemB2 s hs n hn _).mpr (Or.inl (hts ▸ rfl)))
      · have hP := pair_apply_mem (isFunction_of_isFunc (hDomFin t ht).2) hgt
        exact ZFSet.mem_irrefl (dom s) (mem_dom.mpr ⟨_, htw _ hP⟩)
    · have hww := hιInj w hw w' hw' hEq; rw [← hww] at hsw' hLk
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hDt)
          (isOrdinal_omega.mem hDs) with hlt | hEqD | hgt
      · refine hPrefix ⟨fun p hp => ?_, hlt⟩
        obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp ((hDomFin t ht).2.1 hp)
        have hiS : i ∈ dom s := (isOrdinal_omega.mem hDs).isTransitive.mem_trans hi hlt
        have hP := pair_apply_mem (isFunction_of_isFunc (hDomFin s hs).2) hiS
        exact ((isFunction_of_isFunc (hDomFin w hw).2).2 i v _ (htw _ hp) (hsw' _ hP)) ▸ hP
      · have hts : t = s := by
          ext p; constructor <;> intro hp
          · obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp ((hDomFin t ht).2.1 hp)
            have hiS : i ∈ dom s := hEqD ▸ hi
            have hP := pair_apply_mem (isFunction_of_isFunc (hDomFin s hs).2) hiS
            exact ((isFunction_of_isFunc (hDomFin w hw).2).2 i v _ (htw _ hp) (hsw' _ hP)) ▸ hP
          · obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp ((hDomFin s hs).2.1 hp)
            have hiT : i ∈ dom t := hEqD.symm ▸ hi
            have hP := pair_apply_mem (isFunction_of_isFunc (hDomFin t ht).2) hiT
            exact ((isFunction_of_isFunc (hDomFin w hw).2).2 i v _ (hsw' _ hp) (htw _ hP)) ▸ hP
        exact hβNot ((hMemB2 s hs n hn _).mpr (Or.inl (hts ▸ rfl)))
      · have hst : ∀ p ∈ s, p ∈ t := fun p hp => by
          obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp ((hDomFin s hs).2.1 hp)
          have hiT : i ∈ dom t := (isOrdinal_omega.mem hDt).isTransitive.mem_trans hi hgt
          have hP := pair_apply_mem (isFunction_of_isFunc (hDomFin t ht).2) hiT
          exact ((isFunction_of_isFunc (hDomFin w hw).2).2 i v _ (hsw' _ hp) (htw _ hP)) ▸ hP
        have hPT := pair_apply_mem (isFunction_of_isFunc (hDomFin t ht).2) hgt
        have hkEq : k = apply t (dom s) :=
          (isFunction_of_isFunc (hDomFin w hw).2).2 (dom s) k _ hLk (htw _ hPT)
        exact hβNot ((hMemB2 s hs n hn _).mpr (Or.inr ⟨t, ht, rfl, hst, k, hk, hnk, hkEq ▸ hPT⟩))

/-- Each `γ ∈ ω₂^M` outside a countable `Dp` lies in a countable set `D2 ⊆ ω₂^M` disjoint from `Dp`
with a base `B2` which is left-separated both for `E = ∅` and for `E = limitOrdsOmega2 M`. -/
private lemma exists_fresh_leftSepBase {Dp γ : ZFSet.{u}}
    (hDp : Dp ∈ cntSubsetsIn M (aleph2In M)) (hγ : γ ∈ aleph2In M) (hγNot : γ ∉ Dp) :
    ∃ D2 ∈ cntSubsetsIn M (aleph2In M), ∃ B2 ∈ M,
      γ ∈ D2 ∧ Dp ∩ D2 = ∅ ∧
      IsLeftSepBase M ∅ D2 B2 ∧ IsLeftSepBase M (limitOrdsOmega2 M) D2 B2 := by
  obtain ⟨ι, hιM, hιFunc, _, hιInj, hιDomMono, hD2Cnt, hγD2, hDisjD, hNotLim⟩ :=
    fresh_leftSep_embed hDp hγ hγNot
  obtain ⟨B2, hB2M, hB2Func, hMemB2⟩ := fresh_leftSep_base_mk hιM hιFunc hιInj
  let D2 := ran ι
  have hDomFin : ∀ s ∈ finSeqs ZFSet.omega,
      dom s ∈ ZFSet.omega ∧ ZFSet.IsFunc (dom s) ZFSet.omega s := by
    intro s hs; obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
    rw [dom_eq_of_isFunc hsF]; exact ⟨hnW, hsF⟩
  have hSubDom : ∀ s ∈ finSeqs ZFSet.omega, ∀ t ∈ finSeqs ZFSet.omega, ∀ k,
      ZFSet.pair (dom s) k ∈ t → dom s ∈ dom t := fun _ _ _ _ k hLk => mem_dom.mpr ⟨k, hLk⟩
  have hSnoc : ∀ s ∈ finSeqs ZFSet.omega, ∀ n ∈ ZFSet.omega,
      insert (ZFSet.pair (dom s) n) s ∈ finSeqs ZFSet.omega := by
    intro s hs n hn
    obtain ⟨hLW, hsF⟩ := hDomFin s hs
    refine mem_finSeqs.mpr ⟨zfSucc (dom s), zfSucc_mem_omega hLW, ⟨fun p hp => ?_, fun j hj => ?_⟩⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | hps
      · exact ZFSet.pair_mem_prod.mpr ⟨mem_zfSucc_self _, hn⟩
      · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hps)
        exact ZFSet.pair_mem_prod.mpr ⟨mem_zfSucc.mpr (Or.inr ha), hb⟩
    · rcases mem_zfSucc.mp hj with rfl | hjD
      · refine ⟨n, ZFSet.mem_insert_iff.mpr (Or.inl rfl), fun y hy => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with hEq | hIn
        · exact (ZFSet.pair_inj.mp hEq).2
        · exact (ZFSet.mem_irrefl (dom s) (ZFSet.pair_mem_prod.mp (hsF.1 hIn)).1).elim
      · obtain ⟨v, hv, hUniq⟩ := hsF.2 j hjD
        refine ⟨v, ZFSet.mem_insert_iff.mpr (Or.inr hv), fun y hy => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with hEq | hIn
        · exact (ZFSet.mem_irrefl (dom s) ((ZFSet.pair_inj.mp hEq).1 ▸ hjD)).elim
        · exact hUniq y hIn
  have hBaseE : IsLeftSepBase M (limitOrdsOmega2 M) D2 B2 := by
    refine ⟨hB2Func, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro α hα n hn
      obtain ⟨s, hsα⟩ := mem_ran.mp hα
      have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
      have hαEq : α = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm
      rw [hαEq, hMemB2 s hs n hn]; exact Or.inl rfl
    · intro α hα n hn β hβ
      obtain ⟨s, hsα⟩ := mem_ran.mp hα
      have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
      have hαEq : α = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm
      rw [hαEq] at hβ ⊢; rw [hMemB2 s hs n hn] at hβ
      rcases hβ with rfl | ⟨t, ht, rfl, _, k, _, _, hLk⟩
      · exact Or.inl rfl
      · exact Or.inr (hιDomMono s hs t ht (hSubDom s hs t ht k hLk))
    · intro α hα n hn
      obtain ⟨s, hsα⟩ := mem_ran.mp hα
      have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
      have hαEq : α = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm
      rw [hαEq]
      refine ⟨fun y hy => ?_, apply ι (insert (ZFSet.pair (dom s) n) s), ?_, ?_⟩
      · rw [hMemB2 s hs (zfSucc n) (zfSucc_mem_omega hn)] at hy
        rw [hMemB2 s hs n hn]
        rcases hy with rfl | ⟨t, ht, rfl, hst, k, hk, hnk, hLk⟩
        · exact Or.inl rfl
        · refine Or.inr ⟨t, ht, rfl, hst, k, hk, Or.inr ?_, hLk⟩
          rcases hnk with rfl | hlt
          · exact mem_zfSucc_self n
          · exact (isOrdinal_omega.mem hk).isTransitive.mem_trans (mem_zfSucc_self n) hlt
      · rw [hMemB2 s hs n hn]
        exact Or.inr ⟨insert (ZFSet.pair (dom s) n) s, hSnoc s hs n hn, rfl,
          fun p hp => ZFSet.mem_insert_iff.mpr (Or.inr hp),
          n, hn, Or.inl rfl, ZFSet.mem_insert_iff.mpr (Or.inl rfl)⟩
      · intro hIn
        rw [hMemB2 s hs (zfSucc n) (zfSucc_mem_omega hn)] at hIn
        have hSnocIn := hSnoc s hs n hn
        rcases hIn with hEq | ⟨t, ht, hEq, _, k, hk, hnk, hLk⟩
        · have hS := hιInj _ hSnocIn s hs hEq
          have hPairIn : ZFSet.pair (dom s) n ∈ insert (ZFSet.pair (dom s) n) s :=
            ZFSet.mem_insert_iff.mpr (Or.inl rfl)
          rw [hS] at hPairIn
          exact ZFSet.mem_irrefl (dom s) (mem_dom.mpr ⟨n, hPairIn⟩)
        · have hT := hιInj _ hSnocIn t ht hEq; rw [← hT] at hLk
          have hkEq : k = n := (isFunction_of_isFunc (hDomFin _ hSnocIn).2).2 (dom s) k n hLk
            (ZFSet.mem_insert_iff.mpr (Or.inl rfl))
          rw [hkEq] at hnk
          rcases hnk with hEq' | hlt
          · have hSelf : n ∈ zfSucc n := mem_zfSucc_self n
            rw [hEq'] at hSelf; exact ZFSet.mem_irrefl n hSelf
          · exact ZFSet.mem_irrefl n ((isOrdinal_omega.mem hn).isTransitive.mem_trans
              (mem_zfSucc_self n) hlt)
    · intro α hα β hβ hne
      obtain ⟨s, hsα⟩ := mem_ran.mp hα; obtain ⟨t, htβ⟩ := mem_ran.mp hβ
      have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
      have ht := (ZFSet.pair_mem_prod.mp (hιFunc.1 htβ)).1
      have hαEq : α = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm
      have hβEq : β = apply ι t := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) htβ).symm
      rw [hαEq, hβEq] at hne ⊢
      by_cases hDom : dom s ∈ dom t
      · have hkW := apply_mem_codomain (hDomFin t ht).2 hDom
        refine ⟨zfSucc (apply t (dom s)), zfSucc_mem_omega hkW, fun hIn => ?_⟩
        rw [hMemB2 s hs _ (zfSucc_mem_omega hkW)] at hIn
        rcases hIn with hEq | ⟨t', ht', hEq, _, k, hk, hnk, hLk⟩
        · exact hne hEq.symm
        · have htEq := hιInj t ht t' ht' hEq; rw [← htEq] at hLk
          have hkEq : k = apply t (dom s) :=
            (apply_eq_of_mem (isFunction_of_isFunc (hDomFin t ht).2) hLk).symm
          rw [← hkEq] at hnk
          rcases hnk with hE | hlt
          · have hSelf : k ∈ zfSucc k := mem_zfSucc_self k
            rw [hE] at hSelf; exact ZFSet.mem_irrefl k hSelf
          · exact ZFSet.mem_irrefl k ((isOrdinal_omega.mem hk).isTransitive.mem_trans
              (mem_zfSucc_self k) hlt)
      · refine ⟨∅, ZFSet.omega_zero, fun hIn => ?_⟩
        rw [hMemB2 s hs ∅ ZFSet.omega_zero] at hIn
        rcases hIn with hEq | ⟨t', ht', hEq, _, k, _, _, hLk⟩
        · exact hne hEq.symm
        · have htEq := hιInj t ht t' ht' hEq; subst htEq
          exact hDom (mem_dom.mpr ⟨k, hLk⟩)
    · intro α hα n hn β hβU
      obtain ⟨s, hsα⟩ := mem_ran.mp hα
      have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
      have hαEq : α = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm
      rw [hαEq, hMemB2 s hs n hn] at hβU
      rcases hβU with rfl | ⟨t, ht, rfl, hst, k, hk, hnk, hLk⟩
      · exact ⟨n, hn, fun z hz => hαEq ▸ hz⟩
      · refine ⟨∅, ZFSet.omega_zero, fun y hy => ?_⟩
        rw [hMemB2 t ht ∅ ZFSet.omega_zero] at hy
        rw [hαEq, hMemB2 s hs n hn]
        rcases hy with rfl | ⟨w, hw, rfl, htw, _, _, _, _⟩
        · exact Or.inr ⟨t, ht, rfl, hst, k, hk, hnk, hLk⟩
        · exact Or.inr ⟨w, hw, rfl, fun p hp => htw p (hst p hp), k, hk, hnk, htw _ hLk⟩
    · intro α hα n hn β hβD hβNot
      exact fresh_leftSep_closed hιFunc hιInj hMemB2 hα hn hβD hβNot
    · intro α hα n hn β hβU hβE
      obtain ⟨s, hsα⟩ := mem_ran.mp hα
      have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
      have hαEq : α = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm
      rw [hαEq, hMemB2 s hs n hn] at hβU
      rcases hβU with rfl | ⟨t, ht, rfl, _, k, _, _, hLk⟩
      · exact hαEq.symm
      · exact (hNotLim t ht (fun h0 => ZFSet.notMem_empty _ (h0 ▸ hLk)) hβE).elim
  have hBase0 : IsLeftSepBase M ∅ D2 B2 :=
    ⟨hBaseE.1, hBaseE.2.1, hBaseE.2.2.1, hBaseE.2.2.2.1, hBaseE.2.2.2.2.1,
      hBaseE.2.2.2.2.2.1, hBaseE.2.2.2.2.2.2.1, fun _ _ _ _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩
  exact ⟨D2, hD2Cnt, B2, hB2M, hγD2, hDisjD, hBase0, hBaseE⟩

/-- Domain-extension density: every condition in `leftSepBasePoset M` extends to one whose domain
contains any prescribed `γ ∈ ω₂^M`. -/
lemma exists_leftSepBase_extend_domain {p γ : ZFSet.{u}}
    (hp : p ∈ (leftSepBasePoset M).P) (hγ : γ ∈ aleph2In M) :
    ∃ q ∈ (leftSepBasePoset M).P, (leftSepBasePoset M).Le q p ∧
      ∃ Dq Bq1 Bq2, q = ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) ∧ γ ∈ Dq := by
  obtain ⟨Dp, Bp1, Bp2, rfl, hCondP⟩ := mem_leftSepBasePoset_P.mp hp
  by_cases hIn : γ ∈ Dp
  · exact ⟨ZFSet.pair Dp (ZFSet.pair Bp1 Bp2), hp, (leftSepBasePoset M).le_refl _ hp,
      Dp, Bp1, Bp2, rfl, hIn⟩
  · obtain ⟨D2, hD2, B2, hB2M, hγD2, hDisj, hBase0, hBaseE⟩ :=
      exists_fresh_leftSepBase hCondP.1 hγ hIn
    obtain ⟨hDU, hB1U, hBase1U, hLe1⟩ :=
      leftSep_disjoint_union hCondP.1 hD2 hCondP.2.1 hB2M hDisj hCondP.2.2.2.1 hBase0
    obtain ⟨_, hB2U, hBase2U, hLe2⟩ :=
      leftSep_disjoint_union hCondP.1 hD2 hCondP.2.2.1 hB2M hDisj hCondP.2.2.2.2 hBaseE
    have hCondQ : IsLeftSepBaseCond M (Dp ∪ D2) (Bp1 ∪ B2) (Bp2 ∪ B2) :=
      ⟨hDU, hB1U, hB2U, hBase1U, hBase2U⟩
    refine ⟨ZFSet.pair (Dp ∪ D2) (ZFSet.pair (Bp1 ∪ B2) (Bp2 ∪ B2)),
      mem_leftSepBasePoset_P.mpr ⟨_, _, _, rfl, hCondQ⟩, ?_,
      Dp ∪ D2, Bp1 ∪ B2, Bp2 ∪ B2, rfl, ZFSet.mem_union.mpr (Or.inr hγD2)⟩
    rw [le_leftSepBasePoset_iff]
    exact ⟨hCondP, hCondQ, hLe1, hLe2⟩

end

end TopologyByExample.Forcing
