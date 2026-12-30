/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.SeparationMore

/-!
# Arcs in locally orderable spaces separate their endpoints

Every nondegenerate initial section of an embedded arc meets an open
set contained in that section. Regularising a separating open trace can
therefore never pick up the opposite endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

open scoped unitInterval

theorem interval_inside {L : Type*} [LinearOrder L] [TopologicalSpace L] [OrderTopology L]
    {S : Set L} (hc : IsPreconnected S) {a b : L} (ha : a ∈ S) (hb : b ∈ S) (h : a < b) :
    (interior S).Nonempty := by
  have hcov : S ⊆ Iio b ∪ Ioi a := fun z _ ↦ (lt_or_ge z b).imp_right (h.trans_le ·)
  obtain ⟨z, -, hz, hz'⟩ := hc (Iio b) (Ioi a) isOpen_Iio isOpen_Ioi hcov
    ⟨a, ha, h⟩ ⟨b, hb, h⟩
  exact ⟨z, interior_maximal (Ioo_subset_Icc_self.trans (hc.Icc_subset ha hb))
    isOpen_Ioo ⟨hz', hz⟩⟩

variable {X : Type*} [TopologicalSpace X]

theorem interior_in_chart (W : Set X) [LinearOrder W] [OrderTopology W]
    {S : Set X} (hs : S ⊆ interior W) (hc : IsPreconnected S) {a b : X}
    (ha : a ∈ S) (hb : b ∈ S) (hne : a ≠ b) : (interior S).Nonempty := by
  let D := ((↑) : W → X) ⁻¹' S
  have hd : IsPreconnected D := by
    rw [← IsInducing.subtypeVal.isPreconnected_image]
    simpa only [D, image_preimage_eq_inter_range, Subtype.range_val,
      inter_eq_self_of_subset_left (hs.trans interior_subset)] using hc
  let a' : W := ⟨a, interior_subset (hs ha)⟩
  let b' : W := ⟨b, interior_subset (hs hb)⟩
  have he : a' ≠ b' := fun e ↦ hne (congrArg Subtype.val e)
  have hne' : (interior D).Nonempty := by
    rcases he.lt_or_gt with h | h
    · exact interval_inside hd ha hb h
    exact interval_inside hd hb ha h
  obtain ⟨z, hz⟩ := hne'
  obtain ⟨U, hu, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp
    (isOpen_interior (s := D))
  refine ⟨z.val, interior_maximal ?_ (hu.inter isOpen_interior)
    ⟨show z ∈ ((↑) : W → X) ⁻¹' U by rwa [he], hs (interior_subset (s := D) hz)⟩⟩
  rintro x ⟨hx, hx'⟩
  exact interior_subset (s := D) ((Set.ext_iff.mp he ⟨x, interior_subset hx'⟩).mp hx)

theorem arc_meets_interior [LocallyOrderableSpace X] {x y : X} (p : Path x y)
    (hp : IsEmbedding p) {V : Set X} (hv : V ∈ 𝓝 y) :
    (interior (range p ∩ V)).Nonempty := by
  obtain ⟨W, hw, o, ho⟩ := LocallyOrderableSpace.out y
  have h1 : p ⁻¹' (V ∩ interior W) ∈ 𝓝 (1 : I) :=
    p.continuous.continuousAt.preimage_mem_nhds
      (by rw [p.target]; exact inter_mem hv (interior_mem_nhds.mpr hw))
  obtain ⟨a, b, h1', hm, hs⟩ := exists_Icc_mem_subset_of_mem_nhds h1
  have hn : Icc a b ∈ 𝓝[≠] (1 : I) := mem_nhdsWithin_of_mem_nhds hm
  obtain ⟨t, ht, ht'⟩ := Filter.nonempty_of_mem (inter_mem hn self_mem_nhdsWithin)
  have hsub : p '' Icc a b ⊆ interior W := by
    rintro _ ⟨s, h, rfl⟩
    exact (hs h).2
  have hi := interior_in_chart W hsub (isPreconnected_Icc.image p p.continuous.continuousOn)
    (mem_image_of_mem _ ht) (mem_image_of_mem _ h1') (hp.injective.ne ht')
  refine hi.mono (interior_mono ?_)
  rintro _ ⟨s, h, rfl⟩
  exact ⟨mem_range_self _, (hs h).1⟩

theorem semi_hausdorff_of_arcs [LocallyOrderableSpace X] [ArcConnectedSpace X] :
    SemiHausdorffSpace X := by
  constructor
  intro x y hxy
  obtain ⟨p, hp⟩ := ArcConnectedSpace.exists_arc x y hxy
  obtain ⟨A, B, ha, hb, h0, h1, hd⟩ := t2_separation (zero_ne_one (α := I))
  obtain ⟨U, hu, rfl⟩ := hp.isInducing.isOpen_iff.mp ha
  obtain ⟨V, hv, rfl⟩ := hp.isInducing.isOpen_iff.mp hb
  have hx : x ∈ U := p.source ▸ (show p 0 ∈ U from h0)
  have hy : y ∈ V := p.target ▸ (show p 1 ∈ V from h1)
  refine ⟨_, isRegularOpen_interior_closure U, interior_maximal subset_closure hu hx, ?_⟩
  intro h
  obtain ⟨z, hz⟩ := arc_meets_interior p hp
    (inter_mem (hv.mem_nhds hy) (mem_interior_iff_mem_nhds.mp h))
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp (interior_subset hz).2.2 _ isOpen_interior hz
  obtain ⟨⟨t, rfl⟩, ht, -⟩ := interior_subset hw
  exact disjoint_left.mp hd (show t ∈ p ⁻¹' U from hw') ht

end TopologyByExample.HalfLineBridges
