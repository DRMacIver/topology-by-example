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
# The coding is definable

The relation between a condition and its code is definable in the model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Any subset of `ω₂^M` of size `≤ ℵ₁` is strictly bounded below some ordinal in `ω₂^M`. -/
lemma exists_bound_of_aleph1_subset_aleph2 {U : ZFSet.{u}}
    (hUM : U ∈ M) (hUSub : U ⊆ aleph2In M) (hUInj : HasInjectionIn M U (aleph1In M)) :
    ∃ y ∈ aleph2In M, ∀ x ∈ U, x ∈ y := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  by_cases h0 : U = ∅
  · exact ⟨∅, omega_subset_alephNatIn 2 ZFSet.omega_zero,
      fun x hx => (ZFSet.notMem_empty x (h0 ▸ hx)).elim⟩
  · have hNe : ∃ u0, u0 ∈ U := by
      by_contra h; push Not at h; apply h0; ext x
      simp only [ZFSet.notMem_empty, iff_false]; exact h x
    obtain ⟨u0, hu0⟩ := hNe
    obtain ⟨g, hgM, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hUM h1M hu0 hUInj
    have hg2 : ZFSet.IsFunc (aleph1In M) (aleph2In M) g :=
      ⟨fun pr hpr => let ⟨a, ha, b, hb, hEq⟩ := ZFSet.mem_prod.mp (hgSurj.1.1 hpr);
        hEq ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hUSub hb⟩, hgSurj.1.2⟩
    have hReg := isRegularCardinalIn_cardSuccIn (M := M) h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)
    have h1Lt2 : aleph1In M ∈ aleph2In M := mem_cardSuccIn_of_isOrdinal h1M isOrdinal_aleph1In
    obtain ⟨y, hy2, hyB⟩ := hReg.1.2.2 (aleph1In M) h1Lt2 g hgM hg2
    refine ⟨y, hy2, fun x hx => ?_⟩
    obtain ⟨ξ, hξ, hξx⟩ := hgSurj.2 x hx
    exact (apply_eq_of_mem (isFunction_of_isFunc hg2) hξx) ▸ hyB ξ hξ

