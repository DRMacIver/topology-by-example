/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.RigidAttachmentDimension

/-!
# Countable dispersion sets of rigid attachments

If `K` is a Hausdorff space with a countable dispersion set, so is the rigid attachment
`RigidAttachment K d`. With a countable dispersion set `D_K` of `K` and countable dispersion sets
`D_n` of the attached subtrees, the set
`D = (D_K × {0}) ∪ {(d n, 0) : n} ∪ ⋃ n, {d n} × D_n` is countable. A connected subset of the
complement of `D` that meets the open set `P_n` of points of the `n`-th subtree other than its root
stays inside `P_n`, because `P_n` is relatively clopen in the complement of the root `(d n, 0)`;
so it is a connected subset of the `n`-th subtree avoiding `D_n`. A connected subset meeting no
`P_n` lies in the base and avoids `D_K`. Either way it has at most one point.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function unitInterval
open TopologyByExample.RigidDendriteConstruction

universe u

namespace TopologyByExample

/-- The subtrees of the rigid dendrite have countable dispersion sets. -/
theorem RigidSubtree.hasCountableDispersionSet (n : ℕ) :
    HasCountableDispersionSet (RigidSubtree n) :=
  have := RigidDendrite.hasCountableDispersionSet
  hasCountableDispersionSet_of_injective (RigidSubtree.isClosedEmbedding_toDendrite n).injective
    (RigidSubtree.isClosedEmbedding_toDendrite n).continuous

namespace RigidAttachment

open RigidAttachmentsConstruction

variable {K : Type u} [TopologicalSpace K] {d : ℕ → K}

omit [TopologicalSpace K] in
theorem range_fiberIncl_subset (n : ℕ) :
    range (fiberIncl (d := d) n) ⊆ petal (d := d) n ∪ {baseIncl (d n)} := by
  rintro _ ⟨z, rfl⟩
  by_cases hz : z = RigidSubtree.root n
  · subst hz
    exact Or.inr rfl
  · left
    rw [petal_eq_image]
    exact ⟨z, hz, rfl⟩

omit [TopologicalSpace K] in
theorem petal_subset_range (n : ℕ) : petal (d := d) n ⊆ range (fiberIncl (d := d) n) := by
  rw [petal_eq_image]
  exact image_subset_range _ _

omit [TopologicalSpace K] in
theorem mem_range_baseIncl_of_forall_notMem_petal {x : RigidAttachment K d}
    (h : ∀ n, x ∉ petal (d := d) n) : x ∈ range baseIncl := by
  by_cases h0 : x.val.2 = 0
  · exact ⟨x.val.1, Subtype.ext (Prod.ext rfl h0.symm)⟩
  · obtain ⟨n, h1, hsub⟩ := x.property.resolve_left h0
    have hne : (⟨x.val.2, hsub⟩ : RigidSubtree n) ≠ RigidSubtree.root n := fun h ↦
      h0 (congrArg Subtype.val h)
    refine absurd ?_ (h n)
    rw [petal_eq_image]
    exact ⟨_, hne, Subtype.ext (Prod.ext h1.symm rfl)⟩

/-- The attachment space over a Hausdorff base with a countable dispersion set has a countable
dispersion set. -/
theorem hasCountableDispersionSet_attachment [T2Space K] [HasCountableDispersionSet K] :
    HasCountableDispersionSet (RigidAttachment K d) := by
  obtain ⟨DK, hDKc, hDK⟩ := HasCountableDispersionSet.exists_set (X := K)
  choose DT hDTc hDT using fun n ↦ (RigidSubtree.hasCountableDispersionSet n).exists_set
  let D : Set (RigidAttachment K d) :=
    baseIncl '' DK ∪ range (fun n ↦ baseIncl (d n)) ∪ ⋃ n, fiberIncl n '' DT n
  refine ⟨⟨D, ((hDKc.image _).union (countable_range _)).union
    (countable_iUnion fun n ↦ (hDTc n).image _), fun t ht htc ↦ ?_⟩⟩
  by_cases hp : ∃ n, (t ∩ petal (d := d) n).Nonempty
  · obtain ⟨n, hn⟩ := hp
    have hsub : t ⊆ petal (d := d) n := by
      refine htc.subset_left_of_subset_union (isOpen_petal n)
        (isClosedEmbedding_fiberIncl n).isClosed_range.isOpen_compl
        (disjoint_compl_right_iff_subset.2 (petal_subset_range n)) (fun x hx ↦ ?_) hn
      by_cases hr : x ∈ range (fiberIncl (d := d) n)
      · rcases range_fiberIncl_subset n hr with h | h
        · exact Or.inl h
        · exact absurd (Or.inl (Or.inr ⟨n, (mem_singleton_iff.1 h).symm⟩)) (ht hx)
      · exact Or.inr hr
    obtain ⟨t', rfl⟩ : ∃ t', fiberIncl (d := d) n '' t' = t :=
      ⟨_, image_preimage_eq_of_subset (hsub.trans (petal_subset_range n))⟩
    have ht'c : IsPreconnected t' := (isEmbedding_fiberIncl n).isInducing.isPreconnected_image.1 htc
    have ht'D : t' ⊆ (DT n)ᶜ := fun z hz hzD ↦
      ht ⟨z, hz, rfl⟩ (Or.inr (mem_iUnion.2 ⟨n, z, hzD, rfl⟩))
    exact (hDT n t' ht'D ht'c).image _
  · have hrange : t ⊆ range baseIncl := fun x hx ↦
      mem_range_baseIncl_of_forall_notMem_petal fun n hxn ↦ hp ⟨n, x, hx, hxn⟩
    obtain ⟨t', rfl⟩ : ∃ t', baseIncl (d := d) '' t' = t :=
      ⟨_, image_preimage_eq_of_subset hrange⟩
    have ht'c : IsPreconnected t' :=
      isClosedEmbedding_baseIncl.isInducing.isPreconnected_image.1 htc
    have ht'D : t' ⊆ DKᶜ := fun k hk hkD ↦ ht ⟨k, hk, rfl⟩ (Or.inl (Or.inl ⟨k, hkD, rfl⟩))
    exact (hDK t' ht'D ht'c).image _

end RigidAttachment

namespace RigidAttachmentOp

variable {K : Type u} [TopologicalSpace K]

/-- A countable dispersion set passes from `K` to its rigid attachment. -/
theorem hasCountableDispersionSet_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → HasCountableDispersionSet K →
      Subsingleton K ∨ HasCountableDispersionSet (RigidAttachmentOp K) := by
  intro _ _ _ _
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ HasCountableDispersionSet Y).2
      RigidAttachment.hasCountableDispersionSet_attachment)

end RigidAttachmentOp

end TopologyByExample
