/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Axes

/-!
# Rays and quadrants in local coordinates

A ray fixes one sign, a quadrant fixes two. The remaining signs
vary over compatible octants.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Function

variable {p b c : Bits} {d e : Dir} {i j k : Axis} {t u : Bool}

/-- Three distinct axes. -/
structure Tri (i j k : Axis) : Prop where
  ij : i ≠ j
  ik : i ≠ k
  jk : j ≠ k

theorem Tri.rotate (h : Tri i j k) : Tri j k i := ⟨h.jk, h.ij.symm, h.ik.symm⟩

theorem Tri.mirror (h : Tri i j k) : Tri j i k := ⟨h.ij.symm, h.jk, h.ik⟩

theorem Tri.flip (h : Tri i j k) : Tri i k j := ⟨h.ik, h.ij, h.jk.symm⟩

theorem Tri.covers (h : Tri i j k) (l : Axis) : l = i ∨ l = j ∨ l = k := by
  have aux : ∀ i j k l : Axis, i ≠ j → i ≠ k → j ≠ k → l = i ∨ l = j ∨ l = k := by decide
  exact aux _ _ _ _ h.ij h.ik h.jk

theorem Tri.ext {β : Type*} {f₀ f₁ : Axis → β} (h : Tri i j k)
    (hi : f₀ i = f₁ i) (hj : f₀ j = f₁ j) (hk : f₀ k = f₁ k) : f₀ = f₁ := by
  funext l
  rcases h.covers l with rfl | rfl | rfl
  · exact hi
  · exact hj
  exact hk

theorem cyclic (i : Axis) : Tri i (nextAxis i) (prevAxis i) := by
  have aux : ∀ i : Axis, i ≠ nextAxis i ∧ i ≠ prevAxis i ∧ nextAxis i ≠ prevAxis i := by decide
  exact ⟨(aux i).1, (aux i).2.1, (aux i).2.2⟩

/-- A single ray. -/
def ray (i : Axis) (t : Bool) : Dir := update center i (some t)

/-- The quadrant perpendicular to axis i with prescribed signs on the other two axes. -/
def quad (i : Axis) (b : Bits) : Dir := update (full b) i none

/-- One sign specified. -/
def IsRay (d : Dir) : Prop := ∃ i t, d = ray i t

/-- Two signs specified. -/
def IsQuad (d : Dir) : Prop := ∃ i b, d = quad i b

@[simp] theorem ray_self (i : Axis) (t : Bool) : ray i t i = some t := update_self ..

@[simp] theorem quad_self (i : Axis) (b : Bits) : quad i b i = none := update_self ..

theorem ray_other (h : j ≠ i) (t : Bool) : ray i t j = none := update_of_ne h ..

theorem quad_other (h : j ≠ i) (b : Bits) : quad i b j = some (b j) := update_of_ne h ..

theorem ray_part : Part (ray i t) d ↔ d i = some t := by
  refine ⟨fun h ↦ h (ray_self ..), ?_⟩
  intro h j a hj
  by_cases hji : j = i
  · subst j
    rwa [← hj, ray_self]
  rw [ray_other hji] at hj
  contradiction

theorem ray_ext (h : ray i t = ray j u) : i = j ∧ t = u := by
  have hi := congrFun h i
  rw [ray_self] at hi
  by_cases hij : i = j
  · subst j
    exact ⟨rfl, Option.some.inj (hi.trans (ray_self ..))⟩
  rw [ray_other hij] at hi
  contradiction

theorem quad_ext (h : quad i b = quad j c) :
    i = j ∧ ∀ k, k ≠ i → b k = c k := by
  have hi := congrFun h i
  rw [quad_self] at hi
  by_cases hij : i = j
  · subst j
    exact ⟨rfl, fun l hl ↦ Option.some.inj
      ((quad_other hl _).symm.trans ((congrFun h l).trans (quad_other hl _)))⟩
  rw [quad_other hij] at hi
  contradiction

theorem quad_congr (h : ∀ j, j ≠ i → b j = c j) : quad i b = quad i c := by
  funext j
  by_cases hj : j = i
  · subst j
    rw [quad_self, quad_self]
  rw [quad_other hj, quad_other hj, h _ hj]

theorem quad_part : Part (quad i b) (full c) ↔ ∀ j, j ≠ i → c j = b j := by
  refine ⟨fun h _ hj ↦ h.at_full (quad_other hj _), ?_⟩
  intro h j a hj
  by_cases hji : j = i
  · subst j
    rw [quad_self] at hj
    contradiction
  rwa [full, h _ hji, ← quad_other hji]

theorem quad_fill (i : Axis) (b p : Bits) : fill (quad i b) p = update b i (p i) := by
  funext j
  by_cases hj : j = i
  · subst j
    rw [fill_none _ (quad_self ..), update_self]
  rw [fill_some _ (quad_other hj _), update_of_ne hj]

end TopologyByExample.FixedPointIndex.Cubical
