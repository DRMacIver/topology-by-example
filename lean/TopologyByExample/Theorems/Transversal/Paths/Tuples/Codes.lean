/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Tuples.Core
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Bounds on the small traces of a matrix

A test meeting only finitely many rows infinitely has finite traces
on all sufficiently late rows. One function of the row bounds the
codes on those traces for all such tests at a fixed assignment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.Transversal.Paths.Tuples

open CardinalCharacteristics ScaleSets

variable {I : Type} {f : BoundingIndex → ℕ → ℕ}

variable {s : ℕ → Set (I → D)} {u : (I → D) → ℕ} {g h : ℕ → ℕ}

/-- On all sufficiently late rows the codes in the trace lie below
the prescribed cutoff. -/
def Cut (s : ℕ → Set (I → D)) (u : (I → D) → ℕ) (g : ℕ → ℕ) (E : Set (I → D)) : Prop :=
  ∀ᶠ r in atTop, ∀ x ∈ s r ∩ E, u x ≤ g r

/-- A cutoff dealing with one matching test suffices to exclude a
given limiting label. -/
def Excludes (f : BoundingIndex → ℕ → ℕ) (s : ℕ → Set (I → D)) (u : (I → D) → ℕ)
    (g : ℕ → ℕ) (z : I → Path) : Prop :=
  ∃ a n, Matches f a z ∧ Cut s u g (test f a z n)

/-- Increasing the cutoffs eventually preserves exclusion. -/
theorem Excludes.mono {z : I → Path} (hz : Excludes f s u g z) (hle : g ≤ᶠ[atTop] h) :
    Excludes f s u h z := by
  obtain ⟨a, n, hm, he⟩ := hz
  refine ⟨a, n, hm, ?_⟩
  filter_upwards [he, hle] with r hr h x hx
  exact (hr x hx).trans h

/-- At each assignment a single cutoff excludes every matching label
which is not a centre. -/
theorem exclude_noncentres [Finite I] (f : BoundingIndex → ℕ → ℕ)
    (s : ℕ → Set (I → D)) (u : (I → D) → ℕ) (a : Assignment I) :
    ∃ g, ∀ z, Matches f a z → z ∉ centres f s a → Excludes f s u g z := by
  have aux (E : Set (I → D)) (r : ℕ) :
      ∃ m, (s r ∩ E).Finite → ∀ x ∈ s r ∩ E, u x ≤ m := by
    by_cases he : (s r ∩ E).Finite
    · obtain ⟨m, hm⟩ := (he.image u).bddAbove
      exact ⟨m, fun _ _ hx ↦ hm (mem_image_of_mem _ hx)⟩
    exact ⟨0, fun h ↦ (he h).elim⟩
  choose b hb using aux
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_countable ((countable_tests f a).image b)
  refine ⟨g, fun z hm hz ↦ ?_⟩
  obtain ⟨n, hn⟩ := not_forall.mp (show ¬∀ n, Large s (test f a z n)
    from fun he ↦ hz ⟨hm, he⟩)
  let E := test f a z n
  have hfin : {r | (s r ∩ E).Infinite}.Finite := not_infinite.mp hn
  obtain ⟨N, hN⟩ := hfin.bddAbove
  have hle := hg (b E) (mem_image_of_mem b (mem_iUnion.mpr ⟨n, mem_range_self z⟩))
  refine ⟨a, n, hm, ?_⟩
  filter_upwards [eventually_gt_atTop N, hle] with r hr h x hx
  have he : (s r ∩ E).Finite := not_infinite.mp fun hi ↦ hr.not_ge (hN hi)
  exact (hb E r he x hx).trans h

end TopologyByExample.Alpha.Transversal.Paths.Tuples
