/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableTypeAt
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
import Mathlib.Tactic.TypeStar

/-!
# Compact coherence and countable character

A sequence eventually in each neighbourhood of a compact set forms a
compact set together with it. With pointwise countable type this suffices
for compact coherence if the space is regular or Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.HasCountableTypeAt

variable {X : Type*} [TopologicalSpace X]

/-- A sequence tending to the neighbourhood filter of a compact set makes
a compact set together with it. -/
theorem compact_union_range {K : Set X} (hk : IsCompact K) {f : ℕ → X}
    (ht : Tendsto f atTop (𝓝ˢ K)) : IsCompact (K ∪ range f) := by
  classical
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho (subset_union_left.trans hc)
  have hm := (isOpen_biUnion fun i (_ : i ∈ s) ↦ ho i).mem_nhdsSet.mpr hs
  obtain ⟨N, hn⟩ := eventually_atTop.mp (ht.eventually hm)
  choose i hi using fun n ↦ mem_iUnion.mp (hc (.inr (mem_range_self n)))
  refine ⟨s ∪ (Finset.range N).image i, union_subset ?_ (range_subset_iff.mpr fun n ↦ ?_)⟩
  · intro x hx
    obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hs hx)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_union_left _ hj, hm⟩
  rcases lt_or_ge n N with h | h
  · exact mem_iUnion₂.mpr ⟨_, Finset.mem_union_right _
      (Finset.mem_image_of_mem i (Finset.mem_range.mpr h)), hi n⟩
  obtain ⟨j, hj, hfj⟩ := mem_iUnion₂.mp (hn n h)
  exact mem_iUnion₂.mpr ⟨_, Finset.mem_union_left _ hj, hfj⟩

