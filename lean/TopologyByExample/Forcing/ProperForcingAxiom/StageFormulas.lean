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
public import TopologyByExample.Forcing.ProperForcingAxiom.Stages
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
# Formulas for the iterands

Formulas which define the names of the iterands from the function and the earlier stage.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Formula defining `pfaStageB M f β P le` with parameter indices for
`f, β, P, le, out, trivConst`. -/
def ZFFormula.isPfaStageBF (if_ iβ iP iLe iB iTrivB : ℕ) : ZFFormula :=
  .or (.ex (.ex (.ex (.and (isPfaStageTripleF (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)
        (isNicePoolInsertF (iP + 3) 2 0 (iB + 3))))))
    (.and (.not (.ex (.ex (.ex (isPfaStageTripleF (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))))
      (.eq iB iTrivB))

/-- Formula defining `pfaStageQP M f β P le` with parameter indices for
`f, β, P, le, out, trivConst`. -/
def ZFFormula.isPfaStageQPF (if_ iβ iP iLe iQP iTrivQP : ℕ) : ZFFormula :=
  .or (.ex (.ex (isPfaStageTripleF (if_ + 2) (iβ + 2) (iP + 2) (iLe + 2) (iQP + 2) 1 0)))
    (.and (.not (.ex (.ex (.ex (isPfaStageTripleF (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))))
      (.eq iQP iTrivQP))

/-- Formula defining `pfaStageQle M f β P le` with parameter indices for
`f, β, P, le, out, trivConst`. -/
def ZFFormula.isPfaStageQleF (if_ iβ iP iLe iQle iTrivQle : ℕ) : ZFFormula :=
  .or (.ex (.ex (isPfaStageTripleF (if_ + 2) (iβ + 2) (iP + 2) (iLe + 2) 1 (iQle + 2) 0)))
    (.and (.not (.ex (.ex (.ex (isPfaStageTripleF (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))))
      (.eq iQle iTrivQle))

theorem realize_isPfaStageBF {M : Set ZFSet.{u}} [TransitiveModel M]
    {if_ iβ iP iLe iB iTrivB : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfM : ρ if_ ∈ M) (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M) (hBM : ρ iB ∈ M)
    (hTriv : ρ iTrivB = trivB) :
    Realize M (ZFFormula.isPfaStageBF if_ iβ iP iLe iB iTrivB) ρ ↔
      ρ iB = pfaStageB M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF
        (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))) ρ ↔
        PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, h1, Qle, h2, Qone, h3, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa only [envCons_succ] using hLeM) h1 h2 h3).mp hR
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      exact ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
          (by simpa only [envCons_succ] using hLeM) h1 h2 h3).mpr ⟨hfFn, hMem, hGood⟩⟩
  unfold ZFFormula.isPfaStageBF
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, hTriv]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).2.2.2]
    constructor
    · rintro ⟨QP', h1', Qle', h2', Qone', h3', hR⟩
      rw [realize_and, realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa only [envCons_succ] using hLeM) h1' h2' h3',
        realize_isNicePoolInsertF (by simpa using hPM) h1' h3' (by simpa using hBM)] at hR
      have hTEq := hfFn.2 (ρ iβ) _ _ hR.1.2.1 hMem
      obtain ⟨h12, hEq3⟩ := ZFSet.pair_inj.mp hTEq
      obtain ⟨hEq1, _⟩ := ZFSet.pair_inj.mp h12
      have hB : ρ iB = insert Qone' (niceNamePool M (ρ iP) QP') := hR.2
      simp only [envCons_zero, envCons_succ] at hEq1 hEq3
      rw [hB, hEq1, hEq3]
    · intro hEq
      refine ⟨QP, h1, Qle, h2, Qone, h3, ?_⟩
      rw [realize_and, realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa only [envCons_succ] using hLeM) h1 h2 h3,
        realize_isNicePoolInsertF (by simpa using hPM) h1 h3 (by simpa using hBM)]
      exact ⟨⟨hfFn, hMem, hGood⟩, hEq⟩
  · rw [(pfaStageNotGood_eq hG).2.2.2]
    simp only [hG, not_false_eq_true, true_and]
    exact ⟨fun h => h.elim (fun ⟨QP', h1', Qle', h2', Qone', h3', hR⟩ => by
      exfalso; apply hG
      rw [realize_and, realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa only [envCons_succ] using hLeM) h1' h2' h3'] at hR
      exact ⟨hR.1.1, QP', Qle', Qone', hR.1.2.1, hR.1.2.2⟩) id, Or.inr⟩

theorem realize_isPfaStageQPF {M : Set ZFSet.{u}} [TransitiveModel M]
    {if_ iβ iP iLe iQP iTrivQP : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfM : ρ if_ ∈ M) (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M) (hQPM : ρ iQP ∈ M)
    (hTriv : ρ iTrivQP = trivQP) :
    Realize M (ZFFormula.isPfaStageQPF if_ iβ iP iLe iQP iTrivQP) ρ ↔
      ρ iQP = pfaStageQP M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF
        (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))) ρ ↔
        PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, h1, Qle, h2, Qone, h3, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa only [envCons_succ] using hLeM) h1 h2 h3).mp hR
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      exact ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
          (by simpa only [envCons_succ] using hLeM) h1 h2 h3).mpr ⟨hfFn, hMem, hGood⟩⟩
  unfold ZFFormula.isPfaStageQPF
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, hTriv]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨_, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).1]
    constructor
    · rintro ⟨Qle', h2', Qone', h3', hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) (by simpa using hQPM) h2' h3').mp hR
      have hTEq := hfFn.2 (ρ iβ) _ _ hR'.2.1 hMem
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).1
    · intro hEq
      exact ⟨Qle, h2, Qone, h3, (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) (by simpa using hQPM) h2 h3).mpr
        (by simpa only [envCons_succ, hEq, envCons_zero] using ⟨hfFn, hMem, hGood⟩)⟩
  · rw [(pfaStageNotGood_eq hG).1]
    simp only [hG, not_false_eq_true, true_and]
    exact ⟨fun h => h.elim (fun ⟨Qle', h2', Qone', h3', hR⟩ => by
      exfalso; apply hG
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) (by simpa using hQPM) h2' h3').mp hR
      exact ⟨hR'.1, ρ iQP, Qle', Qone', hR'.2.1, hR'.2.2⟩) id, Or.inr⟩

