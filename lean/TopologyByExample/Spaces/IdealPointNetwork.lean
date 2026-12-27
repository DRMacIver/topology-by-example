/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointPieceTests
public import TopologyByExample.Spaces.IdealPointRankedProperties
public import TopologyByExample.Spaces.IdealPointPytkeev

/-!
# The Pytkeev property at the ranked ideal point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- Every positive set has a countable family of infinite refinements
meeting the requirements of all neighbourhoods of the added point. -/
theorem pytkeev : PytkeevSpace family.Domain := by
  apply family.pytkeev_iff.mpr
  intro S hs
  obtain ⟨A, ha, hc, hp⟩ := family.countable_positive lindelof_bits hs
  obtain ⟨θ, hθ, ht⟩ := positive_band hc hp
  have hr : (Iio θ).Countable := (OmegaOne.countable_Iic θ).mono Iio_subset_Iic_self
  have := hr.to_subtype
  choose b hb hm using fun r : Iio θ ↦ nonsparse_band hc (ht _ r.property)
  have hcnt (r : Iio θ) : (band A r.val θ).Countable := hc.mono fun _ hd ↦ hd.1
  choose C hC he hv using fun r ↦ countable_matches (hcnt r) (b r)
  have hn : (⋃ r, C r).Nonempty := ⟨_, mem_iUnion.mpr
    ⟨⟨⊥, hθ⟩, hv _ _ finite_empty⟩⟩
  obtain ⟨B, hB⟩ := (countable_iUnion hC).exists_eq_range hn
  refine ⟨B, fun n ↦ ?_, fun U hu ↦ ?_⟩
  · obtain ⟨r, h⟩ := mem_iUnion.mp (hB.symm ▸ mem_range_self n : B n ∈ ⋃ r, C r)
    obtain ⟨K, hk, eq⟩ := he r _ h
    rw [← eq]
    exact ⟨fun _ hd ↦ ha hd.1.1, infinite_matches (hm r) hk⟩
  obtain ⟨u, hu, hU⟩ := hu
  obtain ⟨H, hf, hg, hh⟩ := RankedIdeal.rules.pieces hu
  obtain ⟨r, hr, hv'⟩ := piece_tests hθ hf hg
  let i : Iio θ := ⟨r, hr⟩
  obtain ⟨K, hk, he'⟩ := hv' (b i) (hb i)
  have hy := mem_iUnion.mpr ⟨i, hv i K hk⟩
  rw [hB] at hy
  obtain ⟨n, hn⟩ := hy
  refine ⟨n, hn.symm ▸ ?_⟩
  rintro d ⟨hd, hne, heq⟩ h
  obtain ⟨P, hp, hP⟩ := hh _ (hU d h)
  exact hne (he' P hp _ hP hd.2.1 heq)

end Ranked

end TopologyByExample.IdealPoint
