/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Spaces.General.Bundle05
public import Mathlib.SetTheory.Cardinal.Basic

/-!
# Inseparable points and continuous self-maps

Two distinct inseparable points allow every subset of the space to be coded by a
continuous self-map with values in that pair. Exchanging the points also gives a
homeomorphism fixing all other points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.ForbiddenTriples

universe u

/-- Countably many continuous self-maps force an infinite space to be T₀. -/
theorem s2_1 (X : Type u) [TopologicalSpace X] (hc : CountableEndomorphisms X)
    (hf : ¬Finite X) (hn : ¬T0Space X) : False := by
  classical
  apply hn
  refine (t0Space_iff_inseparable X).mpr fun x y hxy ↦ ?_
  by_contra hne
  let f (s : Set X) (z : X) := if z ∈ s then x else y
  have hcont (s : Set X) : Continuous (f s) := by
    refine (continuous_congr_of_inseparable (g := fun _ ↦ y) ?_).mpr continuous_const
    intro z
    by_cases hz : z ∈ s
    · simpa [f, hz] using hxy
    · simpa [f, hz] using Inseparable.refl y
  let F (s : Set X) : C(X, X) := ⟨f s, hcont s⟩
  have hinj : Function.Injective F := by
    intro s t he
    ext z
    have hz : f s z = f t z := DFunLike.congr_fun he z
    have aux (u : Set X) : z ∈ u ↔ f u z = x := by
      by_cases hu : z ∈ u <;> simp [f, hu, Ne.symm hne]
    rw [aux, aux, hz]
  have := hc.out
  have := hinj.countable
  have : Infinite X := not_finite_iff_infinite.mp hf
  have h : #(Set X) ≤ #X := mk_le_aleph0.trans (aleph0_le_mk X)
  rw [mk_set] at h
  exact (Cardinal.cantor _).not_ge h

/-- An inseparable pair may be transposed while fixing every other point.
Thus in a uniquely homogeneous space with a third point every pair is separated. -/
theorem s2_2 (X : Type u) [TopologicalSpace X] (hu : UniquelyHomogeneousSpace X)
    (hn : ¬T0Space X) (hc : 3 ≤ #X) : False := by
  classical
  apply hn
  refine (t0Space_iff_inseparable X).mpr fun x y hxy ↦ ?_
  by_contra hne
  have hcont : Continuous (Equiv.swap x y) := by
    refine (continuous_congr_of_inseparable (g := id) ?_).mpr continuous_id
    intro z
    by_cases hx : z = x
    · simpa [hx] using hxy.symm
    by_cases hy : z = y
    · simpa [hy] using hxy
    simpa [Equiv.swap_apply_of_ne_of_ne hx hy] using Inseparable.refl z
  let e : X ≃ₜ X := ⟨Equiv.swap x y, hcont, hcont⟩
  have hall : (univ : Set X) ⊆ {x, y} := by
    intro z _
    by_contra hz
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hz
    have hfix : e z = z := Equiv.swap_apply_of_ne_of_ne hz.1 hz.2
    have he : e = Homeomorph.refl X := (hu.out z z).unique hfix rfl
    have hy : e x = y := Equiv.swap_apply_left x y
    rw [he] at hy
    exact hne hy
  have h := (mk_le_mk_of_subset hall).trans mk_insert_le
  rw [mk_univ, mk_singleton] at h
  exact (by norm_num : ¬ (3 : Cardinal.{u}) ≤ 1 + 1) (hc.trans h)

/-- On the indiscrete pair there is exactly one permutation carrying any
specified point to any other, and every permutation is a homeomorphism. -/
theorem indiscrete_pair_uniquelyHomogeneous :
    UniquelyHomogeneousSpace (WithTopology Bool ⊤) := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  let e : WithTopology Bool ⊤ ≃ₜ WithTopology Bool ⊤ :=
    ⟨Equiv.swap x y, IndiscretePair.continuous _, IndiscretePair.continuous _⟩
  have he : e x = y := Equiv.swap_apply_left x y
  refine ⟨e, he, fun f hf ↦ Homeomorph.ext fun z ↦ ?_⟩
  by_cases hz : z = x
  · exact hz ▸ hf.trans he.symm
  let t := WithTopology.equiv Bool ⊤
  have h₁ : t (f z) ≠ t y := fun h ↦ hz <| f.injective ((t.injective h).trans hf.symm)
  have h₂ : t (e z) ≠ t y := fun h ↦ hz <| e.injective ((t.injective h).trans he.symm)
  apply t.injective
  generalize t (f z) = a at *
  generalize t (e z) = b at *
  generalize t y = c at *
  cases a <;> cases b <;> cases c <;> simp_all

end TopologyByExample.ForbiddenTriples
