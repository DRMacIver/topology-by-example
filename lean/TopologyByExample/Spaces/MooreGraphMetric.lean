/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphMetricBasis
public import TopologyByExample.Spaces.MooreGraphExpansion
public import TopologyByExample.Theorems.TinyBundle004

/-!
# Metrizing arbitrary subspaces of graph spaces

Apply Nagata–Smirnov to the disjoint layers. In the converse direction
only the closed discrete set of retained vertices needs to be expanded.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Topology TopologicalSpace Space

variable {V : Type} {A : Data V} {Y : Set A.Space} {f : V → ℕ}

/-- A cutoff assignment on the retained edges gives a σ-locally finite basis. -/
theorem CutsWithin.sigmaLocallyFiniteBase (h : A.CutsWithin Y f) :
    SigmaLocallyFiniteBase Y :=
  ⟨fun k ↦ range (localLayer Y f k), layer_basis Y f, fun k ↦ (h.locallyFinite k).on_range⟩

theorem CutsWithin.metrizable (h : A.CutsWithin Y f) : MetrizableSpace Y := by
  have := h.sigmaLocallyFiniteBase
  exact metrizableSpace_of_sigmaLocallyFiniteBase

/-- The expansion criterion applied inside the subspace. -/
theorem cutsWithin_of_collectionwiseHausdorff (h : CollectionwiseHausdorffSpace Y) :
    ∃ f, A.CutsWithin Y f := by
  classical
  let D := (Subtype.val : Y → A.Space) ⁻¹' A.vertices
  obtain ⟨U, hu, hx, hd⟩ := h.expand D (A.isClosed_vertices.preimage continuous_subtypeVal)
    (A.isDiscrete_vertices.preimage continuous_subtypeVal.continuousOn Subtype.val_injective)
  let i (x : V) (h : vertex x ∈ Y) : D := ⟨⟨vertex x, h⟩, A.vertex_mem_vertices x⟩
  have choice (x : V) : ∃ k, ∀ h : vertex x ∈ Y,
      Subtype.val ⁻¹' A.star x k ⊆ U (i x h) := by
    by_cases hy : vertex x ∈ Y
    · obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (hu (i x hy))
      have hp := hx (i x hy)
      rw [← he] at hp
      obtain ⟨k, hk⟩ := star_of_open hw (show vertex x ∈ W from hp)
      exact ⟨k, fun _ ↦ (preimage_mono hk).trans_eq he⟩
    exact ⟨0, fun h ↦ (hy h).elim⟩
  choose f hf using choice
  refine ⟨f, fun e he hl hr ↦ ?_⟩
  by_contra! hn
  have hne : i e.left hl ≠ i e.right hr :=
    fun he ↦ e.ne (vertex.inj (congrArg (fun p : D ↦ p.val.val) he))
  let p : Y := ⟨edge e, he⟩
  have hp : p ∈ U (i e.left hl) := hf _ hl (edge_mem_star.mpr (.inl ⟨rfl, hn.1⟩))
  have hq : p ∈ U (i e.right hr) := hf _ hr (edge_mem_star.mpr (.inr ⟨rfl, hn.2⟩))
  exact disjoint_left.mp (hd hne) hp hq

private theorem cwh_of_metric {X : Type} [TopologicalSpace X] [MetrizableSpace X] :
    CollectionwiseHausdorffSpace X := by
  have := monotoneNormal_of_metrizable (X := X)
  have := collectionwise_of_monotoneNormal (X := X)
  exact collectionwiseHausdorff_of_collectionwise

/-- A subspace is metrizable precisely when its retained edges pass the cutoff test. -/
theorem metrizable_subspace_iff :
    MetrizableSpace Y ↔ ∃ f, A.CutsWithin Y f :=
  ⟨fun _ ↦ cutsWithin_of_collectionwiseHausdorff cwh_of_metric, fun ⟨_, hf⟩ ↦ hf.metrizable⟩

/-- A subspace whose vertices have disjoint stars is metrizable, regardless of its edge set. -/
theorem Separated.metrizable (h : A.Separated (A.labels Y)) : MetrizableSpace Y :=
  h.elim fun _ hf ↦ hf.within.metrizable

variable (A)

/-- Metrizability is equivalent to a simultaneous separation of the vertices. -/
theorem metrizable_iff : MetrizableSpace A.Space ↔ A.Separated univ := by
  refine ⟨fun _ ↦ A.collectionwiseHausdorff_iff.mp cwh_of_metric, fun h ↦ ?_⟩
  have : MetrizableSpace (univ : Set A.Space) := Separated.metrizable
    (h.mono (subset_univ _))
  exact (Homeomorph.Set.univ A.Space).symm.isEmbedding.metrizableSpace

theorem collectionwiseHausdorff_iff_metrizable :
    CollectionwiseHausdorffSpace A.Space ↔ MetrizableSpace A.Space :=
  A.collectionwiseHausdorff_iff.trans A.metrizable_iff.symm

end TopologyByExample.MooreGraphs.Data
