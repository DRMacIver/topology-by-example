/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Polish graphs from coordinatewise approximation

A countable separating family of continuous coordinates detects equality
with the proposed graph value. Only the coordinates need to converge.
The topology of the target need not be induced by these coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] [Countable ι]

/-- A graph restricted to a Gδ domain is Gδ if a countable separating family of its
real coordinates are pointwise limits there of continuous functions on the ambient space. -/
theorem isGδ_graphOn_of_tendsto_coordinates {s : Set X} (hs : IsGδ s)
    {f : X → Y} {p : ι → Y → ℝ} (hp : ∀ i, Continuous (p i))
    (hsep : ∀ y z, (∀ i, p i y = p i z) → y = z)
    {u : ι → ℕ → X → ℝ} (hu : ∀ i n, Continuous (u i n))
    (h : ∀ x ∈ s, ∀ i, Tendsto (fun n ↦ u i n x) atTop (𝓝 (p i (f x)))) :
    IsGδ {z : X × Y | z.1 ∈ s ∧ f z.1 = z.2} := by
  let V (i : ι) (k n : ℕ) := {z : X × Y | dist (u i n z.1) (p i z.2) < 1 / (k + 1 : ℝ)}
  have ho (i : ι) (k n : ℕ) : IsOpen (V i k n) :=
    isOpen_lt (((hu i n).comp continuous_fst).dist ((hp i).comp continuous_snd)) continuous_const
  suffices {z : X × Y | z.1 ∈ s ∧ f z.1 = z.2} =
      Prod.fst ⁻¹' s ∩ ⋂ i, ⋂ k, ⋂ N, ⋃ n ≥ N, V i k n by
    rw [this]
    exact (hs.preimage continuous_fst).inter (IsGδ.iInter fun i ↦ IsGδ.iInter fun k ↦
      IsGδ.iInter_of_isOpen fun _ ↦ isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ho i k n)
  ext z
  simp only [mem_ofPred_eq, mem_inter_iff, mem_preimage, mem_iInter, mem_iUnion, V]
  refine and_congr_right fun hz ↦ ⟨fun he i k N ↦ ?_, fun H ↦ hsep _ _ fun i ↦ ?_⟩
  · rw [← he]
    obtain ⟨m, hm⟩ := eventually_atTop.1
      (Metric.tendsto_nhds.1 (h _ hz i) (1 / (k + 1 : ℝ)) (by positivity))
    exact ⟨max m N, le_max_right .., hm _ (le_max_left ..)⟩
  · by_contra hne
    have hd := half_pos (dist_pos.mpr hne)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hd
    obtain ⟨N, hN⟩ := eventually_atTop.1 (Metric.tendsto_nhds.1 (h _ hz i) _ hd)
    obtain ⟨n, hn, hnk⟩ := H i k N
    have hh := dist_triangle_left (p i (f z.1)) (p i z.2) (u i n z.1)
    have ha := hN n hn
    change dist (u i n z.1) _ < _ at ha
    linarith

/-- Countably many exceptional inputs are allowed when the graph over them is closed. -/
theorem polishSpace_graph_of_tendsto_coordinates [PolishSpace X] [PolishSpace Y]
    {s : Set X} (hs : s.Countable) {f : X → Y}
    (hc : IsClosed {z : X × Y | z.1 ∈ s ∧ f z.1 = z.2})
    {p : ι → Y → ℝ} (hp : ∀ i, Continuous (p i))
    (hsep : ∀ y z, (∀ i, p i y = p i z) → y = z)
    {u : ι → ℕ → X → ℝ} (hu : ∀ i n, Continuous (u i n))
    (h : ∀ x ∈ sᶜ, ∀ i, Tendsto (fun n ↦ u i n x) atTop (𝓝 (p i (f x)))) :
    PolishSpace (Function.graph f) := by
  have he : Function.graph f = {z : X × Y | z.1 ∈ s ∧ f z.1 = z.2} ∪
      {z : X × Y | z.1 ∈ sᶜ ∧ f z.1 = z.2} := by
    ext z
    by_cases hz : z.1 ∈ s <;> simp [Function.graph, hz]
  rw [he]
  exact (hc.isGδ.union (isGδ_graphOn_of_tendsto_coordinates hs.isGδ_compl hp hsep hu h)).polishSpace

/-- A continuous bijection whose inverse preserves connected Polish subspaces reflects
and preserves total disconnectedness on Gδ sets. This applies simultaneously to the
complements of all countable sets in a Polish space. -/
theorem isTotallyDisconnected_preimage_iff_of_preconnected_lifts [PolishSpace X]
    (f : Y → X) (hf : Continuous f) (hb : Function.Bijective f)
    (hlift : ∀ C : Set X, PolishSpace C → IsPreconnected C → IsPreconnected (f ⁻¹' C))
    {s : Set X} (hs : IsGδ s) :
    IsTotallyDisconnected (f ⁻¹' s) ↔ IsTotallyDisconnected s := by
  constructor
  · intro ht t hts htc x hx y hy
    let C := connectedComponentIn s x
    have hC : IsGδ C := by
      obtain ⟨F, hF, he⟩ := IsInducing.subtypeVal.image_eq_isClosed_inter_range
        (s := connectedComponent (⟨x, hts hx⟩ : s)) isClosed_connectedComponent
      unfold C
      rw [connectedComponentIn_eq_image (hts hx), he, Subtype.range_coe]
      exact hF.isGδ.inter hs
    have hsub : t ⊆ C := htc.subset_connectedComponentIn hx hts
    have hsmall := ht _ (preimage_mono (connectedComponentIn_subset s x))
      (hlift C hC.polishSpace isPreconnected_connectedComponentIn)
    obtain ⟨a, ha⟩ := hb.surjective x
    obtain ⟨b, hb'⟩ := hb.surjective y
    exact ha.symm.trans ((congrArg f (hsmall (x := a) (y := b)
      (show f a ∈ C from ha.symm ▸ hsub hx) (show f b ∈ C from hb'.symm ▸ hsub hy))).trans hb')
  · intro ht t hts htc x hx y hy
    exact hb.injective (ht _ (image_subset_iff.mpr hts) (htc.image f hf.continuousOn)
      (mem_image_of_mem f hx) (mem_image_of_mem f hy))

end TopologyByExample
