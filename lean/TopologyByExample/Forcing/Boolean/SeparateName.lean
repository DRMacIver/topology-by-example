/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Language
public import TopologyByExample.Forcing.Capture.Frame.Formula.Membership

/-!
# Separation on forcing names

Separate from a named set by a uniform formula with an arbitrary environment
of named parameters. The first variable of the formula ranges over members
of the set, and the remaining variables name the parameters in order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TreePoset TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Φ : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop}

/-- Keep only the first variable free and use the remaining entries as parameters. -/
theorem TreePoset.Uniform.specialize (h : Uniform Φ) {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ V) : Definable1 V fun x ↦ Φ V (envCons x ρ) := by
  obtain ⟨φ, hφ⟩ := h
  let f : ℕ → ℕ := fun | 0 => 0 | i + 1 => 2 * i + 1
  refine ⟨φ.reindex f, ρ, hρ, fun e he ↦ ?_⟩
  have hm : ∀ i, envCons (e 0) ρ i ∈ V := by
    rintro (_ | i)
    · exact he 0
    exact hρ i
  change Φ V (envCons (e 0) ρ) ↔ _
  rw [realize_reindex, ← hφ V _ hm]
  exact iff_of_eq (congrArg (Realize V φ) (funext fun i ↦ by
    cases i
    · exact (interleave_even e ρ 0).symm
    simp [f]))

/-- Separation with a parameter list is a uniformly definable term. -/
theorem CaptureFormula.Term.separate (h : Uniform Φ) :
    CaptureFormula.Term fun V _ ρ ↦
      ZFSet.sep (fun x ↦ Φ V (envCons x fun i ↦ ρ (i + 1))) (ρ 0) := by
  refine CaptureFormula.Term.of_mem (fun _ _ _ hρ ↦
    sep_mem_of_definable (h.specialize (fun i ↦ hρ (i + 1))) (hρ 0)) ?_
  simp only [ZFSet.mem_sep]
  refine Uniform.and (CaptureFormula.mem (.var 0) (.var 1)) ?_
  exact (h.reindex (fun | 0 => 0 | i + 1 => i + 2)).of_iff fun V _ e _ ↦
    iff_of_eq (congrArg (Φ V) (funext fun i ↦ by cases i <;> rfl))

namespace ForcingPoset.Name

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- The subset defined in the extension by the formula with the supplied names. -/
def separate (A : P.Name) (ρ : ℕ → P.Name) (h : Uniform Φ) : P.Name :=
  P.nameOfTerm (A.cons ρ) _ (CaptureFormula.Term.separate h)

@[forcing_simps]
theorem eval_separate (A : P.Name) (ρ : ℕ → P.Name) (h : Uniform Φ) (hg : IsGeneric P G) :
    (A.separate ρ h).eval hg =
      ZFSet.sep (fun x ↦ Φ (M.extend P hg).carrier (envCons x fun i ↦ (ρ i).eval hg))
        (A.eval hg) :=
  P.eval_nameOfTerm (A.cons ρ) _ (CaptureFormula.Term.separate h) hg

end ForcingPoset.Name

end TopologyByExample.Forcing