private theorem shrink [T2Space X] (x : X) (K : Set X) (hk : IsCompact K)
    (U : Set X) (hu : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ K ∩ closure V ⊆ U := by
  have hd : Disjoint {x} (K \ U) := disjoint_singleton_left.mpr fun h ↦ h.2 hx
  obtain ⟨V, W, hv, hw, hxv, hs, hd⟩ := SeparatedNhds.of_isCompact_isCompact
    isCompact_singleton (hk.diff hu) hd
  refine ⟨V, hv, hxv rfl, fun y hy ↦ ?_⟩
  by_contra h
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy.2 W hw (hs ⟨hy.1, h⟩)
  exact disjoint_left.mp hd hz' hz

private theorem shrink_of_regular [RegularSpace X] (x : X) (K : Set X) (_ : IsCompact K)
    (U : Set X) (hu : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ K ∩ closure V ⊆ U := by
  obtain ⟨V, hv, hm, hs⟩ := isCompact_singleton.exists_isOpen_closure_subset
    (hu.mem_nhdsSet.mpr (singleton_subset_iff.mpr hx))
  exact ⟨V, hv, hm rfl, inter_subset_right.trans hs⟩

private theorem coherent_aux (h : ∀ x : X, HasCountableTypeAt x)
    (hs : ∀ (x : X) (K : Set X), IsCompact K → ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ K ∩ closure V ⊆ U) :
    CompactlyCoherentSpace X := by
  classical
  refine CompactlyCoherentSpace.of_isClosed fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_
  by_contra hn
  obtain ⟨K, hxk, hk, hb⟩ := h x
  obtain ⟨U, hu, he⟩ := IsEmbedding.subtypeVal.isInducing.isOpen_iff.mp
    (ha K hk).isOpen_compl
  have hxU : x ∈ U := show (⟨x, hxk⟩ : K) ∈ Subtype.val ⁻¹' U from he.symm ▸ hn
  obtain ⟨V, hv, hxv, hsub⟩ := hs x K hk U hu hxU
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  choose f hf hfa using fun n ↦ mem_closure_iff.mp hx (V ∩ B n) (hv.inter (ho n).1)
    ⟨hxv, (ho n).2 hxk⟩
  have ht : Tendsto f atTop (𝓝ˢ K) := hh.toHasBasis.tendsto_right_iff.mpr
    fun n _ ↦ (eventually_ge_atTop n).mono fun m hm ↦ hh.antitone hm (hf m).2
  let L := K ∪ range f
  have hl : IsCompact L := compact_union_range hk ht
  have hc : IsClosed ((Subtype.val : L → X) ⁻¹' (A ∩ closure V)) :=
    (ha L hl).inter (isClosed_closure.preimage continuous_subtypeVal)
  obtain ⟨W, hw, hew⟩ := IsEmbedding.subtypeVal.isInducing.isOpen_iff.mp hc.isOpen_compl
  have hkw : K ⊆ W := by
    intro y hy
    change (⟨y, .inl hy⟩ : L) ∈ Subtype.val ⁻¹' W
    rw [hew]
    intro hbad
    have hm : (⟨y, hy⟩ : K) ∈ Subtype.val ⁻¹' U := hsub ⟨hy, hbad.2⟩
    rw [he] at hm
    exact hm hbad.1
  obtain ⟨n, hn⟩ := (ht.eventually (hw.mem_nhdsSet.mpr hkw)).exists
  have hm : (⟨f n, .inr (mem_range_self n)⟩ : L) ∈ Subtype.val ⁻¹' W := hn
  rw [hew] at hm
  exact hm ⟨hfa n, subset_closure (hf n).1⟩

/-- Hausdorff spaces of pointwise countable type are compactly coherent. -/
theorem coherent [T2Space X] (h : ∀ x : X, HasCountableTypeAt x) :
    CompactlyCoherentSpace X :=
  coherent_aux h shrink

/-- Regularity also suffices without any point-separation condition. -/
theorem coherent_of_regular [RegularSpace X] (h : ∀ x : X, HasCountableTypeAt x) :
    CompactlyCoherentSpace X :=
  coherent_aux h shrink_of_regular

/-- A Gδ point with a compact witness in a Hausdorff space has countable character. -/
theorem firstCountableAt [T2Space X] {x : X} (h : HasCountableTypeAt x)
    (hg : IsGδ ({x} : Set X)) : (𝓝 x).IsCountablyGenerated := by
  obtain ⟨K, hx, hk, hb⟩ := h
  obtain ⟨G, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp hg
  have hG : x ∈ ⋂ n, G n := he ▸ mem_singleton x
  choose V hv hxv hs using fun n ↦ shrink x K hk (G n) (ho n) (mem_iInter.mp hG n)
  have hfil : 𝓝 x = 𝓝ˢ K ⊓ ⨅ n, 𝓟 (V n) := by
    refine le_antisymm (le_inf (nhds_le_nhdsSet hx)
      (le_iInf fun n ↦ le_principal_iff.mpr ((hv n).mem_nhds (hxv n))))
        (le_iff_ultrafilter.mpr fun F hf ↦ ?_)
    obtain ⟨hfK, hfv⟩ := le_inf_iff.mp hf
    have hex : ∃ y ∈ K, ↑F ≤ 𝓝 y := by
      by_contra! hnone
      exact Ultrafilter.disjoint_iff_not_le.mp (hk.disjoint_nhdsSet_right.mpr
        (fun y hy ↦ Ultrafilter.disjoint_iff_not_le.mpr (hnone y hy))) hfK
    obtain ⟨y, hy, hfy⟩ := hex
    have hxy : y = x := by
      suffices y ∈ ({x} : Set X) from this
      rw [he]
      refine mem_iInter.mpr fun n ↦ hs n ⟨hy, mem_closure_iff.mpr fun U hu hU ↦ ?_⟩
      exact Filter.nonempty_of_mem (inter_mem (hfy (hu.mem_nhds hU))
        (le_principal_iff.mp (le_iInf_iff.mp hfv n)))
    exact hxy ▸ hfy
  rw [hfil]
  infer_instance

end TopologyByExample.HasCountableTypeAt