theorem realize_isPfaStageQleF {M : Set ZFSet.{u}} [TransitiveModel M]
    {if_ iβ iP iLe iQle iTrivQle : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfM : ρ if_ ∈ M) (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M) (hQleM : ρ iQle ∈ M)
    (hTriv : ρ iTrivQle = trivQle) :
    Realize M (ZFFormula.isPfaStageQleF if_ iβ iP iLe iQle iTrivQle) ρ ↔
      ρ iQle = pfaStageQle M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF
        (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))) ρ ↔
        PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, h1, Qle, h2, Qone, h3, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa only [envCons_succ] using hLeM) h1 h2 h3).mp hR
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      exact ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
          (by simpa only [envCons_succ] using hLeM) h1 h2 h3).mpr ⟨hfFn, hMem, hGood⟩⟩
  unfold ZFFormula.isPfaStageQleF
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, hTriv]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, _, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).2.1]
    constructor
    · rintro ⟨QP', h1', Qone', h3', hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1' (by simpa using hQleM) h3').mp hR
      have hTEq := hfFn.2 (ρ iβ) _ _ hR'.2.1 hMem
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).2
    · intro hEq
      exact ⟨QP, h1, Qone, h3, (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1 (by simpa using hQleM) h3).mpr
        (by simpa only [envCons_succ, envCons_zero, hEq] using ⟨hfFn, hMem, hGood⟩)⟩
  · rw [(pfaStageNotGood_eq hG).2.1]
    simp only [hG, not_false_eq_true, true_and]
    exact ⟨fun h => h.elim (fun ⟨QP', h1', Qone', h3', hR⟩ => by
      exfalso; apply hG
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1' (by simpa using hQleM) h3').mp hR
      exact ⟨hR'.1, QP', ρ iQle, Qone', hR'.2.1, hR'.2.2⟩) id, Or.inr⟩

end

end TopologyByExample.Forcing
