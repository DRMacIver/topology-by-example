/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerPlane
public import TopologyByExample.Theorems.SparseTwin034
import TopologyByExample.Spaces.CWPowerParity
import all TopologyByExample.Theorems.Consolidated.ComplexPlane

/-!
# Lefschetz numbers on the suspension of the complex projective plane

Suspension moves the two positive generators to degrees three and five.
Their integral multipliers determine both the Lefschetz number and the
action on homology modulo two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWPower

open ComplexPlane

/-- The suspension of the complex projective plane. -/
public abbrev Negative := CWSuspension Plane

attribute [local instance] plane_t2 plane_compact plane_path

private instance : SimplyConnectedSpace Negative := CWSuspension.simplyConnected

/-- The suspended projective line accounts for the third homology group. -/
public def negativeThird (R : Type) [CommRing R] : SingularHomology R Negative 3 ≃ₗ[R] R :=
  (CWSuspension.shift R (show 1 ≤ 2 by decide)).trans (plane_coefficients R).2.1.some

/-- The top cell accounts for the fifth homology group. -/
public def negativeFifth (R : Type) [CommRing R] : SingularHomology R Negative 5 ≃ₗ[R] R :=
  (CWSuspension.shift R (show 1 ≤ 4 by decide)).trans (plane_coefficients R).2.2.1.some

private theorem vanish (R : Type) [CommRing R] (n : ℕ) (h₀ : n ≠ 0) (h₃ : n ≠ 3) (h₅ : n ≠ 5) :
    Subsingleton (SingularHomology R Negative n) := by
  match n with
  | 0 => contradiction
  | 1 =>
    have := CWSuspension.lower_contractible (X := Plane)
    have := CWSuspension.upper_contractible (X := Plane)
    have := pathConnectedSpace_of_homotopyEquiv (CWSuspension.middleEquiv (Y := Plane))
    exact mayerVietoris_trivial_H1_of_pathConnected_inter R (CWSuspension.open_away 1)
      (CWSuspension.open_away 0) CWSuspension.cover
  | m + 2 =>
    have := (plane_coefficients R).2.2.2 (m + 1) (by omega) (by omega) (by omega)
    exact (CWSuspension.shift R (Nat.succ_pos m)).toEquiv.subsingleton

/-- Each nonzero integral homology group is infinite cyclic. -/
public theorem negative_free : TorsionFreeHomologySpace Negative := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  have aux (e : SingularHomology ℤ Negative n ≃ₗ[ℤ] ℤ) : x = 0 := by
    apply e.injective
    rw [map_zero]
    have he := congrArg e hx
    rw [map_nsmul, map_zero, nsmul_eq_mul] at he
    exact (mul_eq_zero.mp he).resolve_left (by exact_mod_cast hk)
  by_cases h₀ : n = 0
  · subst n
    exact aux (pathConnectedSingularHomologyZeroEquiv ℤ)
  by_cases h₃ : n = 3
  · subst n
    exact aux (negativeThird ℤ)
  by_cases h₅ : n = 5
  · subst n
    exact aux (negativeFifth ℤ)
  exact (vanish ℤ n h₀ h₃ h₅).elim _ _

private theorem trace_scalar (f : C(Negative, Negative)) (n : ℕ)
    (e : SingularHomology ℚ Negative n ≃ₗ[ℚ] ℚ) (a : ℤ)
    (h : (singularHomologyMap ℚ f n).hom = a • LinearMap.id) : tr f n = (a : ℚ) := by
  have : Module.Finite ℚ (SingularHomology ℚ Negative n) := Module.Finite.equiv e.symm
  rw [tr, h, map_zsmul, LinearMap.trace_id, e.finrank_eq, Module.finrank_self, Nat.cast_one,
    zsmul_eq_mul, mul_one]

private theorem number (f : C(Negative, Negative)) :
    Lefschetz.number f = 1 - tr f 3 - tr f 5 := by
  rw [Lefschetz.number_eq_sum f 5 (fun n hn ↦ vanish ℚ n (by omega) (by omega) (by omega))]
  change (∑ n ∈ Finset.range (5 + 1), (-1 : ℚ) ^ n * tr f n) = _
  rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_one, trace_zero_degree,
    trace_vanish f 1 (vanish ℚ 1 (by decide) (by decide) (by decide)),
    trace_vanish f 2 (vanish ℚ 2 (by decide) (by decide) (by decide)),
    trace_vanish f 4 (vanish ℚ 4 (by decide) (by decide) (by decide))]
  ring

/-- The two integral multipliers give the action modulo two and the alternating trace. -/
public theorem negative_trace (f : C(Negative, Negative)) :
    ∃ a b : ℤ, (singularHomologyMap F f 3).hom = a • LinearMap.id ∧
      (singularHomologyMap F f 5).hom = b • LinearMap.id ∧
      Lefschetz.number f = 1 - (a : ℚ) - (b : ℚ) := by
  obtain ⟨a, ha⟩ := exists_scalar f 3 (negativeThird ℤ)
  obtain ⟨b, hb⟩ := exists_scalar f 5 (negativeFifth ℤ)
  obtain ⟨ha₂, haℚ⟩ := parity f 3 (negativeThird ℤ) a ha negative_free
  obtain ⟨hb₂, hbℚ⟩ := parity f 5 (negativeFifth ℤ) b hb negative_free
  refine ⟨a, b, ha₂, hb₂, ?_⟩
  rw [number, trace_scalar f 3 (negativeThird ℚ) a haℚ,
    trace_scalar f 5 (negativeFifth ℚ) b hbℚ]

/-- The Euler characteristic of the suspension is minus one. -/
public theorem negative_id : Lefschetz.number (ContinuousMap.id Negative) = -1 := by
  have h (n : ℕ) : (singularHomologyMap ℚ (ContinuousMap.id Negative) n).hom =
      (1 : ℤ) • LinearMap.id := by
    rw [singularHomologyMap_id, one_smul]
    rfl
  rw [number, trace_scalar _ 3 (negativeThird ℚ) 1 (h 3),
    trace_scalar _ 5 (negativeFifth ℚ) 1 (h 5)]
  norm_num

end TopologyByExample.CWPower
