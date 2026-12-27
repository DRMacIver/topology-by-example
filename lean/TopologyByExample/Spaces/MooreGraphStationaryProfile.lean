/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphStationary
public import TopologyByExample.Spaces.MooreGraphCoherent

/-!
# The split coherent graph

The two sides give a closed discrete set of size ℵ₁ without a
disjoint expansion, although every stationary indexed family has a
stationary separated subfamily.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Coherent

open Set Cardinal TopologicalSpace

theorem split_mk : #(OmegaOne ⊕ OmegaOne) = ℵ₁ := by
  rw [mk_sum, mk_labels, lift_id, add_eq_self aleph0_lt_aleph_one.le]

theorem split_isolates (S : Set (OmegaOne ⊕ OmegaOne)) (hs : #S ≤ ℵ₀) :
    ∃ f, graph.split.Isolates S f :=
  graph.split_isolates isolates S hs

theorem split_unseparated : ¬graph.split.Separated univ :=
  fun h ↦ crossings.not_collectionwiseHausdorff le_rfl aleph0_lt_mk
    (graph.collectionwiseHausdorff_iff.mpr (graph.split_separated_iff.mp h))

theorem split_not_normal : ¬NormalSpace graph.split.Space :=
  crossings.not_split_normal le_rfl aleph0_lt_mk

theorem split_not_countablyParacompact : ¬CountablyParacompactSpace graph.split.Space :=
  crossings.not_split_countablyParacompact le_rfl aleph0_lt_mk

/-- The union of both sets of vertices cannot be separated. -/
theorem split_vertices :
    IsClosed graph.split.vertices ∧ IsDiscrete graph.split.vertices ∧
      #graph.split.vertices = ℵ₁ ∧ ¬Expands graph.split.vertices := by
  refine ⟨graph.split.isClosed_vertices, graph.split.isDiscrete_vertices,
    graph.split.mk_vertices.trans split_mk, fun h ↦ split_unseparated ?_⟩
  rw [← graph.split.labels_vertices]
  exact Data.separated_of_expands h

/-- A pseudonormal Moore space with stationary separation but failure of
separation at the first uncountable cardinal. -/
theorem stationary_example :
    ∃ (V : Type) (A : Data V), #A.Space = ℵ₁ ∧ Develop.Moore A.Space ∧
      PseudonormalSpace A.Space ∧ ¬NormalSpace A.Space ∧ ¬CountablyParacompactSpace A.Space ∧
      A.Bipartite ∧ IsClosed A.vertices ∧ IsDiscrete A.vertices ∧
      #A.vertices = ℵ₁ ∧ ¬Expands A.vertices := by
  refine ⟨_, graph.split, ?_, graph.split.moore, Data.pseudonormal_of_isolates split_isolates,
    split_not_normal, split_not_countablyParacompact, graph.split_bipartite, split_vertices⟩
  exact graph.split.mk_space.trans split_mk

end TopologyByExample.MooreGraphs.Coherent
