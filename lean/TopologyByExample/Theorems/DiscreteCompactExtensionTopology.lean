/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle027
public import TopologyByExample.Theorems.SparseTwin061
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.DiscreteCompactExtensionTopology`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.DiscreteCompactExtensionPreservation
section _Consolidated_001

/-!
# Closed-set preservation in a compact-open extension

A closed subset of the old space remains closed after adjoining the new limit
points if, in every sequence of pieces, it misses a tail. This is the finite
avoidance condition used to preserve earlier separations in the Nyikos recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample.DiscreteCompactExtension.Data

variable {X : Type*} [TopologicalSpace X] {ι : Type*}
variable (D : Data (X := X) (ι := ι))

/-- Old-point membership is unchanged by the embedding. -/
theorem old_mem_image (F : Set X) (x : X) : D.old x ∈ D.old '' F ↔ x ∈ F :=
  D.isOpenEmbedding_old.injective.mem_set_image

/-- An image of old points contains no new point. -/
theorem added_notMem_image (F : Set X) (j : ι) : D.added j ∉ D.old '' F := by
  rintro ⟨x, _, h⟩
  exact D.old_ne_added x j h

/-- The trace of an old subset on a compactified sequence. -/
theorem component_preimage_old_image (F : Set X) (j : ι) :
    D.component j ⁻¹' (D.old '' F) =
      OnePoint.some '' {x : Σ n, D.piece (j, n) | x.2.val ∈ F} := by
  ext z
  induction z using OnePoint.rec with
  | infty =>
    change D.added j ∈ D.old '' F ↔ _
    exact iff_of_false (D.added_notMem_image F j) OnePoint.infty_notMem_image_coe
  | coe z =>
    change D.component j (OnePoint.some z) ∈ D.old '' F ↔ _
    rw [show D.component j (OnePoint.some z) = D.old z.2.val from
      (D.old_of_piece j z.1 z.2).symm]
    rw [D.old_mem_image]
    exact (OnePoint.coe_injective.mem_set_image
      (s := {x : Σ n, D.piece (j, n) | x.2.val ∈ F}) (a := z)).symm

/-- The trace of an old subset on the untouched complement. -/
theorem inl_preimage_old_image (F : Set X) :
    Sum.inl ⁻¹' (D.old '' F) = {x : D.remainder | x.val ∈ F} := by
  ext x
  change Sum.inl x ∈ D.old '' F ↔ x.val ∈ F
  rw [← D.old_of_remainder x, D.old_mem_image]

/-- A closed set missing a tail of every new sequence remains closed. -/
theorem isClosed_image_old_of_eventually_disjoint {F : Set X} (hF : IsClosed F)
    (havoid : ∀ j, ∃ m, ∀ n, m ≤ n → Disjoint F (D.piece (j, n))) :
    IsClosed (D.old '' F) := by
  rw [isClosed_sum_iff]
  constructor
  · rw [D.inl_preimage_old_image]
    exact hF.preimage continuous_subtypeVal
  · rw [isClosed_sigma_iff]
    intro j
    change IsClosed (D.component j ⁻¹' (D.old '' F))
    rw [D.component_preimage_old_image, OnePoint.isClosed_image_coe]
    have hc : IsClosed {x : Σ n, D.piece (j, n) | x.2.val ∈ F} :=
      hF.preimage (continuous_sigma fun _ ↦ continuous_subtypeVal)
    refine ⟨hc, ?_⟩
    obtain ⟨m, hm⟩ := havoid j
    apply (CompactSequence.isCompact_head (fun n ↦ D.piece (j, n)) m).of_isClosed_subset hc
    intro x hx
    change x.1 < m
    by_contra hn
    exact disjoint_left.1 (hm x.1 (Nat.le_of_not_gt hn)) hx x.2.property

/-- A clopen old set missing every new sequence eventually remains clopen. -/
theorem isClopen_image_old_of_eventually_disjoint {F : Set X} (hF : IsClopen F)
    (havoid : ∀ j, ∃ m, ∀ n, m ≤ n → Disjoint F (D.piece (j, n))) :
    IsClopen (D.old '' F) :=
  ⟨D.isClosed_image_old_of_eventually_disjoint hF.isClosed havoid,
    D.isOpenEmbedding_old.isOpenMap _ hF.isOpen⟩

end TopologyByExample.DiscreteCompactExtension.Data

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.DiscreteCompactExtensionTopology
section _Consolidated_002

/-!
# The compact-open extension on the original carrier

The sum-space construction is transported to the disjoint union of the original
carrier and its designated new points. The original inclusion is open, and the
construction preserves Hausdorffness, local compactness and first countability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.DiscreteCompactExtension.Data

variable {X : Type*} [TopologicalSpace X] {ι : Type*}
variable (D : Data (X := X) (ι := ι))

/-- First countability is preserved by adjoining the new sequence limits. -/
theorem firstCountable_model [FirstCountableTopology X] : FirstCountableTopology D.Model := by
  constructor
  intro z
  obtain ⟨x, rfl⟩ := D.bijective_pointMap.surjective z
  rcases x with x | j
  · change IsCountablyGenerated (𝓝 (D.old x))
    rw [← D.isOpenEmbedding_old.map_nhds_eq]
    infer_instance
  · exact (D.hasBasis_nhds_added j).isCountablyGenerated

/-- Each point still has a compact neighbourhood. -/
theorem weaklyLocallyCompact_model [WeaklyLocallyCompactSpace X] :
    WeaklyLocallyCompactSpace D.Model := by
  constructor
  intro z
  obtain ⟨x, rfl⟩ := D.bijective_pointMap.surjective z
  rcases x with x | j
  · obtain ⟨K, hKc, hKx⟩ := exists_compact_mem_nhds x
    exact ⟨D.old '' K, hKc.image D.isOpenEmbedding_old.continuous,
      D.isOpenEmbedding_old.image_mem_nhds.2 hKx⟩
  · exact ⟨D.tail j 0, D.isCompact_tail j 0,
      (D.isOpen_tail j 0).mem_nhds (D.added_mem_tail j 0)⟩

/-- Hausdorffness is preserved by the extension. -/
theorem t2Space_model [T2Space X] : T2Space D.Model := by
  let (j : ι) : WeaklyLocallyCompactSpace (Σ n, D.piece (j, n)) :=
    weaklyLocallyCompactSpace_sigma _
  infer_instance

/-- Local compactness is preserved for Hausdorff original spaces. -/
theorem locallyCompact_model [T2Space X] [WeaklyLocallyCompactSpace X] :
    LocallyCompactSpace D.Model := by
  let := D.t2Space_model
  let := D.weaklyLocallyCompact_model
  infer_instance

/-- Compact clopen local bases are preserved by the extension. -/
theorem zeroDimensional_model [T2Space X] [WeaklyLocallyCompactSpace X]
    [ZeroDimensionalSpace X] : ZeroDimensionalSpace D.Model := by
  let := D.t2Space_model
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro z
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨x, rfl⟩ := D.bijective_pointMap.surjective z
    rcases x with x | j
    · change U ∈ 𝓝 (D.old x) at hU
      obtain ⟨K, hK, hKU⟩ := ((nhds_basis_compact_isClopen x).map D.old).mem_iff.1
        ((D.isOpenEmbedding_old.map_nhds_eq x).symm ▸ hU)
      exact ⟨D.old '' K, ⟨⟨(hK.1.image D.isOpenEmbedding_old.continuous).isClosed,
        D.isOpenEmbedding_old.isOpenMap _ hK.2.1.isOpen⟩,
        mem_image_of_mem _ hK.2.2⟩, hKU⟩
    · obtain ⟨m, _, hm⟩ := (D.hasBasis_nhds_added j).mem_iff.1 hU
      exact ⟨D.tail j m, ⟨D.isClopen_tail j m, D.added_mem_tail j m⟩, hm⟩
  · rintro ⟨K, ⟨hKo, hxK⟩, hKU⟩
    exact mem_of_superset (hKo.isOpen.mem_nhds hxK) hKU

/-- The extension on the actual carrier consisting of old and designated new points. -/
def Extension (_D : Data (X := X) (ι := ι)) := X ⊕ ι

instance : TopologicalSpace D.Extension :=
  TopologicalSpace.induced D.pointEquiv inferInstance

/-- The carrier topology is identified with the explicit compactified-sum model. -/
def modelHomeomorph : D.Extension ≃ₜ D.Model :=
  (show D.Extension ≃ D.Model from D.pointEquiv).toHomeomorphOfIsInducing ⟨rfl⟩

/-- The old-point inclusion into the actual carrier. -/
def oldInclusion : X → D.Extension := Sum.inl

/-- The designated new point in the actual carrier. -/
def newPoint : ι → D.Extension := Sum.inr

/-- The model sends an old carrier point to its original-space image. -/
@[simp]
theorem modelHomeomorph_old (x : X) : D.modelHomeomorph (D.oldInclusion x) = D.old x := rfl

/-- The model sends a new carrier point to the corresponding sequence limit. -/
@[simp]
theorem modelHomeomorph_new (j : ι) : D.modelHomeomorph (D.newPoint j) = D.added j := rfl

/-- The old-point inclusion carries exactly the original topology and is open. -/
theorem isOpenEmbedding_oldInclusion : IsOpenEmbedding D.oldInclusion :=
  D.modelHomeomorph.isOpenEmbedding.of_comp D.oldInclusion D.isOpenEmbedding_old

/-- The original-carrier extension remains first countable. -/
instance [FirstCountableTopology X] : FirstCountableTopology D.Extension := by
  let := D.firstCountable_model
  exact D.modelHomeomorph.isEmbedding.firstCountableTopology

/-- The original-carrier extension remains Hausdorff. -/
instance [T2Space X] : T2Space D.Extension := by
  let := D.t2Space_model
  exact D.modelHomeomorph.isEmbedding.t2Space

/-- The original-carrier extension remains locally compact. -/
instance [T2Space X] [WeaklyLocallyCompactSpace X] : LocallyCompactSpace D.Extension := by
  let := D.locallyCompact_model
  exact D.modelHomeomorph.isOpenEmbedding.locallyCompactSpace

/-- The original-carrier extension retains a clopen basis. -/
instance [T2Space X] [WeaklyLocallyCompactSpace X] [ZeroDimensionalSpace X] :
    ZeroDimensionalSpace D.Extension := by
  let := D.zeroDimensional_model
  apply ZeroDimensionalSpace.of_hasBasis
  intro x
  refine ⟨Set D.Model, (fun U ↦ IsClopen U ∧ D.modelHomeomorph x ∈ U),
    (fun U ↦ D.modelHomeomorph ⁻¹' U), (fun U hU ↦ hU.1.preimage
      D.modelHomeomorph.continuous), ?_⟩
  rw [D.modelHomeomorph.isInducing.nhds_eq_comap]
  exact (nhds_basis_isClopen (D.modelHomeomorph x)).comap _

end TopologyByExample.DiscreteCompactExtension.Data

end
end _Consolidated_002
