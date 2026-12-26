/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Uniform
public import TopologyByExample.Forcing.Capture.Frame.Formula.Operations
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Mix

/-!
# Uniform definitions of the forcing relation in successive universes

When the forcing order is itself constructed in a generic extension,
both the parameters and the universe of the forcing relation vary.
A single formula works throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureCanonical

open TransitiveModel TreePoset CaptureFormula CaptureIteration

/-- A name has a set of subnames closed under passing to entries. -/
theorem name : Uniform.{u} fun _ _ ρ ↦ IsName (ρ 0) (ρ 1) :=
  Uniform.isName

/-- The atomic forcing relation for equality has no parameters. -/
theorem equal : Uniform.{u} fun V _ ρ ↦
    UniformForcesEq V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) :=
  Uniform.forcesEq

/-- The atomic forcing relation for membership has no parameters. -/
theorem belongs : Uniform.{u} fun V _ ρ ↦
    UniformForcesMem V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) :=
  Uniform.forcesMem

/-- Uniformity of forcing with the carrier and order as variables. -/
theorem forcing (φ : ZFFormula) (A L p : ℕ) (σ : ℕ → ℕ) :
    Uniform.{u} fun V _ ρ ↦ UniformForces V (ρ A) (ρ L) φ (ρ p) (ρ ∘ σ) :=
  Uniform.forcing φ A L p σ

/-- The four-name forcing test as a predicate in the surrounding universe. -/
theorem forced (R : Requirement.{u}) (A L p a b c d : ℕ) :
    Uniform.{u} fun V _ ρ ↦ R.Forced V (ρ A) (ρ L) (ρ p) (ρ a) (ρ b) (ρ c) (ρ d) := by
  refine R.uniform.forced_terms (.var A) (.var L) (.var p)
    (e := fun _ _ ρ ↦ Requirement.env (ρ a) (ρ b) (ρ c) (ρ d)) ?_
  rintro (_ | _ | _ | _)
  exacts [.var a, .var b, .var c, .var d]

end TopologyByExample.Forcing.CaptureCanonical
