/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Continuity.Gluing
public import TopologyByExample.Theorems.UrysohnSphere.Continuity.Extension
import Mathlib.Data.Set.Finite.Lemmas

/-!
# Free amalgamation over a finite metric subspace

Glue two copies of a finite subspace along a specified part. The distance across the
two copies is the shortest distance through the common part, capped at one. This formula
makes it possible to realize compatible finite actions simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Urysohn

variable {U : Type} [MetricSpace U]

/-- The inequalities describing the shortest route through `A`, capped at one. -/
def Across (A : Finset U) (x y : U) (d : ℝ) : Prop :=
  ∀ r : ℝ, d ≤ r ↔ 1 ≤ r ∨ ∃ a ∈ A, dist x a + dist y a ≤ r

/-- There is a copy of `B` whose distances from the original are given by the
free amalgam over `A`. -/
def HasFreeCopies (U : Type) [MetricSpace U] : Prop :=
  ∀ A B : Finset U, A ⊆ B → ∃ t : U ≃ᵢ U, Fixes A t ∧
    ∀ x ∈ B, ∀ y ∈ B, Across A x y (dist x (t y))

namespace Across

/-- The cap gives a finite nonempty set of candidate lengths even for an empty base. -/
theorem exists_length (A : Finset U) (x y : U) : ∃ d, Across A x y d := by
  let f := fun a : U ↦ dist x a + dist y a
  let S := insert 1 (f '' (A : Set U))
  have hS : S.Finite := (A.finite_toSet.image f).insert _
  obtain ⟨d, hd, hmin⟩ := Set.exists_min_image S id hS (Set.insert_nonempty _ _)
  refine ⟨d, fun r ↦ ⟨fun hr ↦ ?_, fun h ↦ ?_⟩⟩
  · rcases hd with h | ⟨a, ha, h⟩
    · exact Or.inl (h.ge.trans hr)
    · exact Or.inr ⟨a, ha, h.le.trans hr⟩
  · rcases h with h | ⟨a, ha, h⟩
    · exact (hmin 1 (Set.mem_insert _ _)).trans h
    · exact (hmin (f a) (Set.mem_insert_of_mem _ ⟨a, ha, rfl⟩)).trans h

variable {A : Finset U} {x y z : U} {d e : ℝ}

/-- The distance in the original space is a lower bound. -/
theorem lower (h : Across A x y d) (hd : dist x y ≤ 1) : dist x y ≤ d := by
  rcases (h d).mp le_rfl with hc | ⟨a, _, ha⟩
  · exact hd.trans hc
  · rw [dist_comm y a] at ha
    exact (dist_triangle x a y).trans ha

/-- Reversing the endpoints has no effect. -/
theorem symm (h : Across A x y d) : Across A y x d := by
  intro r
  rw [h r]
  simp only [add_comm]

