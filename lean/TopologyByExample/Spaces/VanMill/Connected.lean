/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CardinalityBounds
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Spaces.VanMill.Baire
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Connected traces of large sets on open rectangles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

variable {X : Type} [TopologicalSpace X]

/-- A nondegenerate connected set in a metric space has size at least continuum. -/
theorem large_connected [MetrizableSpace X] {s : Set X} (hc : IsPreconnected s)
    {x y : X} (hx : x ∈ s) (hy : y ∈ s) (hne : x ≠ y) : 𝔠 ≤ #s := by
  let := metrizableSpaceMetric X
  have h := hc.intermediate_value hx hy (f := fun z ↦ dist z x)
    (continuous_id.dist continuous_const).continuousOn
  rw [dist_self] at h
  exact (mk_Icc_real (dist_pos.mpr hne.symm)).ge.trans
    ((mk_le_mk_of_subset h).trans mk_image_le)

/-- Every nonempty open set in a nontrivial connected metric space is large. -/
theorem large_open [MetrizableSpace X] [ConnectedSpace X] [Nontrivial X]
    {s : Set X} (ho : IsOpen s) (hn : s.Nonempty) : 𝔠 ≤ #s := by
  let := metrizableSpaceMetric X
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp ho x hx
  have h := isPreconnected_univ.intermediate_value (mem_univ x) (mem_univ y)
    (f := fun z ↦ dist z x) (continuous_id.dist continuous_const).continuousOn
  rw [dist_self] at h
  have hi : Icc 0 (min (r / 2) (dist y x)) ⊆ (fun z ↦ dist z x) '' s := by
    intro t ht
    obtain ⟨z, -, rfl⟩ := h ⟨ht.1, ht.2.trans (min_le_right _ _)⟩
    exact mem_image_of_mem _ (hs (lt_of_le_of_lt (ht.2.trans (min_le_left _ _)) (half_lt_self hr)))
  exact (mk_Icc_real (lt_min (half_pos hr) (dist_pos.mpr hy))).ge.trans
    ((mk_le_mk_of_subset hi).trans mk_image_le)

/-- Meeting every uncountable closed subset of the ambient space. -/
abbrev Hits (S : Set X) : Prop :=
  ∀ K : Set X, IsClosed K → ¬ K.Countable → (K ∩ S).Nonempty

/-- A relatively closed set missed in an open subspace is countable. -/
theorem Hits.small [PolishSpace X] {S : Set X} (hit : Hits S) {W U : Set X}
    (hw : IsOpen W) (hu : IsOpen U) (hs : W ∩ S ⊆ U) : (W \ U).Countable := by
  by_contra he
  obtain ⟨x, ⟨hx, hn⟩, hxs⟩ := meets_gdelta_of_meets_closed hit
    (hw.isGδ.inter hu.isClosed_compl.isGδ) he
  exact hn (hs ⟨hx, hxs⟩)

/-- The trace is dense. -/
theorem Hits.dense [PolishSpace X] [ConnectedSpace X] [Nontrivial X]
    {S : Set X} (hit : Hits S) : Dense S := by
  apply dense_iff_inter_open.mpr
  intro W hw hn
  by_contra he
  have h := hit.small hw isOpen_empty (fun x hx ↦ (he ⟨x, hx⟩).elim)
  rw [sdiff_empty] at h
  exact aleph0_lt_continuum.not_ge ((large_open hw hn).trans
    (Cardinal.mk_le_aleph0_iff.mpr h))

variable [PolishSpace X] [ConnectedSpace X] [Nontrivial X]

