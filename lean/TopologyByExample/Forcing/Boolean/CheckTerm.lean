/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Names.Check
public import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Check names as uniform terms

Allow the greatest condition to be a variable. This matters when
one order is defined in an extension by another and when comparing
forcing assertions in different transitive models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFormula

open TransitiveModel

open TreePoset

variable {Δ : Set ZFSet.{u} → Prop}

private theorem checked_approx : UniformOver Δ fun _ _ ρ ↦
    IsWfRecApprox (checkStep (ρ 1)) (ρ 0) := by
  have hf : UniformOver Δ fun _ _ ρ ↦ IsFunction (ρ 0) :=
    .bounded (pureDelta0_isFunction 0)
  unfold IsWfRecApprox ZFSet.IsTransitive checkStep
  uform_auto [hf]

/-- The check-name operation is uniform in the top condition. -/
theorem uniform_check_over : UniformOver Δ fun _ _ ρ ↦ ρ 0 = check (ρ 1) (ρ 2) := by
  have he : UniformOver Δ fun V _ ρ ↦ ∃ f ∈ V,
      IsWfRecApprox (checkStep (ρ 1)) f ∧ ρ 2 ∈ dom f ∧ ρ 0 = apply f (ρ 2) := by
    refine CaptureFormula.ex (((checked_approx (Δ := Δ)).reindex (fun | 0 => 0 | _ => 2)).and ?_)
    uform_auto
  refine he.of_iff fun V _ ρ hρ ↦ ?_
  refine ⟨fun ⟨f, _, hf, ha, hh⟩ ↦ hh.trans (hf.apply_eq ha), fun h ↦ ?_⟩
  obtain ⟨f, hf, ha, hx⟩ := exists_wfRecApprox_mem
    (fun _ _ _ hr ↦ prod_mem (ran_mem hr) (singleton_mem (hρ 1)))
    (definable3_checkStep (hρ 1)) (hρ 2)
  exact ⟨_, hf, ha, hx, h.trans (ha.apply_eq hx).symm⟩

/-- A check name for a term, using the specified greatest condition. -/
theorem TermOver.checkName {t s : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V],
    (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : TermOver Δ t) (hs : TermOver Δ s) :
    TermOver Δ fun V _ ρ ↦ check (t V ρ) (s V ρ) :=
  ⟨fun V _ ρ hρ ↦ check_mem (ht.mem V ρ hρ) (hs.mem V ρ hρ),
    app₃ (R := fun _ _ x y z ↦ x = check y z) uniform_check_over (.var 0) ht.shift hs.shift⟩

theorem uniform_check : Uniform.{u} fun _ _ ρ ↦ ρ 0 = check (ρ 1) (ρ 2) :=
  uniform_check_over

theorem Term.checkName {t s : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ check (t V ρ) (s V ρ) := TermOver.checkName ht hs

end TopologyByExample.Forcing.CaptureFormula
