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
theorem uniformKronecker : UniformKronecker := by
  intro k z hz U hU hne
  have hchar := torusChar_eq_one_of_linearIndependent hz
  obtain ⟨x, hx⟩ := hne
  have hcov : univ ⊆ ⋃ m : ℕ, {u : Fin k → UnitAddCircle | u + m • z ∈ U} := by
    intro u _
    have hU' : IsOpen ((u + ·) ⁻¹' U) := hU.preimage (continuous_const.add continuous_id)
    obtain ⟨m, -, hm⟩ := exists_nsmul_mem_of_isOpen hchar hU' ⟨x - u, by simpa using hx⟩ 0
    exact mem_iUnion.mpr ⟨m, hm⟩
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover _
    (fun m ↦ hU.preimage (continuous_id.add continuous_const)) hcov
  refine ⟨t.sup id, fun u ↦ ?_⟩
  obtain ⟨m, hmt, hm⟩ := mem_iUnion₂.mp (ht (mem_univ u))
  exact ⟨m, Finset.le_sup (f := id) hmt, hm⟩

/-- An `ω₁`-indexed `ℤ`-independent family in the circle. -/
theorem exists_linearIndependent_omegaOne : ∃ z : Ω → UnitAddCircle, LinearIndependent ℤ z := by
  have hmk : Cardinal.mk Ω ≤ Cardinal.continuum := by
    change Cardinal.mk (Ordinal.omega.{0} 1).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨θ, hθ⟩ := exists_linearIndependent_of_mk_le hmk
  refine ⟨fun α ↦ (θ α : UnitAddCircle), linearIndependent_iff'.mpr fun s g hsum i hi ↦ ?_⟩
  have hsum' : ((∑ j ∈ s, (g j : ℝ) * θ j : ℝ) : UnitAddCircle) = 0 := by
    rw [← hsum, QuotientAddGroup.mk_sum]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    rw [← zsmul_eq_mul, AddCircle.coe_zsmul]
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff _).mp hsum'
  have hk := kroneckerIndependent_finset hθ s (fun j ↦ g j) ⟨n, by
    rw [Finset.sum_coe_sort s (fun j ↦ (g j : ℝ) * θ j), ← hn, zsmul_one]⟩
  exact congrFun hk ⟨i, hi⟩

end TopologyByExample.OpenProblems.Solutions.MooreLSpace
