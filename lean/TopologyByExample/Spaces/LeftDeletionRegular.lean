/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionTopology
public import TopologyByExample.Spaces.LeftDeletionThickening
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Separation.Regular

/-!
# Regularity by enlargement on the left

When each deletion can be enlarged to an open set of small cost,
one can place the old deletion in the ordinary interior of a new
one. This gives closed neighbourhoods in the refined topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open Metric

/-- There is an ordinary open enlargement of each deletion which
stays small and entirely on the left. -/
def Expandable (I : Rule) : Prop :=
  ∀ {x F}, Hole I x F → ∃ U : Set ℝ, F ⊆ U ∧ IsOpen U ∧ U ⊆ Iio x ∧ I.small x U

theorem expandable_vanMill : Expandable vanMill :=
  fun hf ↦ Dyadic.enlarge hf.small hf.left

variable {I : Rule}

theorem Hole.thicken {x : ℝ} {F : Set ℝ} (hf : Hole I x F) (hi : Expandable I) :
    ∃ G : Set ℝ, Hole I x G ∧ F ⊆ interior G := by
  obtain ⟨U, hu, ho, hl, hs⟩ := hi hf
  let C := insert x F
  let D := Uᶜ
  have hc : IsClosed C := hf.closed
  have hd : IsClosed D := ho.isClosed_compl
  have hn : D.Nonempty := ⟨x, fun h ↦ lt_irrefl x (hl h)⟩
  let K := {y | infDist y C ≤ infDist y D}
  let V := {y | infDist y C < infDist y D}
  have hk : IsClosed K := isClosed_le (continuous_infDist_pt _) (continuous_infDist_pt _)
  have hv : IsOpen V := isOpen_lt (continuous_infDist_pt _) (continuous_infDist_pt _)
  have hx : x ∈ K := by
    change infDist x C ≤ infDist x D
    rw [infDist_zero_of_mem (show x ∈ C from mem_insert _ _)]
    exact infDist_nonneg
  have he : K ∩ Iio x ⊆ U := by
    rintro y ⟨hy, hy'⟩
    by_contra hyu
    change infDist y C ≤ infDist y D at hy
    have hm : infDist y C = 0 := by
      exact le_antisymm (hy.trans_eq (infDist_zero_of_mem (show y ∈ D from hyu))) infDist_nonneg
    rcases (hc.mem_iff_infDist_zero (insert_nonempty _ _)).mpr hm with h | h
    · exact hy'.ne h
    · exact hyu (hu h)
  refine ⟨K ∩ Iio x, ⟨I.mono he hs, inter_subset_right, ?_⟩, ?_⟩
  · rw [show insert x (K ∩ Iio x) = K ∩ Iic x by
      rw [← Iio_union_right, inter_union_distrib_left]
      simp [hx, union_comm]]
    exact hk.inter isClosed_Iic
  · intro y hy
    have hy' : y ∈ V := by
      change infDist y C < infDist y D
      rw [infDist_zero_of_mem (show y ∈ C from mem_insert_of_mem _ hy)]
      exact (hd.notMem_iff_infDist_pos hn).mp (fun h ↦ h (hu hy))
    exact mem_interior_iff_mem_nhds.mpr (mem_of_superset
      ((hv.inter isOpen_Iio).mem_nhds (show y ∈ V ∩ Iio x from ⟨hy', hf.left hy⟩))
      (fun z h ↦ ⟨le_of_lt (show infDist z C < infDist z D from h.1), h.2⟩))

/-- Open enlargement suffices for regularity of the refined line. -/
theorem regular (hi : Expandable I) : RegularSpace (Line I) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x S hs ↦ ?_
  obtain ⟨W, hw, hw', hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨O, ho, ho', F, hf, ht⟩ := Line.open_iff.mp hw' x hx
  obtain ⟨G, hg, he⟩ := hf.thicken hi
  obtain ⟨C, hc, hc', hco⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds ho')
  refine ⟨Line.val ⁻¹' (C \ interior G), ?_, (hc'.sdiff isOpen_interior).preimage
    Line.continuous_val, ?_⟩
  · have hd := (Line.basic isOpen_univ hg).mem_nhds
      (show x ∈ Line.val ⁻¹' (univ \ G) from ⟨mem_univ _, hg.avoids⟩)
    exact mem_of_superset (inter_mem ((Line.continuous_val.tendsto x).eventually_mem hc) hd)
      (fun _ h ↦ ⟨h.1, fun ha ↦ h.2.2 (interior_subset ha)⟩)
  · exact fun _ h ↦ hw (ht ⟨hco h.1, fun h' ↦ h.2 (he h')⟩)

end TopologyByExample.LeftDeletion
