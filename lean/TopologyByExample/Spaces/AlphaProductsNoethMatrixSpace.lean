/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsNoethMatrixRecursion
public import TopologyByExample.Theorems.AlphaProductsNoethCriterion
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Noetherian spaces from almost disjoint matrix tests

Take the matrix as the set of points, with the tests and the singletons
as a closed subbasis. Every horizontal row converges to every point.
A convergent set is small for the plan even when the proposed limit lies
on infinitely many of the tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Topology Function

namespace TopologyByExample.Alpha.NoethMatrix

open TopologyByExample.Alpha.Matrix

/-- A copy of the underlying matrix. -/
def Point (_m : Data) := D

variable (m : Data)

instance : Countable (Point m) := inferInstanceAs (Countable D)
instance : Nonempty (Point m) := ⟨(0, 0)⟩
instance : Infinite (Point m) := inferInstanceAs (Infinite D)

/-- Tests and singletons form a closed subbasis. -/
def piece : Stage ⊕ Point m → Set (Point m)
  | .inl a => m.test a
  | .inr z => {z}

instance : TopologicalSpace (Point m) := ClosedBlocks.topology (piece m)

theorem presentation : ClosedBlocks.Presentation (piece m) := by
  refine ⟨rfl, ?_⟩
  rintro (a | p) (b | q) hn
  · exact m.ad a b fun he ↦ hn (he ▸ rfl)
  · exact (finite_singleton _).subset inter_subset_right
  · exact (finite_singleton _).subset inter_subset_left
  exact (finite_singleton _).subset inter_subset_left

instance : T1Space (Point m) where
  t1 z := (presentation m).closed (.inr z)

instance : NoetherianSpace (Point m) := (presentation m).noetherian

/-- The preserved free sets give the Fréchet test. -/
theorem escape : ClosedBlocks.Presentation.Escape (piece m) := by
  intro S hs
  have hm : Many m.test S := by
    intro hf
    apply hs
    apply (hf.image (Sum.inl : Stage → Stage ⊕ Point m)).subset
    rintro (a | x) h
    · exact mem_image_of_mem _ h
    exact (h ((finite_singleton _).subset inter_subset_right)).elim
  obtain ⟨W, hw, hi, ho⟩ := m.escape S hm
  refine ⟨W, hw, hi, ?_⟩
  rintro (a | x)
  · exact ho a
  exact (finite_singleton _).subset inter_subset_right

instance : FrechetUrysohnSpace (Point m) := (presentation m).frechet (escape m)

instance : PreirreducibleSpace (Point m) := by
  refine (presentation m).hyperconnected (T := row 0) (row_infinite 0) ?_
  rintro (a | x)
  · exact m.rows a 0
  exact (finite_singleton _).subset inter_subset_right

theorem converges_iff (x : Point m) (A : Set (Point m)) :
    Converges x A ↔ Passes m.test x A := by
  rw [(presentation m).converges_iff]
  refine ⟨fun h a ↦ h (.inl a), fun h ↦ ?_⟩
  rintro (a | z) hn
  · exact h a hn
  exact (finite_singleton _).subset inter_subset_right

/-- All eligible arrays can be amalgamated as prescribed. -/
theorem positive : Space m.plan.yes (Point m) := by
  constructor
  intro x s hs hd
  have he : Eligible m.plan.yes s := ⟨fun n ↦ (hs n).2.1, hd⟩
  have ht (n) := (converges_iff m x (s n)).mp (hs n).2.2
  obtain ⟨A, ha, hi, hu, hc⟩ := m.yes x s he ht
  exact ⟨A, ha, to_countable _, hi, (converges_iff m x A).mpr hu, hc⟩

/-- At every point the horizontal rows defeat the stronger requirement. -/
theorem negative : ¬Space m.plan.no (Point m) := by
  intro hp
  let x : Point m := (0, 0)
  have hd : Pairwise (Disjoint on row) := by
    intro i j hij
    exact disjoint_left.mpr fun x hi hj ↦ hij ((show x.1 = i from hi).symm.trans hj)
  obtain ⟨A, _, _, _, ht, hc⟩ := hp.out x row (fun i ↦
    ⟨to_countable _, row_infinite i, (converges_iff m x _).mpr fun j _ ↦ m.rows j i⟩)
    (fun _ ↦ hd)
  exact m.plan.block A (m.bound x A ((converges_iff m x A).mp ht)) hc

/-- Specialize the positive property to a named matrix plan. -/
theorem positive_of_plan {p : Plan} (he : m.plan = p) : Space p.yes (Point m) :=
  he ▸ positive m

/-- Specialize the negative property to a named matrix plan. -/
theorem negative_of_plan {p : Plan} (he : m.plan = p) : ¬Space p.no (Point m) :=
  he ▸ negative m

end TopologyByExample.Alpha.NoethMatrix