/-- Inner `PureDelta0` body definability. -/
private lemma definable_leftSepBaseHasCode_body {d : ZFSet.{u}} (hd2 : d ∈ aleph2In M) :
    let S := ZFSet.prod (d ∪ aleph1In M) (zfNat.{u} 2)
    let CS := cntSubsetsIn M S
    DefinablePred M (fun ρ =>
      (((∀ r ∈ ρ 7, r ∈ ρ 10 ∧ r ∈ d) ∧ (∀ r ∈ ρ 10, r ∈ d → r ∈ ρ 7)) ∧
       ((∀ z ∈ ρ 0, (∃ r ∈ ρ 7, z = ZFSet.pair r (zfNat 0)) ∨
          (∃ ξ ∈ ρ 6, z = ZFSet.pair ξ (zfNat 1))) ∧
        (∀ r ∈ ρ 7, ∃ z ∈ ρ 0, z = ZFSet.pair r (zfNat 0)) ∧
        (∀ ξ ∈ ρ 6, ∃ z ∈ ρ 0, z = ZFSet.pair ξ (zfNat 1))) ∧
       ((∀ pr ∈ ρ 1, ∃ x ∈ ρ 10, ∃ z ∈ ρ 0, pr = ZFSet.pair x z) ∧
        (∀ x ∈ ρ 10, ∃ z ∈ ρ 0, ZFSet.pair x z ∈ ρ 1 ∧
          ∀ z' ∈ ρ 0, ZFSet.pair x z' ∈ ρ 1 → z' = z) ∧
        (∀ x1 ∈ ρ 10, ∀ x2 ∈ ρ 10, ∀ z ∈ ρ 0,
          ZFSet.pair x1 z ∈ ρ 1 → ZFSet.pair x2 z ∈ ρ 1 → x1 = x2) ∧
        (∀ z ∈ ρ 0, ∃ x ∈ ρ 10, ZFSet.pair x z ∈ ρ 1))) ∧
      ((∀ r ∈ ρ 7, ∀ z ∈ ρ 0, z = ZFSet.pair r (zfNat 0) → ZFSet.pair r z ∈ ρ 1) ∧
       (∀ x ∈ ρ 10, x ∉ d → ∃ ξ ∈ ρ 6, ∃ z ∈ ρ 0,
          z = ZFSet.pair ξ (zfNat 1) ∧ ZFSet.pair x z ∈ ρ 1) ∧
       (∀ x ∈ ρ 10, x ∉ d → ∀ y ∈ ρ 10, y ∉ d → ∀ ξ1 ∈ ρ 6, ∀ ξ2 ∈ ρ 6,
         ∀ z1 ∈ ρ 0, z1 = ZFSet.pair ξ1 (zfNat 1) → ZFSet.pair x z1 ∈ ρ 1 →
         ∀ z2 ∈ ρ 0, z2 = ZFSet.pair ξ2 (zfNat 1) → ZFSet.pair y z2 ∈ ρ 1 →
           (x ∈ y → ξ1 ∈ ξ2) ∧ (ξ1 ∈ ξ2 → x ∈ y)) ∧
       (∃ z ∈ ρ 0, z = ZFSet.pair (ρ 2) (zfNat 1) ∧ ZFSet.pair (ρ 12) z ∈ ρ 1) ∧
       ((∀ z ∈ ρ 3, ∃ x ∈ ρ 10, x ∈ limitOrdsOmega2 M ∧ ZFSet.pair x z ∈ ρ 1) ∧
        (∀ x ∈ ρ 10, x ∈ limitOrdsOmega2 M → ∀ z ∈ ρ 0, ZFSet.pair x z ∈ ρ 1 → z ∈ ρ 3))) ∧
      (((∀ pr ∈ ρ 5, ∃ p1 ∈ dom (ρ 5), ∃ V ∈ CS, (∀ w ∈ V, w ∈ ρ 0) ∧ pr = ZFSet.pair p1 V ∧
           ∃ a ∈ ρ 0, ∃ k ∈ ZFSet.omega, p1 = ZFSet.pair a k) ∧
        (∀ a ∈ ρ 0, ∀ k ∈ ZFSet.omega, ∃ p1 ∈ dom (ρ 5), p1 = ZFSet.pair a k ∧
           ∃ V ∈ ran (ρ 5), ZFSet.pair p1 V ∈ ρ 5 ∧
           ∀ V' ∈ ran (ρ 5), ZFSet.pair p1 V' ∈ ρ 5 → V' = V)) ∧
       (∀ x ∈ ρ 10, ∀ a ∈ ρ 0, ZFSet.pair x a ∈ ρ 1 → ∀ k ∈ ZFSet.omega,
         ∀ p1 ∈ dom (ρ 9), p1 = ZFSet.pair x k → ∀ U ∈ ran (ρ 9), ZFSet.pair p1 U ∈ ρ 9 →
         ∀ p2 ∈ dom (ρ 5), p2 = ZFSet.pair a k → ∀ V ∈ ran (ρ 5), ZFSet.pair p2 V ∈ ρ 5 →
         ∀ z ∈ ρ 10, ∀ w ∈ ρ 0, ZFSet.pair z w ∈ ρ 1 → (z ∈ U → w ∈ V) ∧ (w ∈ V → z ∈ U))) ∧
      (((∀ pr ∈ ρ 4, ∃ p1 ∈ dom (ρ 4), ∃ V ∈ CS, (∀ w ∈ V, w ∈ ρ 0) ∧ pr = ZFSet.pair p1 V ∧
           ∃ a ∈ ρ 0, ∃ k ∈ ZFSet.omega, p1 = ZFSet.pair a k) ∧
        (∀ a ∈ ρ 0, ∀ k ∈ ZFSet.omega, ∃ p1 ∈ dom (ρ 4), p1 = ZFSet.pair a k ∧
           ∃ V ∈ ran (ρ 4), ZFSet.pair p1 V ∈ ρ 4 ∧
           ∀ V' ∈ ran (ρ 4), ZFSet.pair p1 V' ∈ ρ 4 → V' = V)) ∧
       (∀ x ∈ ρ 10, ∀ a ∈ ρ 0, ZFSet.pair x a ∈ ρ 1 → ∀ k ∈ ZFSet.omega,
         ∀ p1 ∈ dom (ρ 8), p1 = ZFSet.pair x k → ∀ U ∈ ran (ρ 8), ZFSet.pair p1 U ∈ ρ 8 →
         ∀ p2 ∈ dom (ρ 4), p2 = ZFSet.pair a k → ∀ V ∈ ran (ρ 4), ZFSet.pair p2 V ∈ ρ 4 →
         ∀ z ∈ ρ 10, ∀ w ∈ ρ 0, ZFSet.pair z w ∈ ρ 1 → (z ∈ U → w ∈ V) ∧ (w ∈ V → z ∈ U)))) := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hdM : d ∈ M := hT h2M hd2
  have h0M : zfNat.{u} 0 ∈ M := hT hW (zfNat_mem_omega 0)
  have h1NatM : zfNat.{u} 1 ∈ M := hT hW (zfNat_mem_omega 1)
  have h2NatM : zfNat.{u} 2 ∈ M := hT hW (zfNat_mem_omega 2)
  have hEM : limitOrdsOmega2 M ∈ M := limitOrdsOmega2_mem
  let S := ZFSet.prod (d ∪ aleph1In M) (zfNat.{u} 2)
  have hSM : S ∈ M := TransitiveModel.prod_mem (TransitiveModel.union_mem hdM h1M) h2NatM
  have hCSM : cntSubsetsIn M S ∈ M := cntSubsetsIn_mem hSM
  have hP1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ((∀ r ∈ ρ 7, r ∈ ρ 10 ∧ r ∈ ρ 15) ∧ (∀ r ∈ ρ 10, r ∈ ρ 15 → r ∈ ρ 7)) ∧
      ((∀ z ∈ ρ 0, (∃ r ∈ ρ 7, z = ZFSet.pair r (ρ 17)) ∨ (∃ ξ ∈ ρ 6, z = ZFSet.pair ξ (ρ 18))) ∧
       (∀ r ∈ ρ 7, ∃ z ∈ ρ 0, z = ZFSet.pair r (ρ 17)) ∧
       (∀ ξ ∈ ρ 6, ∃ z ∈ ρ 0, z = ZFSet.pair ξ (ρ 18))) ∧
      ((∀ pr ∈ ρ 1, ∃ x ∈ ρ 10, ∃ z ∈ ρ 0, pr = ZFSet.pair x z) ∧
       (∀ x ∈ ρ 10, ∃ z ∈ ρ 0, ZFSet.pair x z ∈ ρ 1 ∧ ∀ z' ∈ ρ 0, ZFSet.pair x z' ∈ ρ 1 → z' = z) ∧
       (∀ x1 ∈ ρ 10, ∀ x2 ∈ ρ 10, ∀ z ∈ ρ 0,
         ZFSet.pair x1 z ∈ ρ 1 → ZFSet.pair x2 z ∈ ρ 1 → x1 = x2) ∧
       (∀ z ∈ ρ 0, ∃ x ∈ ρ 10, ZFSet.pair x z ∈ ρ 1))) :=
    (((PureDelta0.ball 7 ((PureDelta0.mem 0 11).and (PureDelta0.mem 0 16))).and
      (PureDelta0.ball 10 ((PureDelta0.mem 0 16).imp (PureDelta0.mem 0 8)))).and
    (((PureDelta0.ball 0 ((PureDelta0.bex 8 (PureDelta0.isPair 0 19 1)).or
        (PureDelta0.bex 7 (PureDelta0.isPair 0 20 1)))).and
      ((PureDelta0.ball 7 (PureDelta0.bex 1 (PureDelta0.isPair 1 19 0))).and
       (PureDelta0.ball 6 (PureDelta0.bex 1 (PureDelta0.isPair 1 20 0))))).and
    ((PureDelta0.ball 1 (PureDelta0.bex 11 (PureDelta0.bex 2 (PureDelta0.isPair 1 0 2)))).and
    ((PureDelta0.ball 10 (PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
      (PureDelta0.ball 2 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.eq 0 1)))))).and
    ((PureDelta0.ball 10 (PureDelta0.ball 11 (PureDelta0.ball 2
      ((PureDelta0.pair_mem 2 0 4).imp ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.eq 2 1)))))).and
    (PureDelta0.ball 0 (PureDelta0.bex 11 (PureDelta0.pair_mem 0 1 3))))))))
  have hP2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ r ∈ ρ 7, ∀ z ∈ ρ 0, z = ZFSet.pair r (ρ 17) → ZFSet.pair r z ∈ ρ 1) ∧
      (∀ x ∈ ρ 10, x ∉ ρ 15 → ∃ ξ ∈ ρ 6, ∃ z ∈ ρ 0, z = ZFSet.pair ξ (ρ 18) ∧
        ZFSet.pair x z ∈ ρ 1) ∧
      (∀ x ∈ ρ 10, x ∉ ρ 15 → ∀ y ∈ ρ 10, y ∉ ρ 15 → ∀ ξ1 ∈ ρ 6, ∀ ξ2 ∈ ρ 6,
        ∀ z1 ∈ ρ 0, z1 = ZFSet.pair ξ1 (ρ 18) → ZFSet.pair x z1 ∈ ρ 1 →
        ∀ z2 ∈ ρ 0, z2 = ZFSet.pair ξ2 (ρ 18) → ZFSet.pair y z2 ∈ ρ 1 →
          (x ∈ y → ξ1 ∈ ξ2) ∧ (ξ1 ∈ ξ2 → x ∈ y)) ∧
      (∃ z ∈ ρ 0, z = ZFSet.pair (ρ 2) (ρ 18) ∧ ZFSet.pair (ρ 12) z ∈ ρ 1) ∧
      ((∀ z ∈ ρ 3, ∃ x ∈ ρ 10, x ∈ ρ 19 ∧ ZFSet.pair x z ∈ ρ 1) ∧
       (∀ x ∈ ρ 10, x ∈ ρ 19 → ∀ z ∈ ρ 0, ZFSet.pair x z ∈ ρ 1 → z ∈ ρ 3))) :=
    ((PureDelta0.ball 7 (PureDelta0.ball 1 ((PureDelta0.isPair 1 19 0).imp
      (PureDelta0.pair_mem 1 0 3)))).and
    ((PureDelta0.ball 10 ((PureDelta0.mem 0 16).not.imp
      (PureDelta0.bex 7 (PureDelta0.bex 2 ((PureDelta0.isPair 1 21 0).and
        (PureDelta0.pair_mem 2 0 4)))))).and
    ((PureDelta0.ball 10 ((PureDelta0.mem 0 16).not.imp
      (PureDelta0.ball 11 ((PureDelta0.mem 0 17).not.imp
        (PureDelta0.ball 8 (PureDelta0.ball 9
          (PureDelta0.ball 4 ((PureDelta0.isPair 2 23 0).imp ((PureDelta0.pair_mem 4 0 6).imp
            (PureDelta0.ball 5 ((PureDelta0.isPair 2 24 0).imp ((PureDelta0.pair_mem 4 0 7).imp
              (((PureDelta0.mem 5 4).imp (PureDelta0.mem 3 2)).and
               ((PureDelta0.mem 3 2).imp (PureDelta0.mem 5 4))))))))))))))).and
    ((PureDelta0.bex 0 ((PureDelta0.isPair 3 19 0).and (PureDelta0.pair_mem 13 0 2))).and
    ((PureDelta0.ball 3 (PureDelta0.bex 11 ((PureDelta0.mem 0 21).and
      (PureDelta0.pair_mem 0 1 3)))).and
     (PureDelta0.ball 10 ((PureDelta0.mem 0 20).imp
       (PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 5))))))))))
  have hP3 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ((∀ pr ∈ ρ 0, ∃ p1 ∈ dom (ρ 0), ∃ V ∈ ρ 6, (∀ w ∈ V, w ∈ ρ 2) ∧ pr = ZFSet.pair p1 V ∧
          ∃ a ∈ ρ 2, ∃ k ∈ ρ 5, p1 = ZFSet.pair a k) ∧
       (∀ a ∈ ρ 2, ∀ k ∈ ρ 5, ∃ p1 ∈ dom (ρ 0), p1 = ZFSet.pair a k ∧
          ∃ V ∈ ran (ρ 0), ZFSet.pair p1 V ∈ ρ 0 ∧
          ∀ V' ∈ ran (ρ 0), ZFSet.pair p1 V' ∈ ρ 0 → V' = V)) ∧
      (∀ x ∈ ρ 4, ∀ a ∈ ρ 2, ZFSet.pair x a ∈ ρ 3 → ∀ k ∈ ρ 5,
        ∀ p1 ∈ dom (ρ 1), p1 = ZFSet.pair x k → ∀ U ∈ ran (ρ 1), ZFSet.pair p1 U ∈ ρ 1 →
        ∀ p2 ∈ dom (ρ 0), p2 = ZFSet.pair a k → ∀ V ∈ ran (ρ 0), ZFSet.pair p2 V ∈ ρ 0 →
        ∀ z ∈ ρ 4, ∀ w ∈ ρ 2, ZFSet.pair z w ∈ ρ 3 → (z ∈ U → w ∈ V) ∧ (w ∈ V → z ∈ U))) :=
    ((PureDelta0.ball 0 (PureDelta0.bex_dom 1 (PureDelta0.bex 8
        ((PureDelta0.ball 0 (PureDelta0.mem 0 6)).and ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 (PureDelta0.bex 9 (PureDelta0.isPair 1 0 3)))))))).and
      (PureDelta0.ball 2 (PureDelta0.ball 6 (PureDelta0.bex_dom 2 ((PureDelta0.isPair 2 1 0).and
        (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 2 0 5).imp (PureDelta0.eq 0 1)))))))))).and
    (PureDelta0.ball 4 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 5).imp
      (PureDelta0.ball 7 (PureDelta0.ball_dom 4 ((PureDelta0.isPair 3 1 0).imp
        (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp
          (PureDelta0.ball_dom 5 ((PureDelta0.isPair 4 3 0).imp
            (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 1 0 7).imp
              (PureDelta0.ball 11 (PureDelta0.ball 10 ((PureDelta0.pair_mem 1 0 12).imp
                (((PureDelta0.mem 1 4).imp (PureDelta0.mem 0 2)).and
                 ((PureDelta0.mem 0 2).imp (PureDelta0.mem 1 4))))))))))))))))))
  have hD12 := (((((((hP1.and hP2).toDefinablePred (M := M)).reindex
    (fun | 0 => 6 | 1 => 7 | 2 => 8 | 3 => 9 | 4 => 10 | 5 => 11 | 6 => 12 | 7 => 13
         | 8 => 14 | 9 => 15 | 10 => 16 | 11 => 17 | 12 => 18 | 13 => 19 | 14 => 20
         | 15 => 0 | 16 => 1 | 17 => 2 | 18 => 3 | 19 => 4 | 20 => 5 | n => n)).spec
    hdM).spec hW).spec h0M).spec h1NatM).spec hEM
  have hD12' := hD12.spec hCSM
  have hD3a := (((hP3.toDefinablePred (M := M)).reindex
    (fun | 0 => 7 | 1 => 11 | 2 => 2 | 3 => 3 | 4 => 12 | 5 => 0 | 6 => 1 | n => n)).spec
    hW).spec hCSM
  have hD3b := (((hP3.toDefinablePred (M := M)).reindex
    (fun | 0 => 6 | 1 => 10 | 2 => 2 | 3 => 3 | 4 => 12 | 5 => 0 | 6 => 1 | n => n)).spec
    hW).spec hCSM
  dsimp only
  exact (hD12'.and (hD3a.and hD3b)).of_iff fun _ _ => by
    simp only [Function.comp_apply, envCons_zero, envCons_succ, and_assoc, S]

/-- Equivalence between expanded `PureDelta0` function transport clause and `IsFunc` +
`apply`-transport. -/
private lemma leftSepBaseHasCode_func_iff {S D B C ψ Bc : ZFSet.{u}}
    (hSM : S ∈ M) (hCM' : C ∈ M) (hCSubS : C ⊆ S) (hCCnt : IsCountableIn M C)
    (hBFunc : ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D) B)
    (hBij : IsBijection D C ψ) :
    let CS := cntSubsetsIn M S
    (((∀ pr ∈ Bc, ∃ p1 ∈ dom Bc, ∃ V ∈ CS, (∀ w ∈ V, w ∈ C) ∧ pr = ZFSet.pair p1 V ∧
          ∃ a ∈ C, ∃ k ∈ ZFSet.omega, p1 = ZFSet.pair a k) ∧
       (∀ a ∈ C, ∀ k ∈ ZFSet.omega, ∃ p1 ∈ dom Bc, p1 = ZFSet.pair a k ∧
          ∃ V ∈ ran Bc, ZFSet.pair p1 V ∈ Bc ∧
          ∀ V' ∈ ran Bc, ZFSet.pair p1 V' ∈ Bc → V' = V)) ∧
      (∀ x ∈ D, ∀ a ∈ C, ZFSet.pair x a ∈ ψ → ∀ k ∈ ZFSet.omega,
        ∀ p1 ∈ dom B, p1 = ZFSet.pair x k → ∀ U ∈ ran B, ZFSet.pair p1 U ∈ B →
        ∀ p2 ∈ dom Bc, p2 = ZFSet.pair a k → ∀ V ∈ ran Bc, ZFSet.pair p2 V ∈ Bc →
        ∀ z ∈ D, ∀ w ∈ C, ZFSet.pair z w ∈ ψ → (z ∈ U → w ∈ V) ∧ (w ∈ V → z ∈ U))) ↔
     (ZFSet.IsFunc (ZFSet.prod C ZFSet.omega) (TransitiveModel.powersetIn M C) Bc ∧
      ∀ x ∈ D, ∀ k ∈ ZFSet.omega, ∀ z ∈ D,
        z ∈ apply B (ZFSet.pair x k) ↔ apply ψ z ∈ apply Bc (ZFSet.pair (apply ψ x) k)) := by
  constructor
  · rintro ⟨⟨hSub, hTot⟩, hIso⟩
    have hBcF : ZFSet.IsFunc (ZFSet.prod C ZFSet.omega) (TransitiveModel.powersetIn M C) Bc :=
      ⟨fun pr hpr => by
        obtain ⟨p1, _, V, hVCS, hVSub, rfl, a, ha, k, hk, rfl⟩ := hSub pr hpr
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩,
          (TransitiveModel.mem_powersetIn hCM').mpr ⟨((mem_cntSubsetsIn hSM).mp hVCS).1, hVSub⟩⟩,
       fun p1 hp1 => by
        obtain ⟨a, ha, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp1
        obtain ⟨_, _, hEq, V, _, hV, hU⟩ := hTot a ha k hk
        rw [hEq] at hV hU
        exact ⟨V, hV, fun V' hV' => hU V' (mem_ran.mpr ⟨_, hV'⟩) hV'⟩⟩
    refine ⟨hBcF, fun x hx k hk z hz => ?_⟩
    have hxa := pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hx)
    have hzw := pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hz)
    have h1 := pair_apply_mem (isFunction_of_isFunc hBFunc)
      (dom_eq_of_isFunc hBFunc ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩)
    have h2 := pair_apply_mem (isFunction_of_isFunc hBcF)
      (dom_eq_of_isFunc hBcF ▸ ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hBij.1.1 hx, hk⟩)
    have h := hIso x hx _ (apply_mem_codomain hBij.1.1 hx) hxa k hk
      _ (mem_dom.mpr ⟨_, h1⟩) rfl _ (mem_ran.mpr ⟨_, h1⟩) h1
      _ (mem_dom.mpr ⟨_, h2⟩) rfl _ (mem_ran.mpr ⟨_, h2⟩) h2
      z hz _ (apply_mem_codomain hBij.1.1 hz) hzw
    exact ⟨h.1, h.2⟩
  · rintro ⟨hBcF, hIso⟩
    refine ⟨⟨fun pr hpr => ?_, fun a ha k hk => ?_⟩,
      fun x hx a _ hxa k hk p1 _ hp1 U _ hU p2 _ hp2 V _ hV z hz w _ hzw => ?_⟩
    · obtain ⟨p1, hp1, V, hV, rfl⟩ := ZFSet.mem_prod.mp (hBcF.1 hpr)
      obtain ⟨a, ha, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp1
      obtain ⟨hVM, hVSub⟩ := (TransitiveModel.mem_powersetIn hCM').mp hV
      exact ⟨ZFSet.pair a k, mem_dom.mpr ⟨V, hpr⟩, V,
        (mem_cntSubsetsIn hSM).mpr ⟨hVM, fun w hw => hCSubS (hVSub hw),
          isCountableIn_of_subset hVM hCM' hVSub hCCnt⟩,
        hVSub, rfl, a, ha, k, hk, rfl⟩
    · have hP := pair_apply_mem (isFunction_of_isFunc hBcF)
        (dom_eq_of_isFunc hBcF ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
      exact ⟨ZFSet.pair a k, mem_dom.mpr ⟨_, hP⟩, rfl, _, mem_ran.mpr ⟨_, hP⟩, hP,
        fun V' _ hV' => (isFunction_of_isFunc hBcF).2 _ V' _ hV' hP⟩
    · rw [hp1] at hU; rw [hp2] at hV
      rw [← apply_eq_of_mem (isFunction_of_isFunc hBFunc) hU,
        ← apply_eq_of_mem (isFunction_of_isFunc hBcF) hV,
        ← apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxa,
        ← apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hzw]
      exact ⟨(hIso x hx k hk z hz).mp, (hIso x hx k hk z hz).mpr⟩

/-- Definability of nested 7-tuple equality. -/
private lemma definable_codeTuple :
    DefinablePred M (fun ρ =>
      ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ZFSet.pair (ρ 3) (ZFSet.pair (ρ 4)
        (ZFSet.pair (ρ 5) (ZFSet.pair (ρ 6) (ρ 7))))))) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  exact (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
    (((Delta0Pred.isPair hT hNe 11 12 0).and
    ((Delta0Pred.isPair hT hNe 10 0 1).and
    ((Delta0Pred.isPair hT hNe 9 1 2).and
    ((Delta0Pred.isPair hT hNe 8 2 3).and
    ((Delta0Pred.isPair hT hNe 7 3 4).and
     (Delta0Pred.isPair hT hNe 6 4 5)))))).toDefinable)))))).of_iff fun ρ hρ => by
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨a, _, b, _, c', _, d', _, e, _, h1, h2, h3, h4, h5, h6⟩
      rw [h6, h5, h4, h3, h2, h1]
    · intro h
      have h1M' := TransitiveModel.pair_mem (hρ 6) (hρ 7)
      have h2M' := TransitiveModel.pair_mem (hρ 5) h1M'
      have h3M' := TransitiveModel.pair_mem (hρ 4) h2M'
      have h4M' := TransitiveModel.pair_mem (hρ 3) h3M'
      have h5M' := TransitiveModel.pair_mem (hρ 2) h4M'
      exact ⟨_, h5M', _, h4M', _, h3M', _, h2M', _, h1M', rfl, rfl, rfl, rfl, rfl, h⟩

