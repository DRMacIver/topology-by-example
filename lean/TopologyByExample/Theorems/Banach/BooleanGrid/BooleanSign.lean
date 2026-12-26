/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.LinearIsometry
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Algebra.Module.ZMod
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# Discrete sign representations of Boolean groups

An abelian group of exponent two is a vector space over the two-element
field. An algebraic linear functional therefore detects any prescribed
nonzero element. Interpreting its values as signs gives an isometric
representation on the real line for the discrete topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Multiplicative

namespace TopologyByExample.Banach

/-- A nonzero element of an abstract Boolean group acts by negation in
some one-dimensional real isometric action. -/
theorem exists_sign_representation {A : Type*} [AddCommGroup A] (h : ∀ x : A, -x = x)
    {x : A} (hx : x ≠ 0) :
    ∃ ρ : Multiplicative A → ℝ ≃ₗᵢ[ℝ] ℝ, (∀ v, ρ 1 v = v) ∧
      (∀ a b v, ρ (a * b) v = ρ a (ρ b v)) ∧ ∀ v, ρ (ofAdd x) v = -v := by
  let : Module (ZMod 2) A := AddCommGroup.zmodModule fun a ↦ by
    simpa only [two_nsmul, h a] using neg_add_cancel a
  obtain ⟨f, hf⟩ := Module.Projective.exists_dual_eq_one (ZMod 2) hx
  let ρ (g : Multiplicative A) : ℝ ≃ₗᵢ[ℝ] ℝ :=
    if f g.toAdd = 0 then LinearIsometryEquiv.refl ℝ ℝ else LinearIsometryEquiv.neg ℝ
  refine ⟨ρ, by simp [ρ], ?_, by simp [ρ, hf]⟩
  intro a b v
  have h₂ : ∀ c : ZMod 2, c = 0 ∨ c = 1 := by decide
  have ho : (1 : ZMod 2) + 1 = 0 := by decide
  rcases h₂ (f a.toAdd) with ha | ha <;> rcases h₂ (f b.toAdd) with hb | hb <;>
    simp [ρ, ha, hb, ho]

end TopologyByExample.Banach
