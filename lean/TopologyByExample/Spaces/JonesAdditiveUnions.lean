/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveRows

/-!
# Consistency along increasing chains

The linear obstruction is finite, so unions of increasing systems
admitting solutions still admit solutions. Values already imposed
by one solution can also be recorded explicitly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open JonesGraph

variable {A B : Set Law} {f : ℝ → ℝ}

theorem Models.mono (h : Models A f) (hb : B ⊆ A) : Models B f :=
  fun l hl ↦ h l (hb hl)

/-- Record a set of already realized points. -/
theorem Models.record (h : Models A f) {D : Set Plane}
    (hd : ∀ p ∈ D, f p.1 = p.2) : Models (A ∪ Law.pin '' D) f := by
  rintro l (hl | ⟨p, hp, rfl⟩)
  · exact h l hl
  intro x y z ht
  have hx : x = p.1 := sub_eq_zero.mp ht
  exact sub_eq_zero.mpr (hx.symm ▸ hd p hp)

theorem Models.insert_pin (h : Models A f) (x : ℝ) :
    Models (insert (.pin (x, f x)) A) f := by
  simpa [union_comm] using h.record (D := {(x, f x)}) (by simp)

/-- Satisfaction of all finite subsystems suffices. -/
theorem solvable_of_finite (h : ∀ B ⊆ A, B.Finite → Solvable B) : Solvable A := by
  by_contra hn
  obtain ⟨k, r, a, hr⟩ := Row.finite_obstruction hn
  obtain ⟨f, hf⟩ := h (range (fun i ↦ (r i).l))
    (range_subset_iff.mpr fun i ↦ (r i).mem) (finite_range _)
  have hz (i) := hf _ (mem_range_self i) _ _ _ (r i).test
  have he := hr f
  simp only [hz, mul_zero, Finset.sum_const_zero, zero_ne_one] at he

/-- Solvable systems are closed under increasing unions. -/
theorem solvable_iUnion {I : Type} [LinearOrder I] [Nonempty I] {C : I → Set Law}
    (hm : Monotone C) (hc : ∀ i, Solvable (C i)) : Solvable (⋃ i, C i) := by
  apply solvable_of_finite
  intro B hb hB
  have ht : ∃ i, B ⊆ C i := by
    induction B, hB using Set.Finite.induction_on with
    | empty =>
      obtain ⟨i⟩ := ‹Nonempty I›
      exact ⟨i, empty_subset _⟩
    | @insert b B _ _ ih =>
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hb (mem_insert _ _))
      obtain ⟨i, hi⟩ := ih ((subset_insert _ _).trans hb)
      exact ⟨max i j, insert_subset (hm (le_max_right _ _) hj) (hi.trans (hm (le_max_left _ _)))⟩
  obtain ⟨i, hi⟩ := ht
  obtain ⟨f, hf⟩ := hc i
  exact ⟨f, hf.mono hi⟩

end TopologyByExample.JonesAdditive
