/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Tactic.TypeStar

/-!
# Commutativity and torsion under an isomorphism of homeomorphism groups

Both signs can be read directly from a group isomorphism, even when
the underlying spaces have different cardinalities.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Function

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A power of a homeomorphism acts by iteration. -/
theorem power_apply (e : X ≃ₜ X) (n : ℕ) (x : X) :
    (e ^ n) x = (e : X → X)^[n] x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', Homeomorph.mul_apply, ih, iterate_succ_apply']

/-- Express periodicity in terms of the group operation. -/
theorem torsion_iff_pow :
    TorsionHomeomorphismGroup X ↔ ∀ e : X ≃ₜ X, ∃ n : ℕ, 0 < n ∧ e ^ n = 1 := by
  constructor
  · intro h e
    obtain ⟨n, hn, he⟩ := h.out e
    exact ⟨n, hn, Homeomorph.ext fun x ↦ (power_apply e n x).trans (congrFun he x)⟩
  intro h
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨n, hn, he⟩ := h e
  exact ⟨n, hn, funext fun x ↦ by rw [← power_apply, he, Homeomorph.one_apply, id_eq]⟩

/-- Commutativity is invariant under isomorphisms of homeomorphism groups. -/
theorem abelian_of_iso (E : (X ≃ₜ X) ≃* (Y ≃ₜ Y)) (h : AbelianHomeomorphismGroup X) :
    AbelianHomeomorphismGroup Y := by
  refine ⟨fun f g ↦ ?_⟩
  obtain ⟨p, rfl⟩ := E.surjective f
  obtain ⟨q, rfl⟩ := E.surjective g
  change E q * E p = E p * E q
  rw [← map_mul, ← map_mul, show q * p = p * q from h.out p q]

/-- Torsion is invariant under isomorphisms of homeomorphism groups. -/
theorem torsion_of_iso (E : (X ≃ₜ X) ≃* (Y ≃ₜ Y)) (h : TorsionHomeomorphismGroup X) :
    TorsionHomeomorphismGroup Y := by
  apply torsion_iff_pow.mpr
  intro e
  obtain ⟨p, rfl⟩ := E.surjective e
  obtain ⟨n, hn, he⟩ := torsion_iff_pow.mp h p
  exact ⟨n, hn, by rw [← map_pow, he, map_one]⟩

end TopologyByExample.HomeoGroups
