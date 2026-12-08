/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Interface
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Kronecker

/-!
# Uniform Kronecker theorem and an `ω₁`-indexed independent family in the circle

## Main results

* `torusChar_eq_one_of_linearIndependent`: at a `ℤ`-independent point of the torus, no
  nontrivial character takes the value `1`.
* `uniformKronecker`: for a `ℤ`-independent point `z` of the torus `Fin k → UnitAddCircle` and a
  nonempty open set `U`, there is `N` such that from every starting point `u` some `u + m • z`
  with `m ≤ N` lies in `U`.
* `exists_linearIndependent_omegaOne`: there is a `ℤ`-independent family `Ω → UnitAddCircle`.

## Proof

By Kronecker's theorem (`exists_nsmul_mem_of_isOpen`), for every `u` some `m • z` lies in the
open set `U - u`, so the open sets `{u | u + m • z ∈ U}`, `m ∈ ℕ`, cover the torus. By compactness
finitely many of them do, and `N` is the largest index used. The independent family comes from
`exists_linearIndependent_of_mk_le`: if `1` and the reals `θ α` are independent over `ℚ`, the
points `θ α mod 1` are independent over `ℤ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- At a `ℤ`-independent point of the torus no nontrivial character takes the value `1`. -/
theorem torusChar_eq_one_of_linearIndependent {k : ℕ} {z : Fin k → UnitAddCircle}
    (hz : LinearIndependent ℤ z) (n : Fin k → ℤ) (h : torusChar n z = 1) : n = 0 := by
  rw [torusChar_apply, ← Circle.coe_one, Circle.coe_inj, ← AddCircle.toCircle_zero] at h
  have h0 := AddCircle.injective_toCircle one_ne_zero h
  exact funext (Fintype.linearIndependent_iff.mp hz n h0)

/-- **Uniform Kronecker theorem.** -/
theorem uniformKronecker : UniformKronecker :=
  sorry

/-- An `ω₁`-indexed `ℤ`-independent family in the circle. -/
theorem exists_linearIndependent_omegaOne : ∃ z : Ω → UnitAddCircle, LinearIndependent ℤ z :=
  sorry

end TopologyByExample.OpenProblems.Solutions.MooreLSpace
