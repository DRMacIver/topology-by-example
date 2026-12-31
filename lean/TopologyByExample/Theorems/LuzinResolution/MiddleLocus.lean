/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Middle
public import TopologyByExample.Theorems.LuzinResolution.Prescription

/-!
# Condensation in a section

Retaining even one arbitrary point of each exceptional fibre
preserves the obstruction to a second countable neighbourhood at
every retained condensation point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

variable {E : Set ℝ} {K : Set (Space E)}

/-- Every exceptional fibre in the interval meets the midpoint section. -/
theorem meets (hb : ∀ x ∈ E, |x| ≤ 1) : sites (core E) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  exact ⟨onAxis E x (hb _ x.property), canon _ _ _, rfl, rfl⟩

/-- Neighbourhoods of a condensation point still meet uncountably
many fibres after restricting to any transversal. -/
theorem retained (hk : sites K = univ) {p : Space E} (hp : Condensation p)
    {V : Set (Space E)} (hv : V ∈ 𝓝 p) : ¬(sites (K ∩ V)).Countable := by
  have choose (y : E) : ∃ q ∈ K, Over q y := by
    change y ∈ sites K
    rw [hk]
    trivial
  intro hc
  by_cases h : ∃ x, Over p x
  · obtain ⟨x, hx⟩ := h
    rw [hx.nhds] at hv
    obtain ⟨W, hw, hs⟩ := mem_comap.mp hv
    have hW : viewAt x ⁻¹' W ∈ 𝓝 p := hx.nhds.symm ▸ preimage_mem_comap hw
    refine hp _ hW ((hc.insert x).mono ?_)
    rintro y ⟨q, hq, hy⟩
    by_cases he : y = x
    · exact Or.inl he
    obtain ⟨r, hr, hr'⟩ := choose y
    have hie : viewAt x r = viewAt x q :=
      Prod.ext (hr'.base_eq hy) ((hr'.wave_eq he).trans (hy.wave_eq he).symm)
    exact Or.inr ⟨r, ⟨hr, hs (show viewAt x r ∈ W by rw [hie]; exact hq)⟩, hr'⟩
  have hn := ordinary_nhds (not_exists.mp h)
  rw [hn] at hv
  obtain ⟨W, hw, hs⟩ := mem_comap.mp hv
  have hW : base ⁻¹' W ∈ 𝓝 p := hn.symm ▸ preimage_mem_comap hw
  refine hp _ hW (hc.mono ?_)
  rintro y ⟨q, hq, hy⟩
  obtain ⟨r, hr, hr'⟩ := choose y
  exact ⟨r, ⟨hr, hs (show base r ∈ W by rw [hr'.base_eq hy]; exact hq)⟩, hr'⟩

/-- For any subspace meeting all exceptional fibres, the locus where
local second countability fails is inherited exactly. -/
theorem locus (h : Thin E) (hk : sites K = univ) (p : K) :
    p ∈ Components.locus K ↔ p.val ∈ Components.locus (Space E) := by
  constructor
  · intro hp V hv hs
    exact hp _ (continuous_subtypeVal.continuousAt.preimage_mem_nhds hv)
      (IsEmbedding.subtypeVal.restrictPreimage V).secondCountableTopology
  intro hp N hn hs
  have hc := h.countable_sites (f := fun q : N ↦ q.val.val)
    (continuous_subtypeVal.comp continuous_subtypeVal)
  rw [nhds_subtype] at hn
  obtain ⟨V, hv, hsub⟩ := mem_comap.mp hn
  refine retained hk ((h.condensation_iff p.val).mpr hp) hv (hc.mono ?_)
  rintro x ⟨q, ⟨hq, hvq⟩, hx⟩
  exact ⟨q, ⟨⟨⟨q, hq⟩, hsub hvq⟩, rfl⟩, hx⟩

end Midpoint

end TopologyByExample.LuzinResolution
