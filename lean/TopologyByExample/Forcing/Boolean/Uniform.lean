/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Boolean.Definable
public import TopologyByExample.Forcing.Capture.Frame.Formula.Terms
public import TopologyByExample.Forcing.Iteration.UniformForces
import TopologyByExample.Forcing.FormulaMeta.HTheta

/-!
# Writing forcing assertions inside another forcing language

The ground universe, the order, the condition and all the names may
vary. A single formula defines forcing with these arguments, so an
iterand can itself be specified by a forcing assertion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
The uniform forcing argument was revised by Codex (OpenAI's AI model) working under the
direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePoset.Uniform

open TransitiveModel

open CaptureFormula

/-- A name has a set of subnames closed under passing to entries. -/
theorem isName : Uniform.{u} fun _ _ ρ ↦ IsName (ρ 0) (ρ 1) :=
  FormulaMeta.u_isName

/-- The atomic forcing relation for equality has no parameters. -/
theorem forcesEq : Uniform.{u} fun V _ ρ ↦
    UniformForcesEq V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) :=
  of_pure (PureFormula.uniformForces_pair (.eq 0 1))

/-- The atomic forcing relation for membership has no parameters. -/
theorem forcesMem : Uniform.{u} fun V _ ρ ↦
    UniformForcesMem V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) :=
  of_pure (PureFormula.uniformForces_pair (.mem 0 1))

/-- Uniformity of forcing with the carrier and order as variables. -/
theorem forcing (φ : ZFFormula) (A L p : ℕ) (σ : ℕ → ℕ) :
    Uniform.{u} fun V _ ρ ↦ UniformForces V (ρ A) (ρ L) φ (ρ p) (ρ ∘ σ) :=
  of_pure (PureFormula.uniformForces φ A L p σ)

variable {A L p : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
  {e : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ℕ → ZFSet.{u}}
  {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}

/-- Express a forcing assertion on terms, with arbitrary names as parameters. -/
theorem forced_terms (h : Uniform R) (ha : Term A) (hl : Term L) (hp : Term p) (he : Terms e) :
    Uniform fun V _ ρ ↦ h.Forced V (A V ρ) (L V ρ) (p V ρ) (e V ρ) := by
  have hh := (forcing h.choose 0 1 2 (· + 3)).substitute
    (.cons ha (.cons hl (.cons hp he)))
  exact hh.of_iff fun _ _ _ _ ↦ Iff.rfl

end TopologyByExample.Forcing.TreePoset.Uniform
