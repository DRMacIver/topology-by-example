/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.LinearAlgebra.UnitaryGroup
public import Mathlib.LinearAlgebra.Matrix.PosDef
public import Mathlib.Topology.Instances.Matrix

/-!
# Real trace on finite unitary groups

Real trace is conjugacy invariant and is strictly maximal at the identity.
We use this to select representatives of cosets of closed subgroups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

open Matrix
open scoped ComplexOrder Matrix.Norms.L2Operator

variable {n : Type} [Fintype n]

local notation "M" => Matrix n n ℂ
local notation "U" => unitaryGroup n ℂ

/-- The real part of the trace. -/
noncomputable def value (A : M) : ℝ := A.trace.re

@[fun_prop]
theorem continuous_value : Continuous (value (n := n)) :=
  Complex.continuous_re.comp continuous_id.matrix_trace

theorem value_sub (A B : M) : value (A - B) = value A - value B := by
  simp [value]

theorem value_smul (t : ℝ) (A : M) : value (t • A) = t * value A := by
  simp [value, trace_smul]

theorem value_neg (A : M) : value (-A) = -value A := by
  simp [value]

variable [DecidableEq n]

theorem value_conj (a b : U) : value (b * a * b⁻¹).val = value a.val := by
  change value (b.val * a.val * b⁻¹.val) = _
  unfold value
  rw [trace_mul_comm, ← Matrix.mul_assoc, show b⁻¹.val * b.val = (1 : M) from b.property.1,
    Matrix.one_mul]

omit [DecidableEq n] in
/-- Positivity of the trace pairing. -/
theorem eq_zero_of_trace_nonpos {A : M} (h : value (Aᴴ * A) ≤ 0) : A = 0 := by
  have hn := (posSemidef_conjTranspose_mul_self A).trace_nonneg
  rw [← trace_conjTranspose_mul_self_eq_zero_iff]
  exact Complex.ext (le_antisymm h (Complex.nonneg_iff.mp hn).1)
    (Complex.nonneg_iff.mp hn).2.symm

/-- The identity is the only unitary matrix with real trace at least the dimension. -/
theorem eq_one_of_value {a : U} (h : value (1 : M) ≤ value a.val) : a = 1 := by
  apply Subtype.ext
  change a.val = 1
  apply sub_eq_zero.mp
  apply eq_zero_of_trace_nonpos
  have hu : a.valᴴ * a.val = 1 := a.property.1
  rw [conjTranspose_sub, conjTranspose_one, sub_mul, mul_sub, hu, mul_one, one_mul,
    value_sub, value_sub, value_sub, show value a.valᴴ = value a.val by simp [value]]
  linarith

/-- A point maximizing real trace on its right coset. -/
def Peak (D : Subgroup U) (a : U) : Prop :=
  ∀ d ∈ D, value (a * d).val ≤ value a.val

/-- An element of the subgroup preserves maxima by conjugation. -/
theorem Peak.conj {D : Subgroup U} {a : U} (ha : Peak D a)
    {b : U} (hb : b ∈ D) : Peak D (b * a * b⁻¹) := by
  intro d hd
  have h := ha (b⁻¹ * d * b) (D.mul_mem (D.mul_mem (D.inv_mem hb) hd) hb)
  rw [← value_conj (a * _) b, ← value_conj a b] at h
  simpa only [mul_assoc, mul_inv_cancel, mul_one] using h

end TopologyByExample.HereditaryNss
