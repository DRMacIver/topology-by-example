/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCompactControl
public import TopologyByExample.Theorems.AlphaProductsCompactTests

/-!
# Preserving countable tightness in products

A set containing the closure of each of its countable subsets has
closed sections in a countably tight factor. To show that the whole
set is closed, use countably many small projections in the other
factor, or a single convergent sequence in the sequential case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable tightness from closedness of all countably closed sets. -/
theorem tight_criterion (h : ∀ A : Set X, (∀ D ⊆ A, D.Countable → closure D ⊆ A) →
    IsClosed A) : CountablyTightSpace X := by
  constructor
  intro A x hx
  let B := {z | ∃ D ⊆ A, D.Countable ∧ z ∈ closure D}
  have hs : A ⊆ B := fun z hz ↦
    ⟨{z}, singleton_subset_iff.mpr hz, countable_singleton _, subset_closure rfl⟩
  refine closure_minimal hs (h B ?_) hx
  intro D hd hc z hz
  have : Countable D := hc
  choose C hm ht he using fun d : D ↦ hd d.property
  refine ⟨⋃ d, C d, iUnion_subset hm, countable_iUnion ht,
    closure_minimal (s := D) ?_ isClosed_closure hz⟩
  exact fun d b ↦ closure_mono (subset_iUnion C ⟨d, b⟩) (he ⟨d, b⟩)

omit [TopologicalSpace X] in
/-- Countably many representatives suffice to approximate a given
closure point of a projection. -/
theorem lift_countable [CountablyTightSpace Y] {p : X → Y} {A : Set X} {y : Y}
    (h : y ∈ closure (p '' A)) : ∃ C ⊆ A, C.Countable ∧ y ∈ closure (p '' C) := by
  obtain ⟨D, hd, hc, hy⟩ := CountablyTightSpace.out _ _ h
  have : Countable D := hc
  choose a ha he using fun d : D ↦ hd d.property
  have hs : D ⊆ p '' range a := fun d h ↦ ⟨a ⟨d, h⟩, mem_range_self _, he _⟩
  exact ⟨range a, range_subset_iff.mpr ha, countable_range _, closure_mono hs hy⟩

