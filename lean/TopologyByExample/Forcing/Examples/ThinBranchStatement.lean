/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Truth
public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Definability.PureNotions

/-!
# A parameter-free sparse-family principle

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.ThinBranch

variable (T : Set ZFSet.{0}) (w I D : ZFSet.{0})

/-- Requirements on the possible ranges. -/
def Candidates : Prop :=
  HasInjectionIn T w I ∧ ∀ b ∈ D, b ⊆ I ∧ (∃ i ∈ I, i ∈ b) ∧ HasInjectionIn T b w

/-- Each countable alphabet catches only countably many ranges. -/
def Few : Prop :=
  ∀ S ∈ T, S ⊆ I → HasInjectionIn T S w →
    ∃ A ∈ T, HasInjectionIn T A w ∧ ∀ b ∈ D, b ⊆ S → b ∈ A

/-- The sparse-family principle over a model. -/
def Statement : Prop :=
  ∃ I ∈ T, ∃ B ∈ T, Candidates T w I B ∧ Few T w I B ∧ ¬ HasInjectionIn T B I

open PureDelta0

theorem candidates_def (w I D : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Candidates T (ρ w) (ρ I) (ρ D)) :=
  (PureFormula.hasInjectionIn w I).and (PureFormula.ball D
    ((subset 0 (I + 1)).toPureFormula.and
      ((bex (I + 1) (mem 0 1)).toPureFormula.and (PureFormula.hasInjectionIn 0 (w + 1)))))

private theorem few_def (w I B : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Few T (ρ w) (ρ I) (ρ B)) :=
  PureFormula.all ((subset 0 (I + 1)).toPureFormula.imp
    ((PureFormula.hasInjectionIn 0 (w + 1)).imp
      (PureFormula.ex ((PureFormula.hasInjectionIn 0 (w + 2)).and
        (ball (B + 2) ((subset 0 2).imp (mem 0 1))).toPureFormula))))

private theorem statement_def (w : ℕ) :
    PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦ Statement T (ρ w)) :=
  PureFormula.ex (PureFormula.ex ((candidates_def (w + 2) 1 0).and
    ((few_def (w + 2) 1 0).and (PureFormula.hasInjectionIn 0 1).not)))

theorem sentence_of {P : Set ZFSet.{0} → ZFSet.{0} → Prop}
    (h : PureFormula (fun T ρ ↦ P T (ρ 0))) :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ T : Set ZFSet.{0}, ∀ [TransitiveModel T], Satisfies T φ ↔ P T ZFSet.omega := by
  let Q (T : Set ZFSet.{0}) := ∃ w ∈ T, w = ZFSet.omega ∧ P T w
  have he : PureFormula (fun T : Set ZFSet.{0} ↦ fun _ ↦ Q T) :=
    PureFormula.ex ((isOmega 0).toPureFormula.and h)
  obtain ⟨φ, hφ⟩ := he.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun T _ ↦ ?_⟩
  apply (realize_closeAll (nonempty (M := T)) φ.freeBound φ (Q T)
    (hφ T trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem T)).trans
  exact ⟨by rintro ⟨_, _, rfl, hp⟩; exact hp, fun hp ↦ ⟨_, omega_mem, rfl, hp⟩⟩

theorem statement_sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ T : Set ZFSet.{0}, ∀ [TransitiveModel T], Satisfies T φ ↔ Statement T ZFSet.omega :=
  sentence_of (statement_def 0)

end TopologyByExample.Forcing.ThinBranch
