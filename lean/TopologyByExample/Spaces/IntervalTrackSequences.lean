/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.IntervalTracks
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Convergent sets on linked tracks

At a vertex, project the two parts of a convergent set back to the
single-ultrafilter space. At a root or link there is a least neighbourhood
in which all the required amalgamations can be carried out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.IntervalTracks

open Space

/-- A set converging to a point of the branch must be finite. -/
private theorem finite_branch {b : Branch} {A : Set Branch} (h : Alpha.Converges b A) :
    A.Finite := by
  have ht : Tendsto (Subtype.val : A → Branch) cofinite (𝓝 b) := by
    intro U hu
    exact mem_cofinite.mpr (((h U hu).preimage Subtype.val_injective.injOn).subset
      fun z hz ↦ ⟨z.property, hz⟩)
  have hc : IsCompact (insert b A) := by
    simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using
      ht.isCompact_insert_range_of_cofinite
  exact (SingleUltrafilter.anticompactSpace_hyperfilter.finite_of_isCompact _ hc).subset
    (subset_insert b A)

/-- A set converging to a vertex meets the chart of that track cofinitely.
Both parts in the chart are finite. -/
theorem finite_at_vertex {t : Track} {b : Branch} {A : Set Space}
    (h : Alpha.Converges (vertex t b) A) : A.Finite := by
  have hf (j : Branch → Space) (hi : Function.Injective j)
      (hj : ∀ s, j ⁻¹' patch t s ⊆ s) : (j ⁻¹' A).Finite := by
    apply finite_branch (b := b)
    intro U hu
    obtain ⟨V, hV, ho, hb⟩ := mem_nhds_iff.mp hu
    have hm := (isOpen_patch t ho).mem_nhds (show vertex t b ∈ patch t V from
      .inl ⟨b, hb, rfl⟩)
    exact ((h _ hm).preimage hi.injOn).subset fun y hy ↦
      ⟨hy.1, fun he ↦ hy.2 (hV (hj V he))⟩
  have hv := hf (vertex t) (fun _ _ h ↦ (vertex.inj h).2) (by simp [preimage, patch, mem_image])
  have hl := hf (link t) (fun _ _ h ↦ (link.inj h).2) (by simp [preimage, patch, mem_image])
  have hr := h _ ((isOpen_patch t isOpen_univ).mem_nhds (.inl ⟨b, trivial, rfl⟩))
  refine (hr.union ((hv.image (vertex t)).union (hl.image (link t)))).subset ?_
  intro z hz
  by_cases hc : z ∈ patch t univ
  · rcases hc with ⟨c, _, rfl⟩ | ⟨c, _, rfl⟩
    · exact .inr (.inl ⟨c, hz, rfl⟩)
    · exact .inr (.inr ⟨c, hz, rfl⟩)
  · exact .inl ⟨hz, hc⟩

/-- At a root or a link, take the part of the union in the least neighbourhood. -/
theorem alphaOne : Alpha.Space .one Space := by
  constructor
  intro x s hs _
  obtain ⟨U, hu, hU⟩ : ∃ U ∈ 𝓝 x, ∀ V ∈ 𝓝 x, U ⊆ V := by
    cases x with
    | link t b =>
      exact ⟨_, (isOpen_link t b).mem_nhds rfl, fun _ h ↦ singleton_subset_iff.mpr
        (mem_of_mem_nhds h)⟩
    | root x =>
      refine ⟨_, (isOpen_star x).mem_nhds (.inl rfl), fun V h ↦ ?_⟩
      obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp h
      exact (star_subset ho hx).trans hw
    | vertex t b => exact ((hs 0).2.1 (finite_at_vertex (hs 0).2.2)).elim
  let A := (⋃ n, s n) ∩ U
  have hf (n : ℕ) : (s n \ A).Finite :=
    ((hs n).2.2 _ hu).subset fun z hz ↦ ⟨hz.1, fun h ↦ hz.2 ⟨mem_iUnion.mpr ⟨n, hz.1⟩, h⟩⟩
  refine ⟨A, inter_subset_left, (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_left,
    ?_, ?_, hf⟩
  · intro h
    exact (hs 0).2.1 ((h.union (hf 0)).subset fun z hz ↦ by
      by_cases he : z ∈ A
      · exact .inl he
      · exact .inr ⟨hz, he⟩)
  · intro V hv
    rw [sdiff_eq_empty.mpr (inter_subset_right.trans (hU V hv))]
    exact finite_empty

end TopologyByExample.IntervalTracks