/-- The shortest route changes by at most the change in one endpoint. -/
theorem lip (h : Across A x z d) (h' : Across A y z e) : d ≤ dist x y + e := by
  apply (h _).mpr
  rcases (h' e).mp le_rfl with hc | ⟨a, ha, hmin⟩
  · exact Or.inl (hc.trans (le_add_of_nonneg_left dist_nonneg))
  · exact Or.inr ⟨a, ha, (add_le_add_left (dist_triangle x y a) _).trans
      ((add_assoc _ _ _).le.trans (add_le_add_right hmin _))⟩

/-- Compatible maps have the same distance across the two sides. -/
theorem congr (h : Across A x y d) {f g : U ≃ᵢ U} (h' : Across A (f x) (g y) e)
    (hf : ∀ a ∈ A, f a ∈ A) (heq : Agree A f g) : d = e := by
  have hsurj : Set.SurjOn f A A :=
    ((A.finite_toSet.injOn_iff_bijOn_of_mapsTo (f := f) (fun _ ha ↦ hf _ ha)).mp
      f.injective.injOn).surjOn
  have hiff (r : ℝ) : d ≤ r ↔ e ≤ r := by
    rw [h r, h' r]
    apply or_congr_right
    constructor
    · rintro ⟨a, ha, hra⟩
      refine ⟨f a, hf _ ha, ?_⟩
      rw [f.dist_eq, heq _ ha, g.dist_eq]
      exact hra
    · rintro ⟨w, hw, hrw⟩
      obtain ⟨a, ha, rfl⟩ := hsurj hw
      rw [f.dist_eq, heq _ ha, g.dist_eq] at hrw
      exact ⟨a, ha, hrw⟩
  exact le_antisymm ((hiff e).mpr le_rfl) ((hiff d).mp le_rfl)

end Across

/-- Free amalgamation inside the sphere, with the diameter capped at one. -/
theorem Sphere.hasFreeCopies (h : Sphere U) : HasFreeCopies U := by
  intro A B hs
  choose r hr using Across.exists_length A
  have hd (x y : U) : dist x y ≤ r x y := (hr x y).lower (h.2.2.1 x y)
  have hc : CrossDistances (fun x : B ↦ (x : U)) (fun x : B ↦ (x : U))
      (fun x y ↦ r x y) := by
    refine ⟨fun x y ↦ ((hr x y) 1).mpr (.inl le_rfl), fun x y z ↦ (hr _ _).lip (hr _ _),
      fun x y z ↦ (hr _ _).symm.lip (hr _ _).symm, ?_, ?_⟩
    · intro x y z
      exact (dist_triangle_right (x : U) y z).trans (add_le_add (hd _ _) (hd _ _))
    · intro x y z
      exact (dist_triangle_left (y : U) z x).trans (add_le_add (hd _ _) (hd _ _))
  obtain ⟨t, ht⟩ := h.glue hc
  refine ⟨t, fun a ha ↦ ?_, fun x hx y hy ↦ ?_⟩
  · have ht' : dist a (t a) = r a a := ht ⟨a, hs ha⟩ ⟨a, hs ha⟩
    have hzero : r a a ≤ 0 :=
      ((hr a a) 0).mpr (.inr ⟨a, ha, by rw [dist_self, add_zero]⟩)
    exact (dist_le_zero.mp (ht'.le.trans hzero)).symm
  · have ht' : dist x (t y) = r x y := ht ⟨x, hx⟩ ⟨y, hy⟩
    rw [ht']
    exact hr _ _

/-- In a homogeneous space, free copies provide simultaneous extensions
of compatible permutations of finite subspaces. -/
theorem HasFreeCopies.amalgamation (hf : HasFreeCopies U) (hh : FiniteHomogeneous U) :
    HasAmalgamation U := by
  classical
  intro A B C hab _
  have hb : B ⊆ B ∪ C := Finset.subset_union_left
  have hc : C ⊆ B ∪ C := Finset.subset_union_right
  obtain ⟨t, ht, hcross⟩ := hf A (B ∪ C) (hab.trans hb)
  refine ⟨t, ht, fun f g hfc hgb hfa heq ↦ ?_⟩
  obtain ⟨k, hk, hkt⟩ := hh.match_pair
    (a := fun x : C ↦ (x : U)) (a' := fun x : C ↦ f x)
    (b := fun y : B ↦ t y) (b' := fun y : B ↦ t (g y))
    (fun x y ↦ (f.dist_eq _ _).symm)
    (fun x y ↦ by rw [t.dist_eq, t.dist_eq, g.dist_eq])
    (fun x y ↦ (hcross x (hc x.property) y (hb y.property)).congr
      (hcross (f x) (hc (hfc _ x.property)) (g y) (hb (hgb _ y.property))) hfa heq)
  exact ⟨k, fun x hx ↦ hk ⟨x, hx⟩, fun y hy ↦ hkt ⟨y, hy⟩⟩

end TopologyByExample.Urysohn
