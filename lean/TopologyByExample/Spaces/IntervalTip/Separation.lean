/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalTip.Base
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import Mathlib.Topology.Connected.PathConnected

/-!
# Closed sets and compact tests on the ray with an extra interval

Every closed set contains its projected points. Compact saturated sets have
compact traces on each of the two pieces. In particular a saturated set
containing the last point of the original ray contains the whole interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.IntervalTip

open Space

/-- The ray is closed and the interval is open. Singletons in either
piece are therefore locally closed in the union. -/
theorem td : TDSpace Space := by
  constructor
  rintro (x | t)
  · simpa only [image_singleton] using
      (closed_base.isClosedMap _ (isClosed_singleton (x := x))).isLocallyClosed
  · simpa only [image_singleton] using (isClosed_singleton (x := t)).isLocallyClosed.image
      open_tip.isInducing open_tip.isOpen_range.isLocallyClosed

/-- Disjoint closed sets can be separated by pulling back a separation on the ray. -/
theorem normalSpace : NormalSpace Space where
  normal A B ha hb hd := by
    obtain ⟨U, V, hu, hv, hau, hbv, hd'⟩ := normal_separation
      (ha.preimage continuous_base) (hb.preimage continuous_base) (hd.preimage base)
    exact ⟨_, _, hu.preimage continuous_proj, hv.preimage continuous_proj,
      fun x hx ↦ hau ((specializes_proj x).mem_closed ha hx),
      fun x hx ↦ hbv ((specializes_proj x).mem_closed hb hx), hd'.preimage proj⟩

private theorem compact_tip_trace {K : Set Space} (hk : IsCompact K) (hs : IsSaturated K) :
    IsCompact (tip ⁻¹' K) := by
  by_cases h : base ∞ ∈ K
  · have he : tip ⁻¹' K = univ := eq_univ_of_forall fun t ↦
      isSaturated_iff_forall_specLE.mp hs _ h _ (specLE_iff_specializes.mpr
        (specializes_proj (tip t)))
    rw [he]
    exact isCompact_univ
  have he : tip ⁻¹' K = tip ⁻¹' (K ∩ proj ⁻¹' {∞}) := by
    ext t
    exact ⟨fun ht ↦ ⟨ht, rfl⟩, fun ht ↦ ht.1⟩
  rw [he]
  apply open_tip.isEmbedding.isInducing.isCompact_preimage'
    (hk.inter_right (isClosed_singleton.preimage continuous_proj))
  rintro (x | t) hx
  · have he : x = ∞ := hx.2
    subst x
    exact (h hx.1).elim
  · exact mem_range_self _

/-- Intersections of compact saturated sets are compact on both Hausdorff pieces. -/
theorem coherentSpace : CoherentSpace Space where
  isCompact_inter K L hk sk hl sl := by
    have hb := (closed_base.isCompact_preimage hk).inter (closed_base.isCompact_preimage hl)
    have ht := (compact_tip_trace hk sk).inter (compact_tip_trace hl sl)
    rw [← preimage_inter] at hb ht
    have hc := (hb.image continuous_base).union (ht.image continuous_tip)
    rwa [image_preimage_eq_inter_range, image_preimage_eq_inter_range, ← inter_union_distrib_left,
      union_pieces, inter_univ] at hc

/-- The compact pieces test each trace, and a path tests the endpoint condition. -/
theorem compactlyGeneratedSpace : CompactlyGeneratedSpace Space := by
  classical
  apply compactlyGeneratedSpace_of_isOpen
  intro U h
  refine isOpen_iff.mpr ⟨h _ base continuous_base, h _ tip continuous_tip, ?_⟩
  rintro he _ ⟨t, rfl⟩
  by_contra ht
  let f := ({0} : Set unitInterval).piecewise (fun _ ↦ base ∞) (fun _ ↦ tip t)
  have hf : Continuous f := isClosed_singleton.continuous_piecewise_of_specializes
    continuous_const continuous_const (fun _ ↦ specializes_proj (tip t))
  have ho := h _ f hf
  have hpre : f ⁻¹' U = {0} := by
    ext u
    by_cases hu : u = 0 <;> simp [f, piecewise, hu, he, ht]
  rw [hpre] at ho
  have hall := IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty 0)
  exact one_ne_zero (show (1 : unitInterval) ∈ ({0} : Set unitInterval) from
    hall.symm ▸ mem_univ _)

end TopologyByExample.IntervalTip
