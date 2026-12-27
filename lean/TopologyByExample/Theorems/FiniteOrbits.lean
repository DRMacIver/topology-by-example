/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Data.Set.Function

/-!
# Finite forward orbits

For a self-map of a set, finiteness of an orbit is equivalent both to
a repetition among its values and to eventually reaching a periodic
point. These tests apply without hypotheses on the self-map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

variable {X : Type*} {f : X → X} {x : X}

/-- Adding the initial value to the strict forward orbit gives the full orbit. -/
theorem range_iterate_eq_insert (f : X → X) (x : X) :
    (range fun n : ℕ ↦ f^[n] x) = insert x (range fun n : ℕ ↦ f^[n] (f x)) := by
  ext y
  constructor
  · rintro ⟨_ | n, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr ⟨n, rfl⟩
  · rintro (rfl | ⟨n, rfl⟩)
    · exact ⟨0, rfl⟩
    · exact ⟨n + 1, rfl⟩

/-- A finite invariant set containing the starting point contains the
whole orbit and in particular certifies its finiteness. -/
theorem finite_range_iterate_of_mapsTo {S : Set X} (hs : S.Finite) (hx : x ∈ S)
    (hf : MapsTo f S S) : (range fun n : ℕ ↦ f^[n] x).Finite := by
  apply hs.subset
  rintro _ ⟨n, rfl⟩
  exact hf.iterate n hx

/-- Once a periodic point is reached, the orbit is finite. -/
theorem finite_range_iterate_of_periodic {m p : ℕ} (hp : 0 < p)
    (h : IsPeriodicPt f p (f^[m] x)) : (range fun n : ℕ ↦ f^[n] x).Finite := by
  let S := range fun n : Fin (m + p) ↦ f^[n.val] x
  refine finite_range_iterate_of_mapsTo (S := S) (finite_range _)
    ⟨⟨0, by omega⟩, rfl⟩ ?_
  rintro _ ⟨i, rfl⟩
  by_cases hi : i.val + 1 < m + p
  · exact ⟨⟨i.val + 1, hi⟩, iterate_succ_apply' f i.val x⟩
  refine ⟨⟨m, by omega⟩, ?_⟩
  change f^[m] x = f (f^[i.val] x)
  rw [← iterate_succ_apply' f, show i.val.succ = p + m by omega, iterate_add_apply]
  exact h.eq.symm

/-- Repetition in a forward orbit is equivalent to meeting a cycle. -/
theorem not_injective_iterate_iff :
    ¬Injective (fun n : ℕ ↦ f^[n] x) ↔ ∃ m p : ℕ, 0 < p ∧ IsPeriodicPt f p (f^[m] x) := by
  refine ⟨fun hn ↦ ?_, fun ⟨_, _, hp, h⟩ hi ↦ infinite_range_of_injective hi
    (finite_range_iterate_of_periodic hp h)⟩
  have aux {i j : ℕ} (hij : i < j) (he : f^[i] x = f^[j] x) :
      ∃ m p : ℕ, 0 < p ∧ IsPeriodicPt f p (f^[m] x) := by
    refine ⟨i, j - i, Nat.sub_pos_of_lt hij, ?_⟩
    change f^[j - i] (f^[i] x) = f^[i] x
    rw [← iterate_add_apply, Nat.sub_add_cancel hij.le, he]
  by_contra h
  apply hn
  intro i j hij
  exact le_antisymm (le_of_not_gt fun h' ↦ h (aux h' hij.symm))
    (le_of_not_gt fun h' ↦ h (aux h' hij))

/-- Finiteness is equivalent to a single repetition. -/
theorem finite_range_iterate_iff :
    (range fun n : ℕ ↦ f^[n] x).Finite ↔ ¬Injective (fun n : ℕ ↦ f^[n] x) := by
  refine ⟨fun hs hi ↦ infinite_range_of_injective hi hs, fun hn ↦ ?_⟩
  obtain ⟨m, p, hp, h⟩ := not_injective_iterate_iff.mp hn
  exact finite_range_iterate_of_periodic hp h

end TopologyByExample