/-- Lift a projection closure point along decreasing first-coordinate
constraints. A cluster point in U gives a lift in U × {y}. -/
theorem lifted_cluster {U : Set X} {V : ℕ → Set X} (hd : Antitone V)
    (he : ∀ f : Filter X, NeBot f → (∃ D ∈ f, D.Countable) → (∀ n, V n ∈ f) →
      ∃ z ∈ U, ClusterPt z f)
    {C : Set (X × Y)} (hc : C.Countable) {y : Y}
    (hy : ∀ n, y ∈ closure (Prod.snd '' (C ∩ Prod.fst ⁻¹' V n))) :
    ∃ z ∈ U, (z, y) ∈ closure C := by
  let G (n : ℕ) := comap Prod.snd (𝓝 y) ⊓ 𝓟 (C ∩ Prod.fst ⁻¹' V n)
  have hg : Antitone G := fun _ _ h ↦
    inf_le_inf_left _ (principal_mono.mpr (inter_subset_inter_right _ (preimage_mono (hd h))))
  let f := ⨅ n, G n
  have hne : NeBot f := by
    refine iInf_neBot_of_directed' hg.directed_ge fun n ↦ inf_principal_neBot_iff.mpr fun D hD ↦ ?_
    obtain ⟨W, hw, hs⟩ := mem_comap.mp hD
    obtain ⟨_, hw', p, hp, rfl⟩ := mem_closure_iff_nhds.mp (hy n) W hw
    exact ⟨p, hs hw', hp⟩
  have hf (n) : C ∩ Prod.fst ⁻¹' V n ∈ f :=
    le_principal_iff.mp ((iInf_le G n).trans inf_le_right)
  have hm : C ∈ f := mem_of_superset (hf 0) inter_subset_left
  have ht : Tendsto Prod.snd f (𝓝 y) := tendsto_iff_comap.mpr ((iInf_le G 0).trans inf_le_left)
  obtain ⟨z, hz, hcl⟩ := he (map Prod.fst f) inferInstance
    ⟨_, image_mem_map hm, hc.image Prod.fst⟩ fun n ↦ mem_map.mpr
      (mem_of_superset (hf n) inter_subset_right)
  refine ⟨z, hz, mem_closure_iff_nhds.mpr fun D hD ↦ ?_⟩
  obtain ⟨W, hw, T, ht', hsub⟩ := mem_nhds_prod_iff.mp hD
  obtain ⟨p, hp, hp', ha⟩ := ((mapClusterPt_iff_frequently.mp hcl W hw).and_eventually
    ((ht.eventually ht').and (eventually_mem_set.mpr hm))).exists
  exact ⟨p, hsub ⟨hp, hp'⟩, ha⟩

variable [CountablyTightSpace X]

/-- Countably closed sets have closed sections. -/
theorem section_of_countable {A : Set (X × Y)}
    (ha : ∀ D ⊆ A, D.Countable → closure D ⊆ A) (y : Y) : IsClosed {x | (x, y) ∈ A} := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨D, hd, hc, he⟩ := CountablyTightSpace.out _ _ hx
  exact ha _ (image_subset_iff.mpr hd) (hc.image (fun z ↦ (z, y)))
    (mem_closure_image (continuous_id.prodMk continuous_const).continuousAt he)

/-- The filter condition gives a product theorem for countable tightness. -/
theorem tight [CountablyTightSpace Y] (h : FilterClusters X) :
    CountablyTightSpace (X × Y) := by
  refine tight_criterion fun A ha ↦ isClosed_of_closure_subset ?_
  rintro ⟨x, y⟩ hxy
  by_contra hn
  obtain ⟨V, hd, hv, he⟩ := h _ (section_of_countable ha y).isOpen_compl x hn
  have hy (n) : y ∈ closure (Prod.snd '' (A ∩ Prod.fst ⁻¹' V n)) := by
    refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
    obtain ⟨p, hp, hp'⟩ := mem_closure_iff_nhds.mp hxy _ (prod_mem_nhds (hv n) hw)
    exact ⟨_, hp.2, p, ⟨hp', hp.1⟩, rfl⟩
  choose C hc ht hcl using fun n ↦ lift_countable (hy n)
  obtain ⟨z, hz, hz'⟩ := lifted_cluster hd he (countable_iUnion ht) (y := y) fun n ↦
    closure_mono (image_mono (subset_inter (subset_iUnion C n)
      ((hc n).trans inter_subset_right))) (hcl n)
  exact hz (ha _ (iUnion_subset fun n ↦ (hc n).trans inter_subset_left) (countable_iUnion ht) hz')

/-- For a sequential second factor, regularity and countable compactness
on the first suffice. -/
theorem tight_seq [RegularSpace X] [CountablyCompactSpace X] [SequentialSpace Y] :
    CountablyTightSpace (X × Y) := by
  refine tight_criterion fun A ha ↦ closed_of_projection (section_of_countable ha)
    fun F hf ↦ IsSeqClosed.isClosed ?_
  intro v y hv ht
  choose u hu he using hv
  obtain ⟨z, hz, hcl⟩ := (CountablyCompactSpace.isCountablyCompact_univ.of_isClosed_subset
    hf (subset_univ _)).seq_clusterPt u (Eventually.of_forall hu)
  refine ⟨z, hz, ha _ (range_subset_iff.mpr he) (countable_range (fun n ↦ (u n, v n)))
    (mem_closure_iff_nhds.mpr fun D hd ↦ ?_)⟩
  obtain ⟨W, hw, T, ht', hsub⟩ := mem_nhds_prod_iff.mp hd
  obtain ⟨n, hw', he'⟩ := ((mapClusterPt_iff_frequently.mp hcl W hw).and_eventually
    (ht.eventually ht')).exists
  exact ⟨_, hsub ⟨hw', he'⟩, mem_range_self n⟩

variable [CountablyTightSpace Y]

/-- Core-compact countably tight spaces preserve countable tightness. -/
theorem tight_core [CoreCompactSpace X] : CountablyTightSpace (X × Y) :=
  tight filter_core

/-- The corresponding ω-bounded case. -/
theorem tight_bounded [RegularSpace X] (h : ∀ D : Set X, D.Countable → IsCompact (closure D)) :
    CountablyTightSpace (X × Y) :=
  tight (filter_bounded h)

/-- The corresponding preregular case of pointwise countable type. -/
theorem tight_type [R1Space X] (h : PointwiseCountableType X) : CountablyTightSpace (X × Y) :=
  tight (filter_type h)

end TopologyByExample.Alpha.CompactProducts
