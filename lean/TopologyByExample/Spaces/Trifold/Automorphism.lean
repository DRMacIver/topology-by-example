/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Inner
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Group

/-!
# Every automorphism of the triple group is inner

The centre of the alternating group is trivial. Comparing the
conjugating elements in each of the two common labels makes
the conjugating triple itself a member of the group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup Function

namespace TopologyByExample.TriangleGroups.Trifold

open Signature Letters

private theorem compare {L R : Type} [Group L] [Group R] {f : L →* Perm (Fin 17)}
    {g : R →* Perm (Fin 17)} (hf : f.range = G) (hg : g.range = G)
    {π : Total →* L} {τ : Total →* R} (hs : Surjective π) (he : ∀ t, f (π t) = g (τ t))
    {F : Total ≃* Total} {u : L} {v : R} (hu : ∀ t, π (F t) = u * π t * u⁻¹)
    (hv : ∀ t, τ (F t) = v * τ t * v⁻¹) : f u = g v := by
  let a : G := ⟨f u, by rw [← hf]; exact ⟨_, rfl⟩⟩
  let b : G := ⟨g v, by rw [← hg]; exact ⟨_, rfl⟩⟩
  have e : b⁻¹ * a ∈ center G := by
    apply mem_center_iff.mpr
    intro x
    obtain ⟨l, hl⟩ := show x.val ∈ f.range by rw [hf]; exact x.property
    obtain ⟨t, rfl⟩ := hs l
    have h := he (F t)
    rw [hu, hv, map_mul, map_mul, map_inv, map_mul, map_mul, map_inv, ← he, hl] at h
    have he' : a * x * a⁻¹ = b * x * b⁻¹ := Subtype.ext h
    calc
      _ = b⁻¹ * (b * x * b⁻¹) * a := by group
      _ = _ := by rw [← he']; group
  rw [show center G = ⊥ from alternatingGroup.center_eq_bot (by simp), mem_bot,
    inv_mul_eq_one] at e
  exact congrArg Subtype.val e.symm

theorem automorphism_inner (F : Total ≃* Total) : ∃ a, ∀ t, F t = a * t * a⁻¹ := by
  obtain ⟨u, v, w, hu, hv, hw⟩ := inner_components F
  have h₁ := compare range_first Reflected.range_label one_onto one_two hu hv
  have h₂ := compare range_label range_label two_onto two_three hv hw
  let a : Total := ⟨(w, ⟨(u, v), h₁⟩), h₂.symm⟩
  refine ⟨a, fun t ↦ ext ?_ ?_ ?_⟩
  · rw [map_mul, map_mul, map_inv]; exact hu _
  · rw [map_mul, map_mul, map_inv]; exact hv _
  rw [map_mul, map_mul, map_inv]; exact hw _

assert_standard_axioms automorphism_inner

end TopologyByExample.TriangleGroups.Trifold
