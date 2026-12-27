/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.GoodStages
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
public import TopologyByExample.Forcing.Submodels.FiniteCharacter
import TopologyByExample.Forcing.Boolean.Equality
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# The iterands guided by a Laver function

The names for the posets which the iteration uses at each stage, and their definability.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Forced poset carrier name at stage `β` of the Laver-guided CS iteration `pfaIterSpec M κ f`. -/
def pfaStageQP (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in if h : PFAStageGood M f β P le then h.2.choose else trivQP

/-- Forced poset order name at stage `β` of the Laver-guided CS iteration `pfaIterSpec M κ f`. -/
def pfaStageQle (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in if h : PFAStageGood M f β P le then h.2.choose_spec.choose else trivQle

/-- Forced poset top-element name at stage `β` of `pfaIterSpec M κ f`. -/
def pfaStageQone (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if h : PFAStageGood M f β P le then h.2.choose_spec.choose_spec.choose else trivQone

/-- Ambient name pool at stage `β` of the Laver-guided CS iteration `pfaIterSpec M κ f`. -/
def pfaStageB (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if _ : PFAStageGood M f β P le then
    insert (pfaStageQone M f β P le) (niceNamePool M P (pfaStageQP M f β P le))
  else trivB

theorem pfaStageGood_eq {M : Set ZFSet.{u}} [TransitiveModel M]
    {f β P le QP Qle Qone : ZFSet.{u}}
    (hfFn : IsFunction f)
    (hMem : ZFSet.pair β (ZFSet.pair (ZFSet.pair QP Qle) Qone) ∈ f)
    (hGood : IsGoodStageTriple M P le QP Qle Qone) :
    pfaStageQP M f β P le = QP ∧ pfaStageQle M f β P le = Qle ∧
    pfaStageQone M f β P le = Qone ∧
    pfaStageB M f β P le = insert Qone (niceNamePool M P QP) := by
  have hG : PFAStageGood M f β P le := ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
  have hSpec := hG.2.choose_spec.choose_spec.choose_spec
  have hTEq := hfFn.2 β _ _ hSpec.1 hMem
  obtain ⟨h12, h3⟩ := ZFSet.pair_inj.mp hTEq
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h12
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold pfaStageQP; simp only [hG, ↓reduceDIte]; exact h1
  · unfold pfaStageQle; simp only [hG, ↓reduceDIte]; exact h2
  · unfold pfaStageQone; simp only [hG, ↓reduceDIte]; exact h3
  · unfold pfaStageB pfaStageQP pfaStageQone; simp only [hG, ↓reduceDIte]
    exact congrArg₂ insert h3 (congrArg (niceNamePool M P) h1)

theorem pfaStageNotGood_eq {M : Set ZFSet.{u}} [TransitiveModel M] {f β P le : ZFSet.{u}}
    (hNot : ¬ PFAStageGood M f β P le) :
    pfaStageQP M f β P le = trivQP ∧ pfaStageQle M f β P le = trivQle ∧
    pfaStageQone M f β P le = trivQone ∧ pfaStageB M f β P le = trivB := by
  unfold pfaStageQP pfaStageQle pfaStageQone pfaStageB
  simp only [hNot, ↓reduceDIte, and_self]

theorem triple_components_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {f β QP Qle Qone : ZFSet.{u}} (hfM : f ∈ M)
    (hMem : ZFSet.pair β (ZFSet.pair (ZFSet.pair QP Qle) Qone) ∈ f) :
    QP ∈ M ∧ Qle ∈ M ∧ Qone ∈ M := by
  have htM := oca_snd_mem_of_pair_mem (TransitiveModel.trans hfM hMem)
  have hwM := oca_fst_mem_of_pair_mem htM
  exact ⟨oca_fst_mem_of_pair_mem hwM, oca_snd_mem_of_pair_mem hwM, oca_snd_mem_of_pair_mem htM⟩

theorem pfaStageB_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {f : ZFSet.{u}} (hfM : f ∈ M) :
    DefinablePred M (fun ρ => ρ 3 = pfaStageB M f (ρ 0) (ρ 1) (ρ 2)) := by
  let params : ℕ → ZFSet.{u} := fun | 0 => f | _ => trivB
  let φ : ZFFormula :=
    .or (.ex (.ex (.ex (.and (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0)
          (ZFFormula.isNicePoolInsertF 5 2 0 9)))))
      (.and (.not (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0)))))
        (.eq 6 3))
  refine ⟨φ, params, fun i => by cases i <;> [exact hfM; exact trivB_mem], fun ρ hρ => ?_⟩
  have hfI : interleave ρ params 1 = f := by
    change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl
  have hTI : interleave ρ params 3 = trivB := by
    change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl
  have h0I : interleave ρ params 0 = ρ 0 := interleave_even ρ params 0
  have h2I : interleave ρ params 2 = ρ 1 := interleave_even ρ params 1
  have h4I : interleave ρ params 4 = ρ 2 := interleave_even ρ params 2
  have h6I : interleave ρ params 6 = ρ 3 := interleave_even ρ params 3
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0))))
        (interleave ρ params) ↔ PFAStageGood M f (ρ 0) (ρ 1) (ρ 2) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, hQPM, Qle, hQleM, Qone, hQoneM, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        hQPM hQleM hQoneM).mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I] at hR'
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      refine ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1 h2 h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I]
      exact ⟨hfFn, hMem, hGood⟩
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, h6I, hTI]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M f (ρ 0) (ρ 1) (ρ 2)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).2.2.2]
    constructor
    · intro hEq
      refine ⟨QP, h1, Qle, h2, Qone, h3, ?_⟩
      rw [realize_and, realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1 h2 h3,
        realize_isNicePoolInsertF (by simpa [h2I] using hρ 1) h1 h3 (by simpa [h6I] using hρ 3)]
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I]
      exact ⟨⟨hfFn, hMem, hGood⟩, hEq⟩
    · rintro ⟨QP', h1', Qle', h2', Qone', h3', hR⟩
      rw [realize_and, realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1' h2' h3',
        realize_isNicePoolInsertF (by simpa only [envCons_succ, h2I] using hρ 1) h1' h3'
          (by simpa only [envCons_succ, h6I] using hρ 3)] at hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR
      have hTEq := hfFn.2 (ρ 0) _ _ hR.1.2.1 hMem
      obtain ⟨h12, hEq3⟩ := ZFSet.pair_inj.mp hTEq
      obtain ⟨hEq1, _⟩ := ZFSet.pair_inj.mp h12
      rw [hR.2, hEq1, hEq3]
  · rw [(pfaStageNotGood_eq hG).2.2.2]
    simp only [hG, not_false_eq_true, true_and]
    constructor
    · intro hEq; exact Or.inr hEq
    · rintro (⟨QP', h1', Qle', h2', Qone', h3', hR⟩ | hEq)
      · exfalso; apply hG
        rw [realize_and, realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1' h2' h3'] at hR
        simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I] at hR
        exact ⟨hR.1.1, QP', Qle', Qone', hR.1.2.1, hR.1.2.2⟩
      · exact hEq

