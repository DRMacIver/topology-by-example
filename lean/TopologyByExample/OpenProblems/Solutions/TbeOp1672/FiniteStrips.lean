/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1672.Model
public import TopologyByExample.Theorems.Connectedness
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Finite unions of panels

Above any positive seam height only finitely many strips occur, and these form a compact
locally connected set as a Hausdorff quotient of a finite disjoint union of squares.
This gives local connectedness at positive height. It also shows that the full space,
including its limiting circle, is closed in the compact cylinder.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

private abbrev Indices (N : ℕ) := (n : Fin N) × Fin (n.val + 1)

private noncomputable def firstPanels (N : ℕ) : Set (I × Angle) := ⋃ j : Indices N, panel j.1 j.2

private theorem firstPanels_closed (N : ℕ) : IsClosed (firstPanels N) :=
  isClosed_iUnion_of_finite fun j ↦ (compact_panel j.1.val j.2).isClosed

private theorem mem_firstPanels {N : ℕ} {p : I × Angle} (hp : p ∈ spaceSet) (h : seam N < p.1) :
    p ∈ firstPanels N := by
  obtain hz | ⟨n, i, hpi⟩ := hp
  · exact (h.not_ge (hz.trans_le bot_le)).elim
  · have hn : n < N := by
      by_contra! hN
      exact h.not_ge ((panel_height hpi).2.trans (strictAnti_seam.antitone hN))
    exact mem_iUnion.mpr ⟨⟨⟨n, hn⟩, i⟩, hpi⟩

private theorem firstPanels_subset (N : ℕ) : firstPanels N ⊆ spaceSet := by
  intro p hp
  obtain ⟨j, hpi⟩ := mem_iUnion.mp hp
  exact panel_subset j.1 j.2 hpi

/-- The full winding space is compact. -/
theorem compact_spaceSet : IsCompact spaceSet := by
  apply IsClosed.isCompact
  apply isOpen_compl_iff.mp
  apply isOpen_iff_forall_mem_open.mpr
  intro p hp
  have hp₀ : (0 : I) < p.1 := lt_of_le_of_ne bot_le (fun h ↦ hp (Or.inl h.symm))
  obtain ⟨N, hN⟩ := (tendsto_seam.eventually_lt_const hp₀).exists
  let V := {q : I × Angle | seam N < q.1} ∩ (firstPanels N)ᶜ
  refine ⟨V, fun q hq hqX ↦ hq.2 (mem_firstPanels hqX hq.1), ?_, ?_⟩
  · exact (isOpen_lt continuous_const continuous_fst).inter (firstPanels_closed N).isOpen_compl
  · exact ⟨hN, fun h ↦ hp (firstPanels_subset N h)⟩

private theorem finite_union_lc (N : ℕ) :
    LocallyConnectedSpace (Subtype.val ⁻¹' firstPanels N : Set spaceSet) := by
  let : TopologicalSpace (Indices N) := ⊥
  have : DiscreteTopology (Indices N) := ⟨rfl⟩
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  let f (p : Indices N × (I × I)) : (Subtype.val ⁻¹' firstPanels N : Set spaceSet) :=
    ⟨⟨point p.1.1 p.1.2 p.2, panel_subset _ _ (mem_range_self _)⟩,
      mem_iUnion.mpr ⟨p.1, mem_range_self p.2⟩⟩
  have hf : Continuous f := continuous_prod_of_discrete_left.mpr fun j ↦
    ((continuous_point j.1 j.2).subtype_mk _).subtype_mk _
  have hs : Function.Surjective f := by
    rintro ⟨⟨p, hp⟩, h⟩
    obtain ⟨j, q, heq⟩ := mem_iUnion.mp (show p ∈ firstPanels N from h)
    exact ⟨(j, q), Subtype.ext (Subtype.ext heq)⟩
  exact (IsQuotientMap.of_surjective_continuous hs hf).isCoinducing.locallyConnectedSpace

/-- At positive height, the winding space has a neighborhood basis of connected subsets. -/
theorem positive_connected_nhds (p : spaceSet) (hp : 0 < p.val.1) (U : Set spaceSet)
    (hU : U ∈ 𝓝 p) : ∃ V ∈ 𝓝 p, IsPreconnected V ∧ V ⊆ U := by
  obtain ⟨N, hN⟩ := (tendsto_seam.eventually_lt_const hp).exists
  let F : Set spaceSet := Subtype.val ⁻¹' firstPanels N
  have hnF : F ∈ 𝓝 p := Filter.mem_of_superset
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).mem_nhds hN)
    (fun z hz ↦ mem_firstPanels z.property hz)
  let x : F := ⟨p, mem_of_mem_nhds hnF⟩
  have hmap : map ((↑) : F → spaceSet) (𝓝 x) = 𝓝 p :=
    map_nhds_subtypeVal_eq_nhds x.property hnF
  obtain ⟨V, hV, hconn, hsub⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (finite_union_lc N) x (Subtype.val ⁻¹' U) (continuous_subtypeVal.continuousAt hU)
  refine ⟨Subtype.val '' V, hmap ▸ Filter.image_mem_map hV,
    hconn.image _ continuous_subtypeVal.continuousOn, ?_⟩
  exact image_subset_iff.mpr hsub

end TopologyByExample.OpenProblems.Solutions.TbeOp1672
