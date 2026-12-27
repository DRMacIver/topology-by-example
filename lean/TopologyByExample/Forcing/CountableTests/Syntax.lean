/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTests.Statement
public import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# A sentence expressing the countable test principle

The only parameters to bind are ω and the two existential witnesses.
In particular the size of the witnessing set of rows is immaterial.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PropertyDCohen

open PureDelta0 TransitiveModel PsiCohen

private theorem many_def (w X Z i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Many (ρ w) (ρ X) (ρ Z) (ρ i)) :=
  ball w (bex (w + 1) ((mem 1 0).and
    ((mem 0 (Z + 2)).and (pair_mem (i + 2) 0 (X + 2)))))

private theorem meets_def (w X Z B : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Meets (ρ w) (ρ X) (ρ Z) (ρ B)) :=
  ball w (bex (w + 1) ((mem 1 0).and ((mem 0 (Z + 2)).and
    (bex (B + 2) (pair_mem 0 1 (X + 3))))))

private theorem gaps_def (w R B : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ GapsAt (ρ w) (ρ R) (ρ B)) :=
  bex w (ball (w + 1) (bex (B + 2) (ball 1
    ((mem 0 3).not.imp (pair_mem 1 0 (R + 4)).not))))

private theorem tests_def (w I R : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ TestsAt T (ρ w) (ρ I) (ρ R)) :=
  PureFormula.all (PureFormula.ex ((FormulaMeta.pf_hasInjectionIn 0 (w + 2)).and
    ((ball 0 ((subset 0 (I + 3)).and (gaps_def (w + 3) (R + 3) 0))).toPureFormula.and
      (PureFormula.all (((ball 1 (meets_def (w + 4) 3 1 0)).imp
        (bex (I + 3) (many_def (w + 4) 3 1 0))).toPureFormula)))))

private theorem principle_def (w : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ PrincipleAt T (ρ w)) :=
  PureFormula.ex (PureFormula.ex
    ((ball 1 (many_def (w + 3) 1 (w + 3) 0)).toPureFormula.and (tests_def (w + 2) 1 0)))

private def Expanded (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ PrincipleAt T w

/-- Uniform interpretation by one closed sentence. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ T : Set ZFSet.{0}, ∀ [TransitiveModel T], Satisfies T φ ↔ PrincipleAt T ZFSet.omega := by
  have he : PureFormula (fun T : Set ZFSet.{0} ↦ fun _ ↦ Expanded T) :=
    PureFormula.ex ((isOmega 0).toPureFormula.and (principle_def 0))
  obtain ⟨φ, hφ⟩ := he.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun T _ ↦ ?_⟩
  apply (realize_closeAll (nonempty (M := T)) φ.freeBound φ (Expanded T)
    (hφ T trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem T)).trans
  exact ⟨by rintro ⟨_, _, rfl, h⟩; exact h, fun h ↦ ⟨_, omega_mem, rfl, h⟩⟩

end TopologyByExample.Forcing.PropertyDCohen