/-- A countable obstruction misses entire coordinate lines. Two such lines cross. -/
theorem Hits.rectangle {S : Set (X × X)} (hit : Hits S) {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (cu : IsPreconnected U) (cv : IsPreconnected V) :
    IsPreconnected ((U ×ˢ V) ∩ S) := by
  let W := U ×ˢ V
  have hw : IsOpen W := hu.prod hv
  intro a b ha hb hab hna hnb
  have hd := hit.small hw (ha.union hb) hab
  have pick {T : Set X} (ht : IsOpen T) (hn : T.Nonempty) {D : Set X}
      (hD : D.Countable) : ∃ x ∈ T, x ∉ D := by
    by_contra! h
    exact aleph0_lt_continuum.not_ge ((large_open ht hn).trans
      (Cardinal.mk_le_aleph0_iff.mpr (hD.mono h)))
  obtain ⟨p, ⟨hp, -⟩, hpa⟩ := hna
  obtain ⟨q, ⟨hq, -⟩, hqb⟩ := hnb
  obtain ⟨x, ⟨u, ⟨huW, hua⟩, rfl⟩, hx⟩ := pick (isOpenMap_fst _ (hw.inter ha))
    ⟨_, mem_image_of_mem _ (show p ∈ W ∩ a from ⟨hp, hpa⟩)⟩ (hd.image Prod.fst)
  obtain ⟨y, ⟨v, ⟨hvW, hvb⟩, rfl⟩, hy⟩ := pick (isOpenMap_snd _ (hw.inter hb))
    ⟨_, mem_image_of_mem _ (show q ∈ W ∩ b from ⟨hq, hqb⟩)⟩ (hd.image Prod.snd)
  let A := (fun z ↦ (u.1, z)) '' V
  let B := (fun z ↦ (z, v.2)) '' U
  have ca : IsPreconnected A := cv.image _ (continuous_const.prodMk continuous_id).continuousOn
  have cb : IsPreconnected B := cu.image _ (continuous_id.prodMk continuous_const).continuousOn
  have c := ca.union (u.1, v.2) (mem_image_of_mem _ hvW.2)
    (show (u.1, v.2) ∈ B from ⟨_, huW.1, rfl⟩) cb
  have sub : A ∪ B ⊆ W := by
    rintro _ (⟨z, hz, rfl⟩ | ⟨z, hz, rfl⟩)
    · exact ⟨huW.1, hz⟩
    · exact ⟨hz, hvW.2⟩
  have cov : A ∪ B ⊆ a ∪ b := by
    intro z hz
    by_contra h
    have hd' : z ∈ W \ (a ∪ b) := ⟨sub hz, h⟩
    rcases hz with ⟨t, -, rfl⟩ | ⟨t, -, rfl⟩
    · exact hx ⟨_, hd', rfl⟩
    · exact hy ⟨_, hd', rfl⟩
  obtain ⟨z, hz, hz'⟩ := c a b ha hb cov
    ⟨u, Or.inl (mem_image_of_mem _ huW.2), hua⟩
    ⟨v, Or.inr (mem_image_of_mem _ hvW.1), hvb⟩
  obtain ⟨t, ⟨ht, ht'⟩, hts⟩ := hit.dense.inter_open_nonempty _
    (hw.inter (ha.inter hb)) ⟨z, sub hz, hz'⟩
  exact ⟨t, ⟨ht, hts⟩, ht'⟩



/-- Connectedness of the whole trace. -/
theorem Hits.connected {S : Set (X × X)} (hit : Hits S) : IsPreconnected S := by
  simpa using hit.rectangle isOpen_univ isOpen_univ isPreconnected_univ isPreconnected_univ

/-- Open connected rectangles supply connected neighbourhoods. -/
theorem Hits.local [LocallyConnectedSpace X] {Y : Type} [TopologicalSpace Y]
    {f : Y → X × X} (hit : Hits (range f)) (hi : IsInducing f) : LocallyConnectedSpace Y := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro y W hw
  obtain ⟨A, ha, hao, hy⟩ := mem_nhds_iff.mp hw
  obtain ⟨B, hb, rfl⟩ := hi.isOpen_iff.mp hao
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp (hb.mem_nhds (show f y ∈ B from hy))
  have h := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    (inferInstance : LocallyConnectedSpace X)
  obtain ⟨u, hsu, hou, hyu, hcu⟩ := h _ _ hu
  obtain ⟨v, hsv, hov, hyv, hcv⟩ := h _ _ hv
  have hym : y ∈ f ⁻¹' (u ×ˢ v) := ⟨hyu, hyv⟩
  refine ⟨_, (preimage_mono ((prod_mono hsu hsv).trans hsub)).trans ha,
    (hou.prod hov).preimage hi.continuous, hym, ⟨y, hym⟩, hi.isPreconnected_image.mp ?_⟩
  rw [image_preimage_eq_inter_range]
  exact hit.rectangle hou hov hcu.2 hcv.2

end TopologyByExample.VanMill
