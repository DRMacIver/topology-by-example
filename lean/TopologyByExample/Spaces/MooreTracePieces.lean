/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceNear

/-!
# Compact pieces of integer extensions

Compactness of the old part and eventual coverage of the isolated points
suffice for compactness. This applies to basic sets carried by compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology Filter

variable {X : Type} [TopologicalSpace X] {M : Data X} {K : Set X} {S : Set M.Space}

theorem compact_of_near (hc : IsCompact K) (hs : old '' K ⊆ S)
    (ho : ∀ x, old x ∈ S → x ∈ K)
    (hn : ∀ U : Set M.Space, IsOpen U → old '' K ⊆ U → ∀ᶠ n in atTop, added n ∈ S → added n ∈ U) :
    IsCompact S := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι V hv hV
  obtain ⟨T, hT⟩ := (hc.image M.old_continuous).elim_finite_subcover V hv (hs.trans hV)
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hn _ (isOpen_biUnion fun i _ ↦ hv i) hT)
  have hf : (S \ ⋃ i ∈ T, V i).Finite := by
    refine ((finite_Iio k).image (added (M := M))).subset ?_
    rintro (x | n) ⟨hp, hnp⟩
    · exact (hnp (hT ⟨x, ho x hp, rfl⟩)).elim
    exact ⟨n, lt_of_not_ge (fun h ↦ hnp (hk n h hp)), rfl⟩
  obtain ⟨R, hR⟩ := hf.isCompact.elim_finite_subcover V hv (sdiff_subset.trans hV)
  refine ⟨T ∪ R, ?_⟩
  intro p hp
  by_cases h : p ∈ ⋃ i ∈ T, V i
  · obtain ⟨i, hi, hp'⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hp'⟩
  obtain ⟨i, hi, hp'⟩ := mem_iUnion₂.mp (hR ⟨hp, h⟩)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hp'⟩

theorem compact_piece (hc : IsCompact K) {i : M.base} (hi : i.val ⊆ K) (k : ℕ) :
    IsCompact (old '' K ∪ M.patch i k) := by
  refine compact_of_near hc subset_union_left ?_ ?_
  · rintro x (⟨y, hy, h⟩ | hp)
    · exact (Space.old.inj h) ▸ hy
    exact hi (old_patch.mp hp)
  intro U hu hs
  filter_upwards [near_compact hc hi hu hs] with n hn
  rintro (⟨y, _, h⟩ | hp)
  · cases h
  exact hn hp.1

end TopologyByExample.MooreTraces.Data
