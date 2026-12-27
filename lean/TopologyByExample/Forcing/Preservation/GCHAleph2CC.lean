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
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# Forcings which preserve GCH

A countably closed forcing of size at most `ℵ₂` with the `ℵ₂`-chain condition preserves GCH. The
proof counts names for subsets of `ω₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section GchPreservation

/-- In any transitive model `M`, every subset `S ⊆ poset.P` contains a maximal antichain `A ⊆ S`
(by transfinite recursion along a well-ordering of `S`). -/
lemma exists_maximal_antichain_in_subset {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {S : ZFSet.{u}} (hSM : S ∈ M) (hSSub : S ⊆ poset.P) :
    ∃ A ∈ M, A ⊆ S ∧ poset.IsAntichain A ∧
      ∀ p ∈ S, ∃ q ∈ A, ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hSM
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  let two := zfNat.{u} 2
  have h2M : two ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  -- `f : θ → 2`: `f(ξ) = 1` iff `W(ξ)` is incompatible with all `W(η)` for `η < ξ` with `f(η) = 1`.
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ r y =>
    (y = zfNat.{u} 1 ∧ ∀ η ∈ ξ, ZFSet.pair η (zfNat.{u} 1) ∈ r →
      ∀ p ∈ S, ZFSet.pair ξ p ∈ W → ∀ q ∈ S, ZFSet.pair η q ∈ W →
        ∀ t ∈ poset.P, poset.Le t p → ¬ poset.Le t q) ∨
    (y = ∅ ∧ ∃ η ∈ ξ, ZFSet.pair η (zfNat.{u} 1) ∈ r ∧
      ∃ p ∈ S, ZFSet.pair ξ p ∈ W ∧ ∃ q ∈ S, ZFSet.pair η q ∈ W ∧
        ∃ t ∈ poset.P, poset.Le t p ∧ poset.Le t q)
  have hStepDef : Definable3 M Step := by
    have hOneM : zfNat.{u} 1 ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 1)
    have hIncomp : Delta0Pred M (fun ρ =>
        ∀ η ∈ ρ 0, ZFSet.pair η (zfNat.{u} 1) ∈ ρ 1 →
          ∀ p ∈ S, ZFSet.pair (ρ 0) p ∈ W → ∀ q ∈ S, ZFSet.pair η q ∈ W →
            ∀ t ∈ poset.P, poset.Le t p → ¬ poset.Le t q) :=
      (Delta0Pred.ball hT 0
        (((Delta0Pred.pair_mem hT hNe 1 0 3).spec hOneM).reindex
          (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)
          |>.imp (Delta0Pred.ball_const hT hSM
            ((Delta0Pred.pair_mem_const hT hNe hWM 2 0).imp
              (Delta0Pred.ball_const hT hSM
                ((Delta0Pred.pair_mem_const hT hNe hWM 2 0).imp
                  (Delta0Pred.ball_const hT poset.P_mem
                    ((Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 2).imp
                      (Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).not)))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    have hEq1 : Delta0Pred M (fun ρ => ρ 2 = zfNat.{u} 1) :=
      ((Delta0Pred.eq hNe 3 0).spec hOneM).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hEq0 : Delta0Pred M (fun ρ => ρ 2 = ∅) :=
      ((Delta0Pred.eq hNe 3 0).spec h0M).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hCompat : Delta0Pred M (fun ρ =>
        ∃ η ∈ ρ 0, ZFSet.pair η (zfNat.{u} 1) ∈ ρ 1 ∧
          ∃ p ∈ S, ZFSet.pair (ρ 0) p ∈ W ∧ ∃ q ∈ S, ZFSet.pair η q ∈ W ∧
            ∃ t ∈ poset.P, poset.Le t p ∧ poset.Le t q) :=
      (Delta0Pred.bex hT 0
        ((((Delta0Pred.pair_mem hT hNe 1 0 3).spec hOneM).reindex
          (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).and
          (Delta0Pred.bex_const hT hSM
            ((Delta0Pred.pair_mem_const hT hNe hWM 2 0).and
              (Delta0Pred.bex_const hT hSM
                ((Delta0Pred.pair_mem_const hT hNe hWM 2 0).and
                  (Delta0Pred.bex_const hT poset.P_mem
                    ((Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 2).and
                      (Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    exact ((hEq1.and hIncomp).or (hEq0.and hCompat)).toDefinable
  have hStepEx : ∀ ξ ∈ θ, ∀ r ∈ M, ZFSet.IsFunc ξ two r →
      (∀ η ∈ ξ, Step η (restrict r η) (apply r η)) → ∃ y ∈ two, Step ξ r y := by
    intro ξ hξ r _ _ _
    by_cases hC : ∃ η ∈ ξ, ZFSet.pair η (zfNat.{u} 1) ∈ r ∧
        ∃ p ∈ S, ZFSet.pair ξ p ∈ W ∧ ∃ q ∈ S, ZFSet.pair η q ∈ W ∧
          ∃ t ∈ poset.P, poset.Le t p ∧ poset.Le t q
    · exact ⟨∅, mem_zfNat_two_iff.mpr (Or.inl rfl), Or.inr ⟨rfl, hC⟩⟩
    · push Not at hC
      exact ⟨zfNat.{u} 1, mem_zfNat_two_iff.mpr (Or.inr rfl), Or.inl ⟨rfl, hC⟩⟩
  obtain ⟨f, hfFuns, hfStep⟩ :=
    exists_ord_seq_of_step hθM hθOrd h2M (mem_zfNat_two_iff.mpr (Or.inl rfl)) hStepDef hStepEx
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hθM h2M).mp hfFuns
  let A := ZFSet.sep (fun p => ∃ ξ ∈ θ, ZFSet.pair ξ p ∈ W ∧ ZFSet.pair ξ (zfNat.{u} 1) ∈ f) S
  have hAM : A ∈ M := by
    have hOneM : zfNat.{u} 1 ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 1)
    have hD : Definable1 M (fun p =>
        ∃ ξ ∈ θ, ZFSet.pair ξ p ∈ W ∧ ZFSet.pair ξ (zfNat.{u} 1) ∈ f) :=
      (Delta0Pred.bex_const hT hθM
        ((Delta0Pred.pair_mem_const hT hNe hWM 0 1).and
          (((Delta0Pred.pair_mem_const hT hNe hfM 1 0).spec hOneM).reindex
            (fun | 0 => 0 | n => n)))).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD hSM
  have hPairF : ∀ ξ ∈ θ, ZFSet.pair ξ (apply f ξ) ∈ f := fun ξ hξ =>
    pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hξ)
  have hPairW : ∀ ξ ∈ θ, ZFSet.pair ξ (apply W ξ) ∈ W := fun ξ hξ =>
    pair_apply_mem (isFunction_of_isFunc hWFunc) (dom_eq_of_isFunc hWFunc ▸ hξ)
  have hNot01 : (∅ : ZFSet.{u}) ≠ zfNat.{u} 1 := fun h => by
    have h0 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_singleton.mpr rfl
    rw [← h] at h0; exact ZFSet.notMem_empty ∅ h0
  refine ⟨A, hAM, ZFSet.sep_subset, ⟨fun p hp => hSSub (ZFSet.sep_subset hp), ?_⟩, ?_⟩
  · intro p hp q hq hpq ⟨t, htP, htp, htq⟩
    obtain ⟨hpS, ξp, hξpθ, hξpW, hξp1⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨hqS, ξq, hξqθ, hξqW, hξq1⟩ := ZFSet.mem_sep.mp hq
    rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξpθ) (hθOrd.mem hξqθ) with
      hlt | rfl | hgt
    · rcases hfStep ξq hξqθ with ⟨_, hInc⟩ | ⟨h0, _⟩
      · exact hInc ξp hlt (pair_mem_restrict.mpr ⟨hξp1, hlt⟩) q hqS hξqW p hpS hξpW t htP htq htp
      · exact hNot01 (h0.symm.trans (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hξq1))
    · exact hpq ((isFunction_of_isFunc hWFunc).2 ξp p q hξpW hξqW)
    · rcases hfStep ξp hξpθ with ⟨_, hInc⟩ | ⟨h0, _⟩
      · exact hInc ξq hgt (pair_mem_restrict.mpr ⟨hξq1, hgt⟩) p hpS hξpW q hqS hξqW t htP htp htq
      · exact hNot01 (h0.symm.trans (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hξp1))
  · intro p hpS
    obtain ⟨ξ, hξθ, hξW⟩ := hWSurj p hpS
    rcases hfStep ξ hξθ with ⟨h1, _⟩ | ⟨_, η, hηξ, hη1, p', _, hξW', q, hqS, hηW, t, htP, htp', htq⟩
    · refine ⟨p, ZFSet.mem_sep.mpr ⟨hpS, ξ, hξθ, hξW, h1 ▸ hPairF ξ hξθ⟩,
        p, hSSub hpS, poset.le_refl p (hSSub hpS), poset.le_refl p (hSSub hpS)⟩
    · have hpEq : p' = p := (isFunction_of_isFunc hWFunc).2 ξ p' p hξW' hξW
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqS, η, hθOrd.isTransitive _ hξθ hηξ, hηW,
        (mem_restrict.mp hη1).1⟩, t, htP, hpEq ▸ htp', htq⟩

/-- Under `GCHIn M`, `funsIn M (ω₁ × ω₁) PPlus` injects into `ω₂^M` whenever `PPlus` injects into
`ω₂^M`. -/
private lemma hasInjectionIn_funsIn_w1w1_aleph2 {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {A : ZFSet.{u}} (hAM : A ∈ M)
    (hAInj2 : HasInjectionIn M A (aleph2In M)) :
    HasInjectionIn M
      (TransitiveModel.funsIn M (ZFSet.prod (aleph1In M) (aleph1In M)) A) (aleph2In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let W11 := ZFSet.prod (aleph1In M) (aleph1In M)
  have hW11M : W11 ∈ M := TransitiveModel.prod_mem h1M h1M
  have hCodesM : TransitiveModel.funsIn M W11 A ∈ M := TransitiveModel.funsIn_mem hW11M hAM
  have hFW11M := TransitiveModel.funsIn_mem hW11M h2M
  have hF1M := TransitiveModel.funsIn_mem h1M h2M
  have hW11Inj1 : HasInjectionIn M W11 (aleph1In M) :=
    hasInjectionIn_card_prod_self h1M (isCardinalIn_aleph1In (M := M))
      (omega_subset_alephNatIn (M := M) 1)
  have h1Reg : IsRegularCardinalIn M (aleph1In M) :=
    (isRegularCardinalIn_cardSuccIn (M := M) TransitiveModel.omega_mem
      (isCardinalIn_alephNatIn 0) (fun _ h => h)).1
  have hF12 : HasInjectionIn M
      (TransitiveModel.funsIn M (aleph1In M) (aleph2In M)) (aleph2In M) :=
    hasInjectionIn_funsIn_cardSucc hGCH h1M h1Reg.1 (omega_subset_alephNatIn (M := M) 1)
  have hStep1 : HasInjectionIn M (TransitiveModel.funsIn M W11 A)
      (TransitiveModel.funsIn M W11 (aleph2In M)) :=
    hasInjectionIn_funsIn_of_codomain hW11M hAM h2M hAInj2
  obtain ⟨e, heM, heInj⟩ := hW11Inj1
  have h02 : (∅ : ZFSet.{u}) ∈ aleph2In M :=
    omega_subset_alephNatIn (M := M) 2 ZFSet.omega_zero
  let Φ := ZFSet.sep (fun pr =>
      ∃ g ∈ TransitiveModel.funsIn M W11 (aleph2In M),
      ∃ h ∈ TransitiveModel.funsIn M (aleph1In M) (aleph2In M),
        pr = ZFSet.pair g h ∧
        (∀ x ∈ W11, ∀ ξ ∈ aleph1In M, ZFSet.pair x ξ ∈ e →
          ∀ y ∈ aleph2In M, ZFSet.pair x y ∈ g ↔ ZFSet.pair ξ y ∈ h) ∧
        (∀ ξ ∈ aleph1In M, (∀ x ∈ W11, ZFSet.pair x ξ ∉ e) → ZFSet.pair ξ ∅ ∈ h))
    (ZFSet.prod (TransitiveModel.funsIn M W11 (aleph2In M))
      (TransitiveModel.funsIn M (aleph1In M) (aleph2In M)))
  have hΦM : Φ ∈ M := by
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ g ∈ ρ 1, ∃ h ∈ ρ 2, ρ 0 = ZFSet.pair g h ∧
          (∀ x ∈ ρ 3, ∀ ξ ∈ ρ 4, ZFSet.pair x ξ ∈ ρ 5 →
            ∀ y ∈ ρ 6, (ZFSet.pair x y ∈ g ↔ ZFSet.pair ξ y ∈ h)) ∧
          (∀ ξ ∈ ρ 4, (∀ x ∈ ρ 3, ZFSet.pair x ξ ∉ ρ 5) → ZFSet.pair ξ (ρ 7) ∈ h)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 9).imp
          (PureDelta0.ball 10
            ((PureDelta0.pair_mem 2 0 4).iff (PureDelta0.pair_mem 1 0 3)))))).and
         (PureDelta0.ball 6 ((PureDelta0.ball 6 (PureDelta0.pair_mem 0 1 9).not).imp
           (PureDelta0.pair_mem 0 10 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M W11 (aleph2In M),
       TransitiveModel.funsIn M (aleph1In M) (aleph2In M),
       W11, aleph1In M, e, aleph2In M, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFW11M hF1M)
  have hStep2 : HasInjectionIn M
      (TransitiveModel.funsIn M W11 (aleph2In M))
      (TransitiveModel.funsIn M (aleph1In M) (aleph2In M)) := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun g hg => ?_⟩, fun g₁ hg₁ g₂ hg₂ h _ h1 h2 => ?_⟩
    · obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hW11M h2M).mp hg
      let h := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M, ∃ y ∈ aleph2In M,
          z = ZFSet.pair ξ y ∧
          ((∃ x ∈ W11, ZFSet.pair x ξ ∈ e ∧ ZFSet.pair x y ∈ g) ∨
           ((∀ x ∈ W11, ZFSet.pair x ξ ∉ e) ∧ y = ∅))) (ZFSet.prod (aleph1In M) (aleph2In M))
      have hhM : h ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ ξ ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair ξ y ∧
              ((∃ x ∈ ρ 3, ZFSet.pair x ξ ∈ ρ 4 ∧ ZFSet.pair x y ∈ ρ 5) ∨
               ((∀ x ∈ ρ 3, ZFSet.pair x ξ ∉ ρ 4) ∧ y = ρ 6))) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            ((PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.pair_mem 0 1 8))).or
             ((PureDelta0.ball 5 (PureDelta0.pair_mem 0 2 7).not).and (PureDelta0.eq 0 8)))))
        have hD1 := hRaw.toDefinable1 (M := M)
          [aleph1In M, aleph2In M, W11, e, g, ∅] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
            · exact h1M
            · exact h2M
            · exact hW11M
            · exact heM
            · exact hgM
            · exact TransitiveModel.empty_mem M)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M h2M)
      have hhFunc : ZFSet.IsFunc (aleph1In M) (aleph2In M) h := by
        refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
        by_cases hex : ∃ x ∈ W11, ZFSet.pair x ξ ∈ e
        · obtain ⟨x, hx, hxe⟩ := hex
          obtain ⟨y, hxy, hyu⟩ := hgFunc.2 x hx
          have hy2 := (ZFSet.pair_mem_prod.mp (hgFunc.1 hxy)).2
          refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy2⟩,
            ξ, hξ, y, hy2, rfl, Or.inl ⟨x, hx, hxe, hxy⟩⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hCase⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases hCase with ⟨x', hx', hx'e, hx'y'⟩ | ⟨hNo, _⟩
          · exact hyu y' (heInj.2 x' hx' x hx ξ hξ hx'e hxe ▸ hx'y')
          · exact (hNo x hx hxe).elim
        · push Not at hex
          refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h02⟩,
            ξ, hξ, ∅, h02, rfl, Or.inr ⟨hex, rfl⟩⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hCase⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases hCase with ⟨x, hx, hxe, _⟩ | ⟨_, rfl⟩
          · exact (hex x hx hxe).elim
          · rfl
      have hhIn : h ∈ TransitiveModel.funsIn M (aleph1In M) (aleph2In M) :=
        (TransitiveModel.mem_funsIn h1M h2M).mpr ⟨hhM, hhFunc⟩
      refine ⟨h, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hg, hhIn⟩, g, hg, h, hhIn, rfl,
        fun x hx ξ hξ hxe y hy2 => ⟨fun hxy => ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy2⟩, ξ, hξ, y, hy2, rfl, Or.inl ⟨x, hx, hxe, hxy⟩⟩,
          fun hξy => by
            obtain ⟨_, _, _, _, _, hEq, hCase⟩ := ZFSet.mem_sep.mp hξy
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
            rcases hCase with ⟨x', hx', hx'e, hx'y⟩ | ⟨hNo, _⟩
            · exact heInj.2 x' hx' x hx ξ hξ hx'e hxe ▸ hx'y
            · exact (hNo x hx hxe).elim⟩,
        fun ξ hξ hNo => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h02⟩,
          ξ, hξ, ∅, h02, rfl, Or.inr ⟨hNo, rfl⟩⟩⟩, fun h' hh' => ?_⟩
      obtain ⟨_, _, _, _, hh'In, hEq, hA1, hA2⟩ := ZFSet.mem_sep.mp hh'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨_, hh'Func⟩ := (TransitiveModel.mem_funsIn h1M h2M).mp hh'In
      ext z; constructor
      · intro hz
        obtain ⟨ξ, hξ, y, hy2, rfl⟩ := ZFSet.mem_prod.mp (hh'Func.1 hz)
        by_cases hex : ∃ x ∈ W11, ZFSet.pair x ξ ∈ e
        · obtain ⟨x, hx, hxe⟩ := hex
          exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy2⟩, ξ, hξ, y, hy2, rfl,
            Or.inl ⟨x, hx, hxe, (hA1 x hx ξ hξ hxe y hy2).mpr hz⟩⟩
        · push Not at hex
          have hy0 := (isFunction_of_isFunc hh'Func).2 ξ y ∅ hz (hA2 ξ hξ hex)
          exact hy0 ▸ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h02⟩,
            ξ, hξ, ∅, h02, rfl, Or.inr ⟨hex, rfl⟩⟩
      · intro hz
        obtain ⟨_, ξ, hξ, y, hy2, rfl, hCase⟩ := ZFSet.mem_sep.mp hz
        rcases hCase with ⟨x, hx, hxe, hxy⟩ | ⟨hNo, rfl⟩
        · exact (hA1 x hx ξ hξ hxe y hy2).mp hxy
        · exact hA2 ξ hξ hNo
    · obtain ⟨_, _, _, _, _, hE1, hA1, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hE2, hA2, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      obtain ⟨_, hg1F⟩ := (TransitiveModel.mem_funsIn hW11M h2M).mp hg₁
      obtain ⟨_, hg2F⟩ := (TransitiveModel.mem_funsIn hW11M h2M).mp hg₂
      ext z; constructor
      · intro hz
        obtain ⟨x, hx, y, hy2, rfl⟩ := ZFSet.mem_prod.mp (hg1F.1 hz)
        obtain ⟨ξ, hxe, _⟩ := heInj.1.2 x hx
        have hξ1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxe)).2
        exact (hA2 x hx ξ hξ1 hxe y hy2).mpr ((hA1 x hx ξ hξ1 hxe y hy2).mp hz)
      · intro hz
        obtain ⟨x, hx, y, hy2, rfl⟩ := ZFSet.mem_prod.mp (hg2F.1 hz)
        obtain ⟨ξ, hxe, _⟩ := heInj.1.2 x hx
        have hξ1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxe)).2
        exact (hA1 x hx ξ hξ1 hxe y hy2).mpr ((hA2 x hx ξ hξ1 hxe y hy2).mp hz)
  exact hasInjectionIn_trans hCodesM hFW11M h2M hStep1
    (hasInjectionIn_trans hFW11M hF1M h2M hStep2 hF12)

/-- For an `ℵ₂`-cc poset and a subset `Sα ⊆ poset.P` in `M` there is a `g : ω₁ → insert P P` in `M`
such that `ran g ∩ P ⊆ Sα` and every member of `Sα` is compatible with a member of `ran g ∩ P`. -/
private lemma aleph2CC_exists_antichain_enum {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (hcc : HasAleph2CC M poset) {Sα : ZFSet.{u}}
    (hSαM : Sα ∈ M) (hSαSub : Sα ⊆ poset.P) :
    ∃ g ∈ TransitiveModel.funsIn M (aleph1In M) (insert poset.P poset.P),
      (∀ p ∈ ran g ∩ poset.P, p ∈ Sα) ∧
      ∀ p ∈ Sα, ∃ q ∈ ran g ∩ poset.P, ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPM : poset.P ∈ M := poset.P_mem
  let PPlus := insert poset.P poset.P
  have hPPlusM : PPlus ∈ M := TransitiveModel.insert_mem hPM hPM
  obtain ⟨A, hAM, hASub, hAAnti, hAMax⟩ := exists_maximal_antichain_in_subset poset hSαM hSαSub
  obtain ⟨e, heM, heInj⟩ := hcc A hAM hAAnti
  let g := ZFSet.sep (fun pr => ∃ β ∈ aleph1In M, ∃ y ∈ PPlus,
      pr = ZFSet.pair β y ∧
      ((y ∈ A ∧ ZFSet.pair y β ∈ e) ∨ ((∀ a ∈ A, ZFSet.pair a β ∉ e) ∧ y = poset.P)))
    (ZFSet.prod (aleph1In M) PPlus)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ β ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair β y ∧
          ((y ∈ ρ 3 ∧ ZFSet.pair y β ∈ ρ 4) ∨
           ((∀ a ∈ ρ 3, ZFSet.pair a β ∉ ρ 4) ∧ y = ρ 5))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.mem 0 5).and (PureDelta0.pair_mem 0 1 6)).or
         ((PureDelta0.ball 5 (PureDelta0.pair_mem 0 2 7).not).and (PureDelta0.eq 0 7)))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, PPlus, A, e, poset.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M hPPlusM)
  have hgFunc : ZFSet.IsFunc (aleph1In M) PPlus g := by
    refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
    by_cases hex : ∃ a ∈ A, ZFSet.pair a β ∈ e
    · obtain ⟨a, haA, hae⟩ := hex
      have haPP : a ∈ PPlus := ZFSet.mem_insert_of_mem _ (hSαSub (hASub haA))
      refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, haPP⟩,
        β, hβ, a, haPP, rfl, Or.inl ⟨haA, hae⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hC with ⟨hyA, hye⟩ | ⟨hNo, _⟩
      · exact heInj.2 y hyA a haA β hβ hye hae
      · exact (hNo a haA hae).elim
    · push Not at hex
      have hPPP : poset.P ∈ PPlus := ZFSet.mem_insert _ _
      refine ⟨poset.P, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hPPP⟩,
        β, hβ, poset.P, hPPP, rfl, Or.inr ⟨hex, rfl⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hC with ⟨hyA, hye⟩ | ⟨_, rfl⟩
      · exact (hex y hyA hye).elim
      · rfl
  have hgIn : g ∈ TransitiveModel.funsIn M (aleph1In M) PPlus :=
    (TransitiveModel.mem_funsIn h1M hPPlusM).mpr ⟨hgM, hgFunc⟩
  have hRanEq : ran g ∩ poset.P = A := by
    ext p; rw [ZFSet.mem_inter, mem_ran]; constructor
    · rintro ⟨⟨β, hβp⟩, hpP⟩
      obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hβp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hC with ⟨hpA, _⟩ | ⟨_, rfl⟩
      · exact hpA
      · exact (ZFSet.mem_irrefl poset.P hpP).elim
    · intro hpA
      obtain ⟨β, hpe, _⟩ := heInj.1.2 p hpA
      have hβ1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hpe)).2
      have hpP := hSαSub (hASub hpA)
      have hpPP : p ∈ PPlus := ZFSet.mem_insert_of_mem _ hpP
      exact ⟨⟨β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ1, hpPP⟩,
        β, hβ1, p, hpPP, rfl, Or.inl ⟨hpA, hpe⟩⟩⟩, hpP⟩
  refine ⟨g, hgIn, fun p hp => hASub (hRanEq ▸ hp), fun p hpS => ?_⟩
  obtain ⟨q, hqA, r, hrP, hrp, hrq⟩ := hAMax p hpS
  exact ⟨q, hRanEq.symm ▸ hqA, r, hrP, hrp, hrq⟩

/-- Definability of `Sset` and `Good`. -/
private lemma aleph2CC_good_def {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    let PPlus := insert poset.P poset.P
    let Sset := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ p ∈ poset.P,
        pr = ZFSet.pair α p ∧ ForcesMem poset p (check poset.one α) τ)
      (ZFSet.prod (aleph1In M) poset.P)
    Sset ∈ M ∧
    Definable2 M (fun α g =>
      g ∈ TransitiveModel.funsIn M (aleph1In M) PPlus ∧
      (∀ p ∈ ran g ∩ poset.P, ZFSet.pair α p ∈ Sset) ∧
      (∀ p ∈ poset.P, ZFSet.pair α p ∈ Sset →
        ∃ q ∈ ran g ∩ poset.P, ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q)) := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPM : poset.P ∈ M := poset.P_mem
  let PPlus := insert poset.P poset.P
  have hPPlusM : PPlus ∈ M := TransitiveModel.insert_mem hPM hPM
  have hF1PPM := TransitiveModel.funsIn_mem h1M hPPlusM
  have hFM : Definable2 M (fun p α => ForcesMem poset p (check poset.one α) τ) := by
    have hC := definable2_check (M := M) poset.one_mem
    have hF := definable3_forcesMem poset
    have hFτ : Definable2 M (fun p c => ForcesMem poset p c τ) :=
      ((hF.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact (DefinablePred.ex ((hC.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
      (hFτ.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun ρ hρ =>
        ⟨fun ⟨_, _, h1, hF⟩ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ] at h1 hF ⊢
            rw [← h1]; exact hF,
         fun hF => ⟨_, check_mem poset.one_mem (hρ 1), rfl, hF⟩⟩
  let Sset := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ p ∈ poset.P,
      pr = ZFSet.pair α p ∧ ForcesMem poset p (check poset.one α) τ)
    (ZFSet.prod (aleph1In M) poset.P)
  have hSsetM : Sset ∈ M := by
    have hD : Definable1 M (fun pr => ∃ α ∈ aleph1In M, ∃ p ∈ poset.P,
        pr = ZFSet.pair α p ∧ ForcesMem poset p (check poset.one α) τ) :=
      (DefinablePred.bex_const hT h1M (DefinablePred.bex_const hT hPM
        ((Delta0Pred.isPair hT (TransitiveModel.nonempty (M := M)) 1 0 2).toDefinable.and
          (hFM.reindex (fun | 0 => 0 | 1 => 1 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem h1M hPM)
  refine ⟨hSsetM, ?_⟩
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 1 ∈ ρ 2 ∧
      (∀ p ∈ ran (ρ 1), p ∈ ρ 3 → ZFSet.pair (ρ 0) p ∈ ρ 4) ∧
      (∀ p ∈ ρ 3, ZFSet.pair (ρ 0) p ∈ ρ 4 →
        ∃ q ∈ ran (ρ 1), q ∈ ρ 3 ∧ ∃ r ∈ ρ 3,
          ZFSet.pair r p ∈ ρ 5 ∧ ZFSet.pair r q ∈ ρ 5)) :=
    (PureDelta0.mem 1 2).and
    ((PureDelta0.ball_ran 1 ((PureDelta0.mem 0 4).imp (PureDelta0.pair_mem 1 0 5))).and
     (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 5).imp
       (PureDelta0.bex_ran 2 ((PureDelta0.mem 0 5).and
         (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 8).and (PureDelta0.pair_mem 0 1 8))))))))
  have hD2 := hRaw.toDefinable2 (M := M)
    [TransitiveModel.funsIn M (aleph1In M) PPlus, poset.P, Sset, poset.le]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hF1PPM
      · exact hPM
      · exact hSsetM
      · exact poset.le_mem)
  refine hD2.of_iff fun ρ _ => ?_
  simp only [ForcingPoset.Le, ZFSet.mem_inter, and_imp, envCons_zero, envCons_succ,
    envOfList, List.getD_cons_zero, List.getD_cons_succ]
  exact and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun p => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun q => by tauto

/-- Given a `poset`-name `τ` for a subset `X ⊆ ω₁^M` and `HasAleph2CC M poset`, there is a
ground-model code `c ∈ funsIn M (ω₁ × ω₁) (insert poset.P poset.P)` realizing `X` via `G`. -/
private lemma aleph2CC_exists_code_for_subset_aleph1 (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hcc : HasAleph2CC M.carrier poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {X : ZFSet.{u}}
    (hXPow : X ∈ TransitiveModel.powersetIn (M.extend poset hG).carrier (aleph1In M.carrier)) :
    ∃ c ∈ TransitiveModel.funsIn M.carrier (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (insert poset.P poset.P),
      (∀ α ∈ X, ∃ β ∈ aleph1In M.carrier, ∃ p ∈ genericSet poset G,
        ZFSet.pair (ZFSet.pair α β) p ∈ c) ∧
      (∀ α ∈ aleph1In M.carrier, (∃ β ∈ aleph1In M.carrier, ∃ p ∈ genericSet poset G,
        ZFSet.pair (ZFSet.pair α β) p ∈ c) → α ∈ X) := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hPM : poset.P ∈ M.carrier := poset.P_mem
  let PPlus := insert poset.P poset.P
  have hPPlusM : PPlus ∈ M.carrier := TransitiveModel.insert_mem hPM hPM
  let W11 := ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)
  have hW11M : W11 ∈ M.carrier := TransitiveModel.prod_mem h1M h1M
  obtain ⟨hXMG, hXSub⟩ := (TransitiveModel.mem_powersetIn (hSub h1M)).mp hXPow
  obtain ⟨τ, hτM, hτName, hValτ⟩ := hXMG
  let Sset := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M.carrier, ∃ p ∈ poset.P,
      pr = ZFSet.pair α p ∧ ForcesMem poset p (check poset.one α) τ)
    (ZFSet.prod (aleph1In M.carrier) poset.P)
  let Good : ZFSet.{u} → ZFSet.{u} → Prop := fun α g =>
    g ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus ∧
    (∀ p ∈ ran g ∩ poset.P, ZFSet.pair α p ∈ Sset) ∧
    (∀ p ∈ poset.P, ZFSet.pair α p ∈ Sset →
      ∃ q ∈ ran g ∩ poset.P, ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q)
  have hSsetM : Sset ∈ M.carrier := (aleph2CC_good_def poset hτM).1
  have hGoodDef : Definable2 M.carrier Good := (aleph2CC_good_def poset hτM).2
  have hF1PPM := TransitiveModel.funsIn_mem h1M hPPlusM
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hF1PPM
  have hGoodEx : ∀ α ∈ aleph1In M.carrier,
      ∃ g ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus, Good α g := by
    intro α hα1
    have hαM := hT h1M hα1
    let Sα := ZFSet.sep (fun p => ZFSet.pair α p ∈ Sset) poset.P
    have hSαM : Sα ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.pair_mem_const hT (TransitiveModel.nonempty (M := M.carrier)) hSsetM 0 1).spec
        hαM |>.toDefinable.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]) hPM
    obtain ⟨g, hgIn, hgSub, hgMax⟩ := aleph2CC_exists_antichain_enum poset hcc hSαM ZFSet.sep_subset
    exact ⟨g, hgIn, hgIn, fun p hp => (ZFSet.mem_sep.mp (hgSub p hp)).2,
      fun p hpP hS => hgMax p (ZFSet.mem_sep.mpr ⟨hpP, hS⟩)⟩
  -- Pick the `W`-least `g_α` satisfying `Good α g_α` for each `α ∈ ω₁`.
  let c := ZFSet.sep (fun pr => ∃ ab ∈ W11, ∃ α ∈ aleph1In M.carrier, ∃ β ∈ aleph1In M.carrier,
      ab = ZFSet.pair α β ∧ ∃ y ∈ PPlus, pr = ZFSet.pair ab y ∧
        ∃ ι ∈ θ, ∃ g ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
          ZFSet.pair ι g ∈ W ∧ Good α g ∧
          (∀ ι' ∈ ι, ∀ g' ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
            ZFSet.pair ι' g' ∈ W → ¬ Good α g') ∧
          ZFSet.pair β y ∈ g) (ZFSet.prod W11 PPlus)
  have hcM : c ∈ M.carrier := by
    have hNeM := TransitiveModel.nonempty (M := M.carrier)
    have hD1 : Definable1 M.carrier (fun pr =>
        ∃ ab ∈ W11, ∃ α ∈ aleph1In M.carrier, ∃ β ∈ aleph1In M.carrier,
          ab = ZFSet.pair α β ∧ ∃ y ∈ PPlus, pr = ZFSet.pair ab y ∧
            ∃ ι ∈ θ, ∃ g ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
              ZFSet.pair ι g ∈ W ∧ Good α g ∧
              (∀ ι' ∈ ι, ∀ g' ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
                ZFSet.pair ι' g' ∈ W → ¬ Good α g') ∧
              ZFSet.pair β y ∈ g) :=
      (DefinablePred.bex_const hT hW11M (DefinablePred.bex_const hT h1M
        (DefinablePred.bex_const hT h1M
          ((Delta0Pred.isPair hT hNeM 1 0 2).toDefinable.and
            (DefinablePred.bex_const hT hPPlusM
              ((Delta0Pred.isPair hT hNeM 3 0 4).toDefinable.and
                (DefinablePred.bex_const hT hθM (DefinablePred.bex_const hT hF1PPM
                  ((Delta0Pred.pair_mem_const hT hNeM hWM 1 0).toDefinable.and
                    ((hGoodDef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).and
                      ((DefinablePred.ball hT 1 (DefinablePred.ball_const hT hF1PPM
                        ((Delta0Pred.pair_mem_const hT hNeM hWM 1 0).toDefinable.imp
                          (hGoodDef.reindex (fun | 0 => 6 | 1 => 0 | n => n)).not))).and
                        (Delta0Pred.pair_mem hT hNeM 3 2 0).toDefinable))))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hW11M hPPlusM)
  have hMinG : ∀ α ∈ aleph1In M.carrier, ∃ ι ∈ θ,
      ∃ g ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
        ZFSet.pair ι g ∈ W ∧ Good α g ∧
        (∀ ι' ∈ ι, ∀ g' ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
          ZFSet.pair ι' g' ∈ W → ¬ Good α g') := by
    intro α hα1
    obtain ⟨g₀, hg₀In, hg₀Good⟩ := hGoodEx α hα1
    obtain ⟨ι₀, hι₀θ, hι₀W⟩ := hWSurj g₀ hg₀In
    let S : Set ZFSet.{u} :=
      {ι | ι ∈ θ ∧ ∃ g ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
        ZFSet.pair ι g ∈ W ∧ Good α g}
    have hSne : S.Nonempty := ⟨ι₀, hι₀θ, g₀, hg₀In, hι₀W, hg₀Good⟩
    let ι := ZFSet.mem_wf.min S hSne
    obtain ⟨hιθ, g, hgIn, hιW, hgGood⟩ := ZFSet.mem_wf.min_mem S hSne
    exact ⟨ι, hιθ, g, hgIn, hιW, hgGood, fun ι' hι' g' hg'In hι'W hg'Good =>
      ZFSet.mem_wf.not_lt_min S ⟨hθOrd.isTransitive _ hιθ hι', g', hg'In, hι'W, hg'Good⟩ hι'⟩
  have hMinUniq : ∀ {α ι₁ g₁ ι₂ g₂}, ι₁ ∈ θ → ι₂ ∈ θ →
      g₁ ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus →
      g₂ ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus →
      ZFSet.pair ι₁ g₁ ∈ W → ZFSet.pair ι₂ g₂ ∈ W → Good α g₁ → Good α g₂ →
      (∀ ι' ∈ ι₁, ∀ g' ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
        ZFSet.pair ι' g' ∈ W → ¬ Good α g') →
      (∀ ι' ∈ ι₂, ∀ g' ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
        ZFSet.pair ι' g' ∈ W → ¬ Good α g') → g₁ = g₂ := by
    intro α ι₁ g₁ ι₂ g₂ h1 h2 hg1 hg2 hW1 hW2 hG1 hG2 hM1 hM2
    have hEq : ι₁ = ι₂ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem h1) (hθOrd.mem h2) with hlt | heq | hgt
      · exact (hM2 ι₁ hlt g₁ hg1 hW1 hG1).elim
      · exact heq
      · exact (hM1 ι₂ hgt g₂ hg2 hW2 hG2).elim
    exact (isFunction_of_isFunc hWFunc).2 ι₁ g₁ g₂ hW1 (hEq ▸ hW2)
  have hcFunc : ZFSet.IsFunc W11 PPlus c := by
    refine ⟨ZFSet.sep_subset, fun ab hab => ?_⟩
    obtain ⟨α, hα1, β, hβ1, rfl⟩ := ZFSet.mem_prod.mp hab
    obtain ⟨ι, hιθ, g, hgIn, hιW, hgGood, hMin⟩ := hMinG α hα1
    obtain ⟨_, hgFunc⟩ := (TransitiveModel.mem_funsIn h1M hPPlusM).mp hgIn
    obtain ⟨y, hβy, hyu⟩ := hgFunc.2 β hβ1
    have hyPP := (ZFSet.pair_mem_prod.mp (hgFunc.1 hβy)).2
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hab, hyPP⟩,
      ZFSet.pair α β, hab, α, hα1, β, hβ1, rfl, y, hyPP, rfl,
      ι, hιθ, g, hgIn, hιW, hgGood, hMin, hβy⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, _, α', _, β', _, h1', _, _, h2', ι', hι'θ, g', hg'In, hι'W, hg'G, hMin', hβ'y'⟩ :=
      ZFSet.mem_sep.mp hy'
    obtain ⟨hAbEq, rfl⟩ := ZFSet.pair_inj.mp h2'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hAbEq.trans h1')
    have hgEq := hMinUniq hι'θ hιθ hg'In hgIn hι'W hιW hg'G hgGood hMin' hMin
    exact hyu y' (hgEq ▸ hβ'y')
  refine ⟨c, (TransitiveModel.mem_funsIn hW11M hPPlusM).mpr ⟨hcM, hcFunc⟩, ?_, ?_⟩
  · intro α hαX
    have hα1 := hXSub hαX
    have hαM := hT h1M hα1
    obtain ⟨ι, hιθ, g, hgIn, hιW, hgGood, hMin⟩ := hMinG α hα1
    have hαVal : val G (check poset.one α) ∈ val G τ := by
      rw [val_check hG.one_mem, hValτ]; exact hαX
    obtain ⟨p, hpG, hpF⟩ := (truth_mem hG (check_mem poset.one_mem hαM) hτM
      (isName_check poset.one_mem_P _) hτName).mp hαVal
    -- Dense below `p`: meet `ran g ∩ P`!
    let D := ZFSet.sep (fun r => (∀ t ∈ poset.P, poset.Le t r → ¬ poset.Le t p) ∨
        ∃ q ∈ ran g ∩ poset.P, poset.Le r q) poset.P
    have hDM : D ∈ M.carrier := by
      have hpM := hT hPM (hG.subset hpG)
      have hgM := ((TransitiveModel.mem_funsIn h1M hPPlusM).mp hgIn).1
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ t ∈ ρ 1, ZFSet.pair t (ρ 0) ∈ ρ 2 → ZFSet.pair t (ρ 3) ∉ ρ 2) ∨
          ∃ q ∈ ran (ρ 4), q ∈ ρ 1 ∧ ZFSet.pair (ρ 0) q ∈ ρ 2) :=
        (PureDelta0.ball 1 ((PureDelta0.pair_mem 0 1 3).imp (PureDelta0.pair_mem 0 4 3).not)).or
        (PureDelta0.bex_ran 4 ((PureDelta0.mem 0 2).and (PureDelta0.pair_mem 1 0 3)))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [poset.P, poset.le, p, g] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hPM
        · exact poset.le_mem
        · exact hpM
        · exact hgM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [ForcingPoset.Le, ZFSet.mem_inter, envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ, and_assoc]) hPM
    have hDDense : poset.IsDense D := by
      intro s hsP
      by_cases hC : ∃ t ∈ poset.P, poset.Le t s ∧ poset.Le t p
      · obtain ⟨t, htP, hts, htp⟩ := hC
        have htS : ZFSet.pair α t ∈ Sset := ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, htP⟩, α, hα1, t, htP, rfl, hpF.mono htp⟩
        obtain ⟨q, hqRg, r, hrP, hrt, hrq⟩ := hgGood.2.2 t htP htS
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr ⟨q, hqRg, hrq⟩⟩, poset.le_trans hrt hts⟩
      · push Not at hC
        exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inl hC⟩, poset.le_refl s hsP⟩
    obtain ⟨r, hrG, hrD⟩ := hG.meets_dense D hDM hDDense
    rcases (ZFSet.mem_sep.mp hrD).2 with hInc | ⟨q, hqRg, hrq⟩
    · obtain ⟨t, htP, htr, htp⟩ := hG.compat hrG hpG
      exact (hInc t htP htr htp).elim
    · obtain ⟨hqRan, hqP⟩ := ZFSet.mem_inter.mp hqRg
      have hqG : q ∈ G := hG.upward hrG hqP hrq
      obtain ⟨β, hβq⟩ := mem_ran.mp hqRan
      obtain ⟨_, hgFunc⟩ := (TransitiveModel.mem_funsIn h1M hPPlusM).mp hgIn
      have hβ1 := (ZFSet.pair_mem_prod.mp (hgFunc.1 hβq)).1
      have hqPP : q ∈ PPlus := ZFSet.mem_insert_of_mem _ hqP
      refine ⟨β, hβ1, q, (mem_genericSet hG.subset).mpr hqG,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hβ1⟩, hqPP⟩,
          ZFSet.pair α β, ZFSet.pair_mem_prod.mpr ⟨hα1, hβ1⟩, α, hα1, β, hβ1, rfl, q, hqPP, rfl,
          ι, hιθ, g, hgIn, hιW, hgGood, hMin, hβq⟩⟩
  · rintro α hα1 ⟨β, _, p, hpGSet, hMem⟩
    have hpG : p ∈ G := (mem_genericSet hG.subset).mp hpGSet
    obtain ⟨_, _, _, α', _, β', _, h1', _, _, h2', _, _, g, _, _, hgGood, _, hβ'p⟩ :=
      ZFSet.mem_sep.mp hMem
    obtain ⟨hAbEq, rfl⟩ := ZFSet.pair_inj.mp h2'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hAbEq.trans h1')
    have hpRg : p ∈ ran g ∩ poset.P := ZFSet.mem_inter.mpr ⟨mem_ran.mpr ⟨β, hβ'p⟩, hG.subset hpG⟩
    obtain ⟨_, _, _, _, _, hSEq, hpF⟩ := ZFSet.mem_sep.mp (hgGood.2.1 p hpRg)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hSEq
    have hαM := hT h1M hα1
    rw [← hValτ, ← val_check hG.one_mem (x := α)]
    exact (truth_mem hG (check_mem poset.one_mem hαM) hτM
      (isName_check poset.one_mem_P _) hτName).mpr ⟨p, hpG, hpF⟩

/-- Under `GCHIn M`, if `poset` has the `ℵ₂`-cc and `|poset.P| ≤ ℵ₂^M`, then `𝒫^{M[G]}(ω₁^M)`
injects into `ω₂^M` inside `M[G]`. -/
private lemma aleph2CC_small_powerset_aleph1 (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hGCH : GCHIn M.carrier) (hcc : HasAleph2CC M.carrier poset)
    (hSize : HasInjectionIn M.carrier poset.P (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    let MG := (M.extend poset hG).carrier
    HasInjectionIn MG
      (TransitiveModel.powersetIn MG (aleph1In M.carrier)) (aleph2In M.carrier) := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hTMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h1MG : aleph1In M.carrier ∈ MG := hSub h1M
  have h2MG : aleph2In M.carrier ∈ MG := hSub h2M
  have hPM : poset.P ∈ M.carrier := poset.P_mem
  have hGSetM : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  let PPlus := insert poset.P poset.P
  have hPPlusM : PPlus ∈ M.carrier := TransitiveModel.insert_mem hPM hPM
  have hPPlusInj2 : HasInjectionIn M.carrier PPlus (aleph2In M.carrier) := by
    have hSingM : ({poset.P} : ZFSet.{u}) ∈ M.carrier := TransitiveModel.singleton_mem hPM
    have hSingInj : HasInjectionIn M.carrier ({poset.P} : ZFSet.{u}) (aleph2In M.carrier) := by
      have h02 : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier :=
        omega_subset_alephNatIn (M := M.carrier) 2 ZFSet.omega_zero
      let f : ZFSet.{u} := {ZFSet.pair poset.P ∅}
      have hfM : f ∈ M.carrier :=
        TransitiveModel.singleton_mem
          (TransitiveModel.pair_mem hPM (TransitiveModel.empty_mem M.carrier))
      refine ⟨f, hfM, ⟨fun z hz => by
        rw [ZFSet.mem_singleton.mp hz]
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, h02⟩,
        fun x hx => by
          rw [ZFSet.mem_singleton.mp hx]
          exact ⟨∅, ZFSet.mem_singleton.mpr rfl,
            fun y hy => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩,
        fun x₁ hx₁ x₂ hx₂ _ _ _ _ =>
          (ZFSet.mem_singleton.mp hx₁).trans (ZFSet.mem_singleton.mp hx₂).symm⟩
    have hEq : PPlus = poset.P ∪ {poset.P} := by
      ext z; simp only [PPlus, ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_singleton, or_comm]
    rw [hEq]
    exact hasInjectionIn_union_of_card h2M (isCardinalIn_alephNatIn 2)
      (omega_subset_alephNatIn (M := M.carrier) 2) hPM hSingM hSize hSingInj
  let W11 := ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)
  have hW11M : W11 ∈ M.carrier := TransitiveModel.prod_mem h1M h1M
  let Codes := TransitiveModel.funsIn M.carrier W11 PPlus
  have hCodesM : Codes ∈ M.carrier := TransitiveModel.funsIn_mem hW11M hPPlusM
  have hCodesInj2 : HasInjectionIn M.carrier Codes (aleph2In M.carrier) :=
    hasInjectionIn_funsIn_w1w1_aleph2 hGCH hPPlusM hPPlusInj2
  let Pow1 := TransitiveModel.powersetIn MG (aleph1In M.carrier)
  have hPow1MG : Pow1 ∈ MG := TransitiveModel.powersetIn_mem h1MG
  let Ψ := ZFSet.sep (fun pr => ∃ c ∈ Codes, ∃ X ∈ Pow1, pr = ZFSet.pair c X ∧
      (∀ α ∈ X, ∃ β ∈ aleph1In M.carrier, ∃ p ∈ genericSet poset G,
        ZFSet.pair (ZFSet.pair α β) p ∈ c) ∧
      (∀ α ∈ aleph1In M.carrier, (∃ β ∈ aleph1In M.carrier, ∃ p ∈ genericSet poset G,
        ZFSet.pair (ZFSet.pair α β) p ∈ c) → α ∈ X)) (ZFSet.prod Codes Pow1)
  have hΨMG : Ψ ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ c ∈ ρ 1, ∃ X ∈ ρ 2, ρ 0 = ZFSet.pair c X ∧
          (∀ α ∈ X, ∃ β ∈ ρ 3, ∃ p ∈ ρ 4, ∃ ab ∈ ρ 5,
            ab = ZFSet.pair α β ∧ ZFSet.pair ab p ∈ c) ∧
          (∀ α ∈ ρ 3, (∃ β ∈ ρ 3, ∃ p ∈ ρ 4, ∃ ab ∈ ρ 5,
            ab = ZFSet.pair α β ∧ ZFSet.pair ab p ∈ c) → α ∈ X)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10
          ((PureDelta0.isPair 3 2 0).and (PureDelta0.pair_mem 0 1 5)))))).and
         (PureDelta0.ball 5 ((PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10
           ((PureDelta0.isPair 3 2 0).and (PureDelta0.pair_mem 0 1 5))))).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [Codes, Pow1, aleph1In M.carrier, genericSet poset G, W11]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hSub hCodesM
        · exact hPow1MG
        · exact h1MG
        · exact hGSetM
        · exact hSub hW11M)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem (hSub hCodesM) hPow1MG)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun c => and_congr_right fun _ => exists_congr fun X =>
      and_congr_right fun hXPow => and_congr_right fun _ => ?_
    have hXSub := ((TransitiveModel.mem_powersetIn h1MG).mp hXPow).2
    have hAux : ∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, ∀ p,
        (∃ ab ∈ W11, ab = ZFSet.pair α β ∧ ZFSet.pair ab p ∈ c) ↔
          ZFSet.pair (ZFSet.pair α β) p ∈ c := fun α hα β hβ p =>
      ⟨fun ⟨_, _, rfl, hm⟩ => hm,
       fun hm => ⟨ZFSet.pair α β, ZFSet.pair_mem_prod.mpr ⟨hα, hβ⟩, rfl, hm⟩⟩
    exact and_congr
      (forall_congr' fun α => imp_congr_right fun hαX => exists_congr fun β =>
        and_congr_right fun hβ => exists_congr fun p => and_congr_right fun _ =>
          hAux α (hXSub hαX) β hβ p)
      (forall_congr' fun α => imp_congr_right fun hα => imp_congr
        (exists_congr fun β => and_congr_right fun hβ => exists_congr fun p =>
          and_congr_right fun _ => hAux α hα β hβ p) Iff.rfl)
  have hSurj : HasSurjectionIn MG Codes Pow1 := by
    refine ⟨Ψ, hΨMG, ⟨ZFSet.sep_subset, fun c hc => ?_⟩, fun X hXPow => ?_⟩
    · let X := ZFSet.sep (fun α => ∃ β ∈ aleph1In M.carrier, ∃ p ∈ genericSet poset G,
          ZFSet.pair (ZFSet.pair α β) p ∈ c) (aleph1In M.carrier)
      have hcMG := hTMG (hSub hCodesM) hc
      have hXMG : X ∈ MG := by
        have hD : Definable1 MG (fun α => ∃ β ∈ aleph1In M.carrier, ∃ p ∈ genericSet poset G,
            ∃ ab ∈ W11, ab = ZFSet.pair α β ∧ ZFSet.pair ab p ∈ c) :=
          (Delta0Pred.bex_const hTMG h1MG (Delta0Pred.bex_const hTMG hGSetM
            (Delta0Pred.bex_const hTMG (hSub hW11M)
              ((Delta0Pred.isPair hTMG hNeMG 3 2 0).and
                (Delta0Pred.pair_mem_const hTMG hNeMG hcMG 0 1))))).toDefinable.of_iff
            fun _ _ => by simp only [envCons_zero, envCons_succ]
        have hEq : X = ZFSet.sep (fun α => ∃ β ∈ aleph1In M.carrier, ∃ p ∈ genericSet poset G,
            ∃ ab ∈ W11, ab = ZFSet.pair α β ∧ ZFSet.pair ab p ∈ c) (aleph1In M.carrier) := by
          ext α; simp only [X, ZFSet.mem_sep]
          refine and_congr_right fun hα => exists_congr fun β => and_congr_right fun hβ =>
            exists_congr fun p => and_congr_right fun _ =>
              ⟨fun hm => ⟨ZFSet.pair α β, ZFSet.pair_mem_prod.mpr ⟨hα, hβ⟩, rfl, hm⟩,
               fun ⟨_, _, rfl, hm⟩ => hm⟩
        rw [hEq]; exact TransitiveModel.sep_mem_of_definable hD h1MG
      have hXPow : X ∈ Pow1 := (TransitiveModel.mem_powersetIn h1MG).mpr ⟨hXMG, ZFSet.sep_subset⟩
      refine ⟨X, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hXPow⟩, c, hc, X, hXPow, rfl,
        fun α hα => (ZFSet.mem_sep.mp hα).2, fun α hα hEx => ZFSet.mem_sep.mpr ⟨hα, hEx⟩⟩,
        fun X' hX' => ?_⟩
      obtain ⟨_, _, _, _, hX'Pow, hEq, hF, hB⟩ := ZFSet.mem_sep.mp hX'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hX'Sub := ((TransitiveModel.mem_powersetIn h1MG).mp hX'Pow).2
      ext α; rw [ZFSet.mem_sep]
      exact ⟨fun hα => ⟨hX'Sub hα, hF α hα⟩, fun ⟨hα1, hEx⟩ => hB α hα1 hEx⟩
    · obtain ⟨c, hcCodes, hF, hB⟩ := aleph2CC_exists_code_for_subset_aleph1 M poset hcc hG hXPow
      exact ⟨c, hcCodes, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hcCodes, hXPow⟩,
        c, hcCodes, X, hXPow, rfl, hF, hB⟩⟩
  have hPowInjCodes := hasInjectionIn_of_hasSurjectionIn hPow1MG (hSub hCodesM) hSurj
  obtain ⟨f, hfM, hfInj⟩ := hCodesInj2
  exact hasInjectionIn_trans hPow1MG (hSub hCodesM) h2MG hPowInjCodes ⟨f, hSub hfM, hfInj⟩

/-- A countably closed forcing with the `ℵ₂`-cc and of size at most `ℵ₂^M` over a countable
transitive model `M` of GCH preserves GCH. -/
theorem countablyClosed_aleph2CC_small_preserves_gchIn (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hGCH : GCHIn M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) (hcc : HasAleph2CC M.carrier poset)
    (hSize : HasInjectionIn M.carrier poset.P (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    GCHIn (M.extend poset hG).carrier := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    countablyClosed_aleph1In_eq M poset hClosed hG
  have h2Eq : aleph2In MG = aleph2In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hcc hG 2
  intro κ hκMG hκCardMG hWκ
  -- `κ` is an ordinal in `MG`, hence in `M` (forcing adds no new ordinals), and a cardinal in `M`.
  have hκM : κ ∈ M.carrier :=
    (isOrdinal_mem_genericExtension_iff hG hκCardMG.1).mp hκMG
  have hκCardM : IsCardinalIn M.carrier κ :=
    ⟨hκCardMG.1, fun α hακ ⟨f, hfM, hfInj⟩ => hκCardMG.2 α hακ ⟨f, hSub hfM, hfInj⟩⟩
  -- Case split on `κ = ω`, `κ = ω₁^M`, or `ω₂^M ⊆ κ`.
  rcases ZFSet.IsOrdinal.mem_trichotomous hκCardM.1 (isOrdinal_aleph2In (M := M.carrier)) with
    hLt2 | hEq2 | hGt2
  · rcases ZFSet.IsOrdinal.mem_trichotomous hκCardM.1 (isOrdinal_aleph1In (M := M.carrier)) with
      hLt1 | hEq1 | hGt1
    · -- `κ ∈ ω₁^M` and `ω ⊆ κ` → `κ = ω`!
      have hEqW : κ = ZFSet.omega.{u} := by
        rcases ZFSet.IsOrdinal.mem_trichotomous hκCardM.1 isOrdinal_omega with hLtW | hEqW | hGtW
        · exact (ZFSet.mem_irrefl _ (hWκ hLtW)).elim
        · exact hEqW
        · exfalso
          exact hκCardM.2 ZFSet.omega hGtW (hasInjectionIn_of_mem_cardSuccIn (M := M.carrier)
            TransitiveModel.omega_mem hLt1)
      rw [hEqW, countablyClosed_powersetIn_omega_eq M poset hClosed hG]
      have hSuccW : cardSuccIn MG ZFSet.omega = aleph1In M.carrier := h1Eq
      rw [hSuccW]
      obtain ⟨f, hfM, hfInj⟩ := hGCH ZFSet.omega TransitiveModel.omega_mem
        (isCardinalIn_alephNatIn 0) (fun _ h => h)
      exact ⟨f, hSub hfM, hfInj⟩
    · -- `κ = ω₁^M`: use `aleph2CC_small_powerset_aleph1`!
      rw [hEq1]
      have hSucc1 : cardSuccIn MG (aleph1In M.carrier) = aleph2In M.carrier := by
        rw [← h1Eq]; exact h2Eq
      rw [hSucc1]
      exact aleph2CC_small_powerset_aleph1 M poset hGCH hcc hSize hG
    · -- `ω₁^M ∈ κ ∈ ω₂^M` contradicts `IsCardinalIn M κ`!
      exact (hκCardM.2 (aleph1In M.carrier) hGt1
        (hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) aleph1In_mem hLt2)).elim
  · -- `κ ≥ ω₂^M`: `forcing_powersetIn_bound` + `|P × κ| ≤ κ` + `GCHIn M`!
    have h2Sub : aleph2In M.carrier ⊆ κ := by rw [hEq2]
    have h1Sub : aleph1In M.carrier ⊆ κ := fun z hz =>
      h2Sub (isOrdinal_aleph2In.isTransitive _
        (mem_cardSuccIn_of_isOrdinal (aleph1In_mem (M := M.carrier)) isOrdinal_aleph1In) hz)
    have hSuccEq : cardSuccIn MG κ = cardSuccIn M.carrier κ :=
      aleph2CC_and_countablyClosed_preserves_cardSuccIn M poset hClosed hcc hG hκM hκCardM h1Sub
    rw [hSuccEq]
    have hBound := forcing_powersetIn_bound M poset hG hκM
    have hPκInjκ : HasInjectionIn M.carrier (ZFSet.prod poset.P κ) κ :=
      hasInjectionIn_trans (TransitiveModel.prod_mem poset.P_mem hκM)
        (TransitiveModel.prod_mem hκM hκM) hκM
        (hasInjectionIn_prod_map poset.P_mem hκM hκM hκM
          (hasInjectionIn_trans poset.P_mem aleph2In_mem hκM hSize
            (hasInjectionIn_of_subset aleph2In_mem h2Sub))
          (hasInjectionIn_refl hκM))
        (hasInjectionIn_card_prod_self hκM hκCardM hWκ)
    have hPowM : HasInjectionIn M.carrier
        (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P κ))
        (cardSuccIn M.carrier κ) :=
      hasInjectionIn_trans
        (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hκM))
        (TransitiveModel.powersetIn_mem hκM) (cardSuccIn_mem hκM)
        (hasInjectionIn_powersetIn_of_hasInjectionIn (TransitiveModel.prod_mem poset.P_mem hκM) hκM
          hPκInjκ)
        (hGCH κ hκM hκCardM hWκ)
    obtain ⟨f, hfM, hfInj⟩ := hPowM
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hκMG)
      (hSub (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hκM)))
      (hSub (cardSuccIn_mem hκM)) hBound ⟨f, hSub hfM, hfInj⟩
  · have h2Sub : aleph2In M.carrier ⊆ κ := hκCardM.1.isTransitive _ hGt2
    have h1Sub : aleph1In M.carrier ⊆ κ := fun z hz =>
      h2Sub (isOrdinal_aleph2In.isTransitive _
        (mem_cardSuccIn_of_isOrdinal (aleph1In_mem (M := M.carrier)) isOrdinal_aleph1In) hz)
    have hSuccEq : cardSuccIn MG κ = cardSuccIn M.carrier κ :=
      aleph2CC_and_countablyClosed_preserves_cardSuccIn M poset hClosed hcc hG hκM hκCardM h1Sub
    rw [hSuccEq]
    have hBound := forcing_powersetIn_bound M poset hG hκM
    have hPκInjκ : HasInjectionIn M.carrier (ZFSet.prod poset.P κ) κ :=
      hasInjectionIn_trans (TransitiveModel.prod_mem poset.P_mem hκM)
        (TransitiveModel.prod_mem hκM hκM) hκM
        (hasInjectionIn_prod_map poset.P_mem hκM hκM hκM
          (hasInjectionIn_trans poset.P_mem aleph2In_mem hκM hSize
            (hasInjectionIn_of_subset aleph2In_mem h2Sub))
          (hasInjectionIn_refl hκM))
        (hasInjectionIn_card_prod_self hκM hκCardM hWκ)
    have hPowM : HasInjectionIn M.carrier
        (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P κ))
        (cardSuccIn M.carrier κ) :=
      hasInjectionIn_trans
        (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hκM))
        (TransitiveModel.powersetIn_mem hκM) (cardSuccIn_mem hκM)
        (hasInjectionIn_powersetIn_of_hasInjectionIn (TransitiveModel.prod_mem poset.P_mem hκM) hκM
          hPκInjκ)
        (hGCH κ hκM hκCardM hWκ)
    obtain ⟨f, hfM, hfInj⟩ := hPowM
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hκMG)
      (hSub (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hκM)))
      (hSub (cardSuccIn_mem hκM)) hBound ⟨f, hSub hfM, hfInj⟩

end GchPreservation

end TopologyByExample.Forcing
