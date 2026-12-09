/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Angle
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# Shared definitions for the cofinally Polish `C_p(X, [0, 1])` files

* `OmegaFull X`: the space `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`,
  that is, every function from a countable subset of `X` to `[0, 1]` is the restriction of a
  continuous function `X → [0, 1]`. The target is given as a function on all of `X`, of which
  only the values on the countable set matter.
* `angleOf`: the map `[0, 1] → ℝ / 2πℤ`, `x ↦ 2πx`, which wraps the
  interval once around the circle.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.CpIntervalPseudocompact

/-- The space `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`: every function on a countable subset of
`X` extends to a continuous function `X → [0, 1]`. -/
def OmegaFull (X : Type) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, A.Countable → ∀ s : X → Icc (0 : ℝ) 1,
    ∃ f : OpenProblems.QagtPartQ3.CpUnitInterval X, ∀ x ∈ A, f.val x = s x

/-- The map `[0, 1] → ℝ / 2πℤ` sending `x` to the angle `2πx`. -/
def angleOf (x : Icc (0 : ℝ) 1) : Real.Angle := ((2 * Real.pi * x : ℝ) : Real.Angle)

end TopologyByExample.CpIntervalPseudocompact