theorem pfaStageQP_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {f : ZFSet.{u}} (hfM : f ∈ M) :
    DefinablePred M (fun ρ => ρ 3 = pfaStageQP M f (ρ 0) (ρ 1) (ρ 2)) := by
  let params : ℕ → ZFSet.{u} := fun | 0 => f | _ => trivQP
  let φ : ZFFormula :=
    .or (.ex (.ex (ZFFormula.isPfaStageTripleF 3 2 4 6 8 1 0)))
      (.and (.not (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0)))))
        (.eq 6 3))
  refine ⟨φ, params, fun i => by cases i <;> [exact hfM; exact trivQP_mem], fun ρ hρ => ?_⟩
  have hfI : interleave ρ params 1 = f := by
    change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl
  have hTI : interleave ρ params 3 = trivQP := by
    change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl
  have h0I : interleave ρ params 0 = ρ 0 := interleave_even ρ params 0
  have h2I : interleave ρ params 2 = ρ 1 := interleave_even ρ params 1
  have h4I : interleave ρ params 4 = ρ 2 := interleave_even ρ params 2
  have h6I : interleave ρ params 6 = ρ 3 := interleave_even ρ params 3
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0))))
        (interleave ρ params) ↔ PFAStageGood M f (ρ 0) (ρ 1) (ρ 2) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, hQPM, Qle, hQleM, Qone, hQoneM, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        hQPM hQleM hQoneM).mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I] at hR'
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      refine ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1 h2 h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I]
      exact ⟨hfFn, hMem, hGood⟩
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, h6I, hTI]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M f (ρ 0) (ρ 1) (ρ 2)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).1]
    constructor
    · intro hEq
      refine ⟨Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
          (by simpa only [envCons_succ, h6I] using hρ 3) h2 h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I, hEq]
      exact ⟨hfFn, hMem, hGood⟩
    · rintro ⟨Qle', h2', Qone', h3', hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        (by simpa only [envCons_succ, h6I] using hρ 3) h2' h3').mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR'
      have hTEq := hfFn.2 (ρ 0) _ _ hR'.2.1 hMem
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).1
  · rw [(pfaStageNotGood_eq hG).1]
    simp only [hG, not_false_eq_true, true_and]
    constructor
    · intro hEq; exact Or.inr hEq
    · rintro (⟨Qle', h2', Qone', h3', hR⟩ | hEq)
      · exfalso; apply hG
        have hR' := (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
          (by simpa only [envCons_succ, h6I] using hρ 3) h2' h3').mp hR
        simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR'
        exact ⟨hR'.1, ρ 3, Qle', Qone', hR'.2.1, hR'.2.2⟩
      · exact hEq

