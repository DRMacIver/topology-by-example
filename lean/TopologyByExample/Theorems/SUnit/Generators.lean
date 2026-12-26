/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SUnit.Supports

/-!
# S-units from a finitely generated subring

A finite set of generators in a number field is integral outside finitely many
finite places. The valuation rings outside this set contain the whole subring,
so all units of the subring have absolute value one there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set NumberField Polynomial

namespace TopologyByExample.UnitEquation

variable {K : Type*} [Field K] [NumberField K]

/-- A finite set of numbers is integral outside a finite set of places. -/
theorem exists_integral_support {t : Set K} (ht : t.Finite) :
    ∃ S : Finset (FinitePlace K), ∀ v : FinitePlace K, v ∉ S → ∀ x ∈ t, v x ≤ 1 := by
  have hf (x : K) : {v : FinitePlace K | 1 < v x}.Finite := by
    by_cases hx : x = 0
    · simp [hx, not_lt_of_ge (zero_le_one : (0 : ℝ) ≤ 1)]
    exact (FinitePlace.hasFiniteMulSupport hx).subset fun v hv ↦ ne_of_gt hv
  have hu := ht.biUnion fun x _ ↦ hf x
  refine ⟨hu.toFinset, fun v hv x hx ↦ le_of_not_gt fun h ↦ ?_⟩
  exact hv (hu.mem_toFinset.mpr (mem_iUnion₂.mpr ⟨x, hx, h⟩))

variable {R : Type*} [CommRing R] (f : R →+* K)

/-- A unit in a subring of a valuation ring is a unit of the valuation ring. -/
theorem finitePlace_eq_one_of_isUnit {v : FinitePlace K} (h : ∀ a : R, v (f a) ≤ 1)
    {a : R} (ha : IsUnit a) : v (f a) = 1 := by
  obtain ⟨b, hb⟩ := isUnit_iff_exists_inv.mp ha
  refine le_antisymm (h a) ?_
  calc
    1 = v (f a) * v (f b) := by rw [← map_mul, ← map_mul, hb, map_one, map_one]
    _ ≤ v (f a) := mul_le_of_le_one_right (apply_nonneg v _) (h b)

/-- Transport solutions through a map into the S-integers. -/
theorem map_mem_sUnitSolutions {S : Finset (FinitePlace K)}
    (h : ∀ v : FinitePlace K, v ∉ S → ∀ a : R, v (f a) ≤ 1)
    {a : R} (ha : IsUnit a) (hb : IsUnit (1 - a)) : f a ∈ sUnitSolutions S := by
  have he : f (1 - a) = 1 - f a := by rw [map_sub, map_one]
  refine ⟨(ha.map f).ne_zero, he ▸ (hb.map f).ne_zero, fun v hv ↦ ?_⟩
  rw [← he]
  exact ⟨finitePlace_eq_one_of_isUnit f (h v hv) ha, finitePlace_eq_one_of_isUnit f (h v hv) hb⟩

end TopologyByExample.UnitEquation
