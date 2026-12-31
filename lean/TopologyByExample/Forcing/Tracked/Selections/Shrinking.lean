/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.ClusterPt
import Mathlib.Topology.NatEmbedding

/-!
# Shrinking around a discrete family in a completely normal space

A countable discrete family of points has pairwise disjoint neighbourhoods
such that every sequence selected from the neighbourhoods has all its cluster
points in the closure of the family outside the family itself. First choose
the individual neighbourhoods. The set outside all of them, with the cluster
points removed, can be separated simultaneously from the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Forcing.Tracked.Selections

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y] [CompletelyNormalSpace Y]

/-- Choose distinct terms from a prescribed set, controlling all their cluster points. -/
theorem shrink {A D L : Set Y} (hi : A.Infinite) (ha : A ⊆ closure D)
    (hl : ∀ S ⊆ A, closure S \ S ⊆ L) :
    ∃ f : ℕ → Y, Function.Injective f ∧ (∀ i, f i ∈ D) ∧
      ∀ y, MapClusterPt y atTop f → y ∈ L := by
  have := hi.to_subtype
  obtain ⟨g, hg⟩ := exists_topology_isEmbedding_nat A
  let a := Subtype.val ∘ g
  have he : IsEmbedding a := IsEmbedding.subtypeVal.comp hg
  have he' (i : ℕ) : ∃ U ∈ 𝓝 (a i), IsClosed U ∧ ∀ j, a j ∈ U → j = i := by
    obtain ⟨V, hv, hp⟩ := he.isInducing.isOpen_iff.mp (isOpen_discrete ({i} : Set ℕ))
    have hm (j) : a j ∈ V ↔ j = i := by rw [← mem_preimage, hp, mem_singleton_iff]
    obtain ⟨U, hu, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds ((hm i).mpr rfl))
    exact ⟨U, hu, hc, fun j hj ↦ (hm j).mp (hs hj)⟩
  choose U hu hc huniq using he'
  let Z := (⋃ i, interior (U i))ᶜ
  have hZ : IsClosed Z := (isOpen_iUnion fun _ ↦ isOpen_interior).isClosed_compl
  have hd : Disjoint (range a) Z := disjoint_left.mpr <| by
    rintro _ ⟨i, rfl⟩ hn
    exact hn (mem_iUnion.mpr ⟨i, mem_interior_iff_mem_nhds.mpr (hu i)⟩)
  have hh : Disjoint (closure (range a)) (Z \ L) := disjoint_left.mpr fun _ hy hz ↦
    hz.2 (hl (range a) (range_subset_iff.mpr fun i ↦ (g i).property)
      ⟨hy, fun hy' ↦ disjoint_left.mp hd hy' hz.1⟩)
  obtain ⟨W, V, hw, hv, has, hzs, hdw⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal hh (hd.mono_right (closure_minimal sdiff_subset hZ)))
  have hp (i : ℕ) : ∃ y ∈ D, y ∈ W ∧ y ∈ U i ∧ ∀ j < i, y ∉ U j := by
    have hm : (⋂ j ∈ Finset.range i, (U j)ᶜ) ∈ 𝓝 (a i) :=
      (biInter_finset_mem _).mpr fun j hj ↦ (hc j).isOpen_compl.mem_nhds fun h ↦
        (Finset.mem_range.mp hj).ne (huniq j i h).symm
    have ht := inter_mem (hw.mem_nhds (has (mem_range_self i))) (inter_mem (hu i) hm)
    obtain ⟨y, ⟨h₁, h₂, h₃⟩, hy⟩ := mem_closure_iff_nhds.mp (ha (g i).property) _ ht
    exact ⟨y, hy, h₁, h₂, fun j hj ↦ mem_iInter₂.mp h₃ j (Finset.mem_range.mpr hj)⟩
  choose f hf hwf huf hprev using hp
  refine ⟨f, fun i j heq ↦ ?_, hf, fun y hy ↦ ?_⟩
  · exact le_antisymm (le_of_not_gt fun h ↦ hprev i j h (heq.symm ▸ huf j))
      (le_of_not_gt fun h ↦ hprev j i h (heq ▸ huf i))
  have hz : y ∈ Z := by
    intro h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    obtain ⟨j, hj, hh⟩ := (hy.frequently (isOpen_interior.mem_nhds hi)).and_eventually
      (eventually_gt_atTop i) |>.exists
    exact hprev j i hh (interior_subset hj)
  by_contra hn
  obtain ⟨i, hi⟩ := (hy.frequently (hv.mem_nhds (hzs ⟨hz, hn⟩))).exists
  exact disjoint_left.mp hdw (hwf i) hi

omit [CompletelyNormalSpace Y] in
/-- Accumulation outside any subfamily of the terms can only occur at a cluster point. -/
theorem diff_subset_clusters {f : ℕ → Y} {S : Set Y} (hs : S ⊆ range f) :
    closure S \ S ⊆ {y | MapClusterPt y atTop f} := by
  rintro y ⟨hy, hn⟩
  refine mapClusterPt_atTop_iff_forall_mem_closure.mpr fun i ↦ ?_
  have h : S ⊆ S ∩ f '' Iio i ∪ f '' Ici i := by
    intro x hx
    obtain ⟨j, rfl⟩ := hs hx
    rcases lt_or_ge j i with h | h
    · exact .inl ⟨hx, mem_image_of_mem _ h⟩
    exact .inr (mem_image_of_mem _ h)
  have hc := closure_mono h hy
  rw [closure_union, ((finite_Iio i).image f).inter_of_right _ |>.isClosed.closure_eq] at hc
  exact hc.resolve_left fun h ↦ hn h.1

end TopologyByExample.Forcing.Tracked.Selections
