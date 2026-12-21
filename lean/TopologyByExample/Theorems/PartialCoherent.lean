/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PartialLocal
public import Mathlib.Topology.Maps.Proper.Basic
import TopologyByExample.Theorems.CoherentLimits

/-!
# Coherence of the orbit space of partial labels for finite groups

All limits of an ultrafilter of partial functions extend to one common
limit, obtained by reading off the labels selected by the ultrafilter.
This gives coherence upstairs. For a finite label group the projection
is proper, so compact saturated sets pull back to compact saturated sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PartialLabels

variable {G : Type*}

private theorem total_limits : DirectedUltrafilterLimits (Total G) := by
  intro f x y hx hy
  have entry (n : ℕ) : ∃ v : Option G, ∀ a, v = some a ↔ slice n a ∈ f.toFilter := by
    by_cases h : ∃ a, slice n a ∈ f.toFilter
    · obtain ⟨a, ha⟩ := h
      refine ⟨some a, fun b ↦ ⟨fun he ↦ (Option.some.inj he : a = b) ▸ ha, fun hb ↦ ?_⟩⟩
      obtain ⟨z, hza, hzb⟩ := Filter.nonempty_of_mem (inter_mem ha hb)
      exact (show z.val n = some a from hza).symm.trans hzb
    · exact ⟨none, fun a ↦ iff_of_false (by simp) fun ha ↦ h ⟨a, ha⟩⟩
  choose v hv using entry
  obtain ⟨n, a, ha⟩ := x.nonblank
  let z : Total G := ⟨v, n, a, (hv n a).mpr (hx ((open_slice n a).mem_nhds ha))⟩
  have above (w : Total G) (hw : f.toFilter ≤ 𝓝 w) : SpecLE w z :=
    specLE_iff_specializes.mpr (specializes_iff.mpr fun i b hb ↦
      (hv i b).mpr (hw ((open_slice i b).mem_nhds hb)))
  refine ⟨z, ?_, above x hx, above y hy⟩
  change f.toFilter ≤ @nhds (Total G) (generateFrom {U | ∃ i b, U = slice i b}) z
  rw [nhds_generateFrom]
  refine le_iInf₂ ?_
  rintro _ ⟨h, i, b, rfl⟩
  exact le_principal_iff.mpr ((hv i b).mp h)

/-- The space of nonempty partial labellings is coherent for any label set. -/
theorem total_coherent : CoherentSpace (Total G) := total_limits.coherentSpace

variable [Group G] [Finite G]

/-- The projection for a finite group is closed and has finite fibres. -/
theorem proper : IsProperMap (project (G := G)) := by
  refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨quotient_covering.continuous, ?_, ?_⟩
  · intro K hK
    apply quotient_covering.toIsQuotientMap.isClosed_preimage.mp
    have he : project ⁻¹' (project '' K) =
        ⋃ g : G, (fun x : Total G ↦ g • x) ⁻¹' K := by
      ext x
      constructor
      · rintro ⟨y, hy, h⟩
        obtain ⟨g, rfl⟩ := quotient_covering.apply_eq_iff_mem_orbit.mp h
        exact mem_iUnion.mpr ⟨g, hy⟩
      · intro h
        obtain ⟨g, hg⟩ := mem_iUnion.mp h
        exact ⟨g • x, hg, quotient_covering.map_smul g⟩
    rw [he]
    exact isClosed_iUnion_of_finite fun g ↦
      hK.preimage (quotient_covering.continuous_const_smul g)
  · intro y
    obtain ⟨x, hx⟩ := quotient_covering.surjective y
    have : Finite ↥(project ⁻¹' {y}) :=
      Finite.of_injective _ (quotient_covering.fiberEquivGroup ⟨x, hx⟩).injective
    exact (Set.toFinite _).isCompact

/-- Intersecting compact saturated sets may be done upstairs, where
the ultrafilter criterion gives compactness. -/
theorem coherent : CoherentSpace (Space G) where
  isCompact_inter K L hk sk hl sl := by
    have sat {A : Set (Space G)} (hA : IsSaturated A) : IsSaturated (project ⁻¹' A) :=
      isSaturated_iff_forall_specLE.mpr fun _ hx _ h ↦
        isSaturated_iff_forall_specLE.mp hA _ hx _ (SpecLE.map quotient_covering.continuous h)
    have h := total_coherent.isCompact_inter _ _ (proper.isCompact_preimage hk) (sat sk)
      (proper.isCompact_preimage hl) (sat sl)
    have hi := h.image quotient_covering.continuous
    rwa [← preimage_inter, image_preimage_eq _ quotient_covering.surjective] at hi

end TopologyByExample.PartialLabels
