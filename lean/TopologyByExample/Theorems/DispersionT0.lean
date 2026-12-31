/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.BiconnectedFiniteRemoval
import TopologyByExample.Theorems.PreconnectedPairs
import Mathlib.Tactic.TypeStar

/-!
# Dispersion points in T₀ spaces

Outside the T₁ case a comparable pair contains every dispersion point,
and a homeomorphism cannot reverse a two-point chain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem mem_comparable_pair {p x y : X}
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (hxy : x ⤳ y) (hne : x ≠ y) :
    p = x ∨ p = y := by
  by_contra! h
  have hsub : ({x, y} : Set X) ⊆ {p}ᶜ :=
    insert_subset h.1.symm (singleton_subset_iff.mpr h.2.symm)
  have hs := hp _ hsub (isPreconnected_pair_iff.mpr (Or.inl hxy))
  exact hne (hs (mem_insert _ _) (mem_insert_of_mem _ rfl))

/-- Every homeomorphism fixes each dispersion point of a T₀ space. -/
theorem fixes_dispersion_point_of_t0 [T0Space X] [PreconnectedSpace X]
    {p : X} (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (e : X ≃ₜ X) : e p = p := by
  by_cases ht : T1Space X
  · exact fixes_dispersion_point hp e
  rw [t1Space_iff_specializes_imp_eq] at ht
  push Not at ht
  obtain ⟨x, y, hxy, hne⟩ := ht
  have hp' : IsTotallyDisconnected ({e p}ᶜ : Set X) := by
    have h := e.isEmbedding.isTotallyDisconnected_image.mpr hp
    rwa [Set.image_compl_eq e.bijective, image_singleton] at h
  have ha := mem_comparable_pair hp hxy hne
  have hb := mem_comparable_pair hp' hxy hne
  have hc := mem_comparable_pair hp (hxy.map e.continuous) (e.injective.ne hne)
  have hmap := hxy.map e.continuous
  rcases ha with rfl | rfl
  · rcases hb with h | rfl
    · exact h
    have h := hc.resolve_left hne
    rw [← h] at hmap
    exact (hmap.antisymm hxy).eq
  · rcases hb with rfl | h
    · have h := hc.resolve_right hne.symm
      rw [← h] at hmap
      exact (hxy.antisymm hmap).eq
    exact h

/-- A T₀ space with a dispersion point has the homeomorphism fixed-point property. -/
theorem HasDispersionPoint.hfpp_of_t0 [T0Space X] [h : HasDispersionPoint X] :
    HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := h.exists_point
  exact ⟨fun e ↦ ⟨p, fixes_dispersion_point_of_t0 hp e⟩⟩

end TopologyByExample
