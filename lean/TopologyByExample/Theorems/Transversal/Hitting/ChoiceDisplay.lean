/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Basic
public import TopologyByExample.Theorems.Transversal.Hitting.Choices
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Realising choice ideals by a single array

Use the partial graphs as tests in the matrix topology. The first projection
maps each intersection of a set with a graph bijectively onto the exceptional
indices for the corresponding function. Each row therefore converges, and
taking sections of convergent sets recovers the three choice ideals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.RowGraphs

open TopologyByExample.Alpha.Matrix Triple

variable {F : Set (ℕ → ℕ)} {B H T : Set (Set ℕ)}

/-- The partial graph has no point in a row where the code is zero. -/
private def testGraph (f : ℕ → ℕ) : Set D := {z | f z.1 = z.2 + 1}

/-- On a partial graph the first coordinate determines the second. -/
private theorem avoids_iff_evades (A : Set D) :
    Avoids (testGraph '' F) A ↔ Evades F (fun n ↦ Prod.mk n ⁻¹' A) := by
  constructor
  · intro h f hf
    refine ((h _ (mem_image_of_mem testGraph hf)).image Prod.fst).subset ?_
    rintro n ⟨k, hk, he⟩
    exact ⟨(n, k), ⟨hk, he⟩, rfl⟩
  rintro h _ ⟨f, hf, rfl⟩
  refine ((h f hf).image fun n ↦ (n, f n - 1)).subset ?_
  rintro ⟨n, k⟩ ⟨hk, he⟩
  change f n = k + 1 at he
  exact ⟨n, ⟨k, hk, he⟩, by simp only [he, Nat.add_sub_cancel]⟩

/-- Parametrising a row by its second coordinate preserves each size requirement. -/
private theorem takes_section (q : Portion) (n : ℕ) (A : Set D) :
    q.Takes (row n) A ↔ q.Takes univ (Prod.mk n ⁻¹' A) := by
  have he : row n = Prod.mk n '' (univ : Set ℕ) := by
    ext ⟨i, k⟩
    exact ⟨fun h ↦ ⟨k, mem_univ _, Prod.ext (Eq.symm h) rfl⟩,
      fun ⟨_, _, h⟩ ↦ (congrArg Prod.fst h).symm⟩
  have hi : Function.Injective (Prod.mk n : ℕ → D) := fun _ _ h ↦ congrArg Prod.snd h
  rw [he]
  cases q <;> simp only [Portion.Takes, ← image_sdiff_preimage, ← image_inter_preimage,
    finite_image_iff hi.injOn, infinite_image_iff hi.injOn, image_nonempty]

/-- Passing between a set and its sections transports witnesses in both directions. -/
private theorem rowIdeal_graphs (q : Portion) :
    rowIdeal q (Raw.origin (testGraph '' F)) row = permits q F := by
  ext E
  constructor
  · rintro ⟨A, ha, ht⟩
    exact ⟨_, (avoids_iff_evades A).mp ((Raw.converges _ A).mp ha),
      fun n hn ↦ (takes_section q n A).mp (ht n hn)⟩
  rintro ⟨S, hs, ht⟩
  let A := {z : D | z.2 ∈ S z.1}
  exact ⟨A, (Raw.converges _ A).mpr ((avoids_iff_evades A).mpr hs),
    fun n hn ↦ (takes_section q n A).mpr (ht n hn)⟩

/-- A presentation by eventual avoidance gives a disjoint array realising all
three ideals in a countable Hausdorff almost discrete Fréchet–Urysohn space. -/
theorem Presents.display (h : Presents F B H T) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Triple.Ground x ∧ Triple.Displays x B H T := by
  have hr (n : ℕ) : Avoids (testGraph '' F) (row n) := by
    refine (avoids_iff_evades _).mpr fun f _ ↦ (finite_singleton n).subset ?_
    rintro i ⟨k, hk, -⟩
    exact hk
  exact ⟨_, _, Raw.origin (testGraph '' F), Raw.ground _ hr, row, Raw.rows _ hr,
    Timing.disjoint_rows, (rowIdeal_graphs _).trans h.cofinite,
    (rowIdeal_graphs _).trans h.infinite, (rowIdeal_graphs _).trans h.hit⟩

end TopologyByExample.Alpha.RowGraphs
