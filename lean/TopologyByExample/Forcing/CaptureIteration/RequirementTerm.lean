/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Uniform
public import TopologyByExample.Forcing.CaptureIteration.Formula
public import TopologyByExample.Forcing.FormulaMeta.Combinators

/-!
# Uniform requirements in ground and extension formulas

Use a requirement directly on terms in a fixed ground model or
assert it in a generic extension with the forcing order and all four
names given as variables.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Requirement

open TransitiveModel

open TreePoset CaptureFormula FormulaMeta

variable {V : Set ZFSet.{u}} [TransitiveModel V] (R : Requirement.{u})

/-- Definability of the test on arbitrary ground terms. -/
theorem test_def {a b c d : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ha : DefTerm V a)
    (hb : DefTerm V b) (hc : DefTerm V c) (hd : DefTerm V d) :
    DefinablePred V fun ρ ↦ R.test V (a ρ) (b ρ) (c ρ) (d ρ) :=
  (uniform_toDefinablePred R.uniform V).substitute
    (.cons ha (.cons hb (.cons hc (.last hd))))

/-- Definability of forcing the test across all transitive models. -/
theorem uniform_forced : Uniform.{u} fun V _ ρ ↦
    R.Forced V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  refine R.uniform.forced_terms (.var 0) (.var 1) (.var 2)
    (e := fun _ _ ρ ↦ env (ρ 3) (ρ 4) (ρ 5) (ρ 6)) ?_
  rintro (_ | _ | _ | _)
  exacts [.var 3, .var 4, .var 5, .var 6]

end TopologyByExample.Forcing.CaptureIteration.Requirement
