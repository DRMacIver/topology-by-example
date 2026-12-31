/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCompactTraces
public import TopologyByExample.Theorems.AlphaProductsCompactPowers
public import TopologyByExample.Theorems.AlphaTypeThreeFrechet
import all TopologyByExample.Theorems.AlphaTypeThreeFrechet

/-!
# Fréchet selection when a product passes the compact subspace tests

A point of countable type in the first factor controls all first
coordinates of a double sequence after thinning. It is therefore
enough to know the Fréchet property on the products of compact
subspaces of that factor with the whole second factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A compact subspace test for the Fréchet property in a sequential product.
Only one factor needs to have pointwise countable type. -/
theorem frechet_of_compact [SequentialSpace (X × Y)] (h : PointwiseCountableType X)
    (hc : ∀ K : Set X, IsCompact K → FrechetUrysohnSpace (K × Y)) :
    FrechetUrysohnSpace (X × Y) := by
  constructor
  intro A
  refine closure_minimal subset_seqClosure (IsSeqClosed.isClosed ?_)
  intro u p hu ht
  obtain ⟨K, hx, hk, hb⟩ := h p.1
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  choose m hm hmu using fun n ↦ ((eventually_ge_atTop n).and
    (ht.fst_nhds.eventually ((ho n).1.mem_nhds ((ho n).2 hx)))).exists
  choose L hl hs hcl using fun n ↦ compact_row (hu (m n))
    ((ho n).1.preimage continuous_fst |>.mem_nhds (show u (m n) ∈ Prod.fst ⁻¹' B n from hmu n))
  let C := K ∪ ⋃ n, Prod.fst '' L n
  have hC : IsCompact C := by
    refine compact_pieces hk (fun n ↦ (hl n).image continuous_fst) fun U hU ↦ ?_
    obtain ⟨N, hn⟩ := hh.mem_iff.mp hU
    exact (eventually_ge_atTop N).mono fun n hle ↦ image_subset_iff.mpr fun _ h ↦
      hn (hh.antitone hle (hs n h))
  have := hc C hC
  let f : C × Y → X × Y := fun q ↦ (q.1.val, q.2)
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.prodMap IsEmbedding.id
  let q : C × Y := (⟨p.1, .inl hx⟩, p.2)
  have hq : q ∈ closure (f ⁻¹' A) := by
    rw [hf.closure_eq_preimage_closure_image]
    have hm' : Tendsto m atTop atTop := tendsto_atTop_mono hm tendsto_id
    change p ∈ closure (f '' (f ⁻¹' A))
    refine isClosed_closure.mem_of_tendsto (ht.comp hm') (Eventually.of_forall fun n ↦
      closure_mono ?_ (hcl n))
    exact fun r hr ↦ ⟨(⟨r.1, .inr (mem_iUnion.mpr ⟨n, mem_image_of_mem _ hr.1⟩)⟩, r.2),
      hr.2, rfl⟩
  obtain ⟨v, hv, hv'⟩ := mem_closure_iff_seq_limit.mp hq
  exact ⟨f ∘ v, hv, hf.continuous.continuousAt.tendsto.comp hv'⟩

/-- For a compactly coherent product with a Fréchet–Urysohn α₃ space,
a k₁-Hausdorff Fréchet–Urysohn factor of pointwise countable type suffices. -/
theorem frechet_coherent [CompactlyCoherentSpace (X × Y)] [CompactTests.KOneHausdorff X]
    [FrechetUrysohnSpace X] [FrechetUrysohnSpace Y] [Space .three Y]
    (h : PointwiseCountableType X) : FrechetUrysohnSpace (X × Y) := by
  have : SequentialSpace (X × Y) := sequential_coherent (.inr inferInstance)
  refine frechet_of_compact h fun K hk ↦ ?_
  have := isCompact_iff_compactSpace.mp hk
  have := CompactTests.KOneHausdorff.regular K hk
  have : FrechetUrysohnSpace K := IsEmbedding.subtypeVal.isInducing.frechetUrysohnSpace
  exact frechet

variable {I : Type} [Countable I] {Z : I → Type u} [∀ i, TopologicalSpace (Z i)]
  [hZ : ∀ i, CompactTests.KOneHausdorff (Z i)]
  [∀ i, FrechetUrysohnSpace (Z i)] [∀ i, Space .three (Z i)]

/-- For products of k₁-Hausdorff Fréchet–Urysohn α₃ spaces of pointwise
countable type, compact coherence of the product gives strong selection. -/
theorem strong_coherent_pi [CompactlyCoherentSpace (∀ i, Z i)]
    (h : ∀ i, PointwiseCountableType (Z i)) : StronglyFrechetUrysohn (∀ i, Z i) := by
  have : Space .four (∀ i, Z i) := three_four (two_three_pi (.inr rfl) fun _ ↦ inferInstance)
  suffices FrechetUrysohnSpace (∀ i, Z i) from StronglyFrechetUrysohn.of_alphaFour
  refine frechet_of_pointwise_compact (PointwiseCountableType.pi h) fun K hk ↦ ?_
  have := isCompact_iff_compactSpace.mp hk
  let S (i : I) := Function.eval i '' K
  have hc (i) : IsCompact (S i) := hk.image (continuous_apply i)
  have : ∀ i, CompactSpace (S i) := fun i ↦ isCompact_iff_compactSpace.mp (hc i)
  have : ∀ i, T2Space (S i) := fun i ↦ (hZ i).out _ (hc i)
  have : ∀ i, FrechetUrysohnSpace (S i) := fun _ ↦
    IsEmbedding.subtypeVal.isInducing.frechetUrysohnSpace
  have : ∀ i, Space .three (S i) := fun _ ↦ of_embedding IsEmbedding.subtypeVal
  have : FrechetUrysohnSpace (∀ i, S i) := (strong_pi (Y := fun i ↦ S i)
    fun _ ↦ clusters_regular).frechet
  let f : K → ∀ i, S i := fun z i ↦ ⟨z.val i, mem_image_of_mem (Function.eval i) z.property⟩
  have hf : Continuous f := continuous_pi fun i ↦
    ((continuous_apply i).comp continuous_subtypeVal).codRestrict _
  have hi : Function.Injective f := fun _ _ e ↦
    Subtype.ext (funext fun i ↦ congrArg Subtype.val (congrFun e i))
  exact (hf.isClosedEmbedding hi).isEmbedding.isInducing.frechetUrysohnSpace

end TopologyByExample.Alpha.CompactProducts
