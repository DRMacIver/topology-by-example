/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphCompact
public import TopologyByExample.Spaces.JonesGraphLifts

/-!
# Two gaps in the projection of a compact set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.JonesGraph.Example

variable {A : Example}

private theorem gap {u v : ℝ} (hu : u < v) {K : Set ℝ} (hk : IsClosed K)
    (hc : K.Countable) :
    ∃ a b, u < a ∧ a < b ∧ b < v ∧ Disjoint (Icc a b) K := by
  have hn : ¬ Ioo u v ⊆ K :=
    fun h ↦ hu.not_ge (Cardinal.Real.Ioo_countable_iff.mp (hc.mono h))
  obtain ⟨x, hx, he⟩ := not_subset.mp hn
  obtain ⟨i, j, ⟨hi, hj⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    ((isOpen_Ioo.sdiff hk).mem_nhds (show x ∈ Ioo u v \ K from ⟨hx, he⟩))
  obtain ⟨a, ha, ha'⟩ := exists_between hi
  obtain ⟨b, hb, hb'⟩ := exists_between hj
  exact ⟨a, b, (hs ⟨ha, ha'.trans hj⟩).1.1, ha'.trans hb,
    (hs ⟨hi.trans hb, hb'⟩).1.2, disjoint_left.mpr
      fun _ hy ↦ (hs ⟨ha.trans_le hy.1, hy.2.trans_lt hb'⟩).2⟩

/-- There are gaps on both sides of the origin. All compact-set points
in the larger band already lie in the given neighbourhood. -/
theorem two_gaps (A : Example) {K : Set A.graph} (hk : IsCompact K)
    {U : Set A.graph} (hu : U ∈ 𝓝 (A.axis.symm 0)) :
    ∃ a b c d : ℝ, a < b ∧ b < 0 ∧ 0 < c ∧ c < d ∧
      ∀ x ∈ K, A.axis x ∈ Ioo a d → A.axis x ∈ Icc b c ∧ x ∈ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  have he : 0 ∉ A.axis '' (K \ V) := by
    rintro ⟨z, hz, hz'⟩
    exact hz.2 ((A.axis.eq_symm_apply.mpr hz').symm ▸ hx)
  have hf := ((hk.diff ho).image A.continuous_axis).isClosed
  obtain ⟨l, r, ⟨hl, hr⟩, hs⟩ :=
    mem_nhds_iff_exists_Ioo_subset.mp (hf.isOpen_compl.mem_nhds he)
  have hc := (A.compact_countable K hk).image A.axis
  have hi := (hk.image A.continuous_axis).isClosed
  obtain ⟨a, b, ha, hab, hb, hl'⟩ := gap hl hi hc
  obtain ⟨c, d, h₁, hcd, hd, hr'⟩ := gap hr hi hc
  refine ⟨a, b, c, d, hab, hb, h₁, hcd, fun x hx h ↦ ⟨⟨?_, ?_⟩, hv ?_⟩⟩
  · exact le_of_not_gt fun hlt ↦ disjoint_left.mp hl' ⟨h.1.le, hlt.le⟩ (mem_image_of_mem _ hx)
  · exact le_of_not_gt fun hlt ↦ disjoint_left.mp hr' ⟨hlt.le, h.2.le⟩ (mem_image_of_mem _ hx)
  exact by_contra fun hn ↦ hs ⟨ha.trans h.1, h.2.trans hd⟩ ⟨x, ⟨hx, hn⟩, rfl⟩

end TopologyByExample.JonesGraph.Example
