/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Bases
public import Mathlib.Algebra.Notation.Support

/-!
# Subspaces between the finite and countable support products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

/-- An embedding with all finite-support points in its image and no
points of uncountable support in its image. -/
structure Model (X D Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Zero Y] where
  /-- The coordinates of each point. -/
  f : X → D → Y
  /-- The coordinates induce the topology and distinguish points. -/
  embedding : IsEmbedding f
  /-- Each point has countably many nonzero coordinates. -/
  small : ∀ x, (support (f x)).Countable
  /-- Every finitely supported tuple is present. -/
  finite : ∀ y : D → Y, (support y).Finite → y ∈ range f

namespace Model

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y]
    (M : Model X D Y)

/-- Evaluation in one coordinate is continuous. -/
theorem eval (d : D) : Continuous fun x ↦ M.f x d :=
  (continuous_apply d).comp M.embedding.continuous

/-- The all-zero tuple is present. -/
theorem origin : ∃ x, M.f x = 0 := M.finite _ (by simp)

/-- Prescribe the coordinates on any finite set, leaving all others zero. -/
theorem realize (y : D → Y) (F : Finset D) :
    ∃ x, EqOn (M.f x) y (↑F) := by
  classical
  let z (d : D) := if d ∈ F then y d else 0
  have h : support z ⊆ ↑F := by
    intro d hd
    exact Classical.byContradiction fun hn ↦ hd (ite_eq_right hn)
  obtain ⟨x, hx⟩ := M.finite z (F.finite_toSet.subset h)
  exact ⟨x, hx.symm ▸ (show EqOn z y (↑F) from fun _ hi ↦ ite_eq_left hi)⟩

/-- The image is dense in the product. -/
theorem dense : DenseRange M.f := by
  intro y
  apply mem_closure_iff.mpr
  intro W ho hy
  obtain ⟨F, U, hu, hs⟩ := isOpen_pi_iff.mp ho _ hy
  obtain ⟨x, hx⟩ := M.realize y F
  exact ⟨_, hs (fun i hi ↦ (hx hi).symm ▸ (hu i hi).2), mem_range_self x⟩

/-- A finite restriction at a point suffices to keep that point in
a given open set. -/
theorem control {W : Set X} (ho : IsOpen W) {x : X} (hx : x ∈ W) :
    ∃ F : Finset D, ∀ y, EqOn (M.f y) (M.f x) (↑F) → y ∈ W := by
  obtain ⟨V, hv, rfl⟩ := M.embedding.isInducing.isOpen_iff.mp ho
  obtain ⟨F, U, hu, hs⟩ := isOpen_pi_iff.mp hv (M.f x) hx
  refine ⟨F, fun y h ↦ hs ?_⟩
  intro i hi
  rw [h hi]
  exact (hu i hi).2

/-- A nonempty open set permits arbitrary values separately at all but
finitely many coordinates. -/
theorem free {W : Set X} (ho : IsOpen W) (hn : W.Nonempty) :
    ∃ F : Finset D, ∀ d ∉ F, ∀ v, ∃ x ∈ W, M.f x d = v := by
  classical
  obtain ⟨x, hx⟩ := hn
  obtain ⟨F, hf⟩ := M.control ho hx
  refine ⟨F, fun d hd v ↦ ?_⟩
  obtain ⟨y, hy⟩ := M.realize (update (M.f x) d v) (insert d F)
  refine ⟨y, hf y ?_, (hy (Finset.mem_insert_self _ _)).trans (update_self _ _ _)⟩
  intro i hi
  exact (hy (Finset.mem_insert_of_mem hi)).trans (update_of_ne (ne_of_mem_of_not_mem hi hd) _ _)

end Model

end TopologyByExample.SparseCube
