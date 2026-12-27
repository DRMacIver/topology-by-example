/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NovakPartition.Selections
public import TopologyByExample.Theorems.SmallClasses

/-!
# The subspaces associated with legal Novák selections

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NovakPartition

open Set Filter Topology
open NovakAccumulation NovakInvolution NovakSpace Cardinals.Standard

/-- Adjoin the principal points to the range of a selection. -/
def side (f : Stage → Ultrafilter ℕ) : Set (Ultrafilter ℕ) := principals ∪ range f

variable {f g : Stage → Ultrafilter ℕ}

theorem dense (f : Stage → Ultrafilter ℕ) : Dense (side f) :=
  denseRange_pure.mono subset_union_left

/-- Even an infinite subset outside the subspace accumulates on the selected part. -/
theorem accumulation (hf : NovakSelection f) {B : Set (Ultrafilter ℕ)} (hb : B.Infinite) :
    ∃ p ∈ range f, AccPt p (𝓟 B) := by
  let e := hb.natEmbedding
  let C := range fun n ↦ (e n).val
  have hi : C.Infinite := infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  have hs : C ⊆ B := by rintro _ ⟨n, rfl⟩; exact (e n).property
  obtain ⟨i, he⟩ := enumeration.surjective ⟨C, countable_range _, hi⟩
  have hm := hf.2.1 i
  rw [he] at hm
  refine ⟨_, mem_range_self i, accPt_iff_nhds.mpr fun U hu ↦ ?_⟩
  obtain ⟨q, hq, hc⟩ := mem_closure_iff_nhds.mp hm.1 U hu
  exact ⟨q, ⟨hq, hs hc⟩, fun he ↦ hm.2 (Or.inl (he ▸ hc))⟩

theorem compactness (hf : NovakSelection f) : IsCountablyCompact (side f) := by
  apply isCountablyCompact_iff_infinite_subset_has_accPt.mpr
  intro B _ hb
  obtain ⟨p, hp, ha⟩ := accumulation hf hb
  exact ⟨p, Or.inr hp, ha⟩

theorem avoids_partner (hf : NovakSelection f) : Disjoint (range (partner f)) (side f) :=
  disjoint_union_right.mpr ⟨free (partner_selection hf), by
    rw [range_partner]
    exact hf.2.2.symm⟩

theorem anticompact (hf : NovakSelection f) : AnticompactSpace (side f) := by
  constructor
  intro K hk
  by_contra hi
  have hc := (hk.image continuous_subtypeVal).isClosed
  obtain ⟨p, hp, ha⟩ := accumulation (partner_selection hf)
    (Set.Infinite.image (s := K) Subtype.val_injective.injOn hi)
  have hm := hc.closure_subset ha.clusterPt.mem_closure
  obtain ⟨q, -, rfl⟩ := hm
  exact disjoint_left.mp (avoids_partner hf) hp q.property

theorem intersection (h : Disjoint (range f) (range g)) :
    side f ∩ side g = principals := by
  rw [side, side, ← union_inter_distrib_left, disjoint_iff_inter_eq_empty.mp h, union_empty]

theorem coverage (h : range f ∪ range g = principalsᶜ) : side f ∪ side g = univ := by
  rw [side, side, union_union_union_comm, union_self, h, union_compl_self]

theorem image_eq (h : range g = extension '' range f) : homeomorph '' side f = side g := by
  have he : extension '' principals = principals := by
    rw [extension_involutive.image_eq_preimage_symm]
    exact Set.ext extension_mem_principals_iff
  change extension '' side f = _
  rw [side, image_union, he, ← h]
  rfl

end TopologyByExample.NovakPartition
