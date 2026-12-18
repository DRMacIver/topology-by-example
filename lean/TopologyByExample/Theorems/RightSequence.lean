/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RightAttachment
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.Topology.Order.IsLUB

/-!
# A sequence with two limits in the right attachment

Take a decreasing sequence in a rational slice. Its limit in the slice and
the corresponding shadow give compact saturations whose intersection
projects to a nonclosed subset of the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.RightAttachment

variable {X : Type*} [TopologicalSpace X]

private theorem slice_continuous (x : X) : Continuous (fun q : ℚ ↦ plain (q, x)) :=
  isOpenEmbedding_plain.continuous.comp (continuous_id.prodMk continuous_const)

variable [Nonempty X]

/-- A rational slice is dense in itself. -/
theorem not_scattered : ¬ ScatteredSpace (RightAttachment X) := by
  intro _
  let x := Classical.arbitrary X
  have : ScatteredSpace ℚ := ScatteredSpace.of_injective
    (fun a b h ↦ congrArg Prod.fst (plain.inj h)) (slice_continuous x)
  obtain ⟨q, _, U, hu, hs⟩ := ScatteredSpace.exists_isolated (univ_nonempty (α := ℚ))
  obtain ⟨u, _, hm, ht⟩ := exists_seq_strictAnti_tendsto' (lt_add_one q)
  obtain ⟨n, hn⟩ := (ht.eventually hu).exists
  exact (hm n).1.ne' (hs ⟨hn, trivial⟩)

/-- A rational slice contains an infinite convergent sequence together with its limit. -/
theorem not_anticompact : ¬ AnticompactSpace (RightAttachment X) := by
  intro h
  let x := Classical.arbitrary X
  obtain ⟨u, hm, _, ht⟩ := exists_seq_strictAnti_tendsto' (zero_lt_one : (0 : ℚ) < 1)
  have hc := ((slice_continuous x).tendsto 0 |>.comp ht).isCompact_insert_range
  have hf := (h.finite_of_isCompact _ hc).subset (subset_insert _ _)
  exact (infinite_range_of_injective
    (fun i j he ↦ hm.injective (congrArg Prod.fst (plain.inj he)))) hf

omit [Nonempty X] in
private theorem saturation_subset_open {K U : Set (RightAttachment X)} (hu : IsOpen U)
    (hk : K ⊆ U) : saturation K ⊆ U := by
  intro z hz
  obtain ⟨y, hy, hs⟩ := mem_saturation_iff.mp hz
  exact specLE_iff_forall_isOpen.mp hs _ hu (hk hy)

/-- The compact saturations from the two limits intersect in a noncompact set. -/
theorem not_coherent : ¬ CoherentSpace (RightAttachment X) := by
  intro h
  let x := Classical.arbitrary X
  obtain ⟨u, _, hm, ht⟩ := exists_seq_strictAnti_tendsto' (zero_lt_one : (0 : ℚ) < 1)
  let v (n : ℕ) := plain (u n, x)
  have ht₁ : Tendsto v atTop (𝓝 (plain (0, x))) := ((slice_continuous x).tendsto 0).comp ht
  have ht₂ : Tendsto v atTop (𝓝 (shadow 0)) := by
    refine tendsto_nhds.mpr fun U hu hx ↦ ?_
    obtain ⟨_, r, hr, _, hp⟩ := hu.2 _ hx
    exact (ht.eventually (gt_mem_nhds hr)).mono fun n hn ↦ hp (u n, x) ⟨(hm n).1, hn⟩
  let K := saturation (insert (plain (0, x)) (range v)) ∩
    saturation (insert (shadow 0) (range v))
  have hc : IsCompact K := h.isCompact_inter _ _
    (IsCompact.saturation ht₁.isCompact_insert_range)
    (isSaturated_saturation _)
    (IsCompact.saturation ht₂.isCompact_insert_range) (isSaturated_saturation _)
  have hk : K ⊆ range plain := by
    refine inter_subset_left.trans (saturation_subset_open isOpenEmbedding_plain.isOpen_range ?_)
    rintro _ (rfl | ⟨n, rfl⟩)
    · exact mem_range_self _
    exact mem_range_self _
  have hw : K ⊆ wedge 0 1 := by
    refine inter_subset_right.trans (saturation_subset_open (open_shadow _ _ zero_lt_one) ?_)
    rintro _ (rfl | ⟨n, rfl⟩)
    · exact shadow_mem.mpr ⟨le_rfl, zero_lt_one⟩
    exact plain_mem.mpr (hm n)
  have hp : IsCompact (plain ⁻¹' K) := by
    rw [isOpenEmbedding_plain.isEmbedding.isCompact_iff, image_preimage_eq_of_subset hk]
    exact hc
  have h0 : (0 : ℚ) ∈ Prod.fst '' (plain ⁻¹' K) := by
    apply (hp.image continuous_fst).isClosed.mem_of_tendsto ht
    refine Eventually.of_forall fun n ↦ ⟨(u n, x), ?_, rfl⟩
    exact ⟨subset_saturation _ (.inr (mem_range_self n)),
      subset_saturation _ (.inr (mem_range_self n))⟩
  obtain ⟨z, hz, he⟩ := h0
  exact (plain_mem.mp (hw hz)).1.ne he.symm

end TopologyByExample.RightAttachment
