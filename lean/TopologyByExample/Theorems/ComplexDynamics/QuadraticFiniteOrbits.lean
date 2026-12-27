/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMisiurewicz
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMultipliers
import TopologyByExample.Theorems.FiniteOrbits

/-!
# Classifying finite critical orbits

A quadratic with finite critical orbit is either a centre or a
Misiurewicz parameter. The distinction is whether zero belongs to
the strict forward orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

variable {c : ℂ}

/-- The critical orbit starts with zero followed by the postcritical set. -/
theorem range_iterate_quadraticMap_zero (c : ℂ) :
    (range fun n : ℕ ↦ (quadraticMap c)^[n] 0) = insert 0 (quadraticPostcriticalSet c) := by
  rw [range_iterate_eq_insert, show quadraticMap c 0 = c by simp [quadraticMap, MLC.f]]
  rfl

/-- The postcritical set is finite precisely when the critical orbit repeats. -/
theorem finite_quadraticPostcriticalSet_iff :
    (quadraticPostcriticalSet c).Finite ↔ ¬Injective (fun n : ℕ ↦ (quadraticMap c)^[n] 0) := by
  rw [← finite_range_iterate_iff, range_iterate_quadraticMap_zero, finite_insert]

/-- The postcritically finite parameters form a countable set. -/
theorem countable_finite_quadraticPostcriticalSet :
    {c : ℂ | (quadraticPostcriticalSet c).Finite}.Countable :=
  countable_not_injective_quadraticOrbit.mono fun _ hc ↦ finite_quadraticPostcriticalSet_iff.mp hc

/-- A centre is precisely a parameter whose postcritical set contains zero. -/
theorem mem_quadraticCentres_iff :
    c ∈ quadraticCentres ↔ 0 ∈ quadraticPostcriticalSet c := by
  have h (n : ℕ) : (quadraticMap c)^[n + 1] 0 = (quadraticMap c)^[n] c := by
    rw [iterate_succ_apply, show quadraticMap c 0 = c by simp [quadraticMap, MLC.f]]
  constructor
  · rintro ⟨_ | n, hp, hn⟩
    · exact (lt_irrefl 0 hp).elim
    exact ⟨n, (h n).symm.trans hn.eq⟩
  · rintro ⟨n, hn⟩
    exact ⟨n + 1, Nat.succ_pos _, (h n).trans hn⟩

/-- The two possible types of finite critical orbits. -/
theorem finite_quadraticPostcriticalSet_iff_centre_or_misiurewicz :
    (quadraticPostcriticalSet c).Finite ↔ c ∈ quadraticCentres ∨ c ∈ quadraticMisiurewiczSet := by
  constructor
  · intro h
    by_cases hx : 0 ∈ quadraticPostcriticalSet c
    · exact Or.inl (mem_quadraticCentres_iff.mpr hx)
    · exact Or.inr ⟨h, hx⟩
  · rintro (⟨p, hp, h⟩ | h)
    · rw [finite_quadraticPostcriticalSet_iff, not_injective_iterate_iff]
      exact ⟨0, p, hp, h⟩
    · exact h.1

/-- Misiurewicz parameters form a countable set. -/
theorem countable_quadraticMisiurewiczSet : quadraticMisiurewiczSet.Countable :=
  countable_finite_quadraticPostcriticalSet.mono fun _ hc ↦ hc.1

/-- A finite forward-invariant set containing the critical value and
avoiding zero certifies strict preperiodicity. -/
theorem mem_quadraticMisiurewiczSet_of_mapsTo {S : Set ℂ} (hs : S.Finite) (hc : c ∈ S)
    (h0 : 0 ∉ S) (hf : MapsTo (quadraticMap c) S S) : c ∈ quadraticMisiurewiczSet := by
  refine ⟨finite_range_iterate_of_mapsTo hs hc hf, ?_⟩
  rintro ⟨n, hn⟩
  exact h0 (hn ▸ hf.iterate n hc)

end TopologyByExample
