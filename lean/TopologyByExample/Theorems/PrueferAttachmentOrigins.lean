/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferAttachmentPlacedTail
public import TopologyByExample.Theorems.PrueferAttachmentCompactTail

/-!
# Closed origins and density in the completed attachment

The old stage is dense after the slit completion. If a closed old origin set
meets the joined plane in compact pieces converging uniformly to the new origin,
then adjoining that one origin preserves closedness. The remaining origins are
fixed outside the joined plane and stay closed separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} [TopologicalSpace Y] {U : Set Y}

/-- The explicit slit map has dense range: only part of one vertical line is removed. -/
theorem denseRange_relativeMap (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0) : DenseRange (relativeMap c) := by
  have hd : Dense (({0}ᶜ : Set ℝ) ×ˢ (univ : Set ℝ)) :=
    (dense_compl_singleton (0 : ℝ)).prod dense_univ
  apply hd.mono
  intro p hp
  rw [range_relativeMap c hc]
  exact Or.inl (lt_of_le_of_ne (hc p.1) (fun h ↦ hp.1 ((hzero p.1).mp h.symm)))

/-- Extending a dense-range local map by the identity preserves density of the range. -/
theorem denseRange_extend {g : U → U} (hg : DenseRange g) :
    DenseRange (RelativeOpenEmbedding.extend g) := by
  apply dense_iff_inter_open.mpr
  intro W hW hne
  obtain ⟨y, hy⟩ := hne
  by_cases hyU : y ∈ U
  · obtain ⟨p, hp⟩ := hg.exists_mem_open
      (hW.preimage continuous_subtypeVal) ⟨⟨y, hyU⟩, hy⟩
    exact ⟨g p, hp, ⟨p, RelativeOpenEmbedding.extend_apply_mem g p⟩⟩
  · exact ⟨y, hy, ⟨y, RelativeOpenEmbedding.extend_apply_notMem g hyU⟩⟩

/-- The old stage is dense in the completed topology. -/
theorem denseRange_placed_old (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
    (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c)) :
    DenseRange (placedData hU e c hcont hc hzero hfix).old := by
  have hg : DenseRange (chartSlit e c) := e.symm.surjective.denseRange.comp
    ((denseRange_relativeMap c hc hzero).comp e.surjective.denseRange
      (isOpenEmbedding_relativeMap c hcont hc).continuous) e.symm.continuous
  have hD := denseRange_extend hg
  have h := (placedData hU e c hcont hc hzero hfix).coordinate.symm.surjective.denseRange.comp
    hD (placedData hU e c hcont hc hzero hfix).coordinate.symm.continuous
  convert h using 1
  funext y
  apply (placedData hU e c hcont hc hzero hfix).coordinate.injective
  simp only [SlitCompletion.Data.coordinate_old, Function.comp_apply, Homeomorph.apply_symm_apply]
  rfl

/-- A closed set fixed by the ambient old map stays closed in the completed carrier. -/
theorem isClosed_old_image_of_fixed {T : Type*} [TopologicalSpace T]
    (D : SlitCompletion.Data Y T) {R : Set Y} (hR : IsClosed R)
    (hfix : EqOn D.oldMap id R) : IsClosed (D.old '' R) := by
  have he : D.old '' R = D.coordinate.symm '' R := by
    apply image_congr
    intro y hy
    apply D.coordinate.injective
    simpa only [SlitCompletion.Data.coordinate_old, Homeomorph.apply_symm_apply, id_eq]
      using hfix hy
  rw [he]
  exact D.coordinate.symm.isClosedMap _ hR

/-- Compact selected origin pieces may acquire only the newly inserted origin as a limit.
The old origins outside the joined plane remain a separate closed set. -/
theorem isClosed_placed_origins [T2Space Y] (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ)
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c))
    {O : Set Y} (hO : IsClosed O) (C : ℕ → Set Y) (hC : ∀ n, IsCompact (C n))
    (htrace : O ∩ U = ⋃ n, C n)
    (htail : ∀ W ∈ 𝓝 ((placedData hU e c hcont hc hzero hfix).fibre fibreZero),
      ∀ᶠ n : ℕ in atTop, (placedData hU e c hcont hc hzero hfix).old '' C n ⊆ W) :
    IsClosed (insert ((placedData hU e c hcont hc hzero hfix).fibre fibreZero)
      ((placedData hU e c hcont hc hzero hfix).old '' O)) := by
  let D := placedData hU e c hcont hc hzero hfix
  let : T2Space D.Space := D.coordinate.isEmbedding.t2Space
  have htailClosed : IsClosed (insert (D.fibre fibreZero) (⋃ n, D.old '' C n)) :=
    isClosed_adjoin_convergent_family _
      (fun n ↦ (hC n).image D.isOpenEmbedding_old.continuous) _ htail
  have hrest : IsClosed (D.old '' (O \ U)) :=
    isClosed_old_image_of_fixed D (hO.inter hU.isClosed_compl) (fun y hy ↦
      RelativeOpenEmbedding.extend_apply_notMem (chartSlit e c) hy.2)
  have he : insert (D.fibre fibreZero) (D.old '' O) =
      insert (D.fibre fibreZero) (⋃ n, D.old '' C n) ∪ (D.old '' (O \ U)) := by
    rw [← image_iUnion, ← htrace, insert_union, ← image_union]
    congr 2
    exact (inter_union_sdiff O U).symm
  rw [he]
  exact htailClosed.union hrest

end TopologyByExample.PrueferAttachment