/-- Definability of `LeftSepBaseHasCode M d p α n c` for fixed `d ∈ ω₂^M`. -/
lemma definable_leftSepBaseHasCode {d : ZFSet.{u}} (hd2 : d ∈ aleph2In M) :
    DefinablePred M (fun ρ => LeftSepBaseHasCode M d (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hdM : d ∈ M := hT h2M hd2
  have h0M : zfNat.{u} 0 ∈ M := hT hW (zfNat_mem_omega 0)
  have h1NatM : zfNat.{u} 1 ∈ M := hT hW (zfNat_mem_omega 1)
  have h2NatM : zfNat.{u} 2 ∈ M := hT hW (zfNat_mem_omega 2)
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  have hBM : leftSepBaseSpace M ∈ M := leftSepBaseSpace_mem
  have hEM : limitOrdsOmega2 M ∈ M := limitOrdsOmega2_mem
  have hCdM : cntSubsetsIn M d ∈ M := cntSubsetsIn_mem hdM
  let S := ZFSet.prod (d ∪ aleph1In M) (zfNat.{u} 2)
  have hSM : S ∈ M := TransitiveModel.prod_mem (TransitiveModel.union_mem hdM h1M) h2NatM
  let CS := cntSubsetsIn M S
  have hCSM : CS ∈ M := cntSubsetsIn_mem hSM
  let CA := cntSubsetsIn M (ZFSet.prod (ZFSet.prod S ZFSet.omega) CS)
  have hCAM : CA ∈ M :=
    cntSubsetsIn_mem (TransitiveModel.prod_mem (TransitiveModel.prod_mem hSM hW) hCSM)
  have hL0 := definable2_isLeftSepBase (M := M) (TransitiveModel.empty_mem M)
  have hLE := definable2_isLeftSepBase (M := M) hEM
  have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  have hCodeTuple := definable_codeTuple (M := M)
  have hBodyDef := definable_leftSepBaseHasCode_body hd2
  have hCore := DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
    (DefinablePred.bex_const hT hBM (DefinablePred.bex_const hT hCdM
      (DefinablePred.bex_const hT h1M (DefinablePred.bex_const hT hCAM
        (DefinablePred.bex_const hT hCAM (DefinablePred.bex_const hT hCSM
          (DefinablePred.bex_const hT h1M
            ((hTriple.reindex (fun | 0 => 9 | 1 => 8 | 2 => 7 | 3 => 6 | n => n)).and
            ((hL0.reindex (fun | 0 => 8 | 1 => 7 | n => n)).and
            ((hLE.reindex (fun | 0 => 8 | 1 => 6 | n => n)).and
            (((PureDelta0.mem 10 8).toDefinablePred (M := M)).and
            ((Delta0Pred.mem_const hdM 10).not.toDefinable.and
            ((Delta0Pred.mem_const hW 11).toDefinable.and
            ((hCodeTuple.reindex
              (fun | 0 => 12 | 1 => 5 | 2 => 4 | 3 => 3 | 4 => 2
                   | 5 => 1 | 6 => 0 | 7 => 11 | n => n)).and
            (DefinablePred.ex (DefinablePred.ex hBodyDef)))))))))))))))))
  refine hCore.of_iff fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, LeftSepBaseHasCode]
  have hFuncIff := fun {D B C ψ Bc} hCM' hCSubS hCCnt hBFunc hBij =>
    leftSepBaseHasCode_func_iff (S := S) (D := D) (B := B) (C := C) (ψ := ψ) (Bc := Bc)
      hSM hCM' hCSubS hCCnt hBFunc hBij
  constructor
  · rintro ⟨D, hD, B1, hB1, B2, hB2, R, hR, θ, hθ, B1c, hB1c, B2c, hB2c, Ec, hEc, αc, hαc,
      hpEq, hL1, hL2, hαD, hαNd, hnW, hcEq, ψ, hψM, C, hCM', h1, h2, h3a, h3b⟩
    have hCond : IsLeftSepBaseCond M D B1 B2 := ⟨hD, hT hBM hB1, hT hBM hB2, hL1, hL2⟩
    have hREq : R = D ∩ d := by
      ext r; rw [ZFSet.mem_inter]; exact ⟨h1.1.1 r, fun ⟨h1', h2'⟩ => h1.1.2 r h1' h2'⟩
    have hCEq : C = ZFSet.prod R {zfNat.{u} 0} ∪ ZFSet.prod θ {zfNat.{u} 1} := by
      ext z; rw [ZFSet.mem_union]; constructor
      · intro hz
        rcases h1.2.1.1 z hz with ⟨r, hr, rfl⟩ | ⟨ξ, hξ, rfl⟩
        · exact Or.inl (ZFSet.pair_mem_prod.mpr ⟨hr, ZFSet.mem_singleton.mpr rfl⟩)
        · exact Or.inr (ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩)
      · rintro (h | h)
        · obtain ⟨r, hr, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
          rw [ZFSet.mem_singleton.mp hb]
          obtain ⟨z', hz', hE⟩ := h1.2.1.2.1 r hr; exact hE ▸ hz'
        · obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
          rw [ZFSet.mem_singleton.mp hb]
          obtain ⟨z', hz', hE⟩ := h1.2.1.2.2 ξ hξ; exact hE ▸ hz'
    have hBij : IsBijection D C ψ := by
      have hF : ZFSet.IsFunc D C ψ := ⟨fun pr hpr => by
        obtain ⟨x, hx, z, hz, rfl⟩ := h1.2.2.1 pr hpr; exact ZFSet.pair_mem_prod.mpr ⟨hx, hz⟩,
        fun x hx => let ⟨z, _, hxz, hU⟩ := h1.2.2.2.1 x hx; ⟨z, hxz, fun z' hz' =>
          hU z' (let ⟨_, _, w, hw, hE⟩ := h1.2.2.1 _ hz'; (ZFSet.pair_inj.mp hE).2 ▸ hw) hz'⟩⟩
      exact ⟨⟨hF, h1.2.2.2.2.1⟩, ⟨hF, h1.2.2.2.2.2⟩⟩
    have hCSubS : C ⊆ S := fun z hz => by
      rcases h1.2.1.1 z hz with ⟨r, hr, rfl⟩ | ⟨ξ, hξ, rfl⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inl
        (((mem_cntSubsetsIn hdM).mp hR).2.1 hr)),
          (zfNat_mem_iff (m := 0) (n := 2)).mpr (by omega)⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inr
          (isOrdinal_aleph1In.isTransitive.mem_trans hξ hθ)),
          (zfNat_mem_iff (m := 1) (n := 2)).mpr (by omega)⟩
    have hCCnt : IsCountableIn M C :=
      isCountableIn_of_hasSurjectionIn hCM' ((mem_cntSubsetsIn h2M).mp hD).1 ⟨ψ, hψM, hBij.2⟩
        ((mem_cntSubsetsIn h2M).mp hD).2.2
    obtain ⟨hB1cF, hB1cIso⟩ := (hFuncIff hCM' hCSubS hCCnt hL1.1 hBij).mp h3a
    obtain ⟨hB2cF, hB2cIso⟩ := (hFuncIff hCM' hCSubS hCCnt hL2.1 hBij).mp h3b
    have hcIn : ρ 3 ∈ leftSepBaseCodeSpace M d := hcEq ▸ ZFSet.pair_mem_prod.mpr ⟨hR,
      ZFSet.pair_mem_prod.mpr ⟨hθ, ZFSet.pair_mem_prod.mpr ⟨hB1c,
        ZFSet.pair_mem_prod.mpr ⟨hB2c, ZFSet.pair_mem_prod.mpr ⟨hEc,
          ZFSet.pair_mem_prod.mpr ⟨hαc, hnW⟩⟩⟩⟩⟩⟩
    refine ⟨D, B1, B2, hpEq, hCond, hαD, hαNd, hnW, R, θ, B1c, B2c, Ec, αc, hcEq, hcIn, hREq,
      ψ, hψM, hCEq ▸ hBij, ?_, ?_, ?_, ?_, ?_, hCEq ▸ hB1cF, hB1cIso, hCEq ▸ hB2cF, hB2cIso⟩
    · intro r hr
      have hzC : ZFSet.pair r (zfNat 0) ∈ C :=
        hCEq ▸ ZFSet.mem_union.mpr (Or.inl (ZFSet.pair_mem_prod.mpr ⟨hr,
          ZFSet.mem_singleton.mpr rfl⟩))
      exact apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) (h2.1 r hr _ hzC rfl)
    · intro x hx hxd
      obtain ⟨ξ, hξ, z, _, rfl, hxz⟩ := h2.2.1 x hx hxd
      exact ⟨ξ, hξ, apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxz⟩
    · intro x hx hxd y hy hyd ξ1 hξ1 ξ2 hξ2 h1' h2'
      have hP1 : ZFSet.pair x (ZFSet.pair ξ1 (zfNat 1)) ∈ ψ := h1' ▸
        pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hx)
      have hP2 : ZFSet.pair y (ZFSet.pair ξ2 (zfNat 1)) ∈ ψ := h2' ▸
        pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hy)
      have h := h2.2.2.1 x hx hxd y hy hyd ξ1 hξ1 ξ2 hξ2
        _ (h1' ▸ apply_mem_codomain hBij.1.1 hx) rfl hP1
        _ (h2' ▸ apply_mem_codomain hBij.1.1 hy) rfl hP2
      exact ⟨h.1, h.2⟩
    · obtain ⟨z, _, rfl, hαz⟩ := h2.2.2.2.1
      exact apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hαz
    · intro z; constructor
      · intro hz
        obtain ⟨x, hx, hxE, hxz⟩ := h2.2.2.2.2.1 z hz
        exact ⟨x, hx, hxE, (apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxz).symm⟩
      · rintro ⟨x, hx, hxE, rfl⟩
        exact h2.2.2.2.2.2 x hx hxE _ (apply_mem_codomain hBij.1.1 hx)
          (pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hx))
  · rintro ⟨D, B1, B2, hpEq, hCond, hαD, hαNd, hnW, R, θ, B1c, B2c, Ec, αc, hcEq, hcIn, hREq,
      ψ, hψM, hBij, hFix, hTail, hOrd, hα, hEc, hB1cF, hB1cIso, hB2cF, hB2cIso⟩
    rw [hcEq] at hcIn
    have hR := (ZFSet.pair_mem_prod.mp hcIn).1
    have hRest1 := (ZFSet.pair_mem_prod.mp hcIn).2
    have hθ := (ZFSet.pair_mem_prod.mp hRest1).1
    have hRest2 := (ZFSet.pair_mem_prod.mp hRest1).2
    have hB1c := (ZFSet.pair_mem_prod.mp hRest2).1
    have hRest3 := (ZFSet.pair_mem_prod.mp hRest2).2
    have hB2c := (ZFSet.pair_mem_prod.mp hRest3).1
    have hRest4 := (ZFSet.pair_mem_prod.mp hRest3).2
    have hEcIn := (ZFSet.pair_mem_prod.mp hRest4).1
    have hαc := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hRest4).2).1
    let C := ZFSet.prod R {zfNat.{u} 0} ∪ ZFSet.prod θ {zfNat.{u} 1}
    have hCM' : C ∈ M := TransitiveModel.union_mem
      (TransitiveModel.prod_mem ((mem_cntSubsetsIn hdM).mp hR).1
        (TransitiveModel.singleton_mem h0M))
      (TransitiveModel.prod_mem (hT h1M hθ) (TransitiveModel.singleton_mem h1NatM))
    have hCSubS : C ⊆ S := fun z hz => by
      rcases ZFSet.mem_union.mp hz with h | h
      · obtain ⟨r, hr, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
        rw [ZFSet.mem_singleton.mp hb]
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inl
          (((mem_cntSubsetsIn hdM).mp hR).2.1 hr)),
          (zfNat_mem_iff (m := 0) (n := 2)).mpr (by omega)⟩
      · obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
        rw [ZFSet.mem_singleton.mp hb]
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inr
          (isOrdinal_aleph1In.isTransitive.mem_trans hξ hθ)),
          (zfNat_mem_iff (m := 1) (n := 2)).mpr (by omega)⟩
    have hCCnt : IsCountableIn M C :=
      isCountableIn_of_hasSurjectionIn hCM' ((mem_cntSubsetsIn h2M).mp hCond.1).1 ⟨ψ, hψM, hBij.2⟩
        ((mem_cntSubsetsIn h2M).mp hCond.1).2.2
    refine ⟨D, hCond.1, B1, mem_leftSepBaseSpace_of_isLeftSepBase hCond.1 hCond.2.1 hCond.2.2.2.1,
      B2, mem_leftSepBaseSpace_of_isLeftSepBase hCond.1 hCond.2.2.1 hCond.2.2.2.2,
      R, hR, θ, hθ, B1c, hB1c, B2c, hB2c, Ec, hEcIn, αc, hαc,
      hpEq, hCond.2.2.2.1, hCond.2.2.2.2, hαD, hαNd, hnW, hcEq, ψ, hψM, C, hCM', ?_, ?_,
      (hFuncIff hCM' hCSubS hCCnt hCond.2.2.2.1.1 hBij).mpr ⟨hB1cF, hB1cIso⟩,
      (hFuncIff hCM' hCSubS hCCnt hCond.2.2.2.2.1 hBij).mpr ⟨hB2cF, hB2cIso⟩⟩
    · refine ⟨⟨fun r hr => ZFSet.mem_inter.mp (hREq ▸ hr),
          fun r hrD hrd => hREq.symm ▸ ZFSet.mem_inter.mpr ⟨hrD, hrd⟩⟩,
        ⟨fun z hz => by
          rcases ZFSet.mem_union.mp hz with h | h
          · obtain ⟨r, hr, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
            exact Or.inl ⟨r, hr, by rw [ZFSet.mem_singleton.mp hb]⟩
          · obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
            exact Or.inr ⟨ξ, hξ, by rw [ZFSet.mem_singleton.mp hb]⟩,
         fun r hr => ⟨ZFSet.pair r (zfNat 0),
          ZFSet.mem_union.mpr (Or.inl (ZFSet.pair_mem_prod.mpr ⟨hr, ZFSet.mem_singleton.mpr rfl⟩)),
            rfl⟩,
         fun ξ hξ => ⟨ZFSet.pair ξ (zfNat 1),
          ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩)),
            rfl⟩⟩,
        ⟨fun pr hpr => ZFSet.mem_prod.mp (hBij.1.1.1 hpr),
         fun x hx => let ⟨z, hxz, hU⟩ := hBij.1.1.2 x hx;
          ⟨z, (ZFSet.pair_mem_prod.mp (hBij.1.1.1 hxz)).2, hxz, fun z' _ hz' => hU z' hz'⟩,
         hBij.1.2, hBij.2.2⟩⟩
    · refine ⟨fun r hr z _ hEq => by
        rw [hEq, ← hFix r hr]
        exact pair_apply_mem (isFunction_of_isFunc hBij.1.1)
          (dom_eq_of_isFunc hBij.1.1 ▸ (ZFSet.mem_inter.mp (hREq ▸ hr)).1),
        fun x hx hxd => by
          obtain ⟨ξ, hξ, hEq⟩ := hTail x hx hxd
          exact ⟨ξ, hξ, ZFSet.pair ξ (zfNat 1), hEq ▸ apply_mem_codomain hBij.1.1 hx, rfl,
            hEq ▸ pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hx)⟩,
        fun x hx hxd y hy hyd ξ1 hξ1 ξ2 hξ2 z1 _ h1' hP1 z2 _ h2' hP2 => by
          have hE1 := (apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hP1).trans h1'
          have hE2 := (apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hP2).trans h2'
          have h := hOrd x hx hxd y hy hyd ξ1 hξ1 ξ2 hξ2 hE1 hE2
          exact ⟨h.mp, h.mpr⟩,
        ⟨ZFSet.pair αc (zfNat 1), hα ▸ apply_mem_codomain hBij.1.1 hαD, rfl,
          hα ▸ pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hαD)⟩,
        ⟨fun z hz => by
          obtain ⟨x, hx, hxE, rfl⟩ := (hEc z).mp hz
          exact ⟨x, hx, hxE,
            pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hx)⟩,
         fun x hx hxE z _ hxz => (hEc z).mpr ⟨x, hx, hxE,
          (apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxz).symm⟩⟩⟩

end

end TopologyByExample.Forcing
