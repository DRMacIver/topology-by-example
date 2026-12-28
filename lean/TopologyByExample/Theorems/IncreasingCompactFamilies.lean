/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MovingFrontiers
public import Mathlib.Topology.UniformSpace.LocallyUniformConvergence

/-!
# Approximating compact sets by increasing families

For increasing continuous compact approximations, lower estimates
at the limiting parameter persist jointly in the index and
parameter. An upper semicontinuous bound gives simultaneous
convergence. A compactness argument makes it uniform on compact
subsets where the limiting family is continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set TopologicalSpace Topology

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X]

/-- Continuous increasing compact sets approximate a compact set
jointly in index and parameter provided the union is dense there
and a common upper bound is upper semicontinuous there. -/
theorem tendsto_increasing_nonemptyCompacts [TopologicalSpace Y]
    [Preorder ι]
    {F : ι → X → NonemptyCompacts Y} {G : X → NonemptyCompacts Y} {x : X}
    (hc : ∀ i, Continuous (F i)) (hm : Monotone F)
    (ha : ∀ i y, F i y ≤ G y)
    (hl : (G x : Set Y) ⊆ closure (⋃ i, (F i x : Set Y)))
    (hu : ∀ U : Set Y, IsOpen U → ↑(G x) ⊆ U → ∀ᶠ y in 𝓝 x, (G y : Set Y) ⊆ U) :
    Tendsto (fun q : ι × X ↦ F q.1 q.2) (atTop ×ˢ 𝓝 x) (𝓝 (G x)) := by
  rw [tendsto_nonemptyCompacts_iff]
  constructor
  · intro U ho h
    filter_upwards [tendsto_snd.eventually (hu U ho h)] with q hq
    exact (show (F q.1 q.2 : Set Y) ⊆ G q.2 from ha q.1 q.2).trans hq
  · rintro U ho ⟨z, hz, hzu⟩
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp (hl hz) U ho hzu
    obtain ⟨i, hi⟩ := mem_iUnion.mp hw'
    have he : ∀ᶠ y in 𝓝 x, ((F i y : Set Y) ∩ U).Nonempty :=
      ((NonemptyCompacts.isOpen_inter_nonempty_of_isOpen ho).preimage (hc i)).mem_nhds ⟨w, hi, hw⟩
    filter_upwards [tendsto_fst.eventually (eventually_ge_atTop i),
      tendsto_snd.eventually he] with q hq hq'
    obtain ⟨v, hv, hvu⟩ := hq'
    exact ⟨v, hm hq q.2 hv, hvu⟩

/-- Joint convergence in the index and the parameter to a
continuous limit gives uniform convergence on compact sets. -/
theorem tendstoUniformlyOn_of_tendsto_prod [UniformSpace Y]
    {F : ι → X → Y} {G : X → Y} {l : Filter ι} {K : Set X}
    (hk : IsCompact K) (hc : ContinuousOn G K)
    (h : ∀ x ∈ K, Tendsto (fun q : ι × X ↦ F q.1 q.2) (l ×ˢ 𝓝 x) (𝓝 (G x))) :
    TendstoUniformlyOn F G l K := by
  rw [← tendstoLocallyUniformlyOn_iff_tendstoUniformlyOn_of_compact hk,
    tendstoLocallyUniformlyOn_iff_forall_tendsto]
  intro x hx
  have ha : Tendsto (fun q : ι × X ↦ G q.2) (l ×ˢ 𝓝[K] x) (𝓝 (G x)) :=
    (hc x hx).tendsto.comp tendsto_snd
  have hb := (h x hx).mono_left (prod_mono (le_refl l) (nhdsWithin_le_nhds (s := K)))
  exact (ha.prodMk_nhds hb).mono_right (nhds_le_uniformity _)

end TopologyByExample
