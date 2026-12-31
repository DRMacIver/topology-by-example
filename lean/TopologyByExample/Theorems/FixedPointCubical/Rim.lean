/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Octahedron
public import Mathlib.Data.Set.Finite.Lattice

/-!
# A cubical shell parameter grid

Use the union of the six slabs, retaining the lattice edges witnessed
by a common slab. Their overlap graph is an octahedron.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Rim

open Set

/-- Lower corner of one of the six slabs. -/
def lo (r n : ℤ) (s : SlabLabel) : Site :=
  fun i ↦ if s.1 = i ∧ s.2 = true then r else -n

/-- Upper corner. -/
def hi (r n : ℤ) (s : SlabLabel) : Site :=
  fun i ↦ if s.1 = i ∧ s.2 = false then -r else n

/-- Sites in at least one slab. -/
def rim (r n : ℤ) : Set Site :=
  {x | ∃ s, x ∈ Icc (lo r n s) (hi r n s)}

/-- The finite set of sites in the shell as a type. -/
abbrev Point (r n : ℤ) := ↥(rim r n)

variable {r n : ℤ}

theorem mem_slab {s : SlabLabel} {x : Site} (hr : 0 < r) :
    x ∈ Icc (lo r n s) (hi r n s) ↔
      (∀ i, -n ≤ x i ∧ x i ≤ n) ∧
      (if s.2 then r ≤ x s.1 else x s.1 ≤ -r) := by
  obtain ⟨a, e⟩ := s
  rcases e with _ | _ <;>
    simp only [mem_Icc, Pi.le_def, hi, lo, Bool.true_eq_false, Bool.false_eq_true, and_false,
      and_true, ↓reduceIte]
  · constructor
    · rintro ⟨h, k⟩
      have := k a
      simp only [↓reduceIte] at this
      exact ⟨fun i ↦ ⟨h i, by have := k i; split_ifs at this <;> grind⟩, this⟩
    · rintro ⟨h, k⟩
      exact ⟨fun i ↦ (h i).1, fun i ↦ by split <;> grind⟩
  · constructor
    · rintro ⟨h, k⟩
      have := h a
      simp only [↓reduceIte] at this
      exact ⟨fun i ↦ ⟨by have := h i; split_ifs at this <;> grind, k i⟩, this⟩
    · rintro ⟨h, k⟩
      exact ⟨fun i ↦ by split <;> grind, fun i ↦ (h i).2⟩

theorem mem_rim {x : Site} (hr : 0 < r) :
    x ∈ rim r n ↔ (∀ i, -n ≤ x i ∧ x i ≤ n) ∧ ∃ i, r ≤ |x i| := by
  constructor
  · rintro ⟨s, hs⟩
    obtain ⟨h, k⟩ := (mem_slab hr).mp hs
    exact ⟨h, s.1, by rw [abs_eq_max_neg]; split at k <;> omega⟩
  rintro ⟨h, i, hi⟩
  rw [abs_eq_max_neg] at hi
  by_cases hp : r ≤ x i
  · exact ⟨(i, true), (mem_slab hr).mpr ⟨h, hp⟩⟩
  · exact ⟨(i, false), (mem_slab hr).mpr ⟨h, show x i ≤ -r by omega⟩⟩

/-- The six subsets in the cover. -/
def slab (r n : ℤ) (s : SlabLabel) : Set (Point r n) :=
  {x | x.val ∈ Icc (lo r n s) (hi r n s)}

/-- Retain only adjacent pairs contained in one slab. -/
def grid (r n : ℤ) : Nerve (Point r n) where
  edge x y := Near x.val y.val ∧ ∃ s, x ∈ slab r n s ∧ y ∈ slab r n s
  refl x := by obtain ⟨s, hs⟩ := x.property; exact ⟨.refl _, s, hs, hs⟩
  symm := by rintro _ _ ⟨h, s, h₁, h₂⟩; exact ⟨h.symm, s, h₂, h₁⟩

theorem overlap (hr : 0 < r) {x : Point r n} {i j : SlabLabel}
    (h : x ∈ slab r n i) (k : x ∈ slab r n j) : octahedron.edge i j := by
  apply Octahedron.edge.mpr
  obtain ⟨i, a⟩ := i
  obtain ⟨j, b⟩ := j
  have h' := ((mem_slab hr).mp h).2
  have k' := ((mem_slab hr).mp k).2
  by_cases e : i = j
  · subst j
    cases a <;> cases b <;> simp only [Bool.false_eq_true, ↓reduceIte] at h' k' <;> grind
  exact .inl e

theorem triangle (hr : 0 < r) (hn : r ≤ n) {i j k : SlabLabel}
    (hij : octahedron.edge i j) (hjk : octahedron.edge j k) (hik : octahedron.edge i k) :
    ∃ x, x ∈ slab r n i ∧ x ∈ slab r n j ∧ x ∈ slab r n k := by
  let p : Site := fun a ↦ if (a, true) = i ∨ (a, true) = j ∨ (a, true) = k then n else -n
  rw [Octahedron.edge] at hij hjk hik
  have good (s : SlabLabel) (hs : s = i ∨ s = j ∨ s = k) :
      p ∈ Icc (lo r n s) (hi r n s) := by
    apply (mem_slab hr).mpr
    refine ⟨fun a ↦ by unfold p; split <;> omega, ?_⟩
    obtain ⟨a, b⟩ := s
    cases b <;> simp only [p, Bool.false_eq_true, ↓reduceIte] <;> split <;> grind
  have hi := good i (.inl rfl)
  exact ⟨⟨p, i, hi⟩, hi, good j (.inr (.inl rfl)), good k (.inr (.inr rfl))⟩

theorem patches (hr : 0 < r) (hn : r ≤ n) :
    (grid r n).Patches octahedron (slab r n) :=
  ⟨fun _ _ h ↦ h.2, fun _ _ _ ↦ overlap hr, fun _ _ _ ↦ triangle hr hn⟩

end TopologyByExample.FixedPointIndex.Cubical.Rim
