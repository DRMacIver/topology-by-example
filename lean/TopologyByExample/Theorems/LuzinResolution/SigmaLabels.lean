/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Criterion
public import TopologyByExample.Theorems.LindelofSigmaProducts

/-!
# Labelled saturation for Lindelöf Σ domains

The countable external network of a compact cover allows simultaneous
saturation on every compact piece, using just one countable exceptional
set of sites.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ} {M Y : Type*} [TopologicalSpace M] [TopologicalSpace Y]

/-- Every label occurring over a site occurs on the whole fibre,
apart from countably many sites, for arbitrary Lindelöf Σ domains. -/
theorem Thin.sigma_labelled [T3Space Y] [SecondCountableTopology Y] (h : Thin E)
    (hs : LindelofSigma M) {f : M → Space E} (hf : Continuous f)
    {g : M → Y} (hg : Continuous g) :
    ∃ C : Set E, C.Countable ∧ ∀ x ∉ C, ∀ m, Over (f m) x →
      ∀ q, Over q x → ∃ m', f m' = q ∧ g m' = g m := by
  obtain ⟨N, hn, hn'⟩ := hs
  let L := countableBasis Y
  let S (A : Set M) (W : Set Y) := sites (f '' (A ∩ g ⁻¹' W))
  refine ⟨⋃ A ∈ N, ⋃ W ∈ L, S A W \ interiorSites (S A W),
    hn.biUnion fun A _ ↦ (countable_countableBasis Y).biUnion fun W _ ↦ h (S A W), ?_⟩
  intro x hx m hm q hq
  let F (n) := (f n, g n)
  have hc : Continuous F := hf.prodMk hg
  have hp (A : Set M) (ha : A ∈ N) (ham : m ∈ A) : (q, g m) ∈ closure (F '' A) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨V, hv, B, hb, hs⟩ := mem_nhds_prod_iff.mp hu
    obtain ⟨W, hw, hm', hwb⟩ := (isBasis_countableBasis Y).mem_nhds_iff.mp hb
    have hsite : x ∈ S A W := ⟨f m, mem_image_of_mem _ ⟨ham, hm'⟩, hm⟩
    have hi : x ∈ interiorSites (S A W) := by
      by_contra h'
      exact hx (mem_iUnion₂.mpr ⟨A, ha, mem_iUnion₂.mpr ⟨W, hw, hsite, h'⟩⟩)
    have hf' := hq.forced (K := f '' (A ∩ g ⁻¹' W)) hi fun _ hy _ ↦ hy
    obtain ⟨_, hv', n, ⟨hn, hn'⟩, rfl⟩ := mem_closure_iff_nhds.mp hf' V hv
    exact ⟨F n, hs ⟨hv', hwb hn'⟩, mem_image_of_mem _ hn⟩
  obtain ⟨K, hmk, hk, hK⟩ := hn' m
  suffices hm' : (q, g m) ∈ F '' K by
    obtain ⟨n, -, he⟩ := hm'
    exact ⟨n, Prod.mk.inj he⟩
  by_contra hn
  obtain ⟨V, hv, hV, hv'⟩ := exists_mem_nhds_isClosed_subset
    ((hk.image hc).isClosed.isOpen_compl.mem_nhds hn)
  have hkv : F ⁻¹' Vᶜ ∈ 𝓝ˢ K :=
    (hV.isOpen_compl.preimage hc).mem_nhdsSet.mpr fun n hn' hvn ↦
      hv' hvn (mem_image_of_mem _ hn')
  obtain ⟨A, ha, ha', hsub⟩ := hK _ hkv
  obtain ⟨_, hv', n, hn, rfl⟩ := mem_closure_iff_nhds.mp (hp _ ha (ha' hmk)) _ hv
  exact hsub hn hv'

end TopologyByExample.LuzinResolution
