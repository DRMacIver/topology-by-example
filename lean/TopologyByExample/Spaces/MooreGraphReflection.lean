/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphSize
public import TopologyByExample.Spaces.MooreGraphMetric
public import TopologyByExample.Spaces.MooreGraphRecording

/-!
# Reflection at an infinite cardinal

A failure of collectionwise Hausdorffness in a first countable space
can be transferred to a graph. Separating small closed discrete sets
in that graph is equivalent to metrizing small subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set TopologicalSpace Cardinal
open Data.Space

/-- Separation of every closed discrete set of size at most κ. -/
def ExpandsUpTo (κ : Cardinal) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ κ → Expands D

/-- Metrizability of every subspace of size at most κ. -/
def MetricUpTo (κ : Cardinal) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ Y : Set X, #Y ≤ κ → MetrizableSpace Y

variable {V : Type} (A : Data V) (κ : Cardinal.{0})

theorem Data.induced_metrizable_iff (S : Set V) :
    MetrizableSpace (A.induced S) ↔ A.Separated S := by
  constructor
  · intro h
    obtain ⟨f, hf⟩ := Data.metrizable_subspace_iff.mp h
    refine ⟨f, fun e hx hy ↦ hf e (A.edge_mem_induced.mpr ⟨hx, hy⟩)
      (A.vertex_mem_induced.mpr hx) (A.vertex_mem_induced.mpr hy)⟩
  intro h
  exact Data.Separated.metrizable ((A.labels_induced S).symm ▸ h)

theorem Data.expandsUpTo_iff :
    ExpandsUpTo κ A.Space ↔ ∀ S : Set V, #S ≤ κ → A.Separated S := by
  constructor
  · intro h S hs
    apply (A.expands_vertices_iff S).mp
    exact h _ (A.isClosed_vertex_image S) (A.isDiscrete_vertices.mono (image_subset_range _ _))
      (mk_image_le.trans hs)
  intro h Y hc hd hy
  exact (Data.expands_iff hc hd).mpr (h _ ((A.mk_labels_le Y).trans hy))

theorem Data.metricUpTo_iff (hk : ℵ₀ ≤ κ) :
    MetricUpTo κ A.Space ↔ ExpandsUpTo κ A.Space := by
  rw [A.expandsUpTo_iff]
  exact ⟨fun h S hs ↦ (A.induced_metrizable_iff S).mp (h _ (A.mk_induced_le hk hs)),
    fun h Y hy ↦ Data.Separated.metrizable (h _ ((A.mk_labels_le Y).trans hy))⟩

variable {κ} {X : Type} [TopologicalSpace X]

/-- The graph records the obstruction to separating a closed discrete subspace,
while all its small subspaces have compatible metrics. -/
theorem exists_graph [FirstCountableTopology X] (hk : ℵ₀ ≤ κ)
    (hs : ExpandsUpTo κ X) (hn : ¬CollectionwiseHausdorffSpace X) :
    ∃ (V : Type) (A : Data V), ExpandsUpTo κ A.Space ∧ MetricUpTo κ A.Space ∧
      ¬CollectionwiseHausdorffSpace A.Space ∧ ¬MetrizableSpace A.Space := by
  have hf : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ¬Expands D := by
    by_contra! h
    apply hn
    refine ⟨fun D hc hd ↦ ?_⟩
    obtain ⟨U, hu, hU⟩ := h D hc hd
    exact ⟨U, fun p ↦ (hu p).1, fun p ↦ (hu p).2, hU⟩
  obtain ⟨D, hc, hd, hD⟩ := hf
  have hsmall (S : Set D) (he : #S ≤ κ) : Expands (Subtype.val '' S) := by
    have hsub : Subtype.val '' S ⊆ D := fun _ ⟨x, _, he⟩ ↦ he ▸ x.property
    exact hs _ (isClosed_of_subset_discrete_closed hsub hd hc) (hd.mono hsub)
      (mk_image_le.trans he)
  obtain ⟨B⟩ := LocalBases.exists_of_countable (D := D) fun S hs ↦
    hsmall S (hs.le_aleph0.trans hk)
  have hex : ExpandsUpTo κ B.record.Space :=
    (B.record.expandsUpTo_iff κ).mpr fun S he ↦ (B.separated_iff S).mpr (hsmall S he)
  have hbad : ¬B.record.Separated Set.univ := by
    rw [B.separated_iff, image_univ, Subtype.range_val]
    exact hD
  exact ⟨D, B.record, hex, (B.record.metricUpTo_iff κ hk).mpr hex,
    mt B.record.collectionwiseHausdorff_iff.mp hbad, mt B.record.metrizable_iff.mp hbad⟩

end TopologyByExample.MooreGraphs
