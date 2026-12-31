/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Remainder
public import TopologyByExample.Theorems.FeebleCompactness

/-!
# Feeble compactness is unchanged by adding bridges

An open family locally finite in the old part remains locally
finite at every bridge. It suffices to choose neighbourhoods
witnessing local finiteness at its two endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] (D : Rows Y I)

/-- A neighbourhood covering both marks gives one at the bridge. -/
theorem both (b : I × ℕ) {U : Set Y} (hl : U ∈ 𝓝 (D.mark b))
    (hr : U ∈ 𝓝 (D.mark (step b))) :
    insert (D.joint b) (D.base '' U) ∈ 𝓝 (D.joint b) := by
  rw [D.joint_filter]
  refine ⟨mem_insert _ _, ?_, ?_⟩
  · have h : D.chart b ⁻¹' U ∈ 𝓝 (0 : ℝ) := (D.opened b).continuous.tendsto _ hl
    exact mem_of_superset (nhdsWithin_le_nhds h) fun t ht ↦ .inr (mem_image_of_mem _ ht)
  have h : D.chart (step b) ⁻¹' U ∈ 𝓝 (0 : ℝ) := (D.opened _).continuous.tendsto _ hr
  exact mem_of_superset (nhdsWithin_le_nhds h) fun t ht ↦ .inr (mem_image_of_mem _ ht)

/-- The images of a locally finite family remain locally finite. -/
theorem locally_finite {J : Type*} {U : J → Set Y} (h : LocallyFinite U) :
    LocallyFinite (fun j ↦ D.base '' U j) := by
  rintro (y | b)
  · obtain ⟨V, hv, hf⟩ := h y
    refine ⟨_, D.open_base.isOpenMap.image_mem_nhds hv, hf.subset ?_⟩
    rintro i ⟨_, ⟨z, hz, rfl⟩, ⟨t, ht, he⟩⟩
    exact ⟨z, hz, D.base_injective he ▸ ht⟩
  obtain ⟨V, hv, hf⟩ := h (D.mark b)
  obtain ⟨W, hw, hg⟩ := h (D.mark (step b))
  refine ⟨_, D.both b (mem_of_superset hv subset_union_left)
    (mem_of_superset hw subset_union_right), (hf.union hg).subset ?_⟩
  rintro i ⟨_, ⟨z, hz, rfl⟩, h | ⟨t, ht, he⟩⟩
  · exact (D.apart _ _ h).elim
  have hm : z ∈ V ∪ W := D.base_injective he ▸ ht
  exact hm.elim (fun h ↦ .inl ⟨z, hz, h⟩) fun h ↦ .inr ⟨z, hz, h⟩

theorem feeble : FeeblyCompactSpace D.Space ↔ FeeblyCompactSpace Y := by
  constructor
  · intro h
    refine FeeblyCompactSpace.iff_locallyFinite.mpr fun U hu ho ↦ ?_
    exact (h.finite_nonempty (D.locally_finite hu)
      (fun n ↦ D.open_base.isOpenMap _ (ho n))).subset fun _ hm ↦ Set.Nonempty.image _ hm
  intro h U ho hn
  obtain ⟨y, hy⟩ := h (fun n ↦ D.base ⁻¹' U n)
    (fun n ↦ (ho n).preimage D.open_base.continuous)
    (fun n ↦ D.dense.exists_mem_open (ho n) (hn n))
  refine ⟨D.base y, fun V hv ↦ ?_⟩
  exact (hy _ (D.open_base.continuous.tendsto y hv)).mono fun _ ⟨z, hz, hz'⟩ ↦
    ⟨D.base z, hz, hz'⟩

theorem line_not_feeble (P : Rows ℝ I) : ¬ FeeblyCompactSpace P.Space := by
  intro h
  obtain ⟨x, hx⟩ := ((P.feeble.mp h).pseudocompact.bddAbove_and_bddBelow_range
    (ContinuousMap.id _)).1
  exact (lt_add_one x).not_ge (hx (mem_range_self (x + 1)))

end Rows

end TopologyByExample.LineBridges
