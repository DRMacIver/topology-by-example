/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreOrderLocal
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# Dense isolated points in ordered neighbourhoods

Interiors of ordered neighbourhoods are generalized ordered spaces. Dense
isolated points prevent nontrivial connected sets in such interiors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedSequences

open Set Topology Filter

variable {Y : Type*} [TopologicalSpace Y]

theorem ordered_disconnected [h : GeneralizedOrderedSpace Y]
    (hd : Dense {y : Y | IsOpen {y}}) : TotallyDisconnectedSpace Y := by
  obtain ⟨o, ho⟩ := h.out
  have L := SatV1.isOpen_Iio_of_convex_nhds ho
  have R := SatV1.isOpen_Ioi_of_convex_nhds ho
  constructor
  intro S _ hc a ha b hb
  have no {x y : Y} (hx : x ∈ S) (hy : y ∈ S) (hlt : x < y) : False := by
    have hsub : Ioo x y ⊆ S := by
      intro z hz
      by_contra h
      have hcov : S ⊆ Iio z ∪ Ioi z := fun t ht ↦
        lt_or_gt_of_ne (show t ≠ z from fun he ↦ h (he ▸ ht))
      obtain ⟨t, _, h₁, h₂⟩ := hc _ _ (L z) (R z) hcov ⟨x, hx, hz.1⟩ ⟨y, hy, hz.2⟩
      exact lt_asymm h₁ h₂
    have hcov : S ⊆ Iio y ∪ Ioi x :=
      fun _ _ ↦ (lt_or_ge _ y).imp_right fun h ↦ hlt.trans_le h
    obtain ⟨z, _, h₁, h₂⟩ := hc _ _ (L y) (R x) hcov ⟨x, hx, hlt⟩ ⟨y, hy, hlt⟩
    obtain ⟨p, hi, hp⟩ := hd.exists_mem_open ((R x).inter (L y)) ⟨z, h₂, h₁⟩
    have hcl : IsClopen {p} := ⟨isClosed_singleton, hi⟩
    have he : x = p := hc.subset_isClopen hcl ⟨p, hsub hp, rfl⟩ hx
    exact (show x < p from hp.1).ne he
  exact le_antisymm (le_of_not_gt (no hb ha)) (le_of_not_gt (no ha hb))

theorem ordered_paths [LocallyOrderableSpace Y] (hd : Dense {y : Y | IsOpen {y}}) :
    TotallyPathDisconnectedSpace Y := by
  constructor
  rintro a b ⟨p⟩
  have hl : IsLocallyConstant p := by
    refine (IsLocallyConstant.iff_eventually_eq _).mpr fun t ↦ ?_
    obtain ⟨U, hu, ho⟩ := LocallyOrderableSpace.out (p t)
    have : GeneralizedOrderedSpace U := generalizedOrdered_of_orderable ho
    have : GeneralizedOrderedSpace (interior U) :=
      generalizedOrdered_of_embedding (IsEmbedding.inclusion interior_subset)
    have ht' : TotallyDisconnectedSpace (interior U) := by
      apply ordered_disconnected
      refine (hd.preimage (isOpen_interior (s := U)).isOpenMap_subtypeVal).mono ?_
      intro y hy
      have h : IsOpen {y.val} := hy
      change IsOpen {y}
      rw [← Subtype.val_injective.preimage_image {y}, image_singleton]
      exact h.preimage continuous_subtypeVal
    have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
    obtain ⟨V, hv, hvo, ht, hc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance t _
        (p.continuous.continuousAt (interior_mem_nhds.mpr hu))
    have hs := totallyDisconnectedSpace_subtype_iff.mp ht'
    filter_upwards [hvo.mem_nhds ht] with s hs'
    exact hs _ (image_subset_iff.mpr hv) (hc.isPreconnected.image _ p.continuous.continuousOn)
      (mem_image_of_mem _ hs') (mem_image_of_mem _ ht)
  exact p.source.symm.trans ((congrFun (hl.eq_const 0) 1).symm.trans p.target)

end TopologyByExample.IsolatedSequences
