/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Basic
public import TopologyByExample.Theorems.AlphaTriple.Raw
public import TopologyByExample.Theorems.Transversal.Hitting.Restrictions
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Realising a restriction ideal at all three levels of capture

Use a test for each function, taking the part of the matrix strictly below
its graph. A common eventual bound on E gives converging tails on those rows.
Conversely, choosing just one point per row in E from a convergent set gives
such a bound by reading off the second coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.RowGraphs

open TopologyByExample.Alpha.Matrix Triple

/-- The part of the matrix strictly below the graph of f. -/
private def below (f : ℕ → ℕ) : Set D := {z | z.2 < f z.1}

/-- A test cuts just a finite initial segment from each row. -/
private theorem finite_below (n : ℕ) (f : ℕ → ℕ) : (row n ∩ below f).Finite := by
  refine ((finite_Iio (f n)).image (Prod.mk n)).subset ?_
  rintro ⟨i, k⟩ ⟨hi, hk⟩
  change i = n at hi
  subst i
  exact ⟨k, hk, rfl⟩

variable (F : Set (ℕ → ℕ))

/-- Use the tails starting at the prescribed bound. For each test, only the
finitely many exceptional rows can contribute. -/
private theorem tails : bounded F ⊆ rowIdeal .cofinite (Raw.origin (below '' F)) row := by
  rintro E ⟨g, hg⟩
  let A := {z : D | z.1 ∈ E ∧ g z.1 ≤ z.2}
  refine ⟨A, (Raw.converges _ A).mpr ?_, fun n hn ↦ ?_⟩
  · rintro _ ⟨f, hf, rfl⟩
    refine ((hg f hf).biUnion (t := fun n ↦ row n ∩ below f) fun n _ ↦
      finite_below n f).subset ?_
    intro z hz
    exact mem_iUnion₂.mpr ⟨z.1, ⟨hz.1.1, lt_of_le_of_lt hz.1.2 hz.2⟩, rfl, hz.2⟩
  refine (finite_below n g).subset ?_
  intro z hz
  have he : z.1 ∈ E := (show z.1 = n from hz.1).symm ▸ hn
  exact ⟨hz.1, lt_of_not_ge fun h ↦ hz.2 ⟨he, h⟩⟩

/-- Project the finite intersection with each test to the first coordinate
to bound the set of violations. -/
private theorem hits : rowIdeal .hit (Raw.origin (below '' F)) row ⊆ bounded F := by
  rintro E ⟨A, ha, ht⟩
  have ex (n : ℕ) (hn : n ∈ E) : ∃ k, (n, k) ∈ A := by
    obtain ⟨⟨i, k⟩, hi, hk⟩ : (row n ∩ A).Nonempty := ht n hn
    change i = n at hi
    exact ⟨k, hi ▸ hk⟩
  choose! g hg using ex
  refine ⟨g, fun f hf ↦ ?_⟩
  have hfin := (Raw.converges _ A).mp ha _ (mem_image_of_mem below hf)
  exact (hfin.image Prod.fst).subset fun n hn ↦ ⟨(n, g n), ⟨hg n hn.1, hn.2⟩, rfl⟩

/-- For every family of functions, its restriction ideal occurs as all three
row ideals of a single disjoint array in a countable Hausdorff almost discrete
Fréchet–Urysohn space. -/
theorem equal :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
      Triple.Ground x ∧ Triple.Displays x (bounded F) (bounded F) (bounded F) := by
  let T := below '' F
  have hr : ∀ n, Avoids T (row n) := by
    rintro n _ ⟨f, -, rfl⟩
    exact finite_below n f
  have hs := Raw.rows T hr
  have hi := rowIdeal.cofinite_subset hs
  have hh : rowIdeal .infinite (Raw.origin T) row ⊆ rowIdeal .hit (Raw.origin T) row :=
    rowIdeal.infinite_subset
  exact ⟨_, _, Raw.origin T, Raw.ground T hr, row, hs, Timing.disjoint_rows,
    Subset.antisymm (hi.trans (hh.trans (hits F))) (tails F),
    Subset.antisymm (hh.trans (hits F)) ((tails F).trans hi),
    Subset.antisymm (hits F) ((tails F).trans (hi.trans hh))⟩

end TopologyByExample.Alpha.RowGraphs
