/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableClosedPointSeparation
import TopologyByExample.Operators.KolmogorovQuotient
import all TopologyByExample.ForbiddenTriples.Games

/-!
# Separation at closed points of the quotient of a D-space

A closed point in the quotient has a singleton fibre. In particular a
section carries closed discrete sets to their full preimages. This lets
us check separation at the original closed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace SeparationQuotient

namespace TopologyByExample.CountableClosedPointSeparation

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]

private theorem section_closed (h : VanDouwenDSpace X)
    {D : Set (SeparationQuotient X)} (hc : IsClosed D) (hi : IsDiscrete D) :
    IsClosed (mkSection '' D) := by
  suffices he : mkSection '' D = mk ⁻¹' D from he.symm ▸ hc.preimage continuous_mk
  ext x
  constructor
  · rintro ⟨z, hz, rfl⟩
    rwa [mem_preimage, mk_mkSection]
  intro hx
  change mk x ∈ D at hx
  have hx' := (isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hx) hi hc).preimage
    continuous_mk
  obtain ⟨y, hy, hyx⟩ := ForbiddenTriples.closed_specialization X h x
  have hsub : ({x} : Set X) ⊆ mk ⁻¹' {mk x} := singleton_subset_iff.mpr rfl
  have he : mk y = mk x := closure_minimal hsub hx' hyx
  have hu (z : X) (hz : mk z = mk x) : z = y :=
    (mk_eq_mk.mp (he.trans hz.symm)).specializes.mem_closed hy (mem_singleton y)
  exact ⟨mk x, hx, (hu _ (mk_mkSection _)).trans (hu _ rfl).symm⟩

/-- In a D-space it suffices to separate the corresponding sets before
taking the Kolmogorov quotient. -/
theorem of_vanDouwen (h : VanDouwenDSpace X) (hs : CurveTests.Separates X) :
    CountableClosedPointSeparation X := by
  intro x D hx hd hi hc hn
  have hp := section_closed h hx subsingleton_singleton.isDiscrete
  rw [image_singleton] at hp
  obtain ⟨U, V, hu, hv, ha, hb, hdis⟩ := hs (mkSection x) (mkSection '' D) hp
    (section_closed h hd hi) (hi.image isInducing_mkSection) (hc.image mkSection)
    (by rintro ⟨z, hz, he⟩; exact hn (mkSection_injective he ▸ hz))
  exact ⟨mkSection ⁻¹' U, mkSection ⁻¹' V, hu.preimage continuous_mkSection,
    hv.preimage continuous_mkSection, singleton_subset_iff.mpr (ha rfl),
    image_subset_iff.mp hb, hdis.preimage _⟩

end TopologyByExample.CountableClosedPointSeparation
