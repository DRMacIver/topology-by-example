/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionMeagreTree
import all TopologyByExample.Theorems.ProjectionMeagreTree
import all TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.LeafBundle029
import TopologyByExample.Theorems.PolishSpacesCompactDim

/-!
# Category and dimension of the finite-support tree

The edges are compact and have empty interior in the ambient dendrite.
Since the finite-support tree is dense, the edges still have empty interior
there. They give a countable compact cover, so a countable dispersion set
bounds the covering dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.MeagreTree

open RigidDendriteConstruction PolishSpaces

private def edge (n : ℕ) (t : I) : Tree := ⟨edgeParam n t, edge_mem _ _ _⟩

private theorem compact_edge (n : ℕ) : IsCompact (range (edge n)) :=
  isCompact_range ((continuous_edgeParam n).subtype_mk _)

private theorem in_edge (x : Tree) (e : ℕ)
    (hx : x.val = edgePoint e (coord x.val e) (coord_nonneg _ _) (coord_le_len _ _)) :
    x ∈ range (edge e) := by
  let t : I := ⟨coord x.val e / edgeLen e, div_nonneg (coord_nonneg _ _) (edgeLen_pos _).le,
    (div_le_one (edgeLen_pos _)).mpr (coord_le_len _ _)⟩
  refine ⟨t, Subtype.ext ?_⟩
  have ht : (t : ℝ) * edgeLen e = coord x.val e := div_mul_cancel₀ _ (edgeLen_pos _).ne'
  apply ext_coord
  intro d
  change edgeCoord e ((t : ℝ) * edgeLen e) d = _
  rw [ht]
  exact congrArg (fun p ↦ coord p d) hx.symm

private theorem edge_cover : (⋃ n, range (edge n)) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨N, hn⟩ := x.property
  have hb : ∀ e ≥ N + 1, coord x.val e = 0 := fun e he ↦ hn _ (by omega)
  clear hn
  induction N with
  | zero =>
    refine mem_iUnion.mpr ⟨0, in_edge x 0 ?_⟩
    apply ext_coord
    intro d
    cases d with
    | zero => rw [coord_edgePoint_self]
    | succ d =>
      rw [hb _ (by omega), coord_edgePoint_notMem _ _ _ _ (fun h ↦ by
        have := le_of_mem_ancestors h
        omega)]
  | succ n ih =>
    rcases (coord_nonneg x.val (n + 1)).eq_or_lt with he | he
    · apply ih
      intro e h
      rcases h.eq_or_lt with rfl | h
      · exact he.symm
      exact hb e h
    exact mem_iUnion.mpr ⟨n + 1, in_edge x _ (treeN_eq_edgePoint ⟨x.val, hb⟩ he)⟩

private theorem edge_nowhereDense (n : ℕ) : IsNowhereDense (range (edge n)) := by
  have hinj : Function.Injective (edgeParam n) := by
    intro s t he
    apply Subtype.ext
    apply mul_right_cancel₀ (edgeLen_pos n).ne'
    have hc := congrArg (fun p ↦ coord p n) he
    simpa only [edgeParam, coord_edgePoint_self] using hc
  have he := RigidDendrite.interior_range_eq_empty_of_injective (continuous_edgeParam n) hinj
  rw [(compact_edge n).isClosed.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro x hx
  have hm := dense.isDenseInducing_val.closure_image_mem_nhds
    (mem_interior_iff_mem_nhds.mp hx)
  have him : Subtype.val '' range (edge n) = range (edgeParam n) := by
    rw [← range_comp]
    rfl
  rw [him, (isCompact_range (continuous_edgeParam n)).isClosed.closure_eq] at hm
  have := mem_interior_iff_mem_nhds.mpr hm
  rw [he] at this
  exact this

/-- The finite-support tree is a countable union of nowhere dense arcs. -/
theorem meagre : IsMeagre (univ : Set Tree) :=
  edge_cover ▸ isMeagre_iUnion (fun n ↦ (edge_nowhereDense n).isMeagre)

theorem finiteDimensional : FiniteDimensionalSpace Tree := by
  have : SigmaCompactSpace Tree := SigmaCompactSpace_iff_exists_compact_covering.mpr
    ⟨_, compact_edge, edge_cover⟩
  have := RigidDendrite.hasCountableDispersionSet
  have := hasCountableDispersionSet_subspace carrier
  have : DimAtMostOneSpace Tree :=
    sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne
  exact dimAtMostOne_finiteDimensional

end TopologyByExample.IndependentProjection.MeagreTree
