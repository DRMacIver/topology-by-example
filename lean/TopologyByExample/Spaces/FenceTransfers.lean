/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Spaces.FenceApex

/-!
# Compact open sets and networks after adjoining an isolated point

Compact open neighbourhoods lift by adjoining the apex just where required.
For a k-network, keep the original sets and add the apex singleton. A compact
set restricts to a compact set on the closed copy of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FenceApex

open Point

variable {Y : Type*} [TopologicalSpace Y] {D : Set Y}

/-- Least lifts of compact open sets form a base together with the apex singleton. -/
instance prespectralSpace [PrespectralSpace Y] : PrespectralSpace (Point Y D) := by
  constructor
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
  rintro (_ | y) U hx hu
  · exact ⟨_, ⟨isOpen_apex, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hx⟩
  obtain ⟨B, ⟨ho, hc⟩, hy, hs⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
      (show y ∈ old ⁻¹' U from hx) (hu.preimage continuous_old)
  exact ⟨liftSet D B, ⟨isOpen_liftSet ho, isCompact_liftSet hc⟩, hy,
    (liftSet_mono hs).trans (liftSet_preimage_subset hu)⟩

/-- An open set missing the apex avoids the distinguished subset,
so any isolated point of its trace is still isolated. -/
theorem denseIsolatedPoints (h : DenseIsolatedPoints Y) : DenseIsolatedPoints (Point Y D) := by
  refine DenseIsolatedPoints.iff.mpr fun U hu hn ↦ ?_
  by_cases ha : apex ∈ U
  · exact ⟨_, ha, isOpen_apex⟩
  obtain ⟨y, hy⟩ : (old ⁻¹' U).Nonempty := by
    obtain ⟨_ | y, hy⟩ := hn
    · exact (ha hy).elim
    exact ⟨y, hy⟩
  obtain ⟨x, hx, ho⟩ := DenseIsolatedPoints.iff.mp h _ hu.1 ⟨y, hy⟩
  refine ⟨old x, hx, ?_, ?_⟩
  · simpa [preimage] using ho
  intro z hz he
  have : z = x := old.inj he
  exact (ha (hu.2 z hz (this.symm ▸ hx))).elim

/-- One additional discrete layer suffices for the apex. -/
instance sigmaDiscreteSpace [SigmaDiscreteSpace Y] : SigmaDiscreteSpace (Point Y D) := by
  obtain ⟨B, hb, hd⟩ := SigmaDiscreteSpace.out (X := Y)
  let L : ℕ → Set (Point Y D)
    | 0 => {apex}
    | n + 1 => old '' B n
  refine ⟨L, eq_univ_of_forall ?_, ?_⟩
  · rintro (_ | y)
    · exact mem_iUnion.mpr ⟨0, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hb.ge (mem_univ y))
    exact mem_iUnion.mpr ⟨n + 1, mem_image_of_mem _ hn⟩
  rintro (_ | n)
  · exact subsingleton_singleton.isDiscrete
  exact (hd n).image isClosedEmbedding_old.isInducing

/-- The compact trace on the original space omits at most one point of the compact set. -/
theorem compactSetsCountable (h : CompactSetsCountable Y) : CompactSetsCountable (Point Y D) := by
  intro K hk
  have hc := h _ (isClosedEmbedding_old.isCompact_preimage hk)
  refine ((hc.image old).insert apex).mono ?_
  rintro (_ | y) hy
  · exact mem_insert _ _
  exact mem_insert_of_mem _ (mem_image_of_mem _ hy)

/-- A lift meets an old set exactly when its trace does. -/
theorem locallyFinite_old {ι : Type*} {B : ι → Set Y} (hf : LocallyFinite B) :
    LocallyFinite (fun i ↦ (old '' B i : Set (Point Y D))) := by
  rintro (_ | y)
  · refine ⟨_, isOpen_apex.mem_nhds rfl, finite_empty.subset ?_⟩
    rintro i ⟨_, ⟨x, -, rfl⟩, hx⟩
    cases hx
  obtain ⟨U, hu, hfin⟩ := hf y
  refine ⟨liftSet D U, liftSet_mem_nhds hu, hfin.subset ?_⟩
  rintro i ⟨_, ⟨x, hx, rfl⟩, h⟩
  exact ⟨x, hx, h⟩

/-- A locally finite layer of a k-network stays locally finite. The apex singleton
forms an extra layer and covers the only possible point outside the compact trace. -/
instance sigmaLocallyFiniteKNetwork [SigmaLocallyFiniteKNetwork Y] :
    SigmaLocallyFiniteKNetwork (Point Y D) := by
  obtain ⟨B, hn, hf⟩ := SigmaLocallyFiniteKNetwork.out (X := Y)
  let L : ℕ → Set (Set (Point Y D))
    | 0 => {{apex}}
    | n + 1 => range (fun b : B n ↦ old '' b.val)
  refine ⟨L, ?_, ?_⟩
  · intro K hk U ho hs
    obtain ⟨F, hF, hfin, hc, hu⟩ := hn _ (isClosedEmbedding_old.isCompact_preimage hk) _
      (ho.preimage continuous_old) (preimage_mono hs)
    refine ⟨{V ∈ insert {apex} (Set.image old '' F) | V ⊆ U}, ?_,
      ((hfin.image (Set.image old)).insert {apex}).sep _, ?_, sUnion_subset fun _ h ↦ h.2⟩
    · rintro _ ⟨rfl | ⟨W, hw, rfl⟩, -⟩
      · exact mem_iUnion.mpr ⟨0, rfl⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hF hw)
      exact mem_iUnion.mpr ⟨n + 1, ⟨⟨W, hn⟩, rfl⟩⟩
    rintro (_ | y) hy
    · exact mem_sUnion.mpr ⟨_, ⟨Or.inl rfl, singleton_subset_iff.mpr (hs hy)⟩, rfl⟩
    obtain ⟨V, hv, hyv⟩ := mem_sUnion.mp (hc (show y ∈ old ⁻¹' K from hy))
    exact mem_sUnion.mpr ⟨_, ⟨Or.inr (mem_image_of_mem _ hv),
      image_subset_iff.mpr ((subset_sUnion_of_mem hv).trans hu)⟩, mem_image_of_mem _ hyv⟩
  rintro (_ | n)
  · exact locallyFinite_of_finite (fun b : ({{apex}} : Set (Set (Point Y D))) ↦ b.val)
  exact (locallyFinite_old (hf n)).on_range

end TopologyByExample.FenceApex
