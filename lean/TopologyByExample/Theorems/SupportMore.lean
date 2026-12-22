/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Isolated points and countability properties in finite support extensions

A neighbourhood at a vertex is controlled by a neighbourhood at each of
its finitely many support points, together with all the subvertices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.FiniteSupportExtension

variable {X : Type*} [TopologicalSpace X]

instance : HasIsolatedPoint (FiniteSupportExtension X) := ⟨_, isOpen_empty_vertex⟩

/-- The empty vertex has an open singleton disjoint from the original space. -/
theorem not_hyperconnected [Nonempty X] : ¬ PreirreducibleSpace (FiniteSupportExtension X) := by
  intro _
  obtain ⟨_, rfl, x, hx⟩ := nonempty_preirreducible_inter (isOpen_empty_vertex (Y := X))
    isOpenEmbedding_base.isOpen_range (singleton_nonempty _) (range_nonempty _)
  cases hx

/-- Anticompactness passes both ways through the extension. -/
theorem anticompact_iff : AnticompactSpace (FiniteSupportExtension X) ↔ AnticompactSpace X := by
  refine ⟨fun h ↦ ⟨fun K hk ↦ ?_⟩, fun _ ↦ inferInstance⟩
  exact Set.Finite.of_finite_image (h.finite_of_isCompact _ (hk.image continuous_base))
    isOpenEmbedding_base.injective.injOn

/-- Scatteredness passes both ways through the extension. -/
theorem scattered_iff : ScatteredSpace (FiniteSupportExtension X) ↔ ScatteredSpace X := by
  refine ⟨fun _ ↦ ScatteredSpace.of_injective isOpenEmbedding_base.injective continuous_base,
    fun _ ↦ scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_⟩
  by_cases h : (base ⁻¹' s).Nonempty
  · obtain ⟨x, hx, U, hu, hi⟩ := ScatteredSpace.exists_isolated h
    refine ⟨base x, hx, base '' U, isOpenEmbedding_base.isOpenMap.image_mem_nhds hu, ?_⟩
    rintro _ ⟨⟨y, hy, rfl⟩, hys⟩
    exact congrArg base (show y = x from hi ⟨hy, hys⟩)
  have hv : (vertex ⁻¹' s).Nonempty := by
    obtain ⟨x, hx⟩ := hs
    cases x with
    | base y => exact (h ⟨y, hx⟩).elim
    | vertex A => exact ⟨A, hx⟩
  obtain ⟨A, ha, hm⟩ := (measure Finset.card).wf.has_min _ hv
  refine ⟨vertex A, ha, chart A, (isOpen_chart A).mem_nhds (Finset.Subset.refl _), ?_⟩
  rintro (y | B) ⟨hy, hys⟩
  · exact (h ⟨y, hys⟩).elim
  exact congrArg vertex (Finset.eq_of_subset_of_card_le hy (le_of_not_gt (hm B hys)))

/-- Sequentially closed sets have closed trace and contain specialisations. -/
theorem sequential_iff : SequentialSpace (FiniteSupportExtension X) ↔ SequentialSpace X := by
  refine ⟨fun _ ↦ PointExtension.sequential_open isOpenEmbedding_base, fun _ ↦ ⟨?_⟩⟩
  intro s hs
  refine isOpen_compl_iff.mp (isOpen_iff.mpr
    ⟨(hs.preimage continuous_base.seqContinuous).isClosed.isOpen_compl, ?_⟩)
  intro F hf y hy
  exact fun h ↦ hf (hs (fun _ ↦ h)
    (tendsto_const_nhds.mono_right (specializes_vertex hy)))

/-- A local base at a vertex uses one neighbourhood per support point. -/
theorem firstCountable_iff : FirstCountableTopology (FiniteSupportExtension X) ↔
    FirstCountableTopology X := by
  classical
  refine ⟨fun _ ↦ isOpenEmbedding_base.isInducing.firstCountableTopology, fun _ ↦ ⟨?_⟩⟩
  rintro (x | A)
  · rw [← isOpenEmbedding_base.isOpenMap.map_nhds_eq continuous_base.continuousAt]
    infer_instance
  choose U hu using fun x : A ↦ (𝓝 (x : X)).exists_antitone_basis
  let V (f : A → ℕ) := ⋃ x : A, interior (U x (f x))
  let W (f : A → ℕ) := chart A ∩
    {z : FiniteSupportExtension X | (support z : Set X) ⊆ V f}
  have hb : (𝓝 (vertex A)).HasBasis (fun _ : A → ℕ ↦ True) W := by
    rw [hasBasis_iff]
    intro S
    constructor
    · intro hs
      obtain ⟨T, ht, ho, ha⟩ := mem_nhds_iff.mp hs
      have hp (x : A) : (x : X) ∈ base ⁻¹' T :=
        (isOpen_iff.mp ho).2 _ ha (base x) (Finset.singleton_subset_iff.mpr x.property)
      choose f hf using fun x : A ↦ (hu x).mem_iff.mp ((isOpen_iff.mp ho).1.mem_nhds (hp x))
      have hv : V f ⊆ base ⁻¹' T :=
        iUnion_subset fun x ↦ interior_subset.trans (hf x)
      refine ⟨f, trivial, Subset.trans ?_ ht⟩
      rintro (y | B) ⟨hy, hz⟩
      · exact hv (hz (by simp))
      exact (isOpen_iff.mp ho).2 _ ha _ hy
    rintro ⟨f, _, hf⟩
    have ho : IsOpen (W f) := (isOpen_chart A).inter
      (isOpen_support_subset (isOpen_iUnion fun _ ↦ isOpen_interior))
    refine mem_of_superset (ho.mem_nhds ⟨Finset.Subset.refl _, ?_⟩) hf
    intro x hx
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, mem_interior_iff_mem_nhds.mpr ((hu ⟨x, hx⟩).mem _)⟩
  exact hb.isCountablyGenerated

end TopologyByExample.FiniteSupportExtension
