/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupCore
import Mathlib.Tactic.TypeStar

/-!
# Compact invariant supersets of compact sets

Suppose every compact subset of a Hausdorff space lies inside a
compact set preserved by all homeomorphisms. Then the compact-open topology
on homeomorphisms is a group topology. The hypothesis holds in particular
if finitely many homeomorphisms suffice to enumerate every point orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- Compact invariant supersets suffice for continuity of composition and inversion. -/
theorem compactOpenHomeoGroup_of_compact_invariant [T2Space X]
    (H : ∀ K : Set X, IsCompact K → ∃ L : Set X, IsCompact L ∧
      ∀ h : X ≃ₜ X, MapsTo h K L) : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have test {g : X ≃ₜ X} {K U : Set X} (hk : IsCompact K) (hu : IsOpen U)
      (h : MapsTo g K U) : ∀ᶠ f : X ≃ₜ X in 𝓝 g, MapsTo f K U :=
    ((ContinuousMap.isOpen_setOfPred_mapsTo hk hu).preimage
      (show Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
        continuous_induced_dom)).mem_nhds h
  constructor
  · rw [continuous_induced_rng, continuous_iff_continuousAt]
    rintro ⟨g, h⟩
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hk U hu hcomp
    obtain ⟨L, hl, hm⟩ := H K hk
    have hsub : g '' K ⊆ h ⁻¹' U := image_subset_iff.mpr hcomp
    -- Only the part of the complement inside L matters, and this part is compact.
    have hd : Disjoint (g '' K) (L ∩ (h ⁻¹' U)ᶜ) :=
      disjoint_left.mpr fun _ ha hb ↦ hb.2 (hsub ha)
    obtain ⟨V, W, hv, hw, hg, hh, sep⟩ :=
      SeparatedNhds.of_isCompact_isCompact (hk.image g.continuous)
        (hl.inter_right (hu.preimage h.continuous).isClosed_compl) hd
    have ha : MapsTo h (L ∩ Wᶜ) U := by
      intro x hx
      by_contra hn
      exact hx.2 (hh ⟨hx.1, hn⟩)
    have hb : MapsTo g K V := image_subset_iff.mp hg
    filter_upwards [(continuous_fst.continuousAt (x := (g, h))).tendsto (test hk hv hb),
      (continuous_snd.continuousAt (x := (g, h))).tendsto
        (test (hl.inter_right hw.isClosed_compl) hu ha)] with p hp hq
    exact fun _ hx ↦ hq ⟨hm p.1 hx, disjoint_left.mp sep (hp hx)⟩
  · rw [continuous_induced_rng, continuous_iff_continuousAt]
    intro g
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hk U hu hinv
    obtain ⟨L, hl, hm⟩ := H K hk
    have ht : MapsTo g (L ∩ Uᶜ) Kᶜ := by
      intro x hx h
      exact hx.2 (g.symm_apply_apply x ▸ (show g.symm (g x) ∈ U from hinv h))
    filter_upwards [test (hl.inter_right hu.isClosed_compl) hk.isClosed.isOpen_compl ht]
      with f hf
    intro x hx
    by_contra hn
    exact hf ⟨hm f.symm hx, hn⟩ (by simpa using hx)

/-- A common finite family of homeomorphisms enumerating every orbit gives a group topology. -/
theorem compactOpenHomeoGroup_of_finite_orbit_cover [T2Space X] {ι : Type*} [Finite ι]
    (p : ι → X ≃ₜ X) (h : ∀ (g : X ≃ₜ X) x, ∃ i, g x = p i x) :
    CompactOpenHomeoGroup X := by
  apply compactOpenHomeoGroup_of_compact_invariant
  intro K hk
  refine ⟨⋃ i, p i '' K, isCompact_iUnion fun i ↦ hk.image (p i).continuous, ?_⟩
  intro g x hx
  obtain ⟨i, he⟩ := h g x
  exact mem_iUnion.mpr ⟨i, x, hx, he.symm⟩

end TopologyByExample.HomeoGroups
