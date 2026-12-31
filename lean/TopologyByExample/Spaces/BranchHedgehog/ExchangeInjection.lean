/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Function
import Mathlib.Tactic.TypeStar

/-!
# An involution exchanging a set with a disjoint image

An injection need only be specified on the first set. The
involution uses the reverse map on its image and fixes all
remaining points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.BranchHedgehog

theorem exchange_injection {X : Type*} {D : Set X} {e : X → X}
    (hi : Injective e) (hd : ∀ x ∈ D, e x ∉ D) :
    ∃ p : X → X, Involutive p ∧ (∀ x ∈ D, p x = e x) ∧
      ∀ x, p x ≠ x → x ∈ D ∪ (e '' D) := by
  classical
  by_cases h : Nonempty X
  · let p (x : X) :=
      if x ∈ D then e x else if x ∈ e '' D then invFun e x else x
    have ha (x : X) (hx : x ∈ D) : p x = e x := ite_eq_left hx
    have hb (x : X) (hx : x ∈ D) : p (e x) = x := by
      unfold p
      rw [ite_eq_right (hd x hx), ite_eq_left (mem_image_of_mem e hx)]
      exact leftInverse_invFun hi x
    have hc (x : X) (hx : x ∉ D) (hn : x ∉ e '' D) : p x = x := by
      unfold p
      rw [ite_eq_right hx, ite_eq_right hn]
    refine ⟨p, ?_, ha, ?_⟩
    · intro x
      by_cases hx : x ∈ D
      · rw [ha x hx, hb x hx]
      by_cases hn : x ∈ e '' D
      · obtain ⟨y, hy, rfl⟩ := hn
        rw [hb y hy, ha y hy]
      rw [hc x hx hn, hc x hx hn]
    intro x hx
    by_contra hn
    exact hx (hc x (fun he ↦ hn (.inl he)) (fun he ↦ hn (.inr he)))
  exact ⟨id, fun _ ↦ rfl, fun x ↦ (h ⟨x⟩).elim, fun x ↦ (h ⟨x⟩).elim⟩

end TopologyByExample.BranchHedgehog
