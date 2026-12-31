/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Manifold.Dimension
public import TopologyByExample.Theorems.PL.Realization.Cells
public import Mathlib.Order.Preorder.Finite
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A finite triangulation of a manifold is pure

The relative interior of every maximal face is an open subset of
the manifold. At any of its points the barycentric chart and a manifold
chart have the same dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.LocalModels

namespace TopologyByExample.PL

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V} {s : Finset V}

open Realization

/-- Every point in the interior of a maximal face has a Euclidean chart
with one fewer coordinate than the number of vertices of the face. -/
theorem at_maximal_face [DecidableEq V] (hs : Maximal (· ∈ K) s) {v : V} (hv : v ∈ s)
    {x : Realization K} (hx : x ∈ cell K s) : At x (↥(s.erase v) → ℝ) := by
  let e := cellHomeomorph hs.1 hv
  let y : cell K s := ⟨x, hx⟩
  have h : At (e y) (↥(s.erase v) → ℝ) :=
    At.pull (isOpen_corner _).isOpenEmbedding_subtypeVal (LocalModels.self _)
  have h' : At y (↥(s.erase v) → ℝ) := by
    simpa only [Homeomorph.symm_apply_apply] using h.map e.symm
  exact h'.push (isOpen_cell hs).isOpenEmbedding_subtypeVal

/-- If a point in the interior of a maximal face is locally Euclidean
of dimension `n`, the face has `n + 1` vertices. -/
theorem card_maximal_face {n : ℕ} (hs : Maximal (· ∈ K) s)
    {x : Realization K} (hx : x ∈ cell K s) (h : At x (Fin n → ℝ)) :
    s.card = n + 1 := by
  classical
  obtain ⟨v, hv⟩ := face_nonempty hs.1
  have he := (at_maximal_face hs hv hx).finrank_eq h
  rw [Module.finrank_pi, Module.finrank_pi, Fintype.card_fin, Fintype.card_coe,
    Finset.card_erase_of_mem hv] at he
  have hp := Finset.card_pos.mpr (face_nonempty hs.1)
  omega

/-- All faces of a triangulated topological manifold belong to simplices
of the manifold dimension. -/
theorem pure_of_manifold {n : ℕ} (h : ∀ x : Realization K, At x (Fin n → ℝ)) :
    ∀ s ∈ K, ∃ t ∈ K, t.card = n + 1 ∧ s ⊆ t := by
  intro s hs
  obtain ⟨t, hst, ht⟩ := Finite.exists_le_maximal (p := fun t ↦ t ∈ K) hs
  obtain ⟨x, hx⟩ := cell_nonempty ht.1
  exact ⟨t, ht.1, card_maximal_face ht hx (h x), hst⟩

assert_standard_axioms pure_of_manifold

end TopologyByExample.PL
