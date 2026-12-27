/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Normed.Operator.LinearIsometry
public import Mathlib.Topology.Algebra.Group.Defs

/-!
# Strongly continuous isometric linear actions

We record the pointwise continuity hypothesis, its consequence of joint
continuity and the restriction of an action along a continuous homomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Banach

/-- A strongly continuous isometric representation on a real normed space. -/
structure StrongLinearAction (G E : Type*) [Group G] [TopologicalSpace G]
    [NormedAddCommGroup E] [NormedSpace ℝ E] where
  /-- The acting operators. -/
  act : G → E →ₗᵢ[ℝ] E
  /-- The identity acts trivially. -/
  one_act : ∀ x, act 1 x = x
  /-- Products act by composition. -/
  mul_act : ∀ g h x, act (g * h) x = act g (act h x)
  /-- Continuity in the strong operator topology. -/
  continuous_act : ∀ x, Continuous fun g ↦ act g x

namespace StrongLinearAction

variable {G H E : Type*} [Group G] [TopologicalSpace G]
  [Group H] [TopologicalSpace H] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- For isometries, continuity of each orbit implies joint continuity. -/
theorem continuous (π : StrongLinearAction G E) :
    Continuous fun p : G × E ↦ π.act p.1 p.2 :=
  continuous_prod_of_continuous_lipschitzWith' _ 1
    (fun g ↦ (π.act g).isometry.lipschitzWith) π.continuous_act

/-- Restrict along a continuous group homomorphism. -/
def comp (π : StrongLinearAction G E) (f : H →* G) (hf : Continuous f) :
    StrongLinearAction H E where
  act h := π.act (f h)
  one_act x := by rw [map_one, π.one_act]
  mul_act a b x := by rw [map_mul, π.mul_act]
  continuous_act x := (π.continuous_act x).comp hf

/-- The orbit map of a vector, evaluated against a continuous linear functional. -/
def coefficient (π : StrongLinearAction G E) (v : E) (ψ : E →L[ℝ] ℝ) (g : G) : ℝ :=
  ψ (π.act g v)

/-- Matrix coefficients are continuous. -/
theorem continuous_coefficient (π : StrongLinearAction G E) (v : E) (ψ : E →L[ℝ] ℝ) :
    Continuous (π.coefficient v ψ) :=
  ψ.continuous.comp (π.continuous_act v)

end StrongLinearAction

end TopologyByExample.Banach