theorem pfaStageQle_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {f : ZFSet.{u}} (hfM : f ∈ M) :
    DefinablePred M (fun ρ => ρ 3 = pfaStageQle M f (ρ 0) (ρ 1) (ρ 2)) := by
  let params : ℕ → ZFSet.{u} := fun | 0 => f | _ => trivQle
  let φ : ZFFormula :=
    .or (.ex (.ex (ZFFormula.isPfaStageTripleF 3 2 4 6 1 8 0)))
      (.and (.not (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0)))))
        (.eq 6 3))
  refine ⟨φ, params, fun i => by cases i <;> [exact hfM; exact trivQle_mem], fun ρ hρ => ?_⟩
  have hfI : interleave ρ params 1 = f := by
    change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl
  have hTI : interleave ρ params 3 = trivQle := by
    change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl
  have h0I : interleave ρ params 0 = ρ 0 := interleave_even ρ params 0
  have h2I : interleave ρ params 2 = ρ 1 := interleave_even ρ params 1
  have h4I : interleave ρ params 4 = ρ 2 := interleave_even ρ params 2
  have h6I : interleave ρ params 6 = ρ 3 := interleave_even ρ params 3
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0))))
        (interleave ρ params) ↔ PFAStageGood M f (ρ 0) (ρ 1) (ρ 2) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, hQPM, Qle, hQleM, Qone, hQoneM, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        hQPM hQleM hQoneM).mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I] at hR'
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      refine ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1 h2 h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I]
      exact ⟨hfFn, hMem, hGood⟩
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, h6I, hTI]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M f (ρ 0) (ρ 1) (ρ 2)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).2.1]
    constructor
    · intro hEq
      refine ⟨QP, h1, Qone, h3,
        (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
          h1 (by simpa only [envCons_succ, h6I] using hρ 3) h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I, hEq]
      exact ⟨hfFn, hMem, hGood⟩
    · rintro ⟨QP', h1', Qone', h3', hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        h1' (by simpa only [envCons_succ, h6I] using hρ 3) h3').mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR'
      have hTEq := hfFn.2 (ρ 0) _ _ hR'.2.1 hMem
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).2
  · rw [(pfaStageNotGood_eq hG).2.1]
    simp only [hG, not_false_eq_true, true_and]
    constructor
    · intro hEq; exact Or.inr hEq
    · rintro (⟨QP', h1', Qone', h3', hR⟩ | hEq)
      · exfalso; apply hG
        have hR' := (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
          h1' (by simpa only [envCons_succ, h6I] using hρ 3) h3').mp hR
        simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR'
        exact ⟨hR'.1, QP', ρ 3, Qone', hR'.2.1, hR'.2.2⟩
      · exact hEq

end

end TopologyByExample.Forcing
