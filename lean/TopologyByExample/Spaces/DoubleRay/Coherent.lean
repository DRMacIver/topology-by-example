/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay.Compact
import Mathlib.Topology.Separation.Hausdorff

/-!
# Coherence from the base and wing traces

A compact saturated set contains an entire cap or meets that cap in a
compact part of its wing. Either description is preserved by intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DoubleRay

open Space

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W] {q : Link W X}

private theorem trace_saturated {Y : Type} [TopologicalSpace Y] {f : Y → Space q}
    (hf : Continuous f) {K : Set (Space q)} (sk : IsSaturated K) :
    IsSaturated (f ⁻¹' K) := by
  refine isSaturated_iff_forall_specLE.mpr fun x hx y hy ↦ ?_
  exact isSaturated_iff_forall_specLE.mp sk _ hx _
    (specLE_iff_specializes.mpr ((specLE_iff_specializes.mp hy).map hf))

private theorem cap_cases {K : Set (Space q)} (hk : IsCompact K)
    (sk : IsSaturated K) (b : Bool) :
    K ∩ cap b = cap b ∨ ∃ A : Set W, IsCompact A ∧ IsSaturated A ∧ K ∩ cap b = wing b '' A := by
  by_cases h : pole b false ∈ K
  · exact .inl (inter_eq_right.mpr (cap_subset sk h))
  refine .inr ⟨_, wing_trace hk sk b h, trace_saturated (wing_cont b) sk, ?_⟩
  rw [image_preimage_eq_inter_range]
  refine Subset.antisymm ?_ (inter_subset_inter_right _ subset_union_left)
  rintro z ⟨hz, hw | ⟨i, rfl⟩⟩
  · exact ⟨hz, hw⟩
  exact (h (cap_subset sk hz (by simp))).elim

private theorem compact_cap_trace {K : Set (Space q)} (hk : IsCompact K)
    (sk : IsSaturated K) (b : Bool) : IsCompact (K ∩ cap b) := by
  rcases cap_cases hk sk b with h | ⟨A, ha, _, h⟩
  · exact h.symm ▸ cap_compact b
  · rw [h]
    exact ha.image (wing_cont b)

/-- Intersections of compact saturated sets are compact. -/
theorem coherent [CoherentSpace X] [CoherentSpace W] : CoherentSpace (Space q) := by
  constructor
  intro K L hk sk hl sl
  have onCap (b : Bool) : IsCompact ((K ∩ L) ∩ cap b) := by
    have e : (K ∩ L) ∩ cap b = (K ∩ cap b) ∩ (L ∩ cap b) := by
      ext
      simp only [mem_inter_iff]
      tauto
    rw [e]
    rcases cap_cases hk sk b with h | ⟨A, ha, sa, h⟩
    · rw [h, inter_eq_self_of_subset_right inter_subset_right]
      exact compact_cap_trace hl sl b
    rcases cap_cases hl sl b with g | ⟨B, hb, sb, g⟩
    · rw [g, inter_eq_self_of_subset_left inter_subset_right]
      exact compact_cap_trace hk sk b
    rw [h, g, ← image_inter (wing_emb b).injective]
    exact (CoherentSpace.isCompact_inter _ _ ha sa hb sb).image (wing_cont b)
  have onBase := (CoherentSpace.isCompact_inter _ _ (base_trace hk)
    (trace_saturated base_cont sk) (base_trace hl) (trace_saturated base_cont sl)).image
      (base_cont (q := q))
  rw [← preimage_inter, image_preimage_eq_inter_range] at onBase
  have total : range (base : X → Space q) ∪ cap false ∪ cap true = univ := by
    apply eq_univ_of_forall
    rintro (x | ⟨b, x⟩ | ⟨b, i⟩)
    · simp
    · cases b <;> simp
    · cases b <;> simp
  have h := (onBase.union (onCap false)).union (onCap true)
  rwa [← inter_union_distrib_left, ← inter_union_distrib_left, total, inter_univ] at h

end TopologyByExample.DoubleRay
