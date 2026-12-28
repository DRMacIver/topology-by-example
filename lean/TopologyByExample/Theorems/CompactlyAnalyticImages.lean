/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.CompactlyAnalyticMeasure
public import TopologyByExample.Theorems.FunctionallyCountable
public import TopologyByExample.Theorems.CountableCompactSubsets
import TopologyByExample.Spaces.JonesGraphAnalytic

/-!
# Uncountable images of K-analytic spaces

An uncountable real image is already uncountable on some compact subset.
Apply the perfect set argument to the graph of a family of compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.CompactlyAnalytic

variable {X : Type*} [TopologicalSpace X]

/-- Some compact subset already has an uncountable image. -/
theorem uncountable_compact_image (h : CompactlyAnalytic X)
    {f : X → ℝ} (hf : Continuous f) (hu : ¬(range f).Countable) :
    ∃ L : Set X, IsCompact L ∧ ¬(f '' L).Countable := by
  obtain ⟨K, hk, hs, hc⟩ := h
  let C := {p : (ℕ → ℕ) × ℝ | p.2 ∈ f '' K p.1}
  have hcl : IsClosed C := by
    refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
    rintro ⟨u, y⟩ hy
    obtain ⟨U, V, ho, hv, hU, hyV, hd⟩ := ((hk u).image hf).separation_of_notMem hy
    have he : {v | K v ⊆ f ⁻¹' U} ∈ 𝓝 u :=
      hs u _ (ho.preimage hf) (image_subset_iff.mp hU)
    refine mem_of_superset (prod_mem_nhds he (hv.mem_nhds hyV)) ?_
    rintro ⟨v, z⟩ ⟨hv', hz⟩ ⟨x, hx, rfl⟩
    exact Set.disjoint_left.mp hd (hv' hx) hz
  have hlarge : ¬(Prod.snd '' C).Countable := by
    refine fun hn ↦ hu (hn.mono ?_)
    rintro _ ⟨x, rfl⟩
    obtain ⟨v, hv⟩ := hc x
    exact ⟨(v, f x), mem_image_of_mem _ hv, rfl⟩
  obtain ⟨D, hd, hcpt, -, he⟩ :=
    JonesGraph.analytic_witness continuous_snd hcl.analyticSet hlarge
  refine ⟨_, isCompact_biUnion hk hs (hcpt.image continuous_fst), fun hcount ↦ ?_⟩
  have hc' : (Prod.snd '' D).Countable := by
    refine hcount.mono ?_
    rintro _ ⟨p, hp, rfl⟩
    exact image_mono (subset_biUnion_of_mem (mem_image_of_mem Prod.fst hp)) (hd hp)
  exact aleph0_lt_continuum.not_ge (he.ge.trans (mk_le_aleph0_iff.mpr hc'.to_subtype))

/-- A K-analytic space with only countable compact subsets is functionally countable. -/
theorem functionallyCountable (h : CompactlyAnalytic X) (hk : CompactSetsCountable X) :
    FunctionallyCountable X := by
  intro f hf
  by_contra hu
  obtain ⟨L, hc, hl⟩ := h.uncountable_compact_image hf hu
  exact hl ((hk _ hc).image f)

end TopologyByExample.CompactlyAnalytic
