/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpSeparable
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Compact subsets of pointwise function spaces on σ-compact domains

A countable family on a compact domain factors through a compact metrizable
quotient, and so do its pointwise closure points. Countably many coordinates
therefore separate the closure. Applying this on a countable compact cover
gives the Fréchet–Urysohn property for compact subsets of the function space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [MetrizableSpace Y]

private theorem exists_countable_test_compact [CompactSpace X]
    {B : Set (PointwiseFunctionSpace X Y)} (hc : B.Countable) :
    ∃ D : Set X, D.Countable ∧ ∀ f ∈ closure B, ∀ g ∈ closure B,
      EqOn f.toFun g.toFun D → f = g := by
  classical
  have : Countable B := hc.to_subtype
  let e : X → B → Y := fun x g ↦ g.val.toFun x
  have he : Continuous e := continuous_pi fun g ↦ g.val.toContinuousMap.continuous
  let := Encodable.ofCountable B
  let := metrizableSpaceMetric Y
  let := PiCountable.metricSpace (F := fun _ : B ↦ Y)
  have : CompactSpace (range e) := isCompact_iff_compactSpace.mp (isCompact_range he)
  let q : C(X, range e) := ⟨rangeFactorization e, he.subtype_mk _⟩
  have hq : IsQuotientMap q :=
    .of_surjective_continuous rangeFactorization_surjective q.continuous
  have hs : closure B ⊆ range (precomp (Y := Y) q) := by
    refine closure_minimal ?_ (isClosedEmbedding_precomp q hq).isClosed_range
    intro f hf
    let j : B := ⟨f, hf⟩
    exact ⟨⟨⟨fun i ↦ i.val j, (continuous_apply j).comp continuous_subtypeVal⟩⟩,
      isEmbedding_toFun.injective rfl⟩
  obtain ⟨D, hd, hD⟩ := exists_countable_dense (range e)
  obtain ⟨r, hr⟩ := hq.surjective.hasRightInverse
  refine ⟨r '' D, hd.image _, fun f hf g hg hfg ↦ ?_⟩
  obtain ⟨f', rfl⟩ := hs hf
  obtain ⟨g', rfl⟩ := hs hg
  refine congrArg (precomp q) (isEmbedding_toFun.injective
    (hD.denseRange_subtypeVal.equalizer f'.toContinuousMap.continuous
      g'.toContinuousMap.continuous ?_))
  funext i
  have h : f'.toFun (q (r i)) = g'.toFun (q (r i)) := hfg (mem_image_of_mem r i.property)
  rw [hr] at h
  exact h

/-- On a σ-compact domain, the closure of a countable family of maps to a
metrizable space is separated by evaluations at countably many points. -/
theorem exists_countable_test [SigmaCompactSpace X] {B : Set (PointwiseFunctionSpace X Y)}
    (hc : B.Countable) :
    ∃ D : Set X, D.Countable ∧ ∀ f ∈ closure B, ∀ g ∈ closure B,
      EqOn f.toFun g.toFun D → f = g := by
  let K := compactCovering X
  have (n : ℕ) : CompactSpace (K n) :=
    isCompact_iff_compactSpace.mp (isCompact_compactCovering X n)
  let j (n : ℕ) : C(K n, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  choose D hd hD using fun n ↦
    exists_countable_test_compact (hc.image (precomp (j n)))
  refine ⟨⋃ n, Subtype.val '' D n, countable_iUnion fun n ↦ (hd n).image _,
    fun f hf g hg hfg ↦ isEmbedding_toFun.injective ?_⟩
  funext x
  have hm : x ∈ ⋃ n, K n := by rw [iUnion_compactCovering]; trivial
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  have hmem (u : PointwiseFunctionSpace X Y) (hu : u ∈ closure B) :
      precomp (j n) u ∈ closure (precomp (j n) '' B) :=
    image_closure_subset_closure_image (continuous_precomp (j n)) (mem_image_of_mem _ hu)
  have eq := hD n _ (hmem f hf) _ (hmem g hg)
    (fun _ hi ↦ hfg (mem_iUnion.mpr ⟨n, mem_image_of_mem _ hi⟩))
  exact congrFun (congrArg toFun eq) ⟨x, hn⟩

/-- Compact subsets of pointwise function spaces on σ-compact domains with
metrizable targets are Fréchet–Urysohn. -/
theorem frechet_compact_subspace [SigmaCompactSpace X]
    {C : Set (PointwiseFunctionSpace X Y)} (hC : IsCompact C) : FrechetUrysohnSpace C := by
  have : T2Space (PointwiseFunctionSpace X Y) := t2Space inferInstance
  have ht : CountablyTightSpace (PointwiseFunctionSpace X Y) :=
    countablyTight_of_omega (countableSubcover_omega_iff_lindelof_fin.mpr
      fun _ ↦ inferInstance) inferInstance
  constructor
  intro A f hf
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, mem_preimage] at hf
  obtain ⟨B, hb, hc, h⟩ := ht.out _ _ hf
  have hk : IsCompact (closure B) :=
    hC.of_isClosed_subset isClosed_closure
      (closure_minimal (hb.trans (image_subset_iff.mpr fun g _ ↦ g.property)) hC.isClosed)
  have : CompactSpace (closure B) := isCompact_iff_compactSpace.mp hk
  obtain ⟨D, hd, hD⟩ := exists_countable_test hc
  have : Countable D := hd.to_subtype
  let p (g : closure B) (x : D) := g.val.toFun x.val
  have hp : Continuous p := continuous_pi fun x ↦ (continuous_eval x.val).comp continuous_subtypeVal
  have hi : Function.Injective p := fun g k he ↦ Subtype.ext
    (hD _ g.property _ k.property fun x hx ↦ congrFun he ⟨x, hx⟩)
  have : FrechetUrysohnSpace (closure B) :=
    (hp.isClosedEmbedding hi).isInducing.frechetUrysohnSpace
  have hm : (⟨f.val, h⟩ : closure B) ∈ closure (Subtype.val ⁻¹' B) := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image,
      Subtype.image_preimage_coe, inter_eq_self_of_subset_right subset_closure]
    exact h
  obtain ⟨u, hu, hf'⟩ := mem_closure_iff_seq_limit.mp hm
  choose v hv he using fun n ↦ hb (hu n)
  refine ⟨v, hv, IsInducing.subtypeVal.tendsto_nhds_iff.mpr ?_⟩
  exact (continuous_subtypeVal.continuousAt.tendsto.comp hf').congr fun n ↦ (he n).symm

/-- A sequentially closed condition on the pointwise space over a σ-compact
domain pulls back to a closed condition on every compactly generated space. -/
theorem isClosed_preimage_of_isSeqClosed [SigmaCompactSpace X]
    {Z : Type*} [TopologicalSpace Z] [CompactlyGeneratedSpace Z]
    {p : Z → PointwiseFunctionSpace X Y} (hp : Continuous p)
    {A : Set (PointwiseFunctionSpace X Y)} (ha : IsSeqClosed A) : IsClosed (p ⁻¹' A) := by
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦ ?_
  have := frechet_compact_subspace (isCompact_range (hp.comp hf))
  have hc : IsClosed ((Subtype.val : range (p ∘ f) → _) ⁻¹' A) :=
    (ha.preimage continuous_subtypeVal.seqContinuous).isClosed
  exact hc.preimage ((hp.comp hf).subtype_mk (fun x ↦ mem_range_self x))

omit [MetrizableSpace Y] in
/-- On a σ-compact domain, compact generation of the pointwise topology
with metrizable target implies sequentiality. -/
theorem sequential_of_sigmaCompact (hx : SigmaCompactSpace X) (hy : MetrizableSpace Y)
    (hk : CompactlyGeneratedSpace (PointwiseFunctionSpace X Y)) :
    SequentialSpace (PointwiseFunctionSpace X Y) :=
  ⟨fun _ hs ↦ isClosed_preimage_of_isSeqClosed continuous_id hs⟩

end TopologyByExample.PointwiseFunctionSpace
